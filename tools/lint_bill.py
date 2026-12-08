#!/usr/bin/env python3
"""Live Brazilian Bill Linter CLI (`PL`, `PLP`, `PEC`, `MP`).

Fetches an active bill directly from Câmara dos Deputados Open Data API (`/api/v2/proposicoes`),
extracts its full text (`urlInteiroTeor` PDF via `pdftotext`), parses Brazilian LC 95/1998
amendment directives (`passa a vigorar`, `fica acrescido`, `ficam revogados`), generates a
Lean 4 module (`BillLint/Live_<TYPE>_<NUM>_<YEAR>.lean`), and verifies it in Lean 4 against
the compiled Brazilian federal corpus!

Usage:
    python3 tools/lint_bill.py PLP 73 2025
    python3 tools/lint_bill.py PL 6153 2026
    python3 tools/lint_bill.py --file path/to/bill.txt --name CustomPL
"""
from __future__ import annotations

import argparse
import json
import re
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
REGISTRY_PATH = ROOT / "registry" / "norms.json"
NORMS_DIR = ROOT / "build" / "norms"
BUILD_DIR = ROOT / "build"
BILL_LINT_DIR = ROOT / "BillLint"


def curl_bytes(url: str, accept: str | None = None) -> bytes:
    cmd = ["curl", "-sSfL", "--max-time", "45"]
    if accept:
        cmd += ["-H", f"Accept: {accept}"]
    cmd.append(url)
    return subprocess.run(cmd, check=True, capture_output=True).stdout


def fetch_camara_bill(sigla: str, numero: str, ano: str) -> tuple[dict, str]:
    list_url = (
        f"https://dadosabertos.camara.leg.br/api/v2/proposicoes"
        f"?siglaTipo={sigla.upper()}&numero={numero}&ano={ano}&itens=5"
    )
    data = json.loads(curl_bytes(list_url, accept="application/json").decode("utf-8"))
    dados = data.get("dados", [])
    if not dados:
        raise RuntimeError(f"Bill {sigla} {numero}/{ano} not found in Câmara Open Data API.")
    prop_id = dados[0]["id"]
    detail = json.loads(
        curl_bytes(f"https://dadosabertos.camara.leg.br/api/v2/proposicoes/{prop_id}", accept="application/json").decode("utf-8")
    )["dados"]

    url_teor = detail.get("urlInteiroTeor")
    if not url_teor:
        raise RuntimeError(f"Bill {sigla} {numero}/{ano} (id={prop_id}) has no urlInteiroTeor.")

    raw_bytes = curl_bytes(url_teor)
    if raw_bytes[:4] == b"%PDF":
        with tempfile.NamedTemporaryFile(suffix=".pdf") as tf:
            tf.write(raw_bytes)
            tf.flush()
            text = subprocess.run(
                ["pdftotext", "-layout", tf.name, "-"], check=True, capture_output=True
            ).stdout.decode("utf-8", errors="replace")
    else:
        text = re.sub(r"<[^>]+>", "\n", raw_bytes.decode("utf-8", errors="replace"))
    return detail, text


AMEND_SENTENCE_RE = re.compile(
    r"\b(?:altera(?:m|r)?|acrescenta(?:m|r)?|revoga(?:m|r|-se|m-se)?|passa(?:m)?\s+a\s+vigorar|"
    r"fica(?:m)?\s+(?:acrescid|revogad)|nova\s+reda[çc][ãa]o|d[áa]\s+nova\s+reda[çc][ãa]o)\b",
    re.I,
)


def _norm_pattern(nm: dict) -> str | None:
    num = nm.get("number")
    if num:
        num_dotted = f"{int(num):,}".replace(",", ".")
        return rf"\b(?:Lei\s+Complementar|Lei|Decreto-Lei|Decreto)\s+n[º°o.]?\s*(?:{re.escape(num)}|{re.escape(num_dotted)})\b"
    if nm["slug"] == "cf88":
        return r"\bConstitui[çc][ãa]o\s+Federal\b"
    return None


