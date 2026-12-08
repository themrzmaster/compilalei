#!/usr/bin/env python3
"""Export a self-contained static bundle (`dist/`) for GitHub Pages or Cloudflare Pages.

Generates:
  dist/dossie/index.html
  dist/erro/<cid>/index.html  (for all tier_1_public verified faults)
  dist/cards/<cid>.svg        (1200x630 editorial SVG cards)
  dist/data/*.json            (public JSON datasets + audit_log.md)
"""
from __future__ import annotations

import json
import shutil
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DIST = ROOT / "dist"
WEB_DIR = ROOT / "web"
RESULTS_DIR = ROOT / "results"

sys.path.insert(0, str(ROOT / "tools"))
import serve_ui  # noqa: E402
import render_cards  # noqa: E402


def main() -> None:
    if DIST.exists():
        shutil.rmtree(DIST)
    (DIST / "dossie").mkdir(parents=True, exist_ok=True)
    (DIST / "cards").mkdir(parents=True, exist_ok=True)
    (DIST / "data").mkdir(parents=True, exist_ok=True)

    store = serve_ui.STORE

    # Copy core static web assets + dossier
    for fname in ("index.html", "styles.css", "app.js"):
        shutil.copy2(WEB_DIR / fname, DIST / fname)
    shutil.copy2(WEB_DIR / "dossie.html", DIST / "dossie" / "index.html")
    if (RESULTS_DIR / "audit_log.md").exists():
        shutil.copy2(RESULTS_DIR / "audit_log.md", DIST / "data" / "audit_log.md")

    # Export JSON data snapshots
    tier1 = [f for f in store.unified_faults if f.get("verified_tier") == "tier_1_public"]
    (DIST / "data" / "faults_tier1.json").write_text(
        json.dumps({"total": len(tier1), "items": tier1}, ensure_ascii=False), encoding="utf-8"
    )
    (DIST / "data" / "showcase.json").write_text(
        json.dumps({"items": store.get_showcase()}, ensure_ascii=False), encoding="utf-8"
    )
    (DIST / "data" / "watchdog.json").write_text(
        json.dumps(store.watchdog, ensure_ascii=False), encoding="utf-8"
    )
    (DIST / "data" / "blame_ranking.json").write_text(
        json.dumps(store.blame_ranking, ensure_ascii=False), encoding="utf-8"
    )

    # Pre-render all tier_1_public permalink pages + 1200x630 SVG social cards
    for flt in tier1:
        cid = flt["id"]
        nm = store.norm_by_slug.get(flt["citing_norm"], {})
        prov = store.prov_lookup.get((flt["citing_norm"], flt["citing_path"]))

        svg = render_cards.render_svg_card(flt)
        (DIST / "cards" / f"{cid}.svg").write_text(svg, encoding="utf-8")

        pdir = DIST / "erro" / cid
        pdir.mkdir(parents=True, exist_ok=True)
        html_page = render_cards.render_permalink_html(
            flt, nm, prov, base_url="", card_path=f"/cards/{cid}.svg"
        )
        (pdir / "index.html").write_text(html_page, encoding="utf-8")

    # Sanity check: verify no broken SVG references across generated permalinks
    missing_cards = [
        flt["id"] for flt in tier1 if not (DIST / "cards" / f"{flt['id']}.svg").exists()
    ]
    assert not missing_cards, f"Missing cards: {missing_cards[:5]}"
    print(f"[export_static] Exported static site to {DIST}: 1 dossier, {len(tier1)} permalinks, {len(tier1)} SVG cards.")


if __name__ == "__main__":
    main()
