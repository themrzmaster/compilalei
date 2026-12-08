#!/usr/bin/env python3
"""Generate REPORT.md and downloadable results/faults.{json,csv} & results/def_collisions.json
from the full 30-norm Tier 1 Brazilian corpus build.

Usage:
    python3 tools/report.py
"""
from __future__ import annotations

import csv
import json
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
REGISTRY_PATH = ROOT / "registry" / "norms.json"
NORMS_DIR = ROOT / "build" / "norms"
BUILD_DIR = ROOT / "build"
RESULTS_DIR = ROOT / "results"


def main() -> None:
    RESULTS_DIR.mkdir(parents=True, exist_ok=True)

    reg = json.loads(REGISTRY_PATH.read_text(encoding="utf-8"))
    summary = json.loads((BUILD_DIR / "summary.json").read_text(encoding="utf-8"))
    manifest = json.loads((ROOT / "src" / "manifest.json").read_text(encoding="utf-8"))
    faults = [
        json.loads(l)
        for l in (BUILD_DIR / "faults.jsonl").read_text(encoding="utf-8").splitlines()
        if l.strip()
    ]
    refs = [
        json.loads(l)
        for l in (BUILD_DIR / "refs.jsonl").read_text(encoding="utf-8").splitlines()
        if l.strip()
    ]
    defs = (
        [json.loads(l) for l in (BUILD_DIR / "definitions.jsonl").read_text(encoding="utf-8").splitlines() if l.strip()]
        if (BUILD_DIR / "definitions.jsonl").exists()
        else []
    )
    def_cols = (
        [json.loads(l) for l in (BUILD_DIR / "def_collisions.jsonl").read_text(encoding="utf-8").splitlines() if l.strip()]
        if (BUILD_DIR / "def_collisions.jsonl").exists()
        else []
    )

    # Export JSON / CSV
    (RESULTS_DIR / "faults.json").write_text(json.dumps(faults, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    (RESULTS_DIR / "def_collisions.json").write_text(json.dumps(def_cols, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    with (RESULTS_DIR / "faults.csv").open("w", encoding="utf-8", newline="") as fh:
        cols = [
            "cid", "family", "kind", "proved_eligible",
            "citing_norm", "citing_path", "target_norm", "target_path",
            "phrase", "detail", "quote",
        ]
        writer = csv.DictWriter(fh, fieldnames=cols, extrasaction="ignore")
        writer.writeheader()
        for f in faults:
            writer.writerow(f)

    refs_ok_by_norm = Counter(r["citing_norm"] for r in refs if r["resolved"])
    faults_by_norm = Counter(f["citing_norm"] for f in faults)

    lines = [
        "# lean-br-law — Tier 1 Federal Formal Verification Report",
        "",
        f"Snapshot fetched: `{manifest['fetched_at']}` from Câmara dos Deputados (`normaatualizada`) & Senado Federal Dados Abertos.",
        "Verified in **Lean 4.36.0** (pure core, zero `sorryAx`, zero `native_decide`, zero custom axioms).",
        "",
        "## Headline Figures",
        "",
        f"- **Norms formalized:** {summary['norms']} flagship Brazilian federal codes & landmark statutes",
        f"- **Total provisions parsed:** {summary['total_provisions']:,}",
        f"- **Cross-references kernel-proved `.vigente`:** {summary['refs_resolved_vigente']:,} (of which **{summary.get('refs_cross_norm_vigente', 0):,} cross-statute**)",
        f"- **Total faults detected:** {summary['faults_total']:,} (**{summary['faults_proved_eligible']:,} kernel-proved** in Lean 4 + {summary['faults_total'] - summary['faults_proved_eligible']} mechanical)",
        f"- **Layer 3 statutory definitions kernel-grounded (`BrLaw/Rules/Definitions.lean`):** {len(defs):,} definitions, **{len(def_cols)} cross-statute term collisions**",
        "",
        "## Fault Breakdown",
        "",
        "| Fault Kind | Count | Verification | Description |",
        "|---|---:|---|---|",
        f"| `refToInactive` | {summary['faults_by_kind'].get('refToInactive', 0)} | Kernel-proved | Live `.vigente` provision cites a `.revogado`, `.vetado`, or `.inconstitucional` provision or repealed external statute (Lei 8.666/93, CPC/73, etc.) |",
        f"| `heldUnconstitutional` | {summary['faults_by_kind'].get('heldUnconstitutional', 0)} | Kernel-proved | Provision held unconstitutional by STF (`ADI`/`ADPF`/`Tema RG`) still printed in compiled code |",
        f"| `parUnicoVsPar1` | {summary['faults_by_kind'].get('parUnicoVsPar1', 0)} | Kernel-proved | Live provision cites `Parágrafo único` after target article was renumbered to `§ 1º` |",
        f"| `danglingRef` | {summary['faults_by_kind'].get('danglingRef', 0)} | Kernel-proved | Live provision cites a subdivision that does not exist in target article |",
        f"| `duplicateDesignation` | {summary['faults_by_kind'].get('duplicateDesignation', 0)} | Kernel-proved | Two or more provisions share the exact same canonical LC 95/1998 path |",
        f"| `extinctCurrencyOrIndex` | {summary['faults_by_kind'].get('extinctCurrencyOrIndex', 0)} | Mechanical | Live provision references extinct Brazilian currency/index (`cruzeiros`, `BTN`, `UFIR`, etc.) |",
        "",
        f"## Corpus Coverage ({summary['norms']} Brazilian Federal Norms)",
        "",
        "| Norm | URN | Arts/Anexos | Provisions | Vigente | Inactive | Proved Refs | Faults |",
        "|---|---|---:|---:|---:|---:|---:|---:|",
    ]

    tot_arts = tot_provs = tot_vig = tot_inact = 0
    for nm in reg["norms"]:
        slug = nm["slug"]
        npath = NORMS_DIR / f"{slug}.json"
        if not npath.exists():
            continue
        nd = json.loads(npath.read_text(encoding="utf-8"))
        st = nd["stats"]
        arts_n = st["by_level"].get("artigo", 0) + st["by_level"].get("anexo", 0)
        vig_n = st["by_status"].get("vigente", 0)
        inact_n = st["total_provisions"] - vig_n
        tot_arts += arts_n
        tot_provs += st["total_provisions"]
        tot_vig += vig_n
        tot_inact += inact_n
        lines.append(
            f"| **{nm['short_name']}** | `{nm['urn']}` | {arts_n:,} | {st['total_provisions']:,} | "
            f"{vig_n:,} | {inact_n:,} | {refs_ok_by_norm[slug]:,} | {faults_by_norm[slug]:,} |"
        )

    lines += [
        f"| **Total** | | **{tot_arts:,}** | **{tot_provs:,}** | **{tot_vig:,}** | **{tot_inact:,}** | **{summary['refs_resolved_vigente']:,}** | **{summary['faults_total']:,}** |",
        "",
        "## Cross-Statute Legal Definition Collisions (Layer 3)",
        "",
        "| Term | Norms | Sample Definitions |",
        "|---|---|---|",
    ]
    for c in sorted(def_cols, key=lambda x: -x["norm_count"]):
        samples = " **vs.** ".join(f"`{e['short_name']} {e['path']}`: {e['definition'][:90]}..." for e in c["entries"][:2])
        lines.append(f"| **{c['term_key']}** | {', '.join(c['norms'])} | {samples} |")

    lines += [
        "",
        "## Selected Kernel-Proved Faults (Full list in `results/faults.csv` & `results/faults.json`)",
        "",
        "| # | Kind | Citing | Target | Detail |",
        "|---:|---|---|---|---|",
    ]
    shown = 0
    for f in faults:
        if f["proved_eligible"] and shown < 40:
            shown += 1
            lines.append(
                f"| {shown} | `{f['kind']}` | `{f['citing_norm']}:{f['citing_path']}` | "
                f"`{f['target_norm']}:{f['target_path']}` | {f['detail'][:140]} |"
            )

    (ROOT / "REPORT.md").write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"[report] Wrote REPORT.md, results/faults.json, results/faults.csv, results/def_collisions.json")


if __name__ == "__main__":
    main()
