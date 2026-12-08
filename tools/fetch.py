#!/usr/bin/env python3
"""Fetch official Brazilian federal norms from Câmara dos Deputados (normaatualizada HTML)
and Senado Federal Open Data API (metadata, vides, edivs, disps).

Usage:
    python3 tools/fetch.py [--force]
"""
from __future__ import annotations

import argparse
import hashlib
import json
import subprocess
import sys
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
REGISTRY_PATH = ROOT / "registry" / "norms.json"
HTML_DIR = ROOT / "src" / "html"
SENADO_DIR = ROOT / "src" / "senado"
MANIFEST_PATH = ROOT / "src" / "manifest.json"


def download(url: str, accept: str | None = None) -> bytes:
    cmd = ["curl", "-sSfL", "--max-time", "60"]
    if accept:
        cmd += ["-H", f"Accept: {accept}"]
    cmd.append(url)
    res = subprocess.run(cmd, check=True, capture_output=True)
    return res.stdout


def sha256_bytes(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--force", action="store_true", help="Re-download existing files")
    parser.add_argument("--only", nargs="*", help="Only fetch specific slugs")
    args = parser.parse_args()

    HTML_DIR.mkdir(parents=True, exist_ok=True)
    SENADO_DIR.mkdir(parents=True, exist_ok=True)

    reg = json.loads(REGISTRY_PATH.read_text(encoding="utf-8"))
    manifest = {
        "fetched_at": datetime.now(timezone.utc).isoformat(),
        "norms": {},
    }

    for norm in reg["norms"]:
        slug = norm["slug"]
        if args.only and slug not in args.only:
            continue

        entry: dict = {
            "urn": norm["urn"],
            "short_name": norm["short_name"],
        }

        # 1. Câmara normaatualizada HTML
        html_path = HTML_DIR / f"{slug}.html"
        if args.force or not html_path.exists():
            print(f"[fetch] {slug}: downloading Câmara HTML...", flush=True)
            html_bytes = download(norm["camara_html_url"])
            html_path.write_bytes(html_bytes)
        else:
            html_bytes = html_path.read_bytes()
            print(f"[cache] {slug}: Câmara HTML ({len(html_bytes):,} bytes)")
        entry["html_bytes"] = len(html_bytes)
        entry["html_sha256"] = sha256_bytes(html_bytes)

        # 2. Senado Open Data JSON (metadata + vides + edivs + disps)
        senado_id = norm.get("senado_id")
        if senado_id:
            senado_path = SENADO_DIR / f"{slug}.json"
            senado_url = f"https://legis.senado.leg.br/dadosabertos/legislacao/{senado_id}"
            if args.force or not senado_path.exists():
                print(f"[fetch] {slug}: downloading Senado metadata (id={senado_id})...", flush=True)
                senado_bytes = download(senado_url, accept="application/json")
                senado_path.write_bytes(senado_bytes)
            else:
                senado_bytes = senado_path.read_bytes()
                print(f"[cache] {slug}: Senado JSON ({len(senado_bytes):,} bytes)")
            entry["senado_bytes"] = len(senado_bytes)
            entry["senado_sha256"] = sha256_bytes(senado_bytes)

        manifest["norms"][slug] = entry

    MANIFEST_PATH.write_text(json.dumps(manifest, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"\nDone. Manifest written to {MANIFEST_PATH}")


if __name__ == "__main__":
    main()
