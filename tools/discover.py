#!/usr/bin/env python3
"""Auto-discover official Câmara normaatualizada HTML URLs and Senado Open Data IDs
for Brazilian federal norms, and update registry/norms.json.

Usage:
    python3 tools/discover.py
"""
from __future__ import annotations

import json
import re
import subprocess
import urllib.parse
from concurrent.futures import ThreadPoolExecutor, as_completed
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
REGISTRY_PATH = ROOT / "registry" / "norms.json"

# Seed list of 30 flagship Brazilian federal norms (Tier 1 Core)
TIER1_SPECS: list[dict] = [
    {"slug": "cf88", "lean_module": "CF88", "kind": "cf", "number": None, "year": 1988,
     "short_name": "CF/1988", "urn": "urn:lex:br:federal:constituicao:1988-10-05;1988",
     "senado_id": "579494", "has_adct": True,
     "camara_html_url": "https://www2.camara.leg.br/legin/fed/consti/1988/constituicao-1988-5-outubro-1988-322142-normaatualizada-pl.html",
     "title": "Constituição da República Federativa do Brasil de 1988",
     "aliases": ["Constituição Federal", "Constituição da República", "CF/88", "CF/1988"]},
    {"slug": "lc214_2025", "lean_module": "LC214_2025", "kind": "lc", "number": "214", "year": 2025,
     "short_name": "LC 214/2025", "aliases": ["Lei Complementar nº 214"]},
    {"slug": "lc227_2026", "lean_module": "LC227_2026", "kind": "lc", "number": "227", "year": 2026,
     "short_name": "LC 227/2026 (CG-IBS)", "aliases": ["Lei Complementar nº 227"]},
    {"slug": "lei10406_2002", "lean_module": "Lei10406_2002", "kind": "lei", "number": "10406", "year": 2002,
     "short_name": "CC/2002", "aliases": ["Código Civil"]},
    {"slug": "lei13105_2015", "lean_module": "Lei13105_2015", "kind": "lei", "number": "13105", "year": 2015,
     "short_name": "CPC/2015", "aliases": ["Código de Processo Civil", "CPC"]},
    {"slug": "dl2848_1940", "lean_module": "DL2848_1940", "kind": "dl", "number": "2848", "year": 1940,
     "short_name": "CP/1940", "aliases": ["Código Penal"]},
    {"slug": "dl3689_1941", "lean_module": "DL3689_1941", "kind": "dl", "number": "3689", "year": 1941,
     "short_name": "CPP/1941", "aliases": ["Código de Processo Penal"]},
    {"slug": "lei5172_1966", "lean_module": "Lei5172_1966", "kind": "lei", "number": "5172", "year": 1966,
     "short_name": "CTN/1966", "aliases": ["Código Tributário Nacional", "CTN"]},
    {"slug": "dl5452_1943", "lean_module": "DL5452_1943", "kind": "dl", "number": "5452", "year": 1943,
     "short_name": "CLT/1943", "aliases": ["Consolidação das Leis do Trabalho", "CLT"]},
    {"slug": "lei8078_1990", "lean_module": "Lei8078_1990", "kind": "lei", "number": "8078", "year": 1990,
     "short_name": "CDC/1990", "aliases": ["Código de Defesa do Consumidor", "CDC"]},
    {"slug": "lei9503_1997", "lean_module": "Lei9503_1997", "kind": "lei", "number": "9503", "year": 1997,
     "short_name": "CTB/1997", "aliases": ["Código de Trânsito Brasileiro", "CTB"]},
    {"slug": "lei4737_1965", "lean_module": "Lei4737_1965", "kind": "lei", "number": "4737", "year": 1965,
     "short_name": "CE/1965", "aliases": ["Código Eleitoral"]},
    {"slug": "lei12651_2012", "lean_module": "Lei12651_2012", "kind": "lei", "number": "12651", "year": 2012,
     "short_name": "CFlorestal/2012", "aliases": ["Código Florestal"]},
    {"slug": "dl4657_1942", "lean_module": "DL4657_1942", "kind": "dl", "number": "4657", "year": 1942,
     "short_name": "LINDB/1942", "aliases": ["LINDB", "Lei de Introdução às Normas do Direito Brasileiro"]},
    {"slug": "lc95_1998", "lean_module": "LC95_1998", "kind": "lc", "number": "95", "year": 1998,
     "short_name": "LC 95/1998", "aliases": []},
    {"slug": "lc101_2000", "lean_module": "LC101_2000", "kind": "lc", "number": "101", "year": 2000,
     "short_name": "LRF (LC 101/2000)", "aliases": ["Lei de Responsabilidade Fiscal", "LRF"]},
    {"slug": "lc123_2006", "lean_module": "LC123_2006", "kind": "lc", "number": "123", "year": 2006,
     "short_name": "Simples (LC 123/2006)", "aliases": ["Estatuto Nacional da Microempresa"]},
    {"slug": "lei14133_2021", "lean_module": "Lei14133_2021", "kind": "lei", "number": "14133", "year": 2021,
     "short_name": "Lei 14.133/2021", "aliases": ["Lei de Licitações"]},
    {"slug": "lei13709_2018", "lean_module": "Lei13709_2018", "kind": "lei", "number": "13709", "year": 2018,
     "short_name": "LGPD (Lei 13.709/2018)", "aliases": ["LGPD"]},
    {"slug": "lei6404_1976", "lean_module": "Lei6404_1976", "kind": "lei", "number": "6404", "year": 1976,
     "short_name": "Lei S.A. (6.404/1976)", "aliases": []},
    {"slug": "lei11101_2005", "lean_module": "Lei11101_2005", "kind": "lei", "number": "11101", "year": 2005,
     "short_name": "Falências (11.101/2005)", "aliases": []},
    {"slug": "lei8429_1992", "lean_module": "Lei8429_1992", "kind": "lei", "number": "8429", "year": 1992,
     "short_name": "Improbidade (8.429/1992)", "aliases": []},
    {"slug": "lei9784_1999", "lean_module": "Lei9784_1999", "kind": "lei", "number": "9784", "year": 1999,
     "short_name": "LPA (9.784/1999)", "aliases": []},
    {"slug": "lei8069_1990", "lean_module": "Lei8069_1990", "kind": "lei", "number": "8069", "year": 1990,
     "short_name": "ECA (8.069/1990)", "aliases": ["Estatuto da Criança e do Adolescente", "ECA"]},
    {"slug": "lei12965_2014", "lean_module": "Lei12965_2014", "kind": "lei", "number": "12965", "year": 2014,
     "short_name": "Marco Civil (12.965/2014)", "aliases": ["Marco Civil da Internet"]},
    {"slug": "lei13303_2016", "lean_module": "Lei13303_2016", "kind": "lei", "number": "13303", "year": 2016,
     "short_name": "Estatais (13.303/2016)", "aliases": []},
    {"slug": "lei8987_1995", "lean_module": "Lei8987_1995", "kind": "lei", "number": "8987", "year": 1995,
     "short_name": "Concessões (8.987/1995)", "aliases": []},
    {"slug": "lei11079_2004", "lean_module": "Lei11079_2004", "kind": "lei", "number": "11079", "year": 2004,
     "short_name": "PPPs (11.079/2004)", "aliases": []},
    {"slug": "lei7347_1985", "lean_module": "Lei7347_1985", "kind": "lei", "number": "7347", "year": 1985,
     "short_name": "ACP (7.347/1985)", "aliases": ["Lei da Ação Civil Pública"]},
    {"slug": "lei12016_2009", "lean_module": "Lei12016_2009", "kind": "lei", "number": "12016", "year": 2009,
     "short_name": "MS (12.016/2009)", "aliases": ["Lei do Mandado de Segurança"]},
]

