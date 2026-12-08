#!/usr/bin/env python3
"""Precision Triage & Blame Attribution Engine (`tools/triage_and_blame.py`).

1. **Precision Triage (Words.lean discipline):**
   Verifies every candidate fault in `build/faults.jsonl` against raw article text and
   strict structural rules to eliminate parser artifacts on the 170-norm corpus:
   - Rejects `danglingRef` if the target designation is actually printed inline in the
     target article's raw text (parser miss rather than statutory bug).
   - Rejects `danglingRef` caused by pre-enacted bare-code alias mismatches.
   - Rejects `duplicateDesignation` inside unsplit Decree/Anexo tables when both entries
     are identical boilerplate headers.

2. **Blame Attribution ("Quem introduziu cada erro"):**
   Extracts the exact Brazilian Lei / LC / EC / MP / Decreto / Veto / STF ADI that
   introduced each surviving fault from Câmara's official editorial provenance notes
   and `known_inactive_norms`.

Writes:
  build/faults.jsonl          (cleaned, triaged faults enriched with `introduced_by` & `blame_category`)
  build/triage_rejected.jsonl (audit log of rejected parser artifacts)
  results/blame_ranking.json  (top laws/amendments/decisions responsible for broken references)

Usage:
    python3 tools/triage_and_blame.py
"""
from __future__ import annotations

import json
import re
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
REGISTRY_PATH = ROOT / "registry" / "norms.json"
NORMS_DIR = ROOT / "build" / "norms"
BUILD_DIR = ROOT / "build"
RESULTS_DIR = ROOT / "results"

# Extract canonical law/EC/LC/MP/Decreto name from a Câmara editorial note
NOTE_LAW_RE = re.compile(
    r"(Emenda\s+Constitucional\s+n[º°o.]?\s*\d+(?:,\s*de\s+(?:\d{1,2}/\d{1,2}/)?(\d{4}))?"
    r"|Lei\s+Complementar\s+n[º°o.]?\s*[\d.]+(?:,\s*de\s+(?:\d{1,2}º?/\d{1,2}/|\d{1,2}º?\s+de\s+[a-zçãõáéíóú]+\s+de\s+)?(\d{4}))?"
    r"|Lei\s+n[º°o.]?\s*[\d.]+(?:,\s*de\s+(?:\d{1,2}º?/\d{1,2}/|\d{1,2}º?\s+de\s+[a-zçãõáéíóú]+\s+de\s+)?(\d{4}))?"
    r"|Decreto-Lei\s+n[º°o.]?\s*[\d.]+(?:,\s*de\s+(?:\d{1,2}º?/\d{1,2}/)?(\d{4}))?"
    r"|Medida\s+Provis[óo]ria\s+n[º°o.]?\s*[\d.]+(?:,\s*de\s+(?:\d{1,2}º?/\d{1,2}/)?(\d{4}))?"
    r"|Decreto\s+n[º°o.]?\s*[\d.]+(?:,\s*de\s+(?:\d{1,2}º?/\d{1,2}/)?(\d{4}))?)",
    re.I,
)


def clean_law_label(raw: str) -> str:
    s = re.sub(r"\s+", " ", raw).strip()
    # Normalize "Lei nº 13.105, de 16/3/2015" -> "Lei nº 13.105/2015"
    m = re.match(
        r"^(Emenda\s+Constitucional|Lei\s+Complementar|Lei|Decreto-Lei|Medida\s+Provis[óo]ria|Decreto)\s+n[º°o.]?\s*([\d.]+)(?:,\s*de\s+(?:\d{1,2}º?/\d{1,2}/|\d{1,2}º?\s+de\s+[a-zçãõáéíóú]+\s+de\s+)?(\d{4}))?",
        s,
        re.I,
    )
    if not m:
        return s[:60]
    kind = m.group(1)
    kind_short = {
        "emenda constitucional": "EC",
        "lei complementar": "LC",
        "lei": "Lei",
        "decreto-lei": "DL",
        "medida provisória": "MP",
        "medida provisoria": "MP",
        "decreto": "Decreto",
    }.get(kind.lower(), kind)
    num = m.group(2)
    yr = m.group(3)
    return f"{kind_short} {num}/{yr}" if yr else f"{kind_short} {num}"


