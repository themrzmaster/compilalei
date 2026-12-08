#!/usr/bin/env python3
"""Build the Vercel deployment bundle (`public/` + compact `api/_data/*.json.gz`).

Generates:
  public/                   Static Edge CDN assets, dossier, 407 permalinks, 407 SVG cards,
                            and prebuilt static JSON endpoints for 0ms reads.
  api/_data/sim_index.json.gz   Compact gzipped corpus index for live `/api/simulate`,
                                `/api/lint-bill`, and `/api/paths` Vercel Functions.
  api/_data/articles.json.gz    Compact gzipped full-article text for every article cited
                                by any fault in the corpus (`/api/article`).

Usage:
    python3 tools/build_vercel.py
"""
from __future__ import annotations

import gzip
import json
import shutil
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PUBLIC = ROOT / "public"
API_DATA = ROOT / "api" / "_data"
WEB_DIR = ROOT / "web"

sys.path.insert(0, str(ROOT / "tools"))
import serve_ui  # noqa: E402
import emenda_gen  # noqa: E402
import render_cards  # noqa: E402


def write_json(path: Path, obj: dict | list) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(obj, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")


def art_id_of(path: str) -> str:
    parts = (path or "").split("/")
    if parts and parts[0] in ("adct", "dl_intro", "dec_intro") and len(parts) > 1:
        return "/".join(parts[:2])
    return parts[0] if parts else ""


def main() -> None:
    if PUBLIC.exists():
        shutil.rmtree(PUBLIC)
    (PUBLIC / "dossie").mkdir(parents=True, exist_ok=True)
    (PUBLIC / "cards").mkdir(parents=True, exist_ok=True)
    (PUBLIC / "data" / "emenda").mkdir(parents=True, exist_ok=True)
    API_DATA.mkdir(parents=True, exist_ok=True)

    store = serve_ui.STORE

    # 1. Copy static web assets (HTML, CSS, JS, brand logo & OG images)
    for fname in ("index.html", "styles.css", "app.js"):
        shutil.copy2(WEB_DIR / fname, PUBLIC / fname)
    shutil.copy2(WEB_DIR / "dossie.html", PUBLIC / "dossie" / "index.html")
    if (WEB_DIR / "assets").exists():
        shutil.copytree(WEB_DIR / "assets", PUBLIC / "assets")

    # 2. Export static JSON API endpoints (served at 0ms from Vercel Edge CDN)
    ver_counts = Counter(f["verification"] for f in store.unified_faults)
    kind_counts = Counter(f["kind"] for f in store.unified_faults)
    sev_counts = Counter(f["severity"] for f in store.unified_faults)
    tier_counts = Counter(f.get("verified_tier", "tier_2_corpus") for f in store.unified_faults)

    write_json(PUBLIC / "data" / "overview.json", {
        "fetched_at": store.manifest.get("fetched_at"),
        "norms_count": len(store.norms_meta),
        "total_provisions": store.summary.get("total_provisions", 0),
        "refs_proved_vigente": store.summary.get("refs_resolved_vigente", 0),
        "refs_cross_norm_vigente": store.summary.get("refs_cross_norm_vigente", 0),
        "faults_total": len(store.unified_faults),
        "tier_1_count": tier_counts.get("tier_1_public", 0),
        "tier_2_count": tier_counts.get("tier_2_corpus", 0),
        "by_verification": dict(ver_counts),
        "by_kind": dict(kind_counts),
        "by_severity": dict(sev_counts),
        "definitions_count": len(store.definitions),
        "def_collisions_count": len(store.def_collisions),
        "semantic_summary": store.semantic_summary,
        "lean_version": "Lean 4.36.0 (zero sorryAx, zero native_decide)",
    })

    top_norms = sorted(store.norms_meta, key=lambda x: -x.get("fault_count", 0))[:12]
    write_json(PUBLIC / "data" / "analytics.json", {
        "top_norms": [
            {"slug": n["slug"], "short_name": n["short_name"], "faults": n.get("fault_count", 0), "provisions": n["stats"]["total_provisions"]}
            for n in top_norms if n.get("fault_count", 0) > 0
        ],
        "blame": store.blame_ranking,
        "highlights": {
            "tax_reform": sum(1 for f in store.unified_faults if f["citing_norm"] in ("lc214_2025", "lc227_2026")),
            "stf_total": sum(1 for f in store.unified_faults if f["kind"] == "heldUnconstitutional"),
            "stf_partial": sum(1 for f in store.unified_faults if f["kind"] == "heldUnconstitutionalPartial"),
            "cf88": sum(1 for f in store.unified_faults if f["citing_norm"] == "cf88"),
            "veto_broken": sum(1 for f in store.unified_faults if f.get("target_status") == "vetado"),
            "ghost_laws": sum(1 for f in store.unified_faults if f["target_norm"].startswith("inactive_")),
            "decrees": sum(1 for f in store.unified_faults if f["citing_norm"].startswith("dec")),
        },
    })

    write_json(PUBLIC / "data" / "watchdog.json", store.watchdog)
    write_json(PUBLIC / "data" / "showcase.json", {"items": store.get_showcase()})
    write_json(PUBLIC / "data" / "faults.json", {"total": len(store.unified_faults), "items": store.unified_faults})
    write_json(PUBLIC / "data" / "norms.json", {"total": len(store.norms_meta), "items": store.norms_meta})
    write_json(PUBLIC / "data" / "definitions.json", {
        "total_definitions": len(store.definitions),
        "collisions": store.def_collisions,
    })
    write_json(PUBLIC / "data" / "presets.json", {
        "simulator_presets": [
            {
                "label": "Reforma Tributária: Revogar art. 57, § 4º (LC 214/2025)",
                "desc": "Simula a revogação feita pela LC 227/2026 que quebrou o art. 252, § 7º.",
                "slug": "lc214_2025", "path": "art57", "op": "revogar",
            },
            {
                "label": "Constituição Federal: Revogar art. 156-A (IBS)",
                "desc": "Veja quantos dispositivos na CF/88, LC 214 e LC 227 dependem do art. 156-A.",
                "slug": "cf88", "path": "art156-A", "op": "revogar",
            },
            {
                "label": "Nova Lei de Licitações: Vetar art. 6º (Definições)",
                "desc": "Simula o raio de explosão de vetar o artigo de definições da Lei 14.133/2021.",
                "slug": "lei14133_2021", "path": "art6", "op": "vetar",
            },
            {
                "label": "Código Civil: Renumerar parágrafo único do art. 927",
                "desc": "Testa a renumeração de 'parágrafo único' para '§ 1º' na responsabilidade civil.",
                "slug": "lei10406_2002", "path": "art927/paru", "op": "renumerarParUnico",
            },
        ],
        "live_bill_presets": [
            {"label": "PLP 73/2025 (LRF)", "sigla": "PLP", "numero": "73", "ano": "2025"},
            {"label": "PL 6153/2026 (Código Penal)", "sigla": "PL", "numero": "6153", "ano": "2026"},
            {"label": "PL 6151/2026 (Código Penal)", "sigla": "PL", "numero": "6151", "ano": "2026"},
        ],
    })

    for mode in ("broken", "tax", "all"):
        write_json(PUBLIC / "data" / f"graph_{mode}.json", store.build_graph(mode))

    # 3. Pre-render permalinks, SVG social cards, and LC 95/1998 amendment JSONs
    for flt in store.unified_faults:
        cid = flt["id"]
        nm = store.norm_by_slug.get(flt["citing_norm"], {})
        prov = store.prov_lookup.get((flt["citing_norm"], flt["citing_path"]))

        # Emenda JSON for every fault
        write_json(PUBLIC / "data" / "emenda" / f"{cid}.json", emenda_gen.generate_emenda(flt, nm, prov))

        # Permalink HTML + SVG card for every fault
        svg = render_cards.render_svg_card(flt)
        (PUBLIC / "cards" / f"{cid}.svg").write_text(svg, encoding="utf-8")

        pdir = PUBLIC / "erro" / cid
        pdir.mkdir(parents=True, exist_ok=True)
        html_page = render_cards.render_permalink_html(
            flt, nm, prov, base_url="", card_path=f"/cards/{cid}.svg"
        )
        (pdir / "index.html").write_text(html_page, encoding="utf-8")

    # 4. Build compact gzipped indexes for Vercel Python Serverless Functions
    reg_by_slug = {n["slug"]: n for n in store.reg.get("norms", [])}
    sim_norms = {}
    for m in store.norms_meta:
        slug = m["slug"]
        rm = reg_by_slug.get(slug, {})
        provs_map = {p["path"]: p["status"] for p in store.norm_provs.get(slug, [])}
        sim_norms[slug] = {
            "short_name": m["short_name"],
            "kind": rm.get("kind", m.get("kind", "")),
            "number": rm.get("number", ""),
            "provs": provs_map,
        }

    sim_incoming: dict[str, dict[str, list[dict]]] = {}
    for (t_slug, t_path), rlist in store.incoming_refs.items():
        sim_incoming.setdefault(t_slug, {})[t_path] = [
            {"c": r["citing_norm"], "p": r["citing_path"], "ph": r.get("phrase", "")}
            for r in rlist
        ]

    sim_gz = API_DATA / "sim_index.json.gz"
    with gzip.open(sim_gz, "wt", encoding="utf-8") as fh:
        json.dump({"norms": sim_norms, "incoming": sim_incoming}, fh, ensure_ascii=False, separators=(",", ":"))

    # Compact articles index covering every article touched by any fault
    articles_map: dict[str, dict] = {}
    seen_arts: set[tuple[str, str]] = set()
    for flt in store.unified_faults:
        slug = flt["citing_norm"]
        aid = art_id_of(flt["citing_path"])
        if aid and (slug, aid) not in seen_arts:
            seen_arts.add((slug, aid))
            art_obj = store.get_article(slug, aid)
            if art_obj:
                articles_map[f"{slug}:{aid}"] = art_obj

    art_gz = API_DATA / "articles.json.gz"
    with gzip.open(art_gz, "wt", encoding="utf-8") as fh:
        json.dump(articles_map, fh, ensure_ascii=False, separators=(",", ":"))

    pub_mb = sum(p.stat().st_size for p in PUBLIC.rglob("*") if p.is_file()) / (1024 * 1024)
    print(f"[build_vercel] Built public/ ({pub_mb:.2f} MB) + sim_index.json.gz ({sim_gz.stat().st_size/1024:.0f} KB) + articles.json.gz ({art_gz.stat().st_size/1024:.0f} KB)")
    print(f"[build_vercel] Exported {len(store.unified_faults)} permalinks, SVG cards, and emendas + {len(articles_map)} full articles.")


if __name__ == "__main__":
    main()
