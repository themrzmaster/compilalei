#!/usr/bin/env python3
"""Layer 3b: Concurrent Two-Pass LLM Semantic Rule Extractor & Adversarial Logic-Fault Verifier.
Mirrors Lexifina's `build/rules/*.jsonl` + `build/verify_*.jsonl` protocol for Brazilian law.

Pass 1 (`gpt-4.1-mini` default): extracts Hohfeldian `Rule` objects + flags candidate semantic
  logic faults (`contradicao`, `condicaoVacua`, `lacunaDeRamos`, `definicaoCircular`,
  `erroNumerico`, `inversaoDeSentido`).
Pass 2 (`gpt-4.1` default): independent skeptical legal auditor tries to REFUTE every candidate
  against the official text (checking lex specialis, exceptions, constitutional context).
  Only confirmed faults enter `results/semantic_faults.json` and `build/semantic/verified_*.jsonl`.

Loads OPENAI_API_KEY automatically from `.env.local` if not already in env.

Usage:
    python3 tools/semantic_audit.py --mode run --norms lc214_2025 lc227_2026 --limit 120 --workers 12
"""
from __future__ import annotations

import argparse
import hashlib
import json
import os
import urllib.request
from collections import Counter
from concurrent.futures import ThreadPoolExecutor, as_completed
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
NORMS_DIR = ROOT / "build" / "norms"
BUILD_DIR = ROOT / "build"
SEMANTIC_DIR = BUILD_DIR / "semantic"
RESULTS_DIR = ROOT / "results"

PASS1_SYSTEM = """Você é um jurista formalista especialista em Direito Tributário e Constitucional Brasileiro e lógica deôntica.
Dado um artigo de lei federal brasileira (com seus parágrafos, incisos e alíneas), extraia JSON estrito:
1. "rules": lista de normas hohfeldianas principais (máx 6 por artigo):
   {"path": "artX/parY", "kind": "obrigacao|proibicao|permissao|competencia|direito|isencao|definicao|sancao|prazo|efeito|procedimento|revogacao", "who": "sujeito", "what": "conduta resumida", "quote": "trecho literal curto do texto"}
2. "candidate_faults": SOMENTE erros lógicos, semânticos ou numéricos REAIS e verificáveis DENTRO do texto fornecido (NÃO invente problemas de política pública nem reclame de remissões externas válidas):
   - "contradicao": duas regras no mesmo artigo que se contradizem diretamente (não podem ambas valer)
   - "erroNumerico": soma de percentuais != 100%, contagem de itens que diverge da lista, prazo/data impossível ou conflitante
   - "lacunaDeRamos": faixas numéricas/temporais com lacuna (ex: < 10 e > 10 omitindo = 10) ou sobreposição contraditória
   - "condicaoVacua": condição logicamente impossível de satisfazer ou tautológica/vazia
   - "definicaoCircular": definição cujo texto depende do próprio termo sem fundamentação externa
   - "erroDeRedacaoGrave": palavra ausente/trocada/invertida que altera o sentido jurídico ou deixa a norma inoperante (ex: "corresponde" em vez de "correspondente", preposição faltante mudando sentido, referência a inciso errado)
Para cada candidato inclua:
{"path": "artX/...", "kind": "...", "summary": "explicação objetiva em 1-2 frases", "quote": "trecho literal exato do texto"}
Se não houver erro real evidente, retorne "candidate_faults": [].
Retorne estritamente JSON válido: {"rules": [...], "candidate_faults": [...]}."""

