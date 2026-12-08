#!/usr/bin/env python3
"""Web UI & API Server for CompilaLei.

Serves:
  - Static frontend from web/ (index.html, styles.css, app.js)
  - GET  /api/overview           -> headline metrics, corpus breakdown, fault counts
  - GET  /api/faults             -> unified structural + STF + mechanical + Layer 3 semantic faults
  - GET  /api/norms              -> all loaded norms with stats & Senado/Câmara URLs
  - GET  /api/norms/<slug>/paths -> searchable provision paths for the Veto/Repeal Simulator
  - GET  /api/definitions        -> Layer 3 definitions + cross-statute collision clusters
  - POST /api/lint-bill          -> live Câmara PL/PLP/PEC/MP linter (fetches PDF + runs Lean 4!)
  - POST /api/simulate           -> real-time blast-radius simulator (Vetar / Revogar / Renumerar Parágrafo único)
  - GET  /api/presets            -> curated real-world BillLint replays (LC 227, Lei 14.133 Veto Override, EC 132)

Usage:
    python3 tools/serve_ui.py --port 8765
"""
from __future__ import annotations

import argparse
import json
import mimetypes
import re
import subprocess
import sys
import urllib.parse
from collections import Counter, defaultdict
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
WEB_DIR = ROOT / "web"
REGISTRY_PATH = ROOT / "registry" / "norms.json"
NORMS_DIR = ROOT / "build" / "norms"
BUILD_DIR = ROOT / "build"
RESULTS_DIR = ROOT / "results"

# Import lint helpers cleanly
sys.path.insert(0, str(ROOT / "tools"))
import lint_bill  # noqa: E402
import emenda_gen  # noqa: E402
import render_cards  # noqa: E402