SENADO_TIPO = {"lei": "LEI", "lc": "LCP", "dl": "DEL"}
CAMARA_PATH_SEG = {"lei": "/fed/lei/", "lc": "/fed/leicom/", "dl": "/fed/declei/"}
URN_KIND = {"lei": "lei", "lc": "lei.complementar", "dl": "decreto.lei"}


def curl_text(url: str, accept: str | None = None) -> str:
    cmd = ["curl", "-sSfL", "--max-time", "30"]
    if accept:
        cmd += ["-H", f"Accept: {accept}"]
    cmd.append(url)
    return subprocess.run(cmd, check=True, capture_output=True).stdout.decode("utf-8", errors="replace")


def curl_ok(url: str) -> bool:
    res = subprocess.run(
        ["curl", "-sIL", "--max-time", "20", "-o", "/dev/null", "-w", "%{http_code}", url],
        capture_output=True,
    )
    return res.stdout.strip() == b"200"


def resolve_one(spec: dict) -> dict:
    out = dict(spec)
    out.setdefault("status", "vigente")
    if out.get("camara_html_url") and out.get("senado_id") and out.get("urn"):
        return out

    kind = spec["kind"]
    num = spec["number"]
    year = spec["year"]

    # 1. Senado Open Data -> id, enacted date, exact title, URN
    stipo = SENADO_TIPO[kind]
    s_url = f"https://legis.senado.leg.br/dadosabertos/legislacao/lista?tipo={stipo}&numero={num}&ano={year}"
    s_data = json.loads(curl_text(s_url, accept="application/json"))
    docs = s_data.get("ListaDocumento", {}).get("documentos", {}).get("documento", [])
    if isinstance(docs, dict):
        docs = [docs]
    if not docs:
        raise RuntimeError(f"Senado API found no norm for {stipo} {num}/{year}")
    doc = docs[0]
    out["senado_id"] = str(doc["id"])
    # dataassinatura is dd/mm/yyyy
    dd, mm, yyyy = doc["dataassinatura"].split("/")
    out["enacted"] = f"{yyyy}-{mm}-{dd}"
    out["urn"] = f"urn:lex:br:federal:{URN_KIND[kind]}:{out['enacted']};{num}"
    out["title"] = f"{doc['normaNome']} — {doc.get('ementa', '')}".strip(" —")

    # 2. Câmara busca -> exact legin URL -> normaatualizada-pl.html (or publicacaooriginal fallback)
    q = urllib.parse.urlencode({"numero": num, "ano": str(year)})
    html = curl_text(f"https://www.camara.leg.br/legislacao/busca?{q}")
    seg = CAMARA_PATH_SEG[kind]
    links = re.findall(r'https://www2\.camara\.leg\.br/legin/fed/[^"\'<> ]+-norma-(?:pl|pe)\.html', html)
    # Match kind segment (del or declei for Decreto-Lei) + number + year (pre-1988 uses decade folder e.g. 1960-1969)
    valid_segs = ("/fed/declei/", "/fed/del/") if kind == "dl" else (seg,)
    matched_norma = None
    for lk in links:
        if any(s in lk for s in valid_segs) and f"-{num}-" in lk and f"-{year}-" in lk:
            matched_norma = lk
            break
    if not matched_norma:
        raise RuntimeError(f"Câmara busca found no matching legin link for {kind} {num}/{year}; saw {links[:5]}")

    atualizada = re.sub(r"-norma-(pl|pe)\.html$", r"-normaatualizada-\1.html", matched_norma)
    if curl_ok(atualizada):
        out["camara_html_url"] = atualizada
    else:
        # Unamended recent norm (e.g. LC 227/2026) — scrape the publicacaooriginal link from norma-pl.html
        norma_page = curl_text(matched_norma)
        orig_links = re.findall(r'https://www2\.camara\.leg\.br/legin/fed/[^"\'<> ]+-publicacaooriginal-[^"\'<> ]+\.html', norma_page)
        if not orig_links:
            rel_links = re.findall(r'href="([^"]+-publicacaooriginal-[^"]+\.html)"', norma_page)
            if rel_links:
                base = matched_norma.rsplit("/", 1)[0]
                orig_links = [f"{base}/{rel_links[0].lstrip('/')}"]
        if not orig_links:
            raise RuntimeError(f"Neither normaatualizada nor publicacaooriginal found for {matched_norma}")
        out["camara_html_url"] = orig_links[0]

    return out


