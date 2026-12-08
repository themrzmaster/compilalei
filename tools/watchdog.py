#!/usr/bin/env python3
"""Live Congressional Watchdog (`tools/watchdog.py`).

Polls the latest active PL / PLP / PEC bills from Câmara dos Deputados Open Data API
(`/api/v2/proposicoes`), filters for bills amending any of our 170+ formalized federal
laws & decrees, runs our Lean 4 Bill Linter (`tools/lint_bill.py`) on each matching bill,
and saves the verified feed to `results/watchdog.json` for the Web UI.

Usage:
    python3 tools/watchdog.py --max-bills 12
"""
from __future__ import annotations

import argparse
import json
import sys
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
REGISTRY_PATH = ROOT / "registry" / "norms.json"
NORMS_DIR = ROOT / "build" / "norms"
BUILD_DIR = ROOT / "build"
RESULTS_DIR = ROOT / "results"

sys.path.insert(0, str(ROOT / "tools"))
import lint_bill  # noqa: E402


def fetch_recent_proposicoes(sigla: str, ano: int, itens: int = 20) -> list[dict]:
    url = (
        f"https://dadosabertos.camara.leg.br/api/v2/proposicoes"
        f"?siglaTipo={sigla}&ano={ano}&itens={itens}&ordem=DESC&ordenarPor=id"
    )
    data = json.loads(lint_bill.curl_bytes(url, accept="application/json").decode("utf-8"))
    return data.get("dados", [])


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--max-bills", type=int, default=10, help="Max matching bills to lint in Lean 4")
    args = ap.parse_args()

    RESULTS_DIR.mkdir(parents=True, exist_ok=True)
    reg = json.loads(REGISTRY_PATH.read_text(encoding="utf-8"))
    all_refs = [
        json.loads(l)
        for l in (BUILD_DIR / "refs.jsonl").read_text(encoding="utf-8").splitlines()
        if l.strip()
    ]

    # Pull latest PLs (2026) and PLPs (2025/2026) from Câmara
    pool_props = []
    for sigla, ano, n in [("PLP", 2026, 15), ("PLP", 2025, 15), ("PL", 2026, 25)]:
        try:
            pool_props.extend(fetch_recent_proposicoes(sigla, ano, n))
        except Exception as e:
            print(f"[watchdog] WARN listing {sigla}/{ano}: {e}")

    # Pre-filter by ementa mentioning one of our loaded laws before downloading full PDFs
    candidates = []
    seen_ids = set()
    for pr in pool_props:
        if pr["id"] in seen_ids:
            continue
        seen_ids.add(pr["id"])
        ementa = pr.get("ementa") or ""
        if lint_bill.detect_target_norms(ementa, reg, sigla=pr.get("siglaTipo", "")):
            candidates.append(pr)

    print(f"[watchdog] Found {len(candidates)} recent Câmara bills amending our {len(reg['norms'])}-norm corpus. Linting top {args.max_bills}...")

    feed: list[dict] = []
    for pr in candidates[: args.max_bills]:
        sigla, num, ano = pr["siglaTipo"], str(pr["numero"]), str(pr["ano"])
        label = f"{sigla} {num}/{ano}"
        try:
            detail, bill_text = lint_bill.fetch_camara_bill(sigla, num, ano)
            targets = lint_bill.detect_target_norms(bill_text, reg, sigla=sigla)
            if not targets:
                continue
            reports = []
            for t in targets[:3]:
                slug = t["slug"]
                nd = json.loads((NORMS_DIR / f"{slug}.json").read_text(encoding="utf-8"))
                existing = {p["path"] for p in nd["provisions"]}
                ops = lint_bill.extract_amend_ops(bill_text, t, existing)
                if not ops:
                    continue
                mod_path, lean_out = lint_bill.run_lean_lint(f"{sigla}_{num}_{ano}", slug, nd, ops, all_refs)
                passed = lean_out.strip() == "[]"
                reports.append({
                    "target_slug": slug,
                    "target_short": t["short_name"],
                    "ops_count": len(ops),
                    "ops": [{"kind": k, "path": pt} for (k, pt, _) in ops[:8]],
                    "lean_module": str(mod_path.relative_to(ROOT)),
                    "lean_output": lean_out[:400],
                    "passed": passed,
                })
            if not reports:
                continue
            all_pass = all(r["passed"] for r in reports)
            feed.append({
                "id": pr["id"],
                "label": label,
                "sigla": sigla,
                "numero": num,
                "ano": ano,
                "ementa": detail.get("ementa", pr.get("ementa", "")),
                "url_inteiro_teor": detail.get("urlInteiroTeor", ""),
                "passed": all_pass,
                "targets": [r["target_short"] for r in reports],
                "reports": reports,
            })
            print(f"  [{'PASS' if all_pass else 'FAIL'}] {label:14s} -> {', '.join(r['target_short'] for r in reports)}", flush=True)
        except Exception as e:
            print(f"  [SKIP] {label:14s}: {e}", flush=True)

    out = {
        "updated_at": datetime.now(timezone.utc).isoformat(),
        "bills_checked": len(feed),
        "bills_passed": sum(1 for x in feed if x["passed"]),
        "bills_failed": sum(1 for x in feed if not x["passed"]),
        "items": feed,
    }
    (RESULTS_DIR / "watchdog.json").write_text(json.dumps(out, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"\n[watchdog] Saved {len(feed)} live-linted Câmara bills to results/watchdog.json")


if __name__ == "__main__":
    main()