PASS2_SYSTEM = """Você é um auditor jurídico sênior extremamente cético fazendo uma SEGUNDA LEITURA independente (triage adversarial) de legislação federal brasileira.
Sua missão é REJEITAR falsos positivos e manter APENAS erros objetivos, verificáveis diretamente no texto oficial fornecido.
Regras estritas de rejeição (conhecimento do ordenamento brasileiro):
- Rejeite se for apenas complexidade legislativa normal, discricionariedade do legislador, remissão a regulamento futuro, ou lex specialis legítima.
- NÃO trate como redundância instituições constitucionalmente distintas no Brasil (ex.: 'Tribunais de Contas dos Municípios' são órgãos estaduais como TCM-BA/GO/PA, enquanto 'Tribunais de Contas Municipais' são órgãos municipais como TCM-SP/RJ — CF art. 31, § 4º).
- NÃO reclame de ausência de regra no § quando o próprio caput ou outro parágrafo do artigo já resolve o ponto.
- Confirme APENAS se um jurista lendo o trecho oficial concordar objetivamente que há um erro lógico, contradição interna, lacuna numérica/de ramos real, condição impossível, definição circular, ou erro objetivo de redação/concordância no texto sancionado.
Classifique `severity`:
- "strong": altera quem deve fazer o quê, cria contradição real, lacuna objetiva de aplicação ou norma inexequível.
- "slip": deslize claro de redação/palavra faltante/concordância, embora o sentido seja inferível.
- "rejected": falso positivo (não é erro).
Retorne estritamente JSON válido:
{"confirmed": true|false, "severity": "strong"|"slip"|"rejected", "title": "título curto em português (até 80 chars)", "reason": "análise jurídica clara e objetiva em 2-3 frases", "fix": "sugestão objetiva de correção legislativa em 1 frase"}."""

PASS2_CIRC_SYSTEM = """Você é um auditor jurídico avaliando um candidato a DEFINIÇÃO CIRCULAR na legislação brasileira.
Confirme APENAS se a definição realmente depende de si mesma sem fornecer critério substantivo suficiente para determinar o significado do termo (tautologia / círculo vicioso). Rejeite se o termo apenas aparece como parte de uma qualificação legítima ou exemplificação.
Retorne estritamente JSON válido:
{"confirmed": true|false, "severity": "strong"|"slip"|"rejected", "title": "título curto em português", "reason": "análise objetiva em 2 frases", "fix": "sugestão de reescrita sem circularidade"}."""

PASS2_DEF_SYSTEM = """Você é um jurista especialista em Direito Brasileiro analisando definições legais do MESMO termo em duas ou mais leis federais distintas.
Avalie se há conflito/divergência material juridicamente relevante (ex: lei tributária ampliando conceito de direito privado — CTN art. 110 — ou duas leis dando escopos incompatíveis para o mesmo instituto) ou se são apenas definições equivalentes/harmônicas.
Retorne estritamente JSON válido:
{"confirmed": true|false, "severity": "strong"|"slip"|"rejected", "title": "título curto em português", "reason": "explicação jurídica objetiva em 2-3 frases comparando os textos", "fix": "recomendação de harmonização ou nota interpretativa"}."""


def load_env_local() -> None:
    env_file = ROOT / ".env.local"
    if env_file.exists():
        for line in env_file.read_text(encoding="utf-8").splitlines():
            line = line.strip()
            if line and not line.startswith("#") and "=" in line:
                k, v = line.split("=", 1)
                os.environ.setdefault(k.strip(), v.strip())


def call_openai(model: str, system: str, user: str) -> dict:
    key = os.environ["OPENAI_API_KEY"]
    payload = {
        "model": model,
        "temperature": 0.0,
        "response_format": {"type": "json_object"},
        "messages": [
            {"role": "system", "content": system},
            {"role": "user", "content": user},
        ],
    }
    req = urllib.request.Request(
        "https://api.openai.com/v1/chat/completions",
        data=json.dumps(payload).encode("utf-8"),
        headers={"Content-Type": "application/json", "Authorization": f"Bearer {key}"},
    )
    with urllib.request.urlopen(req, timeout=90) as resp:
        data = json.loads(resp.read().decode("utf-8"))
    content = data["choices"][0]["message"]["content"]
    return json.loads(content)


