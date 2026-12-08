#!/usr/bin/env python3
"""Scale registry/norms.json to ~150+ major Brazilian federal laws by:
  1. Extracting the most-cited external federal Leis / Leis Complementares / Decreto-Leis
     referenced across our existing Tier 1 corpus (graph closure -> huge cross-law proof jump!),
  2. Adding key 2023-2026 Federal Leis Complementares & landmark laws via Senado Dados Abertos,
  3. Resolving every Senado ID + Câmara `normaatualizada` HTML URL concurrently.

Usage:
    python3 tools/discover_scale.py --target 150
"""
from __future__ import annotations

import argparse
import json
import re
import subprocess
import urllib.parse
from collections import Counter
from concurrent.futures import ThreadPoolExecutor, as_completed
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
REGISTRY_PATH = ROOT / "registry" / "norms.json"
NORMS_DIR = ROOT / "build" / "norms"

SENADO_TIPO = {"lei": "LEI", "lc": "LCP", "dl": "DEL"}
CAMARA_PATH_SEG = {"lei": "/fed/lei/", "lc": "/fed/leicom/", "dl": "/fed/declei/"}
URN_KIND = {"lei": "lei", "lc": "lei.complementar", "dl": "decreto.lei"}

LAW_MENTION_RE = re.compile(
    r"\b(Lei\s+Complementar|Lei|Decreto-Lei)\s+n[º°o.]?\s*([\d.]+)\s*(?:,\s*de\s+\d{1,2}º?\s+de\s+[a-zçãõáéíóú]+\s+de\s+|/\s*)(\d{4})\b",
    re.I,
)

# High-value landmark Brazilian federal laws to guarantee inclusion even if not in top-N citations
CURATED_LANDMARKS: list[tuple[str, str, int, str]] = [
    ("lc", "87", 1996, "Lei Kandir (LC 87/1996)"),
    ("lc", "116", 2003, "Lei do ISS (LC 116/2003)"),
    ("lc", "64", 1990, "Inelegibilidades (LC 64/1990)"),
    ("lc", "105", 2001, "Sigilo Bancário (LC 105/2001)"),
    ("lc", "200", 2023, "Arcabouço Fiscal (LC 200/2023)"),
    ("lc", "179", 2021, "Autonomia do BC (LC 179/2021)"),
    ("lc", "182", 2021, "Marco Legal das Startups (LC 182/2021)"),
    ("lc", "109", 2001, "Previdência Complementar (LC 109/2001)"),
    ("lei", "8112", 1990, "Estatuto dos Servidores (8.112/1990)"),
    ("lei", "8212", 1991, "Custeio da Seguridade (8.212/1991)"),
    ("lei", "8213", 1991, "Benefícios Previdenciários (8.213/1991)"),
    ("lei", "9099", 1995, "Juizados Especiais (9.099/1995)"),
    ("lei", "7210", 1984, "Lei de Execução Penal (7.210/1984)"),
    ("lei", "6015", 1973, "Registros Públicos (6.015/1973)"),
    ("lei", "6830", 1980, "Execução Fiscal (6.830/1980)"),
    ("lei", "4320", 1964, "Direito Financeiro (4.320/1964)"),
    ("lei", "4595", 1964, "Sistema Financeiro Nacional (4.595/1964)"),
    ("lei", "6385", 1976, "Mercado de Valores / CVM (6.385/1976)"),
    ("lei", "8080", 1990, "Lei Orgânica da Saúde / SUS (8.080/1990)"),
    ("lei", "9394", 1996, "LDB — Educação (9.394/1996)"),
    ("lei", "9605", 1998, "Crimes Ambientais (9.605/1998)"),
    ("lei", "9610", 1998, "Direitos Autorais (9.610/1998)"),
    ("lei", "9279", 1996, "Propriedade Industrial (9.279/1996)"),
    ("lei", "9504", 1997, "Lei das Eleições (9.504/1997)"),
    ("lei", "9096", 1995, "Partidos Políticos (9.096/1995)"),
    ("lei", "8137", 1990, "Crimes contra Ordem Tributária (8.137/1990)"),
    ("lei", "8072", 1990, "Crimes Hediondos (8.072/1990)"),
    ("lei", "11340", 2006, "Lei Maria da Penha (11.340/2006)"),
    ("lei", "11343", 2006, "Lei de Drogas (11.343/2006)"),
    ("lei", "12529", 2011, "Lei Antitruste / CADE (12.529/2011)"),
    ("lei", "12846", 2013, "Lei Anticorrupção (12.846/2013)"),
    ("lei", "12850", 2013, "Organizações Criminosas (12.850/2013)"),
    ("lei", "12527", 2011, "Lei de Acesso à Informação (12.527/2011)"),
    ("lei", "10257", 2001, "Estatuto da Cidade (10.257/2001)"),
    ("lei", "10741", 2003, "Estatuto da Pessoa Idosa (10.741/2003)"),
    ("lei", "13146", 2015, "Estatuto da Pessoa com Deficiência (13.146/2015)"),
    ("lei", "9307", 1996, "Lei de Arbitragem (9.307/1996)"),
    ("lei", "8245", 1991, "Lei do Inquilinato (8.245/1991)"),
    ("lei", "9472", 1997, "Telecomunicações / ANATEL (9.472/1997)"),
    ("lei", "9478", 1997, "Lei do Petróleo / ANP (9.478/1997)"),
    ("lei", "9427", 1996, "Energia Elétrica / ANEEL (9.427/1996)"),
    ("lei", "9782", 1999, "Vigilância Sanitária / ANVISA (9.782/1999)"),
    ("lei", "10637", 2002, "PIS Não Cumulativo (10.637/2002)"),
    ("lei", "10833", 2003, "COFINS Não Cumulativa (10.833/2003)"),
    ("lei", "9718", 1998, "PIS/COFINS Cumulativo (9.718/1998)"),
    ("lei", "9249", 1995, "IRPJ / CSLL (9.249/1995)"),
    ("lei", "9430", 1996, "Legislação Tributária Federal (9.430/1996)"),
    ("lei", "12865", 2013, "Arranjos de Pagamento / Pix (12.865/2013)"),
    ("lei", "14478", 2022, "Marco Legal dos Ativos Virtuais (14.478/2022)"),
    ("lei", "14790", 2023, "Apostas de Quota Fixa / Bets (14.790/2023)"),
    ("lei", "14754", 2023, "Tributação de Offshores e Fundos (14.754/2023)"),
    ("lei", "14129", 2021, "Governo Digital (14.129/2021)"),
    ("lei", "13874", 2019, "Lei da Liberdade Econômica (13.874/2019)"),
    ("lei", "13019", 2014, "Marco Regulatório das OSCs (13.019/2014)"),
    ("lei", "14874", 2024, "Pesquisa Clínica com Seres Humanos (14.874/2024)"),
    ("lei", "14905", 2024, "Taxa Legal de Juros / Atualização Monetária (14.905/2024)"),
]