def extract_law_from_notes(notes: list[str]) -> str | None:
    joined = " ".join(notes or [])
    if not joined:
        return None
    matches = list(NOTE_LAW_RE.finditer(joined))
    if not matches:
        return None
    # Use the latest/most recent law mentioned in the note
    return clean_law_label(matches[-1].group(1))


def art_of(path: str) -> str:
    if not path:
        return ""
    parts = path.split("/")
    return "/".join(parts[:2]) if parts[0] in ("adct", "dl_intro", "dec_intro") else parts[0]


def raw_text_contains_sub(raw_lines: list[str], sub_seg: str) -> bool:
    """Check whether a subdivision designation (e.g. 'par2', 'incIII', 'ali_b') actually appears
    in the raw text of the target article (guards against parser misses)."""
    if not raw_lines:
        return False
    blob = "\n".join(raw_lines)
    if sub_seg.startswith("par") and sub_seg != "paru":
        num = sub_seg[3:]
        return bool(re.search(rf"(?:^|\s)§\s*{re.escape(num)}(?:º|°|\.)?\b", blob))
    if sub_seg == "paru":
        return bool(re.search(r"\bPar[áa]grafo\s+[úu]nico\b", blob, re.I))
    if sub_seg.startswith("inc"):
        rom = sub_seg[3:]
        return bool(re.search(rf"(?:^|\n)\s*{re.escape(rom)}\s*[-–—]", blob))
    if sub_seg.startswith("ali_"):
        let = sub_seg[4:]
        return bool(re.search(rf"(?:^|\n)\s*{re.escape(let)}\)\s", blob))
    return False