class DataStore:
    """In-memory indexed store reloaded on startup (and via /api/reload)."""

    def __init__(self) -> None:
        self.reload()

    def reload(self) -> None:
        self.reg = json.loads(REGISTRY_PATH.read_text(encoding="utf-8"))
        self.summary = (
            json.loads((BUILD_DIR / "summary.json").read_text(encoding="utf-8"))
            if (BUILD_DIR / "summary.json").exists()
            else {}
        )
        self.manifest = (
            json.loads((ROOT / "src" / "manifest.json").read_text(encoding="utf-8"))
            if (ROOT / "src" / "manifest.json").exists()
            else {}
        )

        # Load norms metadata + provision maps
        self.norms_meta: list[dict] = []
        self.norm_by_slug: dict[str, dict] = {}
        self.norm_provs: dict[str, list[dict]] = {}
        self.prov_lookup: dict[tuple[str, str], dict] = {}

        for nm in self.reg.get("norms", []):
            slug = nm["slug"]
            npath = NORMS_DIR / f"{slug}.json"
            if not npath.exists():
                continue
            nd = json.loads(npath.read_text(encoding="utf-8"))
            meta = {
                "slug": slug,
                "short_name": nm.get("short_name", slug),
                "title": nm.get("title", nd.get("title", "")),
                "urn": nm["urn"],
                "kind": nm["kind"],
                "year": nm.get("year"),
                "enacted": nm.get("enacted"),
                "camara_html_url": nm.get("camara_html_url", ""),
                "senado_id": nm.get("senado_id", ""),
                "stats": nd["stats"],
            }
            self.norms_meta.append(meta)
            self.norm_by_slug[slug] = meta
            self.norm_provs[slug] = nd["provisions"]
            for p in nd["provisions"]:
                self.prov_lookup.setdefault((slug, p["path"]), p)

        # Load refs & build reverse citation index for instant Veto/Repeal blast-radius simulation!
        self.refs: list[dict] = []
        self.incoming_refs: dict[tuple[str, str], list[dict]] = defaultdict(list)
        self.refs_ok_by_norm: Counter = Counter()
        refs_path = BUILD_DIR / "refs.jsonl"
        if refs_path.exists():
            for line in refs_path.read_text(encoding="utf-8").splitlines():
                if not line.strip():
                    continue
                r = json.loads(line)
                self.refs.append(r)
                if r.get("resolved"):
                    self.refs_ok_by_norm[r["citing_norm"]] += 1
                    self.incoming_refs[(r["target_norm"], r["target_path"])].append(r)

        # Load structural + STF + mechanical faults
        self.unified_faults: list[dict] = []
        faults_by_norm: Counter = Counter()
        faults_path = RESULTS_DIR / "faults.json"
        if faults_path.exists():
            raw_faults = json.loads(faults_path.read_text(encoding="utf-8"))
            for idx, f in enumerate(raw_faults):
                c_slug = f["citing_norm"]
                t_slug = f["target_norm"]
                c_meta = self.norm_by_slug.get(c_slug, {})
                t_meta = self.norm_by_slug.get(t_slug, {})
                c_prov = self.prov_lookup.get((c_slug, f["citing_path"]), {})
                t_prov = self.prov_lookup.get((t_slug, f["target_path"]), {})
                ver = "proved_lean" if f.get("proved_eligible") else "mechanical"
                if f["kind"] in ("heldUnconstitutional", "heldUnconstitutionalPartial"):
                    ver = "stf_proved"
                sev = "strong"
                if f["kind"] in ("parUnicoVsPar1", "extinctCurrencyOrIndex", "heldUnconstitutionalPartial"):
                    sev = "slip"
                if f["citing_norm"] == "cf88" and f["citing_path"].startswith("adct/"):
                    sev = "slip"

                entry = {
                    "id": f["cid"],
                    "family": f["family"],
                    "kind": f["kind"],
                    "verification": ver,
                    "severity": sev,
                    "citing_norm": c_slug,
                    "citing_short": c_meta.get("short_name", c_slug),
                    "citing_url": c_meta.get("camara_html_url", ""),
                    "citing_path": f["citing_path"],
                    "citing_status": c_prov.get("status", "vigente"),
                    "target_norm": t_slug,
                    "target_short": t_meta.get("short_name", t_slug),
                    "target_path": f["target_path"],
                    "target_status": t_prov.get("status", f.get("evidence", {}).get("target_status", "inexistente")),
                    "phrase": f.get("phrase", ""),
                    "title": self._make_title(f, c_meta.get("short_name", c_slug), t_meta.get("short_name", t_slug)),
                    "detail": f["detail"],
                    "quote": f.get("quote", "") or c_prov.get("text", "")[:320],
                    "target_quote": t_prov.get("text", "")[:260] if t_prov else "",
                    "fix": self._suggest_fix(f),
                    "introduced_by": f.get("introduced_by", ""),
                    "blame_category": f.get("blame_category", ""),
                    "verified_tier": f.get("verified_tier", "tier_2_corpus"),
                    "source_check": f.get("source_check", "camara_oficial"),
                    "lean_theorem": f"BrLaw.Faults.Proved.fault_{idx:03d}_{f['cid']}_holds" if f.get("proved_eligible") else None,
                }
                self.unified_faults.append(entry)
                faults_by_norm[c_slug] += 1

        # Merge Layer 3 two-pass semantic faults
        self.semantic_summary: dict = {}
        sem_path = RESULTS_DIR / "semantic_faults.json"
        if sem_path.exists():
            sem_data = json.loads(sem_path.read_text(encoding="utf-8"))
            self.semantic_summary = sem_data.get("summary", {})
            for sf in sem_data.get("faults", []):
                c_slug = sf["citing_norm"]
                c_meta = self.norm_by_slug.get(c_slug, {})
                entry = {
                    "id": sf["cid"],
                    "family": sf.get("family", "logic"),
                    "kind": sf["kind"],
                    "verification": "semantic_two_pass",
                    "severity": sf.get("severity", "strong"),
                    "citing_norm": c_slug,
                    "citing_short": sf.get("short_name") or c_meta.get("short_name", c_slug),
                    "citing_url": c_meta.get("camara_html_url", ""),
                    "citing_path": sf["citing_path"],
                    "citing_status": "vigente",
                    "target_norm": c_slug,
                    "target_short": sf.get("short_name") or c_meta.get("short_name", c_slug),
                    "target_path": sf["citing_path"],
                    "target_status": "conflito_logico",
                    "phrase": sf["kind"],
                    "title": sf.get("title", sf["detail"][:80]),
                    "detail": sf["detail"],
                    "quote": sf.get("quote", ""),
                    "target_quote": "",
                    "fix": sf.get("fix", ""),
                    "models": sf.get("models", {}),
                    "introduced_by": sf.get("introduced_by", "Revisão semântica"),
                    "blame_category": sf.get("blame_category", "revisao_semantica"),
                    "verified_tier": sf.get("verified_tier", "tier_2_corpus"),
                    "source_check": sf.get("source_check", "camara_oficial"),
                    "lean_theorem": None,
                }
                self.unified_faults.append(entry)
                faults_by_norm[c_slug] += 1

        # Enrich norms_meta with proved_refs & fault_count
        for m in self.norms_meta:
            m["proved_refs"] = self.refs_ok_by_norm[m["slug"]]
            m["fault_count"] = faults_by_norm[m["slug"]]

        # Load Layer 3 definitions & collisions
        self.definitions: list[dict] = []
        if (BUILD_DIR / "definitions.jsonl").exists():
            self.definitions = [
                json.loads(l) for l in (BUILD_DIR / "definitions.jsonl").read_text(encoding="utf-8").splitlines() if l.strip()
            ]
        self.def_collisions: list[dict] = []
        if (RESULTS_DIR / "def_collisions.json").exists():
            self.def_collisions = json.loads((RESULTS_DIR / "def_collisions.json").read_text(encoding="utf-8"))

        self.blame_ranking: dict = {}
        if (RESULTS_DIR / "blame_ranking.json").exists():
            self.blame_ranking = json.loads((RESULTS_DIR / "blame_ranking.json").read_text(encoding="utf-8"))

        self.watchdog: dict = {"bills_checked": 0, "bills_passed": 0, "bills_failed": 0, "items": []}
        if (RESULTS_DIR / "watchdog.json").exists():
            self.watchdog = json.loads((RESULTS_DIR / "watchdog.json").read_text(encoding="utf-8"))

        # Sort unified faults: tier_1_public first, strong first, proved_lean & semantic_two_pass prominent
        order_ver = {"proved_lean": 0, "semantic_two_pass": 1, "stf_proved": 2, "mechanical": 3}
        self.unified_faults.sort(
            key=lambda x: (
                0 if x.get("verified_tier") == "tier_1_public" else 1,
                0 if x["severity"] == "strong" else 1,
                order_ver.get(x["verification"], 9),
                x["citing_norm"],
                x["citing_path"],
            )
        )
        self.fault_by_id: dict[str, dict] = {f["id"]: f for f in self.unified_faults}

    def get_showcase(self) -> list[dict]:
        """Curated 6 verified tier_1_public cases for the front-page gallery."""
        specs = [
            ("lc214_2025", "art149/par2/incII", "Reforma Tributária", "LC 227/2026 reescreveu o inciso II mantendo referência ao § 3º que ela mesma revogou."),
            ("lc214_2025", "art182/incXVII", "Reforma Tributária", "LC 227/2026 criou o inciso XVII (proteção mutualista), mas o parágrafo único ainda fecha o regime em I a XVI."),
            ("lc227_2026", "art66/par1", "Comitê Gestor IBS", "Regra de nulidade de auto de infração cita 'parágrafo único do art. 330' da LC 214, renumerado para § 1º."),
            ("lei14133_2021", "art184/par4", "Nova Lei de Licitações", "Derrubada parcial de veto em 2025 ativou o § 4º apontando para o § 1º, que continuou vetado."),
            ("cf88", "adct/art107/par6/incI", "Constituição Federal", "EC 132/2023 renumerou o art. 146, parágrafo único, mas deixou o ADCT citando o parágrafo único antigo."),
            ("dl3689_1941", "art3-D", "STF · Texto Compilado", "Declarado inconstitucional pelo STF nas ADIs 6.298 a 6.305, ainda listado no texto compilado do CPP."),
        ]
        out = []
        for slug, path, tag, blurb in specs:
            hit = next(
                (f for f in self.unified_faults if f["citing_norm"] == slug and f["citing_path"] == path and f.get("verified_tier") == "tier_1_public"),
                None,
            )
            if hit:
                out.append({
                    "id": hit["id"],
                    "tag": tag,
                    "law": hit["citing_short"],
                    "loc": emenda_gen.human_path(path),
                    "blurb": blurb,
                    "blame": hit.get("introduced_by", ""),
                    "verification": hit["verification"],
                })
        return out

    @staticmethod
    def _make_title(f: dict, c_short: str, t_short: str) -> str:
        k = f["kind"]
        if k == "refToInactive":
            st = f.get("evidence", {}).get("target_status", "inativo")
            return f"{c_short} ({f['citing_path']}) cita dispositivo {st.upper()} ({f['phrase']})"
        if k == "parUnicoVsPar1":
            return f"{c_short} ({f['citing_path']}) cita 'parágrafo único' renumerado para § 1º"
        if k == "danglingRef":
            return f"{c_short} ({f['citing_path']}) cita '{f['phrase']}' inexistente em {t_short}"
        if k == "duplicateDesignation":
            return f"Duplicidade LC 95 em {c_short}: dois dispositivos com '{f['citing_path']}'"
        if k == "heldUnconstitutional":
            return f"Declarado inconstitucional (total) pelo STF ({f['phrase']}), ainda no texto de {c_short}"
        if k == "heldUnconstitutionalPartial":
            return f"Inconstitucionalidade parcial de expressão pelo STF ({f['phrase']}) em {c_short}"
        if k == "extinctCurrencyOrIndex":
            return f"{c_short} ({f['citing_path']}) ainda usa moeda/índice extinto: {f['phrase']}"
        return f"{k} em {c_short} ({f['citing_path']})"

    @staticmethod
    def _suggest_fix(f: dict) -> str:
        k = f["kind"]
        if k == "parUnicoVsPar1":
            return "Atualizar a remissão de 'parágrafo único' para '§ 1º' por meio de lei de consolidação/revisão técnica."
        if k == "duplicateDesignation":
            return "Renumerar o segundo dispositivo duplicado seguindo a LC 95/1998 (ex.: próximo inciso ou sufixo '-A')."
        if k == "refToInactive":
            return "Substituir a remissão ao dispositivo revogado/vetado pela norma vigente correspondente ou revogar a referência obsoleta."
        if k == "danglingRef":
            return "Corrigir o número do artigo/parágrafo/inciso citado para o dispositivo vigente pretendido pelo legislador."
        if k == "heldUnconstitutional":
            return "Anotar formalmente a suspensão de execução (Resolução do Senado, CF art. 52, X) ou revogar o dispositivo em lei de consolidação."
        if k == "heldUnconstitutionalPartial":
            return "Manter o dispositivo vigente suprimindo apenas a expressão específica declarada inconstitucional pelo STF."
        if k == "extinctCurrencyOrIndex":
            return "Converter valores monetários para Reais (R$) ou índice vigente em lei de consolidação."
        return "Revisar a redação conforme a Lei Complementar nº 95/1998."

    def build_graph(self, mode: str = "all") -> dict:
        """Build interactive cross-law dependency & broken-link graph across the corpus."""
        edge_ok: Counter = Counter()
        edge_bad: Counter = Counter()
        bad_examples: dict[tuple[str, str], list[str]] = defaultdict(list)

        for r in self.refs:
            src = r["citing_norm"]
            dst = r["target_norm"]
            if src == dst:
                continue
            if r.get("resolved"):
                edge_ok[(src, dst)] += 1
            else:
                edge_bad[(src, dst)] += 1
                if len(bad_examples[(src, dst)]) < 3:
                    bad_examples[(src, dst)].append(f"{r['citing_path']} → {r['target_path'] or r['phrase']}")

        # Inactive ghost norms dictionary
        inactive_meta = {}
        for inm in self.reg.get("known_inactive_norms", []):
            islug = f"inactive_{inm['kind']}{inm['number']}_{inm['year']}"
            inactive_meta[islug] = {
                "slug": islug,
                "short_name": inm["short_name"],
                "kind": "revogada",
                "year": inm["year"],
                "provisions": 0,
                "faults": 0,
                "is_ghost": True,
            }

        tax_cluster = {
            "cf88", "lc214_2025", "lc227_2026", "lei5172_1966", "lc123_2006",
            "lc101_2000", "lc87_1996", "lc116_2003", "lei9718_1998",
            "lei10637_2002", "lei10833_2003", "lei9430_1996", "lei9249_1995", "lei10406_2002",
        }

        edges = []
        node_degree: Counter = Counter()
        all_pairs = set(edge_ok.keys()) | set(edge_bad.keys())

        for (src, dst) in all_pairs:
            ok_c = edge_ok[(src, dst)]
            bad_c = edge_bad[(src, dst)]
            if mode == "broken" and bad_c == 0:
                continue
            if mode == "tax" and not (src in tax_cluster and dst in tax_cluster):
                continue
            edges.append({
                "source": src,
                "target": dst,
                "ok": ok_c,
                "broken": bad_c,
                "examples": bad_examples.get((src, dst), []),
            })
            node_degree[src] += ok_c + bad_c * 4
            node_degree[dst] += ok_c + bad_c * 4

        # In "all" mode, focus on top 44 most-connected norms (plus any node with broken cross-law edges!)
        if mode == "all" and len(node_degree) > 44:
            broken_nodes = {u for (u, v) in edge_bad} | {v for (u, v) in edge_bad}
            top_nodes = {k for k, _ in node_degree.most_common(44)} | broken_nodes
            edges = [e for e in edges if e["source"] in top_nodes and e["target"] in top_nodes]
            kept = {e["source"] for e in edges} | {e["target"] for e in edges}
        else:
            kept = {e["source"] for e in edges} | {e["target"] for e in edges}

        nodes = []
        for slug in sorted(kept):
            if slug in self.norm_by_slug:
                m = self.norm_by_slug[slug]
                nodes.append({
                    "id": slug,
                    "label": m["short_name"],
                    "title": m["title"],
                    "kind": m["kind"],
                    "year": m.get("year"),
                    "provisions": m["stats"]["total_provisions"],
                    "proved_refs": m.get("proved_refs", 0),
                    "faults": m.get("fault_count", 0),
                    "degree": node_degree[slug],
                    "is_ghost": False,
                    "url": m.get("camara_html_url", ""),
                })
            elif slug in inactive_meta:
                g = inactive_meta[slug]
                nodes.append({
                    "id": slug,
                    "label": g["short_name"],
                    "title": f"Norma revogada ainda citada por leis vigentes",
                    "kind": "revogada",
                    "year": g["year"],
                    "provisions": 0,
                    "proved_refs": 0,
                    "faults": sum(edge_bad[(s, slug)] for (s, d) in edge_bad if d == slug),
                    "degree": node_degree[slug],
                    "is_ghost": True,
                    "url": "",
                })

        return {"mode": mode, "nodes": nodes, "edges": edges}

    def get_article(self, slug: str, art_id: str) -> dict | None:
        provs = self.norm_provs.get(slug)
        if provs is None:
            return None
        prefix = art_id
        matched = [
            {
                "path": p["path"],
                "level": p["level"],
                "status": p["status"],
                "text": p["text"],
                "clean_text": p["clean_text"],
            }
            for p in provs
            if p["path"] == prefix or p["path"].startswith(prefix + "/")
        ]
        if not matched:
            return None
        meta = self.norm_by_slug.get(slug, {})
        return {
            "slug": slug,
            "short_name": meta.get("short_name", slug),
            "art_id": art_id,
            "url": meta.get("camara_html_url", ""),
            "provisions": matched,
        }

    def simulate_patch(self, slug: str, path: str, op: str) -> dict:
        """Simulate revogar / vetar / renumerarParUnico across ALL loaded federal norms in real time."""
        if slug not in self.norm_by_slug:
            return {"error": f"Norma '{slug}' não encontrada no corpus."}

        st_map = {p["path"]: p["status"] for p in self.norm_provs[slug]}
        if path not in st_map and op != "inserir":
            return {"error": f"Dispositivo '{path}' não existe em {slug}."}

        findings = []
        if op == "inserir":
            if path in st_map:
                findings.append({
                    "kind": "duplicateDesignation",
                    "citing_norm": slug,
                    "citing_short": self.norm_by_slug[slug]["short_name"],
                    "citing_path": path,
                    "target_path": path,
                    "phrase": path,
                    "message": f"Inserir '{path}' cria duplicidade LC 95: já existe em {self.norm_by_slug[slug]['short_name']}.",
                    "quote": self.prov_lookup.get((slug, path), {}).get("text", "")[:240],
                })
        elif op in ("revogar", "vetar"):
            # Any incoming ref targeting `path` OR any descendant `path/...` breaks!
            label = "REVOGADO" if op == "revogar" else "VETADO"
            fkind = "collateralRefToRevogado" if op == "revogar" else "collateralRefToVetado"
            for (t_norm, t_path), rlist in self.incoming_refs.items():
                if t_norm == slug and (t_path == path or t_path.startswith(path + "/")):
                    for r in rlist:
                        # Skip if citing provision itself is being revoked/vetoed
                        if r["citing_norm"] == slug and (r["citing_path"] == path or r["citing_path"].startswith(path + "/")):
                            continue
                        c_meta = self.norm_by_slug.get(r["citing_norm"], {})
                        c_prov = self.prov_lookup.get((r["citing_norm"], r["citing_path"]), {})
                        findings.append({
                            "kind": fkind,
                            "citing_norm": r["citing_norm"],
                            "citing_short": c_meta.get("short_name", r["citing_norm"]),
                            "citing_path": r["citing_path"],
                            "target_path": t_path,
                            "phrase": r["phrase"],
                            "cross_law": r["citing_norm"] != slug,
                            "message": f"{c_meta.get('short_name', r['citing_norm'])} ({r['citing_path']}) cita '{r['phrase']}' ({t_path}), que ficaria {label}.",
                            "quote": c_prov.get("clean_text", "")[:260],
                        })
        elif op == "renumerarParUnico":
            paru_prefix = path if path.endswith("/paru") else f"{path}/paru"
            if paru_prefix not in st_map:
                return {"error": f"'{paru_prefix}' não existe em {slug}. Escolha um artigo com Parágrafo único."}
            for (t_norm, t_path), rlist in self.incoming_refs.items():
                if t_norm == slug and (t_path == paru_prefix or t_path.startswith(paru_prefix + "/")):
                    for r in rlist:
                        c_meta = self.norm_by_slug.get(r["citing_norm"], {})
                        c_prov = self.prov_lookup.get((r["citing_norm"], r["citing_path"]), {})
                        swapped = t_path.replace("/paru", "/par1")
                        findings.append({
                            "kind": "collateralParUnicoBroken",
                            "citing_norm": r["citing_norm"],
                            "citing_short": c_meta.get("short_name", r["citing_norm"]),
                            "citing_path": r["citing_path"],
                            "target_path": t_path,
                            "phrase": r["phrase"],
                            "cross_law": r["citing_norm"] != slug,
                            "message": f"{c_meta.get('short_name', r['citing_norm'])} ({r['citing_path']}) cita '{r['phrase']}', que seria renumerado para '{swapped}'.",
                            "quote": c_prov.get("clean_text", "")[:260],
                        })

        # Deduplicate by (citing_norm, citing_path, target_path)
        uniq = {(x["citing_norm"], x["citing_path"], x["target_path"]): x for x in findings}
        out_list = list(uniq.values())
        return {
            "norm": slug,
            "short_name": self.norm_by_slug[slug]["short_name"],
            "path": path,
            "op": op,
            "passed": len(out_list) == 0,
            "affected_norms": len({x["citing_norm"] for x in out_list}),
            "findings_count": len(out_list),
            "findings": out_list[:80],
        }