def build_article_groups(norm_data: dict) -> list[dict]:
    groups: dict[str, list[dict]] = {}
    order: list[str] = []
    for p in norm_data["provisions"]:
        if p["status"] != "vigente" or not p["clean_text"]:
            continue
        parts = p["path"].split("/")
        if parts[0].startswith("anexo_"):
            continue
        aid = "/".join(parts[:2]) if parts[0] in ("adct", "dl_intro") else parts[0]
        if aid not in groups:
            groups[aid] = []
            order.append(aid)
        groups[aid].append(p)
    # Prioritize richer multi-subdivision articles (higher logical density) while preserving order
    res = [{"art_id": aid, "provisions": groups[aid]} for aid in order]
    return res


def select_high_density_articles(groups: list[dict], limit: int) -> list[dict]:
    if len(groups) <= limit:
        return groups
    # Score by subdivision count + presence of numbers/percent/conditions/definitions
    scored = []
    for idx, g in enumerate(groups):
        txt = " ".join(p["clean_text"] for p in g["provisions"])
        score = len(g["provisions"]) * 3
        if "%" in txt or "alíquota" in txt.lower() or "prazo" in txt.lower():
            score += 6
        if "exceto" in txt.lower() or "vedad" in txt.lower() or "ressalvad" in txt.lower():
            score += 5
        if "considera-se" in txt.lower() or "para fins" in txt.lower():
            score += 4
        scored.append((score, idx, g))
    scored.sort(key=lambda x: (-x[0], x[1]))
    chosen = sorted(scored[:limit], key=lambda x: x[1])
    return [x[2] for x in chosen]


def audit_one_article(norm_slug: str, short_name: str, urn: str, group: dict, m1: str, m2: str) -> dict:
    body = "\n".join(f"[{p['path']}] {p['clean_text']}" for p in group["provisions"])
    # Truncate ultra-long articles gracefully to avoid token explosion
    if len(body) > 12000:
        body = body[:12000] + "\n[...]"
    p1_user = f"Norma: {short_name} ({urn})\nArtigo: {group['art_id']}\n\n{body}"
    res1 = call_openai(m1, PASS1_SYSTEM, p1_user)
    rules = res1.get("rules", [])
    cands = res1.get("candidate_faults", [])

    verified_faults = []
    for cand in cands[:4]:
        p2_user = (
            f"Norma: {short_name} ({urn})\nArtigo: {group['art_id']}\n"
            f"Candidato (Pass 1): {json.dumps(cand, ensure_ascii=False)}\n\n"
            f"Texto oficial completo do artigo:\n{body}"
        )
        res2 = call_openai(m2, PASS2_SYSTEM, p2_user)
        if res2.get("confirmed") and res2.get("severity") in ("strong", "slip"):
            cid = hashlib.sha1(
                f"semantic|{norm_slug}|{cand.get('path', group['art_id'])}|{cand.get('kind')}|{cand.get('summary', '')[:60]}".encode()
            ).hexdigest()[:12]
            verified_faults.append({
                "cid": cid,
                "family": "logic" if cand.get("kind") != "erroDeRedacaoGrave" else "wording",
                "kind": cand.get("kind", "contradicao"),
                "verification": "two_pass_reading",
                "severity": res2["severity"],
                "title": res2.get("title", cand.get("summary", "")[:80]),
                "citing_norm": norm_slug,
                "short_name": short_name,
                "citing_path": cand.get("path") or group["art_id"],
                "detail": res2.get("reason", cand.get("summary", "")),
                "fix": res2.get("fix", ""),
                "quote": cand.get("quote", "")[:320],
                "pass1_summary": cand.get("summary", ""),
                "models": {"pass1": m1, "pass2": m2},
            })
    return {
        "norm": norm_slug,
        "art_id": group["art_id"],
        "rules_count": len(rules),
        "rules": rules,
        "candidates_count": len(cands),
        "verified_faults": verified_faults,
    }


