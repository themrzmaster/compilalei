#!/usr/bin/env python3
"""Automatic New Federal Law Discovery (`tools/sync_new_laws.py`).

Polls Senado Federal Open Data API for newly enacted Brazilian federal Complementary Laws
(LCP) and substantive Ordinary Laws (LEI), filters out ceremonial/budget-opening laws,
resolves their official Câmara `normaatualizada` HTML URLs, verifies they contain real
articles, and registers them in `registry/norms.json`.

Usage:
    python3 tools/sync_new_laws.py [--year 2026] [--max-new 8] [--dry-run]
"""
from __future__ import annotations

import argparse
import json
import re
import subprocess
import urllib.parse
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
REGISTRY_PATH = ROOT / "registry" / "norms.json"
RESULTS_DIR = ROOT / "results"

TRIVIAL_EMENTA_RE = re.compile(
    r"^\s*(?:"
    r"Abre\s+(?:ao\s+Or[çc]amento|cr[ée]dito)"
    r"|Inscreve\s+o\s+nome\s+de"
    r"|Institui\s+(?:o\s+Dia|a\s+Semana|o\s+M[êe]s|o\s+Ano)\s+Nacional"
    r"|Denomina\s+"
    r"|Confere\s+o\s+t[íi]tulo\s+de\s+Capital\s+Nacional"
    r"|Reconhece\s+como\s+manifesta[çc][ãa]o\s+da\s+cultura"
    r"|Declara\s+patrim[ôo]nio\s+cultural"
    r")",
    re.I,
)

SENADO_TO_KIND = {"LCP": "lc", "LEI": "lei"}
CAMARA_PATH_SEG = {"lc": "/fed/leicom/", "lei": "/fed/lei/"}
URN_KIND = {"lc": "lei.complementar", "lei": "lei"}
MOD_PREFIX = {"lc": "LC", "lei": "Lei"}


def curl_text(url: str, accept: str | None = None, timeout: int = 25) -> str:
    cmd = ["curl", "-sSfL", "--max-time", str(timeout)]
    if accept:
        cmd += ["-H", f"Accept: {accept}"]
    cmd.append(url)
    return subprocess.run(cmd, check=True, capture_output=True).stdout.decode("utf-8", errors="replace")


def curl_ok(url: str) -> bool:
    res = subprocess.run(
        ["curl", "-sIL", "--max-time", "15", "-o", "/dev/null", "-w", "%{http_code}", url],
        capture_output=True,
    )
    return res.stdout.strip() == b"200"


def resolve_camara_url(kind: str, num: str, year: int) -> str | None:
    q = urllib.parse.urlencode({"numero": num, "ano": str(year)})
    html = curl_text(f"https://www.camara.leg.br/legislacao/busca?{q}")
    links = re.findall(r'https://www2\.camara\.leg\.br/legin/fed/[^"\'<> ]+-norma-(?:pl|pe)\.html', html)
    seg = CAMARA_PATH_SEG[kind]
    matched = None
    for lk in links:
        if seg in lk and f"-{num}-" in lk and f"-{year}-" in lk:
            matched = lk
            break
    if not matched:
        return None

    atualizada = re.sub(r"-norma-(pl|pe)\.html$", r"-normaatualizada-\1.html", matched)
    if curl_ok(atualizada):
        return atualizada

    # Fallback: check norma page for publicacaooriginal link
    norma_page = curl_text(matched)
    orig = re.findall(r'https://www2\.camara\.leg\.br/legin/fed/[^"\'<> ]+-publicacaooriginal-[^"\'<> ]+\.html', norma_page)
    for lk in orig:
        if curl_ok(lk):
            return lk
    return None


def make_short_name(kind: str, num: str, year: int) -> str:
    n_fmt = f"{int(num):,}".replace(",", ".") if num.isdigit() and int(num) >= 1000 else num
    return f"LC {n_fmt}/{year}" if kind == "lc" else f"Lei {n_fmt}/{year}"


