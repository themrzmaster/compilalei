#!/usr/bin/env python3
"""Fetch official Brazilian federal norms from Câmara dos Deputados (normaatualizada HTML)
and Senado Federal Open Data API (metadata, vides, edivs, disps).

Supports concurrent downloads (`--workers 12`) and resilient fallback to cache on transient errors.

Usage:
    python3 tools/fetch.py [--force] [--workers 12]
"""
from __future__ import annotations

import argparse
import hashlib
import json
import subprocess
from concurrent.futures import ThreadPoolExecutor, as_completed
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
REGISTRY_PATH = ROOT / "registry" / "norms.json"
HTML_DIR = ROOT / "src" / "html"
SENADO_DIR = ROOT / "src" / "senado"
MANIFEST_PATH = ROOT / "src" / "manifest.json"


def download(url: str, accept: str | None = None) -> bytes:
    cmd = ["curl", "-sSfL", "--retry", "2", "--retry-delay", "1", "--max-time", "45"]
    if accept:
        cmd += ["-H", f"Accept: {accept}"]
    cmd.append(url)
    res = subprocess.run(cmd, check=True, capture_output=True)
    return res.stdout


def sha256_bytes(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def fetch_one(norm: dict, force: bool) -> tuple[str, dict, str]:
    slug = norm["slug"]
    entry: dict = {
        "urn": norm["urn"],
        "short_name": norm["short_name"],
    }

    html_path = HTML_DIR / f"{slug}.html"
    status = "cache"
    if force or not html_path.exists():
        try:
            html_bytes = download(norm["camara_html_url"])
            html_path.write_bytes(html_bytes)
            status = "fetch"
        except Exception as exc:
            if html_path.exists():
                html_bytes = html_path.read_bytes()
                status = f"fallback ({exc})"
            else:
                raise
    else:
        html_bytes = html_path.read_bytes()
    entry["html_bytes"] = len(html_bytes)
    entry["html_sha256"] = sha256_bytes(html_bytes)

    senado_id = norm.get("senado_id")
    if senado_id:
        senado_path = SENADO_DIR / f"{slug}.json"
        senado_url = f"https://legis.senado.leg.br/dadosabertos/legislacao/{senado_id}"
        if force or not senado_path.exists():
            try:
                senado_bytes = download(senado_url, accept="application/json")
                senado_path.write_bytes(senado_bytes)
            except Exception:
                senado_bytes = senado_path.read_bytes() if senado_path.exists() else b"{}"
        else:
            senado_bytes = senado_path.read_bytes()
        entry["senado_bytes"] = len(senado_bytes)
        entry["senado_sha256"] = sha256_bytes(senado_bytes)

    return slug, entry, status


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--force", action="store_true", help="Re-download existing files")
    parser.add_argument("--workers", type=int, default=10, help="Concurrent download workers")
    parser.add_argument("--only", nargs="*", help="Only fetch specific slugs")
    args = parser.parse_args()

    HTML_DIR.mkdir(parents=True, exist_ok=True)
    SENADO_DIR.mkdir(parents=True, exist_ok=True)

    reg = json.loads(REGISTRY_PATH.read_text(encoding="utf-8"))
    targets = [n for n in reg["norms"] if not args.only or n["slug"] in args.only]

    manifest = {
        "fetched_at": datetime.now(timezone.utc).isoformat(),
        "norms": {},
    }

    fetched_n = 0
    cached_n = 0
    with ThreadPoolExecutor(max_workers=max(1, args.workers)) as ex:
        futs = {ex.submit(fetch_one, nm, args.force): nm["slug"] for nm in targets}
        for fut in as_completed(futs):
            slug, entry, st = fut.result()
            manifest["norms"][slug] = entry
            if st == "fetch":
                fetched_n += 1
            elif st == "cache":
                cached_n += 1
            else:
                print(f"[warn] {slug}: {st}")

    # Keep deterministic key order
    manifest["norms"] = dict(sorted(manifest["norms"].items()))
    MANIFEST_PATH.write_text(json.dumps(manifest, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"[fetch] Done ({len(targets)} norms: {fetched_n} downloaded, {cached_n} cached). Manifest -> {MANIFEST_PATH}")


if __name__ == "__main__":
    main()