def detect_target_norms(bill_text: str, reg: dict, sigla: str = "") -> list[dict]:
    """Identify which norms in our loaded corpus the bill explicitly AMENDS (not merely cites)."""
    # Stop before JUSTIFICAÇÃO (only scan the normative body of the bill!)
    body = re.split(r"\bJUSTIFICA[ÇC][ÃA]O\b", bill_text, maxsplit=1)[0]
    # Split into sentences/clauses so we check whether the norm appears in an amending context
    sentences = [s.strip() for s in re.split(r"(?<=[.;:])\s+|\n{2,}", body) if s.strip()]
    found: list[dict] = []
    seen: set[str] = set()
    for nm in reg["norms"]:
        slug = nm["slug"]
        if not (NORMS_DIR / f"{slug}.json").exists():
            continue
        # Only a PEC can amend the Federal Constitution (PL/PLP merely cite CF as legal basis!)
        if slug == "cf88" and sigla.upper() not in ("", "PEC"):
            continue
        pat = _norm_pattern(nm)
        if not pat:
            continue
        for sent in sentences:
            if re.search(pat, sent, re.I) and AMEND_SENTENCE_RE.search(sent):
                # Exclude "nos termos do ... da Constituição Federal" even in empty-sigla calls
                if slug == "cf88" and not re.search(
                    r"(?:altera|acrescenta|emenda|passa\s+a\s+vigorar|revogad)[^.;]{0,120}Constitui[çc][ãa]o\s+Federal|"
                    r"Constitui[çc][ãa]o\s+Federal[^.;]{0,80}(?:passa\s+a\s+vigorar|fica\s+acrescid)",
                    sent,
                    re.I,
                ):
                    continue
                if slug not in seen:
                    seen.add(slug)
                    found.append(nm)
                break
    return found


def extract_amend_ops(bill_text: str, target_norm: dict, existing_paths: set[str]) -> list[tuple[str, str, str]]:
    """Extract candidate AmendOp tuples scoped to `target_norm`: (op_kind, path, context_line).
    op_kind in {'revogar', 'inserir', 'alterar', 'renumerarParUnico'}.
    """
    body = re.split(r"\bJUSTIFICA[ÇC][ÃA]O\b", bill_text, maxsplit=1)[0]
    lines = [re.sub(r"\s+", " ", l).strip() for l in body.splitlines() if l.strip()]
    ops: list[tuple[str, str, str]] = []
    seen: set[tuple[str, str]] = set()

    target_pat = _norm_pattern(target_norm)
    any_law_pat = r"\b(?:Lei\s+Complementar|Lei|Decreto-Lei|Decreto)\s+n[º°o.]?\s*[\d.]+"
    # Determine whether the bill mentions multiple distinct laws in amending clauses
    distinct_laws = set(re.findall(any_law_pat, body, re.I))
    in_target_block = len(distinct_laws) <= 1

    cur_quoted_art: str | None = None
    cur_quoted_par: str | None = None

    def add_op(kind: str, path: str, ctx: str) -> None:
        if (kind, path) not in seen:
            seen.add((kind, path))
            ops.append((kind, path, ctx[:140]))

    for line in lines:
        starts_q = line.startswith(('“', '"', "'"))
        # Track which statute is currently being amended on non-quoted lead-in lines
        if not starts_q and AMEND_SENTENCE_RE.search(line):
            if target_pat and re.search(target_pat, line, re.I):
                in_target_block = True
            elif re.search(any_law_pat, line, re.I):
                in_target_block = False
                cur_quoted_art = None
                cur_quoted_par = None

        if not in_target_block:
            continue

        # 1. Explicit repeal clauses ("Fica revogado o § 2º do art. 9º...", "Revoga-se o inciso II do art. 121...")
        if re.search(r"\b(?:Ficam?\s+revogad[oa]s?|Revogam?-se)\b", line, re.I):
            # If the repeal line names a specific law, require it to match target_pat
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

        # 2. Quoted amendment lines ("Art. 9º ...", "§ 7º ...", "IV - ...")
        stripped = line.lstrip('“"\' ')
        is_quoted = starts_q or cur_quoted_art is not None

        m_art = re.match(r"^Art\.\s*(\d+(?:\.\d{3})*)(?:º|°|\.)?(?:-([A-Za-z]+))?\.?\s*(.*)$", stripped)
        if m_art and line.startswith(('“', '"', "'")):
            art = f"art{int(m_art.group(1).replace('.', ''))}" + (f"-{m_art.group(2).upper()}" if m_art.group(2) else "")
            cur_quoted_art = art
            cur_quoted_par = None
            if art not in existing_paths:
                add_op("inserir", art, line)
            else:
                add_op("alterar", art, line)
            continue

        if cur_quoted_art and is_quoted:
            m_par = re.match(r"^(?:§\s*(\d+)(?:º|°|\.)?(?:-([A-Za-z]+))?|(Par[áa]grafo\s+[úu]nico))\.?\s*(.*)$", stripped, re.I)
            if m_par:
                if m_par.group(3):
                    par_path = f"{cur_quoted_art}/paru"
                else:
                    par_path = f"{cur_quoted_art}/par{int(m_par.group(1))}" + (f"-{m_par.group(2).upper()}" if m_par.group(2) else "")
                cur_quoted_par = par_path
                if par_path not in existing_paths:
                    # Detect adding § 2º to an article that had Parágrafo único!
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
                    if inc_path not in existing_paths:
                        add_op("inserir", inc_path, line)
                    else:
                        add_op("alterar", inc_path, line)

            if re.search(r'\(NR\)\s*[”"]?\.?\s*$|[”"]\s*\(NR\)\.?\s*$', line):
                cur_quoted_art = None
                cur_quoted_par = None

    return ops


