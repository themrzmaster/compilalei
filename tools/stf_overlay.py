#!/usr/bin/env python3
"""Overlay STF constitutional control holdings (ADI / ADC / ADPF / ADO / Tema RG) onto parsed norms.

Precision guarantees:
  1. Distinguishes full invalidation (`inconstitucional`) from partial expression
     invalidation (`inconstitucionalParcial`, e.g. 'Expressão "..." declarada inconstitucional'),
     so surviving parts of partially struck-down provisions remain live for cross-references.
  2. Bubbles article-level Câmara footnotes ('Artigo declarado inconstitucional...',
     'Artigo 3º da EC nº 123... que acresceu o art. 120...') up from the trailing sub-item
     to the parent article.
  3. Parses both singular (`ADI nº 4.357`) and plural (`ADIs nºs 6.298, 6.299, 6.300 e 6.305`)
     STF case citations.
  4. Excludes `interpretação conforme` / `sem redução de texto` from invalidation status.

Usage:
    python3 tools/stf_overlay.py
"""
from __future__ import annotations

import json
import re
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
NORMS_DIR = ROOT / "build" / "norms"
STF_REG_PATH = ROOT / "registry" / "stf_holdings.json"
OUT_PATH = ROOT / "build" / "stf_overlay.jsonl"

# Singular or plural STF case citations: "ADI nº 4.357", "ADIs nºs 6.298, 6.299, 6.300 e 6.305", "ADC nº 38/2015"
INLINE_STF_CASE_RE = re.compile(
    r"\b((?:ADIs?|ADINs?|ADIn|ADPFs?|ADCs?|ADOs?|REs?)\s*(?:n[º°o.]?s?\s*)?[\d.]+(?:[-/]\d+)?(?:(?:\s*,\s*|\s+e\s+)[\d.]+(?:[-/]\d+)?)*)",
    re.I,
)
INLINE_UNCONST_RE = re.compile(
    r"declarad[oa]s?\s+inconstitucion(?:al|ais)|inconstitucionalidade\s+(?:declarada|pronunciada)",
    re.I,
)
INLINE_PARTIAL_EXPR_RE = re.compile(
    r"(?:Express[ãa]o|Express[õo]es|Termo|Palavra|Parte\s+do)\s+[\"“'][^\"”']+[\"”'].*declarad[oa]s?\s+inconstitucion"
    r"|inconstitucionalidade\s+parcial",
    re.I,
)
ARTICLE_LEVEL_NOTE_RE = re.compile(
    r"\(\s*(?:Artigo\s+declarado\s+inconstitucional|Artigo\s+\d+º?\s+da\s+Emenda[^)]+que\s+acresceu\s+o\s+art\.)",
    re.I,
)
INLINE_SUSP_RE = re.compile(
    r"efic[áa]cia\s+suspensa|suspens[ãa]o\s+de\s+efic[áa]cia|medida\s+cautelar.*suspende",
    re.I,
)
INTERP_CONFORME_RE = re.compile(
    r"sem\s+redu[çc][ãa]o\s+de\s+texto|interpreta[çc][ãa]o\s+conforme",
    re.I,
)


def art_of(path: str) -> str:
    parts = path.split("/")
    return "/".join(parts[:2]) if parts[0] in ("adct", "dl_intro") else parts[0]


