#!/usr/bin/env python3
"""Layer 3a: Statutory definition extractor and cross-statute collision / circularity detector.
Brazilian counterpart of `lean-us-law/tools/defs.py`.

Reads:
  build/norms/*.json

Writes:
  build/definitions.jsonl         (all extracted statutory definitions across the corpus)
  build/def_collisions.jsonl      (terms defined in >= 2 distinct norms — candidates for Layer 3b triage)
  build/def_circular.jsonl        (definitions whose defining clause reuses the exact term defined)

Usage:
    python3 tools/defs_br.py
"""
from __future__ import annotations

import json
import re
import unicodedata
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
NORMS_DIR = ROOT / "build" / "norms"
BUILD_DIR = ROOT / "build"

# Articles whose caput introduces a list of legal definitions:
# e.g., LGPD Art. 5º ("Para os fins desta Lei, considera-se:"), Lei 14.133 Art. 6º, LC 214 Art. 3º, CFlorestal Art. 3º
DEF_LIST_LEADIN_RE = re.compile(
    r"(?:para\s+(?:os\s+)?(?:fins|efeitos)\s+dest[ae]|considera-se|consideram-se|entende-se\s+por|define-se|adotam-se\s+as\s+seguintes\s+defini[çc][õo]es).*:\s*$",
    re.I,
)

# Inciso inside a definition list: "controlador: pessoa natural ou jurídica..." or "obra - toda atividade..."
DEF_ITEM_RE = re.compile(
    r"^([A-Za-zÀ-ÿ0-9\"“'()/\s-]{3,70}?)\s*(?::|(?:\s+[-–—]\s+))\s*(.{15,})$"
)

# Standalone prose definition: "Considera-se consumidor toda pessoa física ou jurídica..."
# or "Entende-se por fornecedor..."
INLINE_DEF_RE = re.compile(
    r"^(?:Considera-se|Entende-se\s+por|Denomina-se)\s+([a-zà-ÿ][a-zà-ÿ\s-]{2,45}?)\s+(?:toda|todo|a\s+pessoa|o\s+ente|o\s+conjunto|o\s+ato|o\s+contrato|a\s+atividade|o\s+bem|o\s+servi[çc]o|o\s+valor|o\s+imposto|a\s+opera[çc][ãa]o|a\s+informa[çc][ãa]o|qualquer|aquele|aquela)\b(.{10,})$",
    re.I,
)


def norm_term(t: str) -> str:
    s = t.strip().strip('"“”\'.,;:')
    s = re.sub(r"^(?:o|a|os|as|um|uma)\s+", "", s, flags=re.I)
    s = re.sub(r"\s+", " ", s).lower()
    # Strip accents for collision grouping
    nfkd = unicodedata.normalize("NFKD", s)
    return "".join(ch for ch in nfkd if not unicodedata.combining(ch))


def main() -> None:
    defs: list[dict] = []

    for norm_file in sorted(NORMS_DIR.glob("*.json")):
        nd = json.loads(norm_file.read_text(encoding="utf-8"))
        slug = nd["slug"]
        short_name = nd["short_name"]

        # Identify parent provisions that introduce definition lists
        def_parents: set[str] = set()
        for p in nd["provisions"]:
            if p["status"] == "vigente" and DEF_LIST_LEADIN_RE.search(p["clean_text"]):
                def_parents.add(p["path"])

        for p in nd["provisions"]:
            if p["status"] != "vigente":
                continue
            txt = p["clean_text"]
            if not txt:
                continue

            # 1. Item inside a definition list (e.g. LGPD Art. 5º, I..XIX; Lei 14.133 Art. 6º, I..LX)
            if p["parent"] in def_parents and p["level"] in ("inciso", "alinea"):
                m = DEF_ITEM_RE.match(txt)
                if m:
                    raw_term = m.group(1).strip().strip('"“”\'')
                    body = m.group(2).strip()
                    key = norm_term(raw_term)
                    if 3 <= len(key) <= 55 and len(key.split()) <= 6:
                        defs.append({
                            "norm": slug,
                            "short_name": short_name,
                            "path": p["path"],
                            "term": raw_term,
                            "term_key": key,
                            "definition": body[:360],
                            "quote": txt[:300],
                            "source": "list",
                        })
                        continue

            # 2. Inline prose definition ("Considera-se consumidor toda pessoa...")
            m2 = INLINE_DEF_RE.match(txt)
            if m2:
                raw_term = m2.group(1).strip()
                key = norm_term(raw_term)
                if 3 <= len(key) <= 45 and len(key.split()) <= 5:
                    defs.append({
                        "norm": slug,
                        "short_name": short_name,
                        "path": p["path"],
                        "term": raw_term,
                        "term_key": key,
                        "definition": txt[:360],
                        "quote": txt[:300],
                        "source": "inline",
                    })

    # Group by term_key to find cross-statute collisions
    by_term: dict[str, list[dict]] = defaultdict(list)
    for d in defs:
        by_term[d["term_key"]].append(d)

    collisions: list[dict] = []
    for key, entries in sorted(by_term.items()):
        distinct_norms = sorted({e["norm"] for e in entries})
        if len(distinct_norms) >= 2:
            collisions.append({
                "term_key": key,
                "norm_count": len(distinct_norms),
                "norms": distinct_norms,
                "entries": entries,
            })

    # Circular definition candidates: defining body repeats exact multi-char term_key
    circular: list[dict] = []
    for d in defs:
        if d["source"] != "list":
            continue
        key = d["term_key"]
        if len(key) < 6:
            continue
        body_norm = norm_term(d["definition"])
        if re.search(rf"\b{re.escape(key)}\b", body_norm):
            circular.append(d)

    with (BUILD_DIR / "definitions.jsonl").open("w", encoding="utf-8") as fh:
        for d in defs:
            fh.write(json.dumps(d, ensure_ascii=False) + "\n")
    with (BUILD_DIR / "def_collisions.jsonl").open("w", encoding="utf-8") as fh:
        for c in collisions:
            fh.write(json.dumps(c, ensure_ascii=False) + "\n")
    with (BUILD_DIR / "def_circular.jsonl").open("w", encoding="utf-8") as fh:
        for c in circular:
            fh.write(json.dumps(c, ensure_ascii=False) + "\n")

    print(f"[defs] Extracted {len(defs)} statutory definitions across corpus")
    print(f"[defs] Cross-statute term collisions (>=2 norms): {len(collisions)}")
    print(f"[defs] Circular definition candidates: {len(circular)}")
    print("\n=== SAMPLE CROSS-STATUTE DEFINITION COLLISIONS ===")
    for c in sorted(collisions, key=lambda x: -x["norm_count"])[:12]:
        print(f"  '{c['term_key']}' ({c['norm_count']} norms: {', '.join(c['norms'])})")
        for e in c["entries"][:2]:
            print(f"     - {e['short_name']} {e['path']}: {e['definition'][:100]}")


if __name__ == "__main__":
    main()
