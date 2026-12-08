#!/usr/bin/env python3
"""Build the 'CompilaLei no Planalto' Chrome Extension (Manifest V3) data index (`extension/data/index.json`).

Exports ONLY `tier_1_public` verified faults so the browser overlay on planalto.gov.br
and camara.leg.br has zero false alarms.
"""
from __future__ import annotations

import json
import re
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
BUILD_DIR = ROOT / "build"
RESULTS_DIR = ROOT / "results"
EXT_DIR = ROOT / "extension"
DATA_DIR = EXT_DIR / "data"

KIND_SHORT = {
    "refToInactive": ("Ref. revogada/vetada", "red"),
    "parUnicoVsPar1": ("Par. único renumerado", "amber"),
    "danglingRef": ("Ref. inexistente", "red"),
    "duplicateDesignation": ("Duplicidade LC 95", "amber"),
    "heldUnconstitutional": ("STF Inconstitucional", "red"),
    "heldUnconstitutionalPartial": ("STF Inconst. parcial", "amber"),
    "definicaoConflitante": ("Divergência conceitual", "blue"),
    "erroDeRedacaoGrave": ("Lacuna/sobreposição", "amber"),
}


def art_key_of(path: str) -> str:
    if not path:
        return ""
    parts = path.split("/")
    if parts[0] == "adct" and len(parts) > 1:
        return f"adct/{parts[1]}"
    return parts[0]


def build_url_tokens(nm: dict) -> list[str]:
    """Generate robust lowercase URL substrings matching both Planalto and Câmara URLs."""
    slug = nm["slug"]
    kind = nm.get("kind", "")
    num = str(nm.get("number") or "")
    tokens = []

    if slug == "cf88":
        tokens += ["constituicao.htm", "constituicaocompilado.htm", "constituicao-1988"]
    elif kind == "lc" and num:
        tokens += [f"lcp{num}.htm", f"lcp{num}compilado.htm", f"leicomplementar-{num}-"]
    elif kind == "lei" and num:
        tokens += [f"l{num}.htm", f"l{num}compilad", f"l{num}consol", f"lei-{num}-"]
    elif kind == "dl" and num:
        tokens += [f"del{num}.htm", f"del{num}compilad", f"decretolei-{num}-"]
    elif kind == "decreto" and num:
        tokens += [f"d{num}.htm", f"d{num}compilad", f"decreto-{num}-"]

    cam = (nm.get("camara_html_url") or "").lower()
    if cam:
        m = re.search(r"/([^/]+)-norma", cam)
        if m:
            tokens.append(m.group(1))
    return sorted(set(tokens))


def main() -> None:
    DATA_DIR.mkdir(parents=True, exist_ok=True)
    reg = json.loads((ROOT / "registry" / "norms.json").read_text(encoding="utf-8"))
    norm_meta = {n["slug"]: n for n in reg["norms"]}

    formal = [
        json.loads(l)
        for l in (BUILD_DIR / "faults.jsonl").read_text(encoding="utf-8").splitlines()
        if l.strip()
    ]
    sem = json.loads((RESULTS_DIR / "semantic_faults.json").read_text(encoding="utf-8")).get("faults", [])

    by_norm: dict[str, list[dict]] = defaultdict(list)

    for f in formal:
        if f.get("verified_tier") != "tier_1_public":
            continue
        slug = f["citing_norm"]
        lbl, tone = KIND_SHORT.get(f["kind"], (f["kind"], "gray"))
        by_norm[slug].append({
            "id": f["cid"],
            "art_key": art_key_of(f["citing_path"]),
            "path": f["citing_path"],
            "kind": f["kind"],
            "label": lbl,
            "tone": tone,
            "title": f.get("detail", "")[:180],
            "blame": f.get("introduced_by", ""),
            "verification": "Lean 4 (0 sorry)",
        })

    for f in sem:
        if f.get("verified_tier") != "tier_1_public":
            continue
        slug = f["citing_norm"]
        lbl, tone = KIND_SHORT.get(f["kind"], (f["kind"], "amber"))
        by_norm[slug].append({
            "id": f["cid"],
            "art_key": art_key_of(f["citing_path"]),
            "path": f["citing_path"],
            "kind": f["kind"],
            "label": lbl,
            "tone": tone,
            "title": f.get("title") or f.get("detail", "")[:180],
            "blame": f.get("introduced_by", "Revisão semântica"),
            "verification": "Revisão verificada",
        })

    out_norms = {}
    url_map = []
    total_items = 0
    for slug, items in sorted(by_norm.items()):
        nm = norm_meta.get(slug, {})
        tokens = build_url_tokens(nm)
        out_norms[slug] = {
            "short_name": nm.get("short_name", slug),
            "faults": items,
        }
        for tok in tokens:
            url_map.append({"token": tok, "slug": slug})
        total_items += len(items)

    # Sort longest tokens first to avoid substring collisions (e.g. l14 vs l14133)
    url_map.sort(key=lambda x: -len(x["token"]))

    payload = {
        "version": "1.0.0",
        "tier": "tier_1_public",
        "norms_covered": len(out_norms),
        "total_faults": total_items,
        "url_map": url_map,
        "norms": out_norms,
    }
    out_path = DATA_DIR / "index.json"
    out_path.write_text(json.dumps(payload, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")
    print(f"[extension] Built {out_path} ({out_path.stat().st_size:,} bytes): {len(out_norms)} norms, {total_items} tier_1_public faults.")


if __name__ == "__main__":
    main()