def main() -> None:
    stf_reg = json.loads(STF_REG_PATH.read_text(encoding="utf-8"))
    curated_by_norm_path: dict[tuple[str, str], dict] = {
        (h["norm_slug"], h["path"]): h for h in stf_reg.get("holdings", [])
    }

    records: list[dict] = []
    counts = Counter()

    for norm_file in sorted(NORMS_DIR.glob("*.json")):
        nd = json.loads(norm_file.read_text(encoding="utf-8"))
        slug = nd["slug"]
        prov_by_path = {p["path"]: p for p in nd["provisions"]}
        modified = False
        recorded_keys: set[tuple[str, str]] = set()

        for p in nd["provisions"]:
            path = p["path"]
            notes_joined = " ".join(p.get("notes", []))
            full_text = p.get("text", "")

            # 1. Curated holding
            if (slug, path) in curated_by_norm_path:
                h = curated_by_norm_path[(slug, path)]
                eff = h["effect"]  # 'inconstitucional' or 'inconstitucionalParcial'
                old_status = p["status"]
                if old_status == "vigente":
                    p["status"] = eff
                    p["stf_holding"] = h
                    modified = True
                if (slug, path) not in recorded_keys:
                    recorded_keys.add((slug, path))
                    records.append({
                        "source": "curated",
                        "case_id": h["case_id"],
                        "date": h["date"],
                        "norm_slug": slug,
                        "path": path,
                        "effect": eff,
                        "was_printed_live": old_status == "vigente",
                        "summary": h["summary"],
                        "quote": p["clean_text"][:240],
                    })
                    counts[("curated", eff)] += 1
                continue

            # 2. Inline Câmara STF annotation
            if notes_joined and not INTERP_CONFORME_RE.search(notes_joined):
                eff = None
                if INLINE_UNCONST_RE.search(notes_joined):
                    eff = "inconstitucionalParcial" if INLINE_PARTIAL_EXPR_RE.search(notes_joined) else "inconstitucional"
                elif INLINE_SUSP_RE.search(notes_joined):
                    eff = "suspenso"

                if eff:
                    m_case = INLINE_STF_CASE_RE.search(notes_joined)
                    case_id = re.sub(r"\s+", " ", m_case.group(1)).strip() if m_case else "STF (nota oficial Câmara)"

                    # If Câmara placed an "(Artigo declarado inconstitucional...)" note at the end of a sub-item,
                    # bubble it up cleanly to the parent Artigo!
                    target_path = path
                    target_p = p
                    if eff == "inconstitucional" and "/" in path and ARTICLE_LEVEL_NOTE_RE.search(notes_joined):
                        parent_art = art_of(path)
                        if parent_art in prov_by_path:
                            target_path = parent_art
                            target_p = prov_by_path[parent_art]
                            # Reset the sub-item's status if parse_br had marked it prematurely; propagation will set it
                            if p["status"] == "inconstitucional":
                                p["status"] = "vigente"

                    was_live = bool(target_p["clean_text"].strip())
                    if target_p["status"] != eff:
                        target_p["status"] = eff
                        modified = True
                    target_p["stf_holding"] = {"case_id": case_id, "effect": eff, "summary": notes_joined[:260]}

                    if (slug, target_path) not in recorded_keys:
                        recorded_keys.add((slug, target_path))
                        records.append({
                            "source": "inline_camara",
                            "case_id": case_id,
                            "date": "",
                            "norm_slug": slug,
                            "path": target_path,
                            "effect": eff,
                            "was_printed_live": was_live,
                            "summary": notes_joined[:280],
                            "quote": target_p["clean_text"][:240] or target_p["text"][:240],
                        })
                        counts[("inline_camara", eff)] += 1

        if modified:
            # Propagate ONLY full `inconstitucional` / `suspenso` (NOT `inconstitucionalParcial`!) to descendants
            full_inactive = {
                p["path"]: p["status"]
                for p in nd["provisions"]
                if p["status"] in ("inconstitucional", "suspenso")
            }
            for p in nd["provisions"]:
                if p["status"] == "vigente":
                    cur = p["path"]
                    while "/" in cur:
                        cur = cur.rsplit("/", 1)[0]
                        if cur in full_inactive:
                            p["status"] = full_inactive[cur]
                            break
            nd["stats"]["by_status"] = dict(Counter(p["status"] for p in nd["provisions"]))
            norm_file.write_text(json.dumps(nd, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")

    with OUT_PATH.open("w", encoding="utf-8") as fh:
        for r in records:
            fh.write(json.dumps(r, ensure_ascii=False) + "\n")

    print(f"[stf] Applied {len(records)} STF holdings across corpus: {dict(counts)}")
    for r in records[:10]:
        print(f"  [{r['effect']:23s}] {r['norm_slug']}:{r['path']} ({r['case_id']}) | live={r['was_printed_live']}")


if __name__ == "__main__":
    main()