STORE = DataStore()


class Handler(BaseHTTPRequestHandler):
    def log_message(self, fmt: str, *args) -> None:
        pass  # keep terminal clean

    def _send_json(self, obj: dict | list, status: int = 200) -> None:
        raw = json.dumps(obj, ensure_ascii=False).encode("utf-8")
        self.send_response(status)
        self.send_header("Content-Type", "application/json; charset=utf-8")
        self.send_header("Content-Length", str(len(raw)))
        self.send_header("Cache-Control", "no-cache")
        self.end_headers()
        self.wfile.write(raw)

    def _send_file(self, path: Path) -> None:
        if not path.exists() or not path.is_file():
            self.send_error(404)
            return
        mime, _ = mimetypes.guess_type(str(path))
        ctype = mime or "application/octet-stream"
        if ctype.startswith(("text/", "application/javascript", "application/json", "image/svg")):
            ctype += "; charset=utf-8"
        data = path.read_bytes()
        self.send_response(200)
        self.send_header("Content-Type", ctype)
        self.send_header("Content-Length", str(len(data)))
        self.end_headers()
        self.wfile.write(data)

    def do_GET(self) -> None:
        parsed = urllib.parse.urlparse(self.path)
        p = parsed.path
        qs = urllib.parse.parse_qs(parsed.query)

        if p == "/api/overview":
            ver_counts = Counter(f["verification"] for f in STORE.unified_faults)
            kind_counts = Counter(f["kind"] for f in STORE.unified_faults)
            sev_counts = Counter(f["severity"] for f in STORE.unified_faults)
            tier_counts = Counter(f.get("verified_tier", "tier_2_corpus") for f in STORE.unified_faults)
            self._send_json({
                "fetched_at": STORE.manifest.get("fetched_at"),
                "norms_count": len(STORE.norms_meta),
                "total_provisions": STORE.summary.get("total_provisions", 0),
                "refs_proved_vigente": STORE.summary.get("refs_resolved_vigente", 0),
                "refs_cross_norm_vigente": STORE.summary.get("refs_cross_norm_vigente", 0),
                "faults_total": len(STORE.unified_faults),
                "tier_1_count": tier_counts.get("tier_1_public", 0),
                "tier_2_count": tier_counts.get("tier_2_corpus", 0),
                "by_verification": dict(ver_counts),
                "by_kind": dict(kind_counts),
                "by_severity": dict(sev_counts),
                "definitions_count": len(STORE.definitions),
                "def_collisions_count": len(STORE.def_collisions),
                "semantic_summary": STORE.semantic_summary,
                "lean_version": "Lean 4.36.0 (zero sorryAx, zero native_decide)",
            })
            return

        if p == "/api/showcase":
            self._send_json({"items": STORE.get_showcase()})
            return

        if p == "/api/faults":
            q = (qs.get("q", [""])[0]).strip().lower()
            ver = qs.get("verification", [""])[0]
            kind = qs.get("kind", [""])[0]
            norm = qs.get("norm", [""])[0]
            sev = qs.get("severity", [""])[0]
            tier = qs.get("tier", [""])[0]

            out = STORE.unified_faults
            if tier:
                out = [f for f in out if f.get("verified_tier") == tier]
            if ver:
                out = [f for f in out if f["verification"] == ver]
            if kind:
                out = [f for f in out if f["kind"] == kind]
            if norm:
                out = [f for f in out if f["citing_norm"] == norm or f["target_norm"] == norm]
            if sev:
                out = [f for f in out if f["severity"] == sev]
            if q:
                out = [
                    f for f in out
                    if q in f["title"].lower()
                    or q in f["detail"].lower()
                    or q in f["quote"].lower()
                    or q in f["citing_short"].lower()
                    or q in f["citing_path"].lower()
                    or q in f["target_path"].lower()
                    or q in f["phrase"].lower()
                    or q in f.get("introduced_by", "").lower()
                ]
            self._send_json({"total": len(out), "items": out})
            return

        if p == "/api/norms":
            self._send_json({"total": len(STORE.norms_meta), "items": STORE.norms_meta})
            return

        m_paths = re.match(r"^/api/norms/([a-zA-Z0-9_]+)/paths$", p)
        if m_paths:
            slug = m_paths.group(1)
            q = (qs.get("q", [""])[0]).strip().lower()
            provs = STORE.norm_provs.get(slug, [])
            # Rank paths by incoming citation count so users immediately see the highest-impact articles!
            scored = []
            for pr in provs:
                if pr["status"] != "vigente":
                    continue
                if q and q not in pr["path"].lower() and q not in pr["clean_text"].lower():
                    continue
                in_cnt = len(STORE.incoming_refs.get((slug, pr["path"]), []))
                scored.append({
                    "path": pr["path"],
                    "level": pr["level"],
                    "incoming_refs": in_cnt,
                    "preview": pr["clean_text"][:140],
                })
            scored.sort(key=lambda x: (-x["incoming_refs"], x["path"]))
            self._send_json({"slug": slug, "items": scored[:60]})
            return

        if p == "/api/definitions":
            self._send_json({
                "total_definitions": len(STORE.definitions),
                "collisions": STORE.def_collisions,
            })
            return

        if p == "/api/graph":
            mode = (qs.get("mode", ["all"])[0]).strip()
            self._send_json(STORE.build_graph(mode))
            return

        if p == "/api/analytics":
            top_norms = sorted(STORE.norms_meta, key=lambda x: -x.get("fault_count", 0))[:12]
            ghost_cnt = sum(1 for f in STORE.unified_faults if f["target_norm"].startswith("inactive_"))
            veto_cnt = sum(1 for f in STORE.unified_faults if f.get("target_status") == "vetado")
            tax_cnt = sum(1 for f in STORE.unified_faults if f["citing_norm"] in ("lc214_2025", "lc227_2026"))
            stf_total_cnt = sum(1 for f in STORE.unified_faults if f["kind"] == "heldUnconstitutional")
            stf_partial_cnt = sum(1 for f in STORE.unified_faults if f["kind"] == "heldUnconstitutionalPartial")
            cf_cnt = sum(1 for f in STORE.unified_faults if f["citing_norm"] == "cf88")
            dec_cnt = sum(1 for f in STORE.unified_faults if f["citing_norm"].startswith("dec"))
            self._send_json({
                "top_norms": [
                    {"slug": n["slug"], "short_name": n["short_name"], "faults": n.get("fault_count", 0), "provisions": n["stats"]["total_provisions"]}
                    for n in top_norms if n.get("fault_count", 0) > 0
                ],
                "blame": STORE.blame_ranking,
                "highlights": {
                    "tax_reform": tax_cnt,
                    "stf_total": stf_total_cnt,
                    "stf_partial": stf_partial_cnt,
                    "cf88": cf_cnt,
                    "veto_broken": veto_cnt,
                    "ghost_laws": ghost_cnt,
                    "decrees": dec_cnt,
                },
            })
            return

        if p == "/api/watchdog":
            self._send_json(STORE.watchdog)
            return

        m_em = re.match(r"^/api/emenda/([A-Za-z0-9_-]+)$", p)
        if m_em:
            cid = m_em.group(1)
            flt = STORE.fault_by_id.get(cid)
            if not flt:
                self._send_json({"error": "Achado não encontrado."}, status=404)
                return
            nm = STORE.norm_by_slug.get(flt["citing_norm"], {})
            prov = STORE.prov_lookup.get((flt["citing_norm"], flt["citing_path"]))
            self._send_json(emenda_gen.generate_emenda(flt, nm, prov))
            return

        m_card = re.match(r"^/api/card/([A-Za-z0-9_-]+)\.svg$", p)
        if m_card:
            cid = m_card.group(1)
            flt = STORE.fault_by_id.get(cid)
            if not flt:
                self.send_error(404)
                return
            svg = render_cards.render_svg_card(flt).encode("utf-8")
            self.send_response(200)
            self.send_header("Content-Type", "image/svg+xml; charset=utf-8")
            self.send_header("Content-Length", str(len(svg)))
            self.end_headers()
            self.wfile.write(svg)
            return

        m_err = re.match(r"^/erro/([A-Za-z0-9_-]+)/?$", p)
        if m_err:
            cid = m_err.group(1)
            flt = STORE.fault_by_id.get(cid)
            if not flt:
                self.send_error(404)
                return
            nm = STORE.norm_by_slug.get(flt["citing_norm"], {})
            prov = STORE.prov_lookup.get((flt["citing_norm"], flt["citing_path"]))
            host = self.headers.get("Host", "127.0.0.1:4888")
            html_bytes = render_cards.render_permalink_html(flt, nm, prov, base_url=f"http://{host}").encode("utf-8")
            self.send_response(200)
            self.send_header("Content-Type", "text/html; charset=utf-8")
            self.send_header("Content-Length", str(len(html_bytes)))
            self.end_headers()
            self.wfile.write(html_bytes)
            return

        if p in ("/dossie", "/dossie/"):
            self._send_file(WEB_DIR / "dossie.html")
            return

        m_art = re.match(r"^/api/norms/([a-zA-Z0-9_]+)/article/(.+)$", p)
        if m_art:
            slug = m_art.group(1)
            art_id = urllib.parse.unquote(m_art.group(2))
            art_data = STORE.get_article(slug, art_id)
            if art_data is None:
                self._send_json({"error": f"Artigo '{art_id}' não encontrado em {slug}."}, status=404)
            else:
                self._send_json(art_data)
            return

        if p == "/api/presets":
            self._send_json({
                "simulator_presets": [
                    {
                        "label": "Reforma Tributária — Revogar art. 57, § 4º (LC 214/2025)",
                        "desc": "Simula a revogação feita pela LC 227/2026 que quebrou o art. 252, § 7º.",
                        "slug": "lc214_2025", "path": "art57", "op": "revogar",
                    },
                    {
                        "label": "Constituição Federal — Revogar art. 156-A (IBS)",
                        "desc": "Veja quantos dispositivos na CF/88, LC 214 e LC 227 dependem do art. 156-A.",
                        "slug": "cf88", "path": "art156-A", "op": "revogar",
                    },
                    {
                        "label": "Nova Lei de Licitações — Vetar art. 6º (Definições)",
                        "desc": "Simula o raio de explosão de vetar o artigo de definições da Lei 14.133/2021.",
                        "slug": "lei14133_2021", "path": "art6", "op": "vetar",
                    },
                    {
                        "label": "Código Civil — Renumerar parágrafo único do art. 927",
                        "desc": "Testa a renumeração de 'parágrafo único' → '§ 1º' na responsabilidade civil.",
                        "slug": "lei10406_2002", "path": "art927/paru", "op": "renumerarParUnico",
                    },
                ],
                "live_bill_presets": [
                    {"label": "PLP 73/2025 (LRF — Agências Reguladoras)", "sigla": "PLP", "numero": "73", "ano": "2025"},
                    {"label": "PL 6153/2026 (Código Penal — Art. 181)", "sigla": "PL", "numero": "6153", "ano": "2026"},
                    {"label": "PL 6151/2026 (Código Penal — Prescrição)", "sigla": "PL", "numero": "6151", "ano": "2026"},
                ],
            })
            return

        if p == "/api/reload":
            STORE.reload()
            self._send_json({"reloaded": True, "norms": len(STORE.norms_meta), "faults": len(STORE.unified_faults)})
            return

        # Static web files
        if p == "/" or p == "":
            self._send_file(WEB_DIR / "index.html")
            return
        target = (WEB_DIR / p.lstrip("/")).resolve()
        if str(target).startswith(str(WEB_DIR.resolve())) and target.exists():
            self._send_file(target)
        else:
            self._send_file(WEB_DIR / "index.html")

    def do_POST(self) -> None:
        parsed = urllib.parse.urlparse(self.path)
        length = int(self.headers.get("Content-Length", "0"))
        body = json.loads(self.rfile.read(length).decode("utf-8")) if length > 0 else {}

        if parsed.path == "/api/simulate":
            slug = body.get("slug", "")
            path = body.get("path", "")
            op = body.get("op", "revogar")
            res = STORE.simulate_patch(slug, path, op)
            self._send_json(res, status=200 if "error" not in res else 400)
            return

        if parsed.path == "/api/lint-bill":
            sigla = (body.get("sigla") or "").strip().upper()
            numero = re.sub(r"\D", "", str(body.get("numero") or ""))
            ano = re.sub(r"\D", "", str(body.get("ano") or ""))
            custom_text = (body.get("text") or "").strip()

            try:
                if custom_text:
                    bill_label = "TextoCustom"
                    detail = {"id": "custom", "ementa": "Texto de projeto/emenda enviado manualmente."}
                    bill_text = custom_text
                else:
                    if not (sigla and numero and ano):
                        self._send_json({"error": "Informe sigla (PL/PLP/PEC), número e ano."}, status=400)
                        return
                    bill_label = f"{sigla}_{numero}_{ano}"
                    detail, bill_text = lint_bill.fetch_camara_bill(sigla, numero, ano)

                targets = lint_bill.detect_target_norms(bill_text, STORE.reg, sigla=(sigla or ""))
                reports = []
                for t in targets:
                    slug = t["slug"]
                    nd = json.loads((NORMS_DIR / f"{slug}.json").read_text(encoding="utf-8"))
                    existing_paths = {pr["path"] for pr in nd["provisions"]}
                    ops = lint_bill.extract_amend_ops(bill_text, t, existing_paths)
                    mod_path, lean_out = lint_bill.run_lean_lint(bill_label, slug, nd, ops, STORE.refs)
                    passed = lean_out.strip() == "[]"
                    reports.append({
                        "target_slug": slug,
                        "target_short": t["short_name"],
                        "ops": [{"kind": k, "path": pt, "context": ctx} for (k, pt, ctx) in ops],
                        "lean_module": str(mod_path.relative_to(ROOT)),
                        "lean_output": lean_out,
                        "passed": passed,
                    })
                self._send_json({
                    "bill_label": bill_label,
                    "camara_id": detail.get("id"),
                    "ementa": detail.get("ementa", ""),
                    "url_inteiro_teor": detail.get("urlInteiroTeor", ""),
                    "chars_extracted": len(bill_text),
                    "targets_detected": len(targets),
                    "reports": reports,
                })
            except Exception as e:
                self._send_json({"error": str(e)}, status=500)
            return

        self.send_error(404)


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--host", default="127.0.0.1")
    ap.add_argument("--port", type=int, default=8765)
    args = ap.parse_args()

    server = ThreadingHTTPServer((args.host, args.port), Handler)
    print(f"CompilaLei UI running at http://{args.host}:{args.port}")
    print(f"Loaded {len(STORE.norms_meta)} norms, {len(STORE.unified_faults)} faults, {len(STORE.definitions)} definitions.")
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        print("\nShutting down.")


if __name__ == "__main__":
    main()