def main() -> None:
    existing = json.loads(REGISTRY_PATH.read_text(encoding="utf-8"))
    by_slug = {n["slug"]: n for n in existing.get("norms", [])}

    results: dict[str, dict] = {}
    with ThreadPoolExecutor(max_workers=8) as pool:
        futs = {}
        for spec in TIER1_SPECS:
            if spec["slug"] in by_slug and by_slug[spec["slug"]].get("camara_html_url"):
                merged = dict(by_slug[spec["slug"]])
                merged["aliases"] = spec.get("aliases", merged.get("aliases", []))
                results[spec["slug"]] = merged
                print(f"[keep] {spec['slug']}")
            else:
                futs[pool.submit(resolve_one, spec)] = spec["slug"]

        for fut in as_completed(futs):
            slug = futs[fut]
            try:
                res = fut.result()
                results[slug] = res
                print(f"[found] {slug:16s} -> {res['camara_html_url']}")
            except Exception as e:
                print(f"[WARN]  {slug:16s} failed: {e}")

    ordered = [results[s["slug"]] for s in TIER1_SPECS if s["slug"] in results]
    existing["norms"] = ordered
    existing["description"] = f"Canonical registry of {len(ordered)} flagship Brazilian federal norms (Tier 1 Core)."

    # Expand known_inactive_norms with major repealed Brazilian federal statutes
    known_inactive = [
        {"urn": "urn:lex:br:federal:lei:1993-06-21;8666", "kind": "lei", "number": "8666", "year": 1993,
         "short_name": "Lei 8.666/1993", "status": "revogado",
         "repealed_by": "Lei nº 14.133/2021 (art. 193, II)"},
        {"urn": "urn:lex:br:federal:lei:2002-07-17;10520", "kind": "lei", "number": "10520", "year": 2002,
         "short_name": "Lei 10.520/2002 (Lei do Pregão)", "status": "revogado",
         "repealed_by": "Lei nº 14.133/2021 (art. 193, II)"},
        {"urn": "urn:lex:br:federal:lei:2011-08-04;12462", "kind": "lei", "number": "12462", "year": 2011,
         "short_name": "Lei 12.462/2011 (RDC - arts. 1º a 47-A revogados)", "status": "revogado",
         "repealed_by": "Lei nº 14.133/2021 (art. 193, II)"},
        {"urn": "urn:lex:br:federal:lei:1973-01-11;5869", "kind": "lei", "number": "5869", "year": 1973,
         "short_name": "CPC/1973 (Lei 5.869/1973)", "status": "revogado",
         "repealed_by": "Lei nº 13.105/2015 (CPC/2015, art. 1.072)"},
        {"urn": "urn:lex:br:federal:lei:1916-01-01;3071", "kind": "lei", "number": "3071", "year": 1916,
         "short_name": "Código Civil de 1916 (Lei 3.071/1916)", "status": "revogado",
         "repealed_by": "Lei nº 10.406/2002 (art. 2.045)"},
        {"urn": "urn:lex:br:federal:decreto.lei:1945-06-21;7661", "kind": "dl", "number": "7661", "year": 1945,
         "short_name": "Decreto-Lei 7.661/1945 (Antiga Lei de Falências)", "status": "revogado",
         "repealed_by": "Lei nº 11.101/2005 (art. 200)"},
        {"urn": "urn:lex:br:federal:lei:1965-09-15;4771", "kind": "lei", "number": "4771", "year": 1965,
         "short_name": "Código Florestal de 1965 (Lei 4.771/1965)", "status": "revogado",
         "repealed_by": "Lei nº 12.651/2012 (art. 83)"},
        {"urn": "urn:lex:br:federal:lei:1951-12-31;1533", "kind": "lei", "number": "1533", "year": 1951,
         "short_name": "Antiga Lei do Mandado de Segurança (Lei 1.533/1951)", "status": "revogado",
         "repealed_by": "Lei nº 12.016/2009 (art. 29)"},
    ]
    existing["known_inactive_norms"] = known_inactive

    REGISTRY_PATH.write_text(json.dumps(existing, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"\nRegistry updated: {len(ordered)} active norms, {len(known_inactive)} known-inactive norms.")


if __name__ == "__main__":
    main()