def fetch_recent_senado(tipo: str, year: int) -> list[dict]:
    url = f"https://legis.senado.leg.br/dadosabertos/legislacao/lista?tipo={tipo}&ano={year}"
    data = json.loads(curl_text(url, accept="application/json"))
    docs = data.get("ListaDocumento", {}).get("documentos", {}).get("documento", [])
    if isinstance(docs, dict):
        docs = [docs]
    return docs


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--year", type=int, default=datetime.now(timezone.utc).year)
    ap.add_argument("--max-new", type=int, default=8, help="Max new laws to register per daily run")
    ap.add_argument("--min-articles", type=int, default=4, help="Min article count for ordinary LEI")
    ap.add_argument("--dry-run", action="store_true")
    args = ap.parse_args()

    reg = json.loads(REGISTRY_PATH.read_text(encoding="utf-8"))
    existing_slugs = {n["slug"] for n in reg["norms"]}
    existing_keys = {(n.get("kind"), str(n.get("number") or ""), int(n.get("year") or 0)) for n in reg["norms"]}

    candidates: list[tuple[str, dict]] = []
    # Always prioritize Complementary Laws (LCP) first, then newest Ordinary Laws (LEI)
    for tipo in ("LCP", "LEI"):
        try:
            docs = fetch_recent_senado(tipo, args.year)
            # Sort newest number first
            docs.sort(key=lambda d: int(re.sub(r"\D", "", str(d.get("numero") or "0")) or 0), reverse=True)
            for d in docs[:35]:
                candidates.append((tipo, d))
        except Exception as exc:
            print(f"[sync] WARN querying Senado {tipo}/{args.year}: {exc}")

    added: list[dict] = []
    checked = 0

    for tipo, doc in candidates:
        if len(added) >= args.max_new:
            break
        kind = SENADO_TO_KIND[tipo]
        num = re.sub(r"\D", "", str(doc.get("numero") or ""))
        if not num:
            continue
        slug = f"{kind}{num}_{args.year}"
        if slug in existing_slugs or (kind, num, args.year) in existing_keys:
            continue

        ementa = (doc.get("ementa") or "").strip()
        if tipo == "LEI" and TRIVIAL_EMENTA_RE.search(ementa):
            continue

        checked += 1
        try:
            camara_url = resolve_camara_url(kind, num, args.year)
            if not camara_url:
                continue
            raw_html = curl_text(camara_url, timeout=30)
            art_hits = len(re.findall(r"\bArt\.?\s*\d+", raw_html))
            # Always keep LCs with >= 2 articles; keep substantive ordinary laws with >= min_articles
            req_arts = 2 if kind == "lc" else args.min_articles
            if art_hits < req_arts:
                continue

            dt_raw = doc.get("dataassinatura") or ""
            if "/" in dt_raw and len(dt_raw.split("/")) == 3:
                dd, mm, yyyy = dt_raw.split("/")
                enacted = f"{yyyy}-{mm}-{dd}"
            else:
                enacted = f"{args.year}-01-01"

            entry = {
                "slug": slug,
                "lean_module": f"{MOD_PREFIX[kind]}{num}_{args.year}",
                "kind": kind,
                "number": str(num),
                "year": args.year,
                "enacted": enacted,
                "status": "vigente",
                "urn": f"urn:lex:br:federal:{URN_KIND[kind]}:{enacted};{num}",
                "short_name": make_short_name(kind, num, args.year),
                "title": f"{doc.get('normaNome', make_short_name(kind, num, args.year))}: {ementa}".strip(": "),
                "senado_id": str(doc["id"]),
                "camara_html_url": camara_url,
                "source_url": camara_url,
                "aliases": [],
            }
            added.append(entry)
            existing_slugs.add(slug)
            existing_keys.add((kind, num, args.year))
            print(f"[sync] + {entry['short_name']:14s} ({art_hits:3d} arts) | {ementa[:90]}")
        except Exception as exc:
            print(f"[sync] WARN skipping {tipo} {num}/{args.year}: {exc}")

    if added and not args.dry_run:
        reg["norms"].extend(added)
        REGISTRY_PATH.write_text(json.dumps(reg, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")

    RESULTS_DIR.mkdir(parents=True, exist_ok=True)
    sync_log = {
        "synced_at": datetime.now(timezone.utc).isoformat(),
        "year": args.year,
        "candidates_checked": checked,
        "added_count": len(added),
        "dry_run": args.dry_run,
        "added": [{"slug": x["slug"], "short_name": x["short_name"], "title": x["title"][:160]} for x in added],
        "total_norms": len(reg["norms"]),
    }
    if not args.dry_run:
        (RESULTS_DIR / "sync_log.json").write_text(json.dumps(sync_log, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")

    print(f"[sync] Checked {checked} new candidate(s), added {len(added)} norm(s). Total corpus: {len(reg['norms'])}.")


if __name__ == "__main__":
    main()
