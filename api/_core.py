"""Shared lightweight runtime core for CompilaLei Vercel Python Functions.

Loads compact gzipped corpus indexes from `api/_data/` (<2 MB total) and implements
the deterministic patch/blast-radius engine mirroring `BillLint/Engine.lean`.
"""
from __future__ import annotations

import gzip
import io
import json
import re
import urllib.request
from pathlib import Path

API_DIR = Path(__file__).resolve().parent
DATA_DIR = API_DIR / "_data"

_SIM_CACHE: dict | None = None
_ART_CACHE: dict | None = None


def load_sim_index() -> dict:
    global _SIM_CACHE
    if _SIM_CACHE is None:
        with gzip.open(DATA_DIR / "sim_index.json.gz", "rt", encoding="utf-8") as fh:
            _SIM_CACHE = json.load(fh)
    return _SIM_CACHE


def load_articles() -> dict:
    global _ART_CACHE
    if _ART_CACHE is None:
        with gzip.open(DATA_DIR / "articles.json.gz", "rt", encoding="utf-8") as fh:
            _ART_CACHE = json.load(fh)
    return _ART_CACHE


def simulate_patch(slug: str, path: str, op: str) -> dict:
    """Mirror of `BillLint/Engine.lean` + `DataStore.simulate_patch`."""
    idx = load_sim_index()
    norms = idx["norms"]
    if slug not in norms:
        return {"error": f"Norma '{slug}' não encontrada."}
    nm = norms[slug]
    provs: dict[str, str] = nm["provs"]  # path -> status
    incoming: dict[str, list[dict]] = idx["incoming"].get(slug, {})
    short_map: dict[str, str] = {s: v["short_name"] for s, v in norms.items()}

    if path not in provs:
        return {"error": f"Dispositivo '{path}' não existe em {nm['short_name']}."}

    findings: list[dict] = []
    if op in ("revogar", "vetar"):
        affected_paths = [p for p in provs if p == path or p.startswith(path + "/")]
        for ap in affected_paths:
            for r in incoming.get(ap, []):
                c_slug = r["c"]
                c_path = r["p"]
                if c_slug == slug and (c_path == path or c_path.startswith(path + "/")):
                    continue
                findings.append({
                    "kind": "breaksLiveRef",
                    "citing_norm": c_slug,
                    "citing_short": short_map.get(c_slug, c_slug),
                    "citing_path": c_path,
                    "target_path": ap,
                    "phrase": r["ph"],
                    "message": f"{short_map.get(c_slug, c_slug)} ({c_path}) cita '{r['ph']}', que passaria a {op}.",
                })
    elif op == "renumerarParUnico":
        art = path.split("/paru")[0]
        paru_prefix = f"{art}/paru"
        for ap in [p for p in provs if p == paru_prefix or p.startswith(paru_prefix + "/")]:
            for r in incoming.get(ap, []):
                findings.append({
                    "kind": "orphansParUnico",
                    "citing_norm": r["c"],
                    "citing_short": short_map.get(r["c"], r["c"]),
                    "citing_path": r["p"],
                    "target_path": ap,
                    "phrase": r["ph"],
                    "message": f"{short_map.get(r['c'], r['c'])} ({r['p']}) ainda cita 'parágrafo único' ({r['ph']}), que passaria a '§ 1º'.",
                })

    affected_norms = sorted({f["citing_short"] for f in findings})
    op_lean = {
        "revogar": f'AmendOp.revogar "{path}"',
        "vetar": f'AmendOp.vetar "{path}"',
        "renumerarParUnico": f'AmendOp.renumerarParUnico "{path.split("/paru")[0]}"',
    }.get(op, op)

    return {
        "slug": slug,
        "short_name": nm["short_name"],
        "path": path,
        "op": op,
        "passed": len(findings) == 0,
        "findings_count": len(findings),
        "affected_norms": len(affected_norms),
        "affected_norm_names": affected_norms,
        "findings": findings[:120],
        "lean_snippet": f"BillLint.lintBill snapshot liveEdges [{op_lean}]",
    }


AMEND_SENTENCE_RE = re.compile(
    r"\b(?:altera(?:m|r)?|acrescenta(?:m|r)?|revoga(?:m|r|-se|m-se)?|passa(?:m)?\s+a\s+vigorar|"
    r"fica(?:m)?\s+(?:acrescid|revogad)|nova\s+reda[çc][ãa]o|d[áa]\s+nova\s+reda[çc][ãa]o)\b",
    re.I,
)


def _norm_pattern(slug: str, nm: dict) -> str | None:
    num = nm.get("number")
    if num:
        num_dotted = f"{int(num):,}".replace(",", ".")
        return rf"\b(?:Lei\s+Complementar|Lei|Decreto-Lei|Decreto)\s+n[º°o.]?\s*(?:{re.escape(str(num))}|{re.escape(num_dotted)})\b"
    if slug == "cf88":
        return r"\bConstitui[çc][ãa]o\s+Federal\b"
    return None