def audit_def_collision(col: dict, m2: str) -> dict | None:
    entries_txt = "\n".join(
        f"- {e['short_name']} ({e['norm']}:{e['path']}): {e['quote']}" for e in col["entries"]
    )
    user = (
        f"Termo legal definido em {col['norm_count']} leis federais distintas: '{col['term_key']}'.\n"
        f"Definições oficiais:\n{entries_txt}"
    )
    res2 = call_openai(m2, PASS2_DEF_SYSTEM, user)
    if res2.get("confirmed") and res2.get("severity") in ("strong", "slip"):
        first = col["entries"][0]
        cid = hashlib.sha1(f"defcol|{col['term_key']}".encode()).hexdigest()[:12]
        return {
            "cid": cid,
            "family": "logic",
            "kind": "definicaoConflitante",
            "verification": "two_pass_reading",
            "severity": res2["severity"],
            "title": res2.get("title", f"Definição divergente de '{col['term_key']}'"),
            "citing_norm": first["norm"],
            "short_name": " vs. ".join(sorted({e["short_name"] for e in col["entries"]})),
            "citing_path": first["path"],
            "norms_involved": col["norms"],
            "detail": res2.get("reason", ""),
            "fix": res2.get("fix", ""),
            "quote": " || ".join(f"{e['short_name']} ({e['path']}): {e['quote'][:140]}" for e in col["entries"][:2]),
            "models": {"pass1": "defs_br.py", "pass2": m2},
        }
    return None