def curl_text(url: str, accept: str | None = None) -> str:
    cmd = ["curl", "-sSfL", "--max-time", "25"]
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


def make_slug_and_mod(kind: str, num: str, year: int) -> tuple[str, str]:
    slug = f"{kind}{num}_{year}"
    pref = {"lei": "Lei", "lc": "LC", "dl": "DL"}[kind]
    mod = f"{pref}{num}_{year}"
    return slug, mod


def resolve_candidate(kind: str, num: str, year: int, short_hint: str | None) -> dict | None:
    slug, mod = make_slug_and_mod(kind, num, year)
    try:
        stipo = SENADO_TIPO[kind]
        s_url = f"https://legis.senado.leg.br/dadosabertos/legislacao/lista?tipo={stipo}&numero={num}&ano={year}"
        s_data = json.loads(curl_text(s_url, accept="application/json"))
        docs = s_data.get("ListaDocumento", {}).get("documentos", {}).get("documento", [])
        if isinstance(docs, dict):
            docs = [docs]
        if not docs:
            return None
        doc = docs[0]
        senado_id = str(doc["id"])
        dd, mm, yyyy = doc["dataassinatura"].split("/")
        enacted = f"{yyyy}-{mm}-{dd}"
        urn = f"urn:lex:br:federal:{URN_KIND[kind]}:{enacted};{num}"
        ementa = doc.get("ementa", "")
        title = f"{doc['normaNome']} — {ementa}".strip(" —")

        # Skip pure revoking/purely budget-opening laws if no curated hint
        if not short_hint and re.match(r"^\s*Abre\s+(?:ao\s+Or[çc]amento|cr[ée]dito)", ementa, re.I):
            return None

        # Câmara busca -> legin URL
        q = urllib.parse.urlencode({"numero": num, "ano": str(year)})
        html = curl_text(f"https://www.camara.leg.br/legislacao/busca?{q}")
        links = re.findall(r'https://www2\.camara\.leg\.br/legin/fed/[^"\'<> ]+-norma-(?:pl|pe)\.html', html)
        valid_segs = ("/fed/declei/", "/fed/del/") if kind == "dl" else (CAMARA_PATH_SEG[kind],)
        matched = None
        for lk in links:
            if any(s in lk for s in valid_segs) and f"-{num}-" in lk and f"-{year}-" in lk:
                matched = lk
                break
        if not matched:
            return None

        atualizada = re.sub(r"-norma-(pl|pe)\.html$", r"-normaatualizada-\1.html", matched)
        if curl_ok(atualizada):
            camara_url = atualizada
        else:
            norma_page = curl_text(matched)
            orig_links = re.findall(
                r'https://www2\.camara\.leg\.br/legin/fed/[^"\'<> ]+-publicacaooriginal-[^"\'<> ]+\.html',
                norma_page,
            )
            if not orig_links:
                return None
            camara_url = orig_links[0]

        short_name = short_hint or (
            f"{'LC' if kind == 'lc' else ('DL' if kind == 'dl' else 'Lei')} {int(num):,}/{year}".replace(",", ".")
        )
        return {
            "slug": slug,
            "lean_module": mod,
            "kind": kind,
            "number": num,
            "year": year,
            "short_name": short_name,
            "urn": urn,
            "enacted": enacted,
            "senado_id": senado_id,
            "camara_html_url": camara_url,
            "title": title[:260],
            "status": "vigente",
            "aliases": [],
        }
    except Exception:
        return None


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--target", type=int, default=155, help="Total target norm count in registry")
    args = ap.parse_args()

    reg = json.loads(REGISTRY_PATH.read_text(encoding="utf-8"))
    existing_norms = reg.get("norms", [])
    existing_keys = {(n["kind"], n.get("number")) for n in existing_norms}
    inactive_keys = {(n["kind"], n.get("number")) for n in reg.get("known_inactive_norms", [])}

    # 1. Harvest most-cited external federal laws from existing 30 parsed norms
    cite_counts: Counter = Counter()
    for nf in sorted(NORMS_DIR.glob("*.json")):
        nd = json.loads(nf.read_text(encoding="utf-8"))
        for p in nd["provisions"]:
            if p["status"] != "vigente":
                continue
            for m in LAW_MENTION_RE.finditer(p["clean_text"]):
                kstr = m.group(1).lower()
                kind = "lc" if "complementar" in kstr else ("dl" if "decreto" in kstr else "lei")
                num = m.group(2).replace(".", "")
                yr = int(m.group(3))
                if 1930 <= yr <= 2026 and num.isdigit() and int(num) > 0:
                    if (kind, num) not in existing_keys and (kind, num) not in inactive_keys:
                        cite_counts[(kind, num, yr)] += 1

    # Build prioritized candidate queue: curated landmarks first, then top cited external laws
    candidates: list[tuple[str, str, int, str | None]] = []
    seen_c: set[tuple[str, str]] = set(existing_keys) | set(inactive_keys)

    for kind, num, yr, label in CURATED_LANDMARKS:
        if (kind, num) not in seen_c:
            seen_c.add((kind, num))
            candidates.append((kind, num, yr, label))

    for (kind, num, yr), _cnt in cite_counts.most_common(220):
        if (kind, num) not in seen_c:
            seen_c.add((kind, num))
            candidates.append((kind, num, yr, None))

    need = max(0, args.target - len(existing_norms))
    print(f"[scale] Existing: {len(existing_norms)} | Target: {args.target} | Candidate pool: {len(candidates)}")

    added: list[dict] = []
    batch_size = min(len(candidates), need + 45)
    with ThreadPoolExecutor(max_workers=12) as pool:
        futs = [pool.submit(resolve_candidate, k, n, y, h) for (k, n, y, h) in candidates[:batch_size]]
        for fut in as_completed(futs):
            res = fut.result()
            if res is not None:
                added.append(res)
                if len(added) % 15 == 0 or len(added) <= 5:
                    print(f"[scale] Resolved {len(added)}/{need}: {res['short_name']} ({res['slug']})", flush=True)
            if len(added) >= need:
                break

    # Deduplicate by slug and merge cleanly
    by_slug = {n["slug"]: n for n in existing_norms}
    for n in added[:need]:
        by_slug.setdefault(n["slug"], n)

    all_norms = list(by_slug.values())
    reg["norms"] = all_norms
    reg["description"] = f"Canonical registry of {len(all_norms)} Brazilian federal norms (Tier 1 + Top-Cited Graph Closure)."
    REGISTRY_PATH.write_text(json.dumps(reg, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"\n[scale] Registry updated: {len(all_norms)} active norms total (+{len(all_norms) - len(existing_norms)} added).")


if __name__ == "__main__":
    main()