def lean_str(s: str) -> str:
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", " ") + '"'


def run_lean_lint(
    bill_label: str,
    target_slug: str,
    nd: dict,
    ops: list[tuple[str, str, str]],
    edges: list[dict],
) -> tuple[Path, str]:
    safe_name = re.sub(r"[^A-Za-z0-9_]", "_", bill_label)
    mod_path = BILL_LINT_DIR / f"Live_{safe_name}_{target_slug}.lean"

    # Build minimal relevant snapshot: all touched paths + all endpoints of edges touching them
    touched_arts = {p.split("/")[0] for _, p, _ in ops}
    rel_edges = [
        e for e in edges
        if e["target_norm"] == target_slug and (
            e["target_path"].split("/")[0] in touched_arts
            or any(e["target_path"].startswith(p) for _, p, _ in ops)
        )
    ]
    needed_paths = set()
    for _, p, _ in ops:
        needed_paths.add(p)
        if p.endswith("/paru") or "/par" in p:
            needed_paths.add(p.split("/")[0])
    for e in rel_edges:
        needed_paths.add(e["citing_path"])
        needed_paths.add(e["target_path"])

    st_map = {p["path"]: p["status"] for p in nd["provisions"]}
    snap_entries = [(p, st_map[p]) for p in sorted(needed_paths) if p in st_map]

    st_ctor = {
        "vigente": ".vigente", "revogado": ".revogado", "vetado": ".vetado",
        "inconstitucional": ".inconstitucional", "suspenso": ".suspenso",
    }

    lean_ops: list[str] = []
    for kind, p, _ in ops:
        if kind == "revogar":
            lean_ops.append(f".revogar {lean_str(p)}")
        elif kind == "inserir":
            lean_ops.append(f".inserir {lean_str(p)}")
        elif kind == "renumerarParUnico":
            lean_ops.append(f'.renumerar [({lean_str(p + "/paru")}, {lean_str(p + "/par1")})] {lean_str(p + "/par2")}')

    lines = [
        "import BillLint.Engine",
        "",
        f"/-! Auto-generated Lean 4 bill lint for {bill_label} against {nd['short_name']}. -/",
        "",
        f"namespace BillLint.Live_{safe_name}",
        "open BrLaw BillLint",
        "",
        "def snap : NormSnap :=",
        f"  {{ slug := {lean_str(target_slug)},",
        "    subs := [",
        *[f"      ({lean_str(p)}, {st_ctor.get(st, '.vigente')}){',' if i + 1 < len(snap_entries) else ''}" for i, (p, st) in enumerate(snap_entries)],
        "    ] }",
        "",
        "def edges : List Edge := [",
        *[
            f"  {{ citing := {lean_str(e['citing_path'])}, target := {lean_str(e['target_path'])}, "
            f"phrase := {lean_str(e['phrase'])}, "
            f"par1Counter := {('some ' + lean_str(e['target_path'].replace('/paru', '/par1'))) if '/paru' in e['target_path'] else 'none'} }}"
            f"{',' if i + 1 < len(rel_edges) else ''}"
            for i, e in enumerate(rel_edges)
        ],
        "]",
        "",
        "def billOps : List AmendOp := [",
        *[f"  {op}{',' if i + 1 < len(lean_ops) else ''}" for i, op in enumerate(lean_ops)],
        "]",
        "",
        "#eval lintPatch snap edges billOps",
        "",
        f"end BillLint.Live_{safe_name}",
        "",
    ]
    mod_path.write_text("\n".join(lines), encoding="utf-8")

    res = subprocess.run(
        ["bash", "-lc", f'export PATH="$HOME/.elan/bin:$PATH" && cd "{ROOT}" && lake env lean "{mod_path}"'],
        capture_output=True,
        text=True,
    )
    output = (res.stdout + "\n" + res.stderr).strip()
    return mod_path, output