def fetch_camara_bill_serverless(sigla: str, numero: str, ano: str) -> tuple[dict, str]:
    headers = {"Accept": "application/json", "User-Agent": "CompilaLei/1.0"}
    list_url = (
        f"https://dadosabertos.camara.leg.br/api/v2/proposicoes"
        f"?siglaTipo={sigla.upper()}&numero={numero}&ano={ano}&itens=5"
    )
    req = urllib.request.Request(list_url, headers=headers)
    with urllib.request.urlopen(req, timeout=20) as r:
        dados = json.loads(r.read().decode("utf-8")).get("dados", [])
    if not dados:
        raise RuntimeError(f"Proposição {sigla} {numero}/{ano} não encontrada na API da Câmara.")
    prop_id = dados[0]["id"]
    req2 = urllib.request.Request(f"https://dadosabertos.camara.leg.br/api/v2/proposicoes/{prop_id}", headers=headers)
    with urllib.request.urlopen(req2, timeout=20) as r:
        detail = json.loads(r.read().decode("utf-8"))["dados"]
    url_teor = detail.get("urlInteiroTeor")
    if not url_teor:
        raise RuntimeError(f"Proposição {sigla} {numero}/{ano} não possui inteiro teor publicado.")
    req3 = urllib.request.Request(url_teor, headers={"User-Agent": "CompilaLei/1.0"})
    with urllib.request.urlopen(req3, timeout=30) as r:
        raw_bytes = r.read()

    if raw_bytes[:4] == b"%PDF":
        from pypdf import PdfReader
        reader = PdfReader(io.BytesIO(raw_bytes))
        text = "\n".join((pg.extract_text() or "") for pg in reader.pages)
    else:
        text = re.sub(r"<[^>]+>", "\n", raw_bytes.decode("utf-8", errors="replace"))
    return detail, text


def detect_target_norms(bill_text: str, norms: dict, sigla: str = "") -> list[tuple[str, dict]]:
    body = re.split(r"\bJUSTIFICA[ÇC][ÃA]O\b", bill_text, maxsplit=1)[0]
    sentences = [s.strip() for s in re.split(r"(?<=[.;:])\s+|\n{2,}", body) if s.strip()]
    found: list[tuple[str, dict]] = []
    seen: set[str] = set()
    for slug, nm in norms.items():
        if slug == "cf88" and sigla.upper() not in ("", "PEC"):
            continue
        pat = _norm_pattern(slug, nm)
        if not pat:
            continue
        for sent in sentences:
            if re.search(pat, sent, re.I) and AMEND_SENTENCE_RE.search(sent):
                if slug == "cf88" and not re.search(
                    r"(?:altera|acrescenta|emenda|passa\s+a\s+vigorar|revogad)[^.;]{0,120}Constitui[çc][ãa]o\s+Federal|"
                    r"Constitui[çc][ãa]o\s+Federal[^.;]{0,80}(?:passa\s+a\s+vigorar|fica\s+acrescid)",
                    sent,
                    re.I,
                ):
                    continue
                if slug not in seen:
                    seen.add(slug)
                    found.append((slug, nm))
                break
    return found


