#!/usr/bin/env python3
"""Discover and add landmark Brazilian Federal Decrees (`Decretos`) to registry/norms.json.

Covers major regulatory decrees (Regulamento do IR, Previdência, Aduaneiro, RIPI,
Regulamentação da Lei 14.133, Redação de Atos Normativos, Anticorrupção, LAI, OSCs,
Infrações Ambientais, LINDB, PAF, etc.) — Brazil's counterpart to the US eCFR.

Usage:
    python3 tools/discover_decrees.py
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

DECREE_SPECS: list[tuple[str, int, str]] = [
    ("12002", 2024, "Decreto 12.002/2024 (Redação de Atos Normativos)"),
    ("11462", 2023, "Decreto 11.462/2023 (SRP — Lei 14.133)"),
    ("11246", 2022, "Decreto 11.246/2022 (Agente de Contratação — Lei 14.133)"),
    ("11129", 2022, "Decreto 11.129/2022 (Regulamento Anticorrupção)"),
    ("10024", 2019, "Decreto 10.024/2019 (Pregão Eletrônico)"),
    ("9830", 2019, "Decreto 9.830/2019 (Regulamento da LINDB)"),
    ("9580", 2018, "Decreto 9.580/2018 (RIR — Regulamento do Imposto de Renda)"),
    ("9203", 2017, "Decreto 9.203/2017 (Governança Pública Federal)"),
    ("8726", 2016, "Decreto 8.726/2016 (Regulamento das OSCs)"),
    ("7724", 2012, "Decreto 7.724/2012 (Regulamento da LAI)"),
    ("7212", 2010, "Decreto 7.212/2010 (RIPI — Regulamento do IPI)"),
    ("6759", 2009, "Decreto 6.759/2009 (Regulamento Aduaneiro)"),
    ("6514", 2008, "Decreto 6.514/2008 (Infrações Ambientais)"),
    ("3048", 1999, "Decreto 3.048/1999 (Regulamento da Previdência Social)"),
    ("70235", 1972, "Decreto 70.235/1972 (PAF — Processo Administrativo Fiscal)"),
    ("10543", 2020, "Decreto 10.543/2020 (Assinaturas Eletrônicas)"),
    ("10946", 2022, "Decreto 10.946/2022 (Energia Offshore)"),
    ("11430", 2023, "Decreto 11.430/2023 (Cotas para Mulheres — Lei 14.133)"),
    ("10818", 2021, "Decreto 10.818/2021 (Bens de Luxo — Lei 14.133)"),
    ("11531", 2023, "Decreto 11.531/2023 (Convênios e Transferegov)"),
    ("8945", 2016, "Decreto 8.945/2016 (Regulamento da Lei das Estatais)"),
    ("7983", 2013, "Decreto 7.983/2013 (SINAPI / Obras Públicas)"),
    ("7892", 2013, "Decreto 7.892/2013 (Antigo SRP)"),
    ("8538", 2015, "Decreto 8.538/2015 (Tratamento Favorecido ME/EPP)"),
    ("10411", 2020, "Decreto 10.411/2020 (Análise de Impacto Regulatório)"),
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


def resolve_decree(num: str, year: int, short_name: str) -> dict | None:
    slug = f"dec{num}_{year}"
    mod = f"Dec{num}_{year}"
    try:
        s_url = f"https://legis.senado.leg.br/dadosabertos/legislacao/lista?tipo=DEC&numero={num}&ano={year}"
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
        urn = f"urn:lex:br:federal:decreto:{enacted};{num}"
        ementa = doc.get("ementa", "")
        title = f"{doc['normaNome']} — {ementa}".strip(" —")

        q = urllib.parse.urlencode({"numero": num, "ano": str(year)})
        html = curl_text(f"https://www.camara.leg.br/legislacao/busca?{q}")
        links = re.findall(r'https://www2\.camara\.leg\.br/legin/fed/decret/[^"\'<> ]+-norma-(?:pe|pl)\.html', html)
        matched = None
        for lk in links:
            if f"-{num}-" in lk and f"-{year}-" in lk:
                matched = lk
                break
        if not matched:
            return None

        atualizada = re.sub(r"-norma-(pe|pl)\.html$", r"-normaatualizada-\1.html", matched)
        if curl_ok(atualizada):
            camara_url = atualizada
        else:
            norma_page = curl_text(matched)
            orig = re.findall(
                r'https://www2\.camara\.leg\.br/legin/fed/decret/[^"\'<> ]+-publicacaooriginal-[^"\'<> ]+\.html',
                norma_page,
            )
            if not orig:
                return None
            camara_url = orig[0]

        return {
            "slug": slug,
            "lean_module": mod,
            "kind": "decreto",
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
    reg = json.loads(REGISTRY_PATH.read_text(encoding="utf-8"))
    by_slug = {n["slug"]: n for n in reg.get("norms", [])}

    added = 0
    with ThreadPoolExecutor(max_workers=8) as pool:
        futs = [
            pool.submit(resolve_decree, num, yr, label)
            for (num, yr, label) in DECREE_SPECS
            if f"dec{num}_{yr}" not in by_slug
        ]
        for fut in as_completed(futs):
            res = fut.result()
            if res:
                by_slug[res["slug"]] = res
                added += 1
                print(f"[decree] Added {res['short_name']} -> {res['camara_html_url']}")

    reg["norms"] = list(by_slug.values())
    reg["description"] = f"Canonical registry of {len(reg['norms'])} Brazilian federal laws & regulatory decrees."
    REGISTRY_PATH.write_text(json.dumps(reg, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"\n[decree] Registry now has {len(reg['norms'])} active norms (+{added} Federal Decrees).")


if __name__ == "__main__":
    main()