def main() -> None:
    ap = argparse.ArgumentParser(description="Lint a live Brazilian federal bill in Lean 4.")
    ap.add_argument("sigla", nargs="?", help="Bill type (PL, PLP, PEC, MPV)")
    ap.add_argument("numero", nargs="?", help="Bill number")
    ap.add_argument("ano", nargs="?", help="Bill year")
    ap.add_argument("--file", help="Optional local bill text file instead of fetching from Câmara")
    ap.add_argument("--name", default="LocalBill", help="Bill label when using --file")
    args = ap.parse_args()

    reg = json.loads(REGISTRY_PATH.read_text(encoding="utf-8"))
    all_refs = [
        json.loads(l)
        for l in (BUILD_DIR / "refs.jsonl").read_text(encoding="utf-8").splitlines()
        if l.strip()
    ]

    if args.file:
        bill_label = args.name
        bill_text = Path(args.file).read_text(encoding="utf-8")
        print(f"[lint] Loaded local bill '{bill_label}' ({len(bill_text):,} chars)")
    else:
        if not (args.sigla and args.numero and args.ano):
            ap.error("Provide <SIGLA> <NUMERO> <ANO> (e.g. PLP 73 2025) or --file <path>")
        bill_label = f"{args.sigla.upper()}_{args.numero}_{args.ano}"
        detail, bill_text = fetch_camara_bill(args.sigla, args.numero, args.ano)
        print(f"[lint] Fetched {args.sigla.upper()} {args.numero}/{args.ano} (Câmara id={detail['id']})")
        print(f"[lint] Ementa: {detail.get('ementa', '')}")
        print(f"[lint] Full text extracted: {len(bill_text):,} chars")

    targets = detect_target_norms(bill_text, reg, sigla=(args.sigla or ""))
    if not targets:
        print("[lint] No target norms in our currently loaded corpus were detected in this bill.")
        return

    for t in targets:
        slug = t["slug"]
        nd = json.loads((NORMS_DIR / f"{slug}.json").read_text(encoding="utf-8"))
        existing_paths = {p["path"] for p in nd["provisions"]}
        ops = extract_amend_ops(bill_text, t, existing_paths)
        print(f"\n=== Target norm: {t['short_name']} ({slug}) | {len(ops)} parsed amendment directive(s) ===")
        for kind, path, ctx in ops:
            print(f"  - [{kind:17s}] {path:20s} | {ctx}")
        mod_path, lean_out = run_lean_lint(bill_label, slug, nd, ops, all_refs)
        print(f"\n[lean] Evaluated {mod_path.relative_to(ROOT)}:")
        print(f"  {lean_out}")


if __name__ == "__main__":
    main()