def main() -> None:
    load_env_local()
    ap = argparse.ArgumentParser()
    ap.add_argument("--norms", nargs="+", default=["lc214_2025", "lc227_2026"])
    ap.add_argument("--limit", type=int, default=80, help="Max high-density articles per norm")
    ap.add_argument("--workers", type=int, default=12)
    ap.add_argument("--pass1-model", default="gpt-4.1-mini")
    ap.add_argument("--pass2-model", default="gpt-4.1")
    args = ap.parse_args()

    SEMANTIC_DIR.mkdir(parents=True, exist_ok=True)
    RESULTS_DIR.mkdir(parents=True, exist_ok=True)

    all_rules_total = 0
    all_cands_total = 0
    all_verified: list[dict] = []
    articles_audited = 0

    for slug in args.norms:
        npath = NORMS_DIR / f"{slug}.json"
        if not npath.exists():
            print(f"[WARN] Norm {slug} not parsed yet, skipping.")
            continue
        nd = json.loads(npath.read_text(encoding="utf-8"))
        groups = select_high_density_articles(build_article_groups(nd), args.limit)
        print(f"[semantic] Auditing {len(groups)} high-density articles of {nd['short_name']} ({args.pass1_model} -> {args.pass2_model})...", flush=True)

        rules_fh = (SEMANTIC_DIR / f"rules_{slug}.jsonl").open("w", encoding="utf-8")
        ver_fh = (SEMANTIC_DIR / f"verified_{slug}.jsonl").open("w", encoding="utf-8")
        norm_verified = 0

        with ThreadPoolExecutor(max_workers=args.workers) as pool:
            futs = [
                pool.submit(audit_one_article, slug, nd["short_name"], nd["urn"], g, args.pass1_model, args.pass2_model)
                for g in groups
            ]
            done_n = 0
            for fut in as_completed(futs):
                done_n += 1
                try:
                    out = fut.result()
                except Exception as e:
                    print(f"  [err] {slug} article failed: {e}", flush=True)
                    continue
                articles_audited += 1
                all_rules_total += out["rules_count"]
                all_cands_total += out["candidates_count"]
                rules_fh.write(json.dumps({"norm": slug, "art_id": out["art_id"], "rules": out["rules"]}, ensure_ascii=False) + "\n")
                for vf in out["verified_faults"]:
                    norm_verified += 1
                    all_verified.append(vf)
                    ver_fh.write(json.dumps(vf, ensure_ascii=False) + "\n")
                if done_n % 20 == 0 or done_n == len(groups):
                    print(f"  [{slug}] {done_n}/{len(groups)} articles | {norm_verified} Pass-2 confirmed faults", flush=True)

        rules_fh.close()
        ver_fh.close()

    # Audit cross-statute definition collisions in Pass 2
    col_path = BUILD_DIR / "def_collisions.jsonl"
    if col_path.exists():
        cols = [json.loads(l) for l in col_path.read_text(encoding="utf-8").splitlines() if l.strip()]
        print(f"[semantic] Auditing {len(cols)} cross-statute definition collisions with {args.pass2_model}...", flush=True)
        with ThreadPoolExecutor(max_workers=min(12, max(1, len(cols)))) as pool:
            for fut in as_completed([pool.submit(audit_def_collision, c, args.pass2_model) for c in cols]):
                try:
                    res = fut.result()
                    if res:
                        all_verified.append(res)
                except Exception as e:
                    print(f"  [err] def collision failed: {e}")

    # Audit circular definition candidates in Pass 2
    circ_path = BUILD_DIR / "def_circular.jsonl"
    if circ_path.exists():
        circs = [json.loads(l) for l in circ_path.read_text(encoding="utf-8").splitlines() if l.strip()]
        print(f"[semantic] Auditing {len(circs)} circular definition candidates with {args.pass2_model}...", flush=True)

        def audit_circ(d: dict) -> dict | None:
            u = f"Norma: {d['short_name']} ({d['path']})\nTermo definido: '{d['term']}'\nTexto oficial: {d['quote']}"
            r2 = call_openai(args.pass2_model, PASS2_CIRC_SYSTEM, u)
            if r2.get("confirmed") and r2.get("severity") in ("strong", "slip"):
                cid = hashlib.sha1(f"defcirc|{d['norm']}|{d['path']}|{d['term_key']}".encode()).hexdigest()[:12]
                return {
                    "cid": cid,
                    "family": "logic",
                    "kind": "definicaoCircular",
                    "verification": "two_pass_reading",
                    "severity": r2["severity"],
                    "title": r2.get("title", f"Definição circular de '{d['term']}'"),
                    "citing_norm": d["norm"],
                    "short_name": d["short_name"],
                    "citing_path": d["path"],
                    "detail": r2.get("reason", ""),
                    "fix": r2.get("fix", ""),
                    "quote": d["quote"][:300],
                    "models": {"pass1": "defs_br.py", "pass2": args.pass2_model},
                }
            return None

        with ThreadPoolExecutor(max_workers=min(8, max(1, len(circs)))) as pool:
            for fut in as_completed([pool.submit(audit_circ, c) for c in circs]):
                try:
                    res = fut.result()
                    if res:
                        all_verified.append(res)
                except Exception as e:
                    print(f"  [err] circular def failed: {e}")

    # Deduplicate & save results/semantic_faults.json
    uniq = {f["cid"]: f for f in all_verified}
    final_list = sorted(uniq.values(), key=lambda x: (0 if x["severity"] == "strong" else 1, x["citing_norm"], x["citing_path"]))
    summary = {
        "articles_audited": articles_audited,
        "rules_extracted": all_rules_total,
        "pass1_candidates": all_cands_total,
        "pass2_confirmed": len(final_list),
        "by_severity": dict(Counter(f["severity"] for f in final_list)),
        "by_kind": dict(Counter(f["kind"] for f in final_list)),
        "by_norm": dict(Counter(f["citing_norm"] for f in final_list)),
        "models": {"pass1": args.pass1_model, "pass2": args.pass2_model},
    }
    (RESULTS_DIR / "semantic_faults.json").write_text(
        json.dumps({"summary": summary, "faults": final_list}, indent=2, ensure_ascii=False) + "\n",
        encoding="utf-8",
    )
    print("\n=== LAYER 3 SEMANTIC AUDIT SUMMARY ===")
    print(json.dumps(summary, indent=2, ensure_ascii=False))
    for f in final_list[:10]:
        print(f"  [{f['severity']:6s}|{f['kind']:20s}] {f['short_name']} {f['citing_path']}: {f['title']}")


if __name__ == "__main__":
    main()