def extract_amend_ops(bill_text: str, slug: str, nm: dict, existing_paths: set[str]) -> list[tuple[str, str, str]]:
    body = re.split(r"\bJUSTIFICA[ÇC][ÃA]O\b", bill_text, maxsplit=1)[0]
    lines = [re.sub(r"\s+", " ", l).strip() for l in body.splitlines() if l.strip()]
    ops: list[tuple[str, str, str]] = []
    seen: set[tuple[str, str]] = set()

    target_pat = _norm_pattern(slug, nm)
    any_law_pat = r"\b(?:Lei\s+Complementar|Lei|Decreto-Lei|Decreto)\s+n[º°o.]?\s*[\d.]+"
    distinct_laws = set(re.findall(any_law_pat, body, re.I))
    in_target_block = len(distinct_laws) <= 1
    cur_quoted_art: str | None = None
    cur_quoted_par: str | None = None

    def add_op(kind: str, path: str, ctx: str) -> None:
        if (kind, path) not in seen:
            seen.add((kind, path))
            ops.append((kind, path, ctx[:140]))

    for line in lines:
        starts_q = line.startswith(("“", '"', "'"))
        if not starts_q and AMEND_SENTENCE_RE.search(line):
            if target_pat and re.search(target_pat, line, re.I):
                in_target_block = True
            elif re.search(any_law_pat, line, re.I):
                in_target_block = False
                cur_quoted_art = None
                cur_quoted_par = None
        if not in_target_block:
            continue

        if re.search(r"\b(?:Ficam?\s+revogad[oa]s?|Revogam?-se)\b", line, re.I):
            if re.search(any_law_pat, line, re.I) and target_pat and not re.search(target_pat, line, re.I):
                continue
            for m in re.finditer(
                r"(?:inciso\s+([IVXLCDM]+(?:-[A-Za-z0-9]+)?)\s+d[oa]\s+)?"
                r"(?:(?:§\s*(\d+)(?:º|°)?(?:-([A-Za-z]+))?|(par[áa]grafo\s+[úu]nico))\s+d[oa]\s+)?"
                r"art\.\s*(\d+(?:\.\d{3})*)(?:º|°)?(?:-([A-Za-z]+))?",
                line,
                re.I,
            ):
                art = f"art{int(m.group(5).replace('.', ''))}" + (f"-{m.group(6).upper()}" if m.group(6) else "")
                p = art
                if m.group(4):
                    p += "/paru"
                elif m.group(2):
                    p += f"/par{int(m.group(2))}" + (f"-{m.group(3).upper()}" if m.group(3) else "")
                if m.group(1):
                    p += f"/inc{m.group(1).upper()}"
                add_op("revogar", p, line)
            continue

        stripped = line.lstrip('“"\' ')
        is_quoted = starts_q or cur_quoted_art is not None
        m_art = re.match(r"^Art\.\s*(\d+(?:\.\d{3})*)(?:º|°|\.)?(?:-([A-Za-z]+))?\.?\s*(.*)$", stripped)
        if m_art and starts_q:
            art = f"art{int(m_art.group(1).replace('.', ''))}" + (f"-{m_art.group(2).upper()}" if m_art.group(2) else "")
            cur_quoted_art = art
            cur_quoted_par = None
            add_op("inserir" if art not in existing_paths else "alterar", art, line)
            continue

        if cur_quoted_art and is_quoted:
            m_par = re.match(r"^(?:§\s*(\d+)(?:º|°|\.)?(?:-([A-Za-z]+))?|(Par[áa]grafo\s+[úu]nico))\.?\s*(.*)$", stripped, re.I)
            if m_par:
                par_path = f"{cur_quoted_art}/paru" if m_par.group(3) else f"{cur_quoted_art}/par{int(m_par.group(1))}" + (f"-{m_par.group(2).upper()}" if m_par.group(2) else "")
                cur_quoted_par = par_path
                if par_path not in existing_paths:
                    if par_path.endswith("/par2") and f"{cur_quoted_art}/paru" in existing_paths:
                        add_op("renumerarParUnico", cur_quoted_art, line)
                    else:
                        add_op("inserir", par_path, line)
                else:
                    add_op("alterar", par_path, line)
            else:
                m_inc = re.match(r"^([IVXLCDM]+(?:-[A-Za-z0-9]+)?)\s*[-–—]\s*(.*)$", stripped)
                if m_inc:
                    base = cur_quoted_par or cur_quoted_art
                    inc_path = f"{base}/inc{m_inc.group(1).upper()}"
                    add_op("inserir" if inc_path not in existing_paths else "alterar", inc_path, line)
            if re.search(r'\(NR\)\s*[”"]?\.?\s*$|[”"]\s*\(NR\)\.?\s*$', line):
                cur_quoted_art = None
                cur_quoted_par = None
    return ops


def evaluate_bill_ops(slug: str, ops: list[tuple[str, str, str]]) -> tuple[bool, str]:
    """Deterministic Python mirror of `BillLint.lintBill` from `BillLint/Engine.lean`."""
    idx = load_sim_index()
    nm = idx["norms"][slug]
    provs: dict[str, str] = nm["provs"]
    incoming: dict[str, list[dict]] = idx["incoming"].get(slug, {})
    findings = []

    for kind, path, _ in ops:
        if kind == "revogar":
            if path not in provs:
                findings.append(f'{{ kind := missingAmendTarget, site := "{path}", message := "Revoga \'{path}\', mas o dispositivo não existe." }}')
            else:
                for ap in [p for p in provs if p == path or p.startswith(path + "/")]:
                    for r in incoming.get(ap, []):
                        findings.append(f'{{ kind := breaksLiveRef, site := "{r["c"]}:{r["p"]}", targetPath := "{ap}", message := "Revogação quebra referência viva em {r["c"]} ({r["p"]})." }}')
        elif kind == "renumerarParUnico":
            paru = f"{path}/paru"
            for r in incoming.get(paru, []):
                findings.append(f'{{ kind := orphansParUnico, site := "{r["c"]}:{r["p"]}", targetPath := "{paru}", message := "Renumeração deixa referência órfã ao parágrafo único em {r["c"]} ({r["p"]})." }}')
        elif kind == "alterar" and path not in provs:
            findings.append(f'{{ kind := missingAmendTarget, site := "{path}", message := "Altera \'{path}\', mas o dispositivo não existe." }}')

    if not findings:
        return True, "[]"
    return False, "[\n  " + ",\n  ".join(findings[:20]) + "\n]"