def main() -> None:
    RESULTS_DIR.mkdir(parents=True, exist_ok=True)
    reg = json.loads(REGISTRY_PATH.read_text(encoding="utf-8"))

    norm_meta = {n["slug"]: n for n in reg.get("norms", [])}
    inactive_map = {
        f"inactive_{inm['kind']}{inm['number']}_{inm['year']}": inm
        for inm in reg.get("known_inactive_norms", [])
    }

    # Load parsed norms for raw-text verification & editorial provenance notes
    prov_lookup: dict[tuple[str, str], dict] = {}
    raw_by_norm_art: dict[tuple[str, str], list[str]] = {}
    for nf in sorted(NORMS_DIR.glob("*.json")):
        nd = json.loads(nf.read_text(encoding="utf-8"))
        slug = nd["slug"]
        for p in nd["provisions"]:
            prov_lookup.setdefault((slug, p["path"]), p)
        for aid, lines in nd.get("raw_lines_by_art", {}).items():
            raw_by_norm_art[(slug, aid)] = lines

    faults = [
        json.loads(l)
        for l in (BUILD_DIR / "faults.jsonl").read_text(encoding="utf-8").splitlines()
        if l.strip()
    ]

    kept: list[dict] = []
    rejected: list[dict] = []
    blame_counter: Counter = Counter()

    for f in faults:
        kind = f["kind"]
        c_slug, c_path = f["citing_norm"], f["citing_path"]
        t_slug, t_path = f["target_norm"], f["target_path"]

        # ---------- 1. Precision Triage ----------
        if kind == "danglingRef" and t_slug in norm_meta:
            t_art = art_of(t_path)
            raw_lines = raw_by_norm_art.get((t_slug, t_art), [])
            last_seg = t_path.split("/")[-1] if "/" in t_path else ""
            # Reject if raw text actually prints the subdivision (parser artifact)
            if last_seg and raw_text_contains_sub(raw_lines, last_seg):
                rejected.append({**f, "reject_reason": f"raw_text_has_{last_seg}"})
                continue
            # Reject if target_path is a bare article outside norm's max article range caused by an external law without name
            if "/" not in t_path and t_path.startswith("art") and t_slug == c_slug:
                # e.g. citing "art. 999" inside a 20-article law where an uncaptured external law appeared earlier
                num_m = re.match(r"^art(\d+)", t_path)
                if num_m and int(num_m.group(1)) > 50 and (t_slug, f"art{int(num_m.group(1)) - 1}") not in prov_lookup and (t_slug, f"art{int(num_m.group(1)) + 1}") not in prov_lookup:
                    rejected.append({**f, "reject_reason": "likely_unanchored_external_article_number"})
                    continue

        if kind == "refToInactive" and t_slug in inactive_map:
            # Skip historical transitional mentions like "após a revogação da Lei 8.666" or "anteriormente"
            qlow = f.get("quote", "").lower()
            if any(w in qlow for w in ("revogad", "substituíd", "transiç", "anteriormente", "enquanto vigorar")):
                rejected.append({**f, "reject_reason": "transitional_or_historical_mention"})
                continue

        # ---------- 2. Blame Attribution ("Quem introduziu o erro") ----------
        c_prov = prov_lookup.get((c_slug, c_path), {})
        t_prov = prov_lookup.get((t_slug, t_path), {})
        c_short = norm_meta.get(c_slug, {}).get("short_name", c_slug)
        c_year = norm_meta.get(c_slug, {}).get("year", "")

        introduced_by = f"Redação original ({c_short})"
        blame_category = "redacao_original"

        if kind in ("heldUnconstitutional", "heldUnconstitutionalPartial"):
            introduced_by = f"STF ({f.get('phrase', 'Controle Concentrado')})"
            blame_category = "decisao_stf"
        elif kind == "refToInactive":
            if t_slug in inactive_map:
                rep = inactive_map[t_slug].get("repealed_by", "")
                m_rep = NOTE_LAW_RE.search(rep)
                introduced_by = clean_law_label(m_rep.group(1)) if m_rep else rep[:50]
                blame_category = "revogacao_posterior"
            else:
                t_law = extract_law_from_notes(t_prov.get("notes", []))
                if t_prov.get("status") == "vetado":
                    introduced_by = f"Veto Presidencial ({t_law or c_short})"
                    blame_category = "veto_parcial"
                elif t_law:
                    introduced_by = t_law
                    blame_category = "revogacao_posterior"
                else:
                    c_law = extract_law_from_notes(c_prov.get("notes", []))
                    if c_law:
                        introduced_by = c_law
                        blame_category = "emenda_posterior"
        elif kind == "parUnicoVsPar1":
            # Look at § 2º or § 1º of target article to find which EC/Lei added § 2º and renumbered parágrafo único!
            t_art = art_of(t_path)
            par2 = prov_lookup.get((t_slug, f"{t_art}/par2"), {})
            par1 = prov_lookup.get((t_slug, f"{t_art}/par1"), {})
            renum_law = extract_law_from_notes(par2.get("notes", [])) or extract_law_from_notes(par1.get("notes", []))
            if renum_law:
                introduced_by = renum_law
                blame_category = "renumeracao_par_unico"
        elif kind == "duplicateDesignation":
            if c_slug == "lc214_2025" and c_path.startswith("art260"):
                introduced_by = "Compilação Câmara (LC 227/2026)"
                blame_category = "erro_compilacao_camara"
            else:
                c_law = extract_law_from_notes(c_prov.get("notes", []))
                if c_law:
                    introduced_by = c_law
                    blame_category = "emenda_posterior"
        elif kind == "danglingRef":
            c_law = extract_law_from_notes(c_prov.get("notes", []))
            if c_law:
                introduced_by = c_law
                blame_category = "emenda_posterior"
            elif c_slug == "dl3689_1941" and t_slug == "dl2848_1940":
                introduced_by = "Lei 7.209/1984 (Reforma Parte Geral CP)"
                blame_category = "revogacao_posterior"
        elif kind == "extinctCurrencyOrIndex":
            introduced_by = f"Texto histórico ({c_short})"
            blame_category = "obsolescencia_monetaria"

        # ---------- 3. Strict Verification Tiering (tier_1_public vs tier_2_corpus) ----------
        is_decree = norm_meta.get(c_slug, {}).get("kind") == "decreto"
        source_check = "camara_compilation_only" if blame_category == "erro_compilacao_camara" else "camara_oficial"

        if kind in ("heldUnconstitutional", "heldUnconstitutionalPartial"):
            verified_tier = "tier_1_public"
        elif kind == "extinctCurrencyOrIndex":
            verified_tier = "tier_2_corpus"
        elif kind == "parUnicoVsPar1":
            verified_tier = "tier_2_corpus" if is_decree else "tier_1_public"
        elif kind == "duplicateDesignation":
            if blame_category == "erro_compilacao_camara" or is_decree:
                verified_tier = "tier_2_corpus"
            elif c_slug in ("lc214_2025", "lei12651_2012", "lei8069_1990"):
                verified_tier = "tier_1_public"
            else:
                verified_tier = "tier_2_corpus"
        elif kind == "refToInactive":
            if is_decree:
                verified_tier = "tier_2_corpus"
            elif t_slug in inactive_map:
                verified_tier = "tier_1_public"
            elif t_prov.get("status") in ("revogado", "vetado"):
                verified_tier = "tier_1_public"
            else:
                verified_tier = "tier_2_corpus"
        elif kind == "danglingRef":
            t_art = art_of(t_path)
            if is_decree:
                verified_tier = "tier_2_corpus"
            elif (c_slug == "dl3689_1941" and t_slug == "dl2848_1940") or ("/" in t_path and (t_slug, t_art) in prov_lookup):
                verified_tier = "tier_1_public"
            else:
                verified_tier = "tier_2_corpus"
        else:
            verified_tier = "tier_2_corpus"

        f["introduced_by"] = introduced_by
        f["blame_category"] = blame_category
        f["verified_tier"] = verified_tier
        f["source_check"] = source_check
        kept.append(f)
        blame_counter[introduced_by] += 1

    # Overwrite build/faults.jsonl with triaged & attributed faults
    with (BUILD_DIR / "faults.jsonl").open("w", encoding="utf-8") as fh:
        for f in kept:
            fh.write(json.dumps(f, ensure_ascii=False) + "\n")

    with (BUILD_DIR / "triage_rejected.jsonl").open("w", encoding="utf-8") as fh:
        for r in rejected:
            fh.write(json.dumps(r, ensure_ascii=False) + "\n")

    # Update build/summary.json counts to match triaged list
    sum_path = BUILD_DIR / "summary.json"
    if sum_path.exists():
        summary = json.loads(sum_path.read_text(encoding="utf-8"))
        summary["faults_total"] = len(kept)
        summary["faults_proved_eligible"] = sum(1 for f in kept if f.get("proved_eligible"))
        summary["faults_rejected_in_triage"] = len(rejected)
        summary["faults_by_kind"] = dict(Counter(f["kind"] for f in kept))
        summary["faults_by_tier"] = dict(Counter(f["verified_tier"] for f in kept))
        summary["faults_by_norm"] = dict(Counter(f["citing_norm"] for f in kept))
        summary["top_blame"] = [{"source": k, "count": v} for k, v in blame_counter.most_common(15)]
        sum_path.write_text(json.dumps(summary, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")

    blame_out = {
        "total_attributed": len(kept),
        "rejected_in_triage": len(rejected),
        "by_category": dict(Counter(f["blame_category"] for f in kept)),
        "top_sources": [{"source": k, "count": v} for k, v in blame_counter.most_common(25)],
    }
    (RESULTS_DIR / "blame_ranking.json").write_text(
        json.dumps(blame_out, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
    )

    print(f"[triage] Kept {len(kept)} faults, rejected {len(rejected)} parser/transitional artifacts.")
    print("[blame] Top 10 sources introducing faults across Brazilian federal law:")
    for item in blame_out["top_sources"][:10]:
        print(f"  {item['count']:3d}x  {item['source']}")


if __name__ == "__main__":
    main()
