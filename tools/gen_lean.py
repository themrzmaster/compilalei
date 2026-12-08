#!/usr/bin/env python3
"""Generate per-Artigo Lean 4 modules across all loaded norms, inactive external norms,
proved cross-references, proved fault certificates (including STF unconstitutionality
holdings), and Layer 3 statutory definition rules with kernel-verified Coverage.

Usage:
    python3 tools/gen_lean.py
"""
from __future__ import annotations

import json
import re
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
REGISTRY_PATH = ROOT / "registry" / "norms.json"
NORMS_DIR = ROOT / "build" / "norms"
BUILD_DIR = ROOT / "build"
LEAN_NORMS_DIR = ROOT / "BrLaw" / "Norms"
LEAN_FAULTS_DIR = ROOT / "BrLaw" / "Faults"
LEAN_RULES_DIR = ROOT / "BrLaw" / "Rules"

KIND_MAP = {
    "cf": ".cf", "ec": ".ec", "lc": ".lc", "lei": ".lei",
    "dl": ".dl", "mp": ".mp", "decreto": ".decreto",
    "resolucao": ".resolucao", "in_rfb": ".inRfb",
}

STATUS_MAP = {
    "vigente": ".vigente", "revogado": ".revogado", "vetado": ".vetado",
    "caduco": ".caduco", "inconstitucional": ".inconstitucional",
    "inconstitucionalParcial": ".inconstitucionalParcial",
    "naoRecepcionado": ".naoRecepcionado", "suspenso": ".suspenso",
    "vacatioLegis": ".vacatioLegis", "desconhecido": ".desconhecido",
}

FAULT_KIND_MAP = {
    "danglingRef": ".danglingRef",
    "refToInactive": ".refToInactive",
    "parUnicoVsPar1": ".parUnicoVsPar1",
    "duplicateDesignation": ".duplicateDesignation",
    "heldUnconstitutional": ".heldUnconstitutional",
    "heldUnconstitutionalPartial": ".heldUnconstitutionalPartial",
}


def lean_str(s: str) -> str:
    escaped = (
        s.replace("\\", "\\\\")
        .replace('"', '\\"')
        .replace("\n", "\\n")
        .replace("\r", "")
        .replace("\t", " ")
    )
    return f'"{escaped}"'


def split_art_sub(full_path: str) -> tuple[str, str]:
    if not full_path:
        return "", ""
    parts = full_path.split("/")
    if parts[0] in ("adct", "dl_intro", "dec_intro"):
        art_id = "/".join(parts[:2])
        rel = "/".join(parts[2:])
        return art_id, rel
    return parts[0], "/".join(parts[1:])


def art_lean_ident(art_id: str) -> str:
    return re.sub(r"[^A-Za-z0-9_]", "_", art_id)


def main() -> None:
    LEAN_NORMS_DIR.mkdir(parents=True, exist_ok=True)
    LEAN_FAULTS_DIR.mkdir(parents=True, exist_ok=True)
    LEAN_RULES_DIR.mkdir(parents=True, exist_ok=True)

    # Clean stale generated norm files
    for old in LEAN_NORMS_DIR.glob("*.lean"):
        old.unlink()

    reg = json.loads(REGISTRY_PATH.read_text(encoding="utf-8"))
    norms: dict[str, dict] = {}
    mod_by_slug: dict[str, str] = {}
    arts_by_norm: dict[str, dict[str, dict]] = {}
    sub_vig_idx: dict[str, dict[str, dict[str, int]]] = {}
    sub_any_idx: dict[str, dict[str, dict[str, int]]] = {}

    for nm in reg["norms"]:
        slug = nm["slug"]
        npath = NORMS_DIR / f"{slug}.json"
        if not npath.exists():
            continue
        mod = nm["lean_module"]
        mod_by_slug[slug] = mod
        nd = json.loads(npath.read_text(encoding="utf-8"))
        norms[slug] = nd

        art_map: dict[str, dict] = {}
        art_occ: Counter = Counter()
        for p in nd["provisions"]:
            art_id, rel = split_art_sub(p["path"])
            if rel == "":
                art_occ[art_id] += 1
                if art_id not in art_map:
                    art_map[art_id] = {"id": art_id, "status": p["status"], "subs": [], "occurrences": 1}
                else:
                    art_map[art_id]["occurrences"] = art_occ[art_id]
                    if p["status"] in ("vigente", "inconstitucionalParcial"):
                        art_map[art_id]["status"] = p["status"]
            else:
                if art_id not in art_map:
                    art_map[art_id] = {"id": art_id, "status": "vigente", "subs": [], "occurrences": 1}
                art_map[art_id]["subs"].append((rel, p["status"]))

        arts_by_norm[slug] = art_map
        sub_vig_idx[slug] = {}
        sub_any_idx[slug] = {}
        for aid, ainfo in art_map.items():
            vmap: dict[str, int] = {}
            amap: dict[str, int] = {}
            for i, (rel, st) in enumerate(ainfo["subs"]):
                amap.setdefault(rel, i)
                if st in ("vigente", "inconstitucionalParcial") and rel not in vmap:
                    vmap[rel] = i
            sub_vig_idx[slug][aid] = vmap
            sub_any_idx[slug][aid] = amap

    # Build InactiveNorms module (Lei 8.666/93, CPC/73, CC/16, DL 7.661/45, etc.)
    inactive_defs: dict[str, dict] = {}
    ilines = [
        "import BrLaw.Kernel.Basic",
        "",
        "/-! Known repealed landmark Brazilian federal statutes (for formal `refToInactive` proofs). -/",
        "",
        "namespace BrLaw.Norms.Inactive",
        "",
    ]
    for inm in reg.get("known_inactive_norms", []):
        islug = f"inactive_{inm['kind']}{inm['number']}_{inm['year']}"
        inactive_defs[islug] = inm
        k_ctor = KIND_MAP.get(inm["kind"], ".lei")
        s_ctor = STATUS_MAP.get(inm["status"], ".revogado")
        ilines += [
            f"def {islug} : Art :=",
            f"  {{ norma := {lean_str(islug)}, urn := {lean_str(inm['urn'])}, kind := {k_ctor}, id := \"\", status := {s_ctor}, subs := [] }}",
            "",
        ]
    ilines.append("end BrLaw.Norms.Inactive\n")
    (LEAN_NORMS_DIR / "Inactive.lean").write_text("\n".join(ilines), encoding="utf-8")

    # Load refs & faults
    refs_by_norm: dict[str, list[dict]] = defaultdict(list)
    for line in (BUILD_DIR / "refs.jsonl").read_text(encoding="utf-8").splitlines():
        if not line.strip():
            continue
        r = json.loads(line)
        if r["resolved"] and r["target_norm"] in norms:
            refs_by_norm[r["citing_norm"]].append(r)

    faults = [
        json.loads(line)
        for line in (BUILD_DIR / "faults.jsonl").read_text(encoding="utf-8").splitlines()
        if line.strip() and json.loads(line).get("proved_eligible")
    ]

    # 1. Structure modules (BrLaw/Norms/<Mod>.lean)
    total_arts = 0
    for slug, nd in norms.items():
        mod = mod_by_slug[slug]
        art_map = arts_by_norm[slug]
        total_arts += len(art_map)
        kind_ctor = KIND_MAP.get(nd["kind"], ".lei")
        lines = [
            "import BrLaw.Kernel.Basic",
            "",
            f"/-! Official compiled per-article structure of {nd['short_name']} ({nd['urn']}).",
            f"    Articles/Annexes: {len(art_map)}, total provisions: {len(nd['provisions'])}. -/",
            "",
            f"namespace BrLaw.Norms.{mod}",
            "",
        ]
        for aid, ainfo in art_map.items():
            ident = art_lean_ident(aid)
            st_ctor = STATUS_MAP.get(ainfo["status"], ".desconhecido")
            subs = ainfo["subs"]
            lines.append(f"def {ident} : Art :=")
            lines.append(
                f"  {{ norma := {lean_str(slug)}, urn := {lean_str(nd['urn'])}, kind := {kind_ctor}, "
                f"id := {lean_str(aid)}, status := {st_ctor},"
            )
            if not subs:
                lines.append("    subs := [] }")
            else:
                lines.append("    subs := [")
                for j, (rel, sst) in enumerate(subs):
                    comma = "," if j + 1 < len(subs) else ""
                    lines.append(f"      ({lean_str(rel)}, {STATUS_MAP.get(sst, '.desconhecido')}){comma}")
                lines.append("    ] }")
            lines.append("")
        lines.append(f"end BrLaw.Norms.{mod}\n")
        (LEAN_NORMS_DIR / f"{mod}.lean").write_text("\n".join(lines), encoding="utf-8")

    # 2. Reference proof modules (BrLaw/Norms/<Mod>Refs.lean)
    total_proved_refs = 0
    for slug, nd in norms.items():
        mod = mod_by_slug[slug]
        rlist = refs_by_norm.get(slug, [])
        needed_mods = sorted({mod} | {mod_by_slug[r["target_norm"]] for r in rlist})
        lines = ["import BrLaw.Kernel.Basic"] + [f"import BrLaw.Norms.{m}" for m in needed_mods] + [
            "",
            f"/-! Cross-references from {nd['short_name']}, each proved `.vigente` by Lean's kernel. -/",
            "",
            f"namespace BrLaw.Norms.{mod}Refs",
            "",
        ]
        chunk_size = 150
        chunk_count = 0
        for ci in range(0, len(rlist), chunk_size):
            chunk = rlist[ci : ci + chunk_size]
            cname = f"refs_{chunk_count}"
            chunk_count += 1
            lines.append(f"def {cname} : List Ref := [")
            for j, r in enumerate(chunk):
                c_slug, c_path = r["citing_norm"], r["citing_path"]
                t_slug, t_path = r["target_norm"], r["target_path"]
                c_mod, t_mod = mod_by_slug[c_slug], mod_by_slug[t_slug]
                c_aid, c_rel = split_art_sub(c_path)
                t_aid, t_rel = split_art_sub(t_path)
                c_idx_s = "none" if c_rel == "" else f"some {sub_vig_idx[c_slug][c_aid][c_rel]}"
                t_idx_s = "none" if t_rel == "" else f"some {sub_vig_idx[t_slug][t_aid][t_rel]}"
                comma = "," if j + 1 < len(chunk) else ""
                lines.append(
                    f"  {{ citing := {{ art := BrLaw.Norms.{c_mod}.{art_lean_ident(c_aid)}, path := {lean_str(c_rel)}, idx := {c_idx_s} }}, "
                    f"target := {{ art := BrLaw.Norms.{t_mod}.{art_lean_ident(t_aid)}, path := {lean_str(t_rel)}, idx := {t_idx_s} }}, "
                    f"phrase := {lean_str(r['phrase'])} }}{comma}"
                )
            lines.append("]")
            lines.append("")
            lines.append(f"theorem {cname}_ok : {cname}.all Ref.ok = true := by decide")
            lines.append("")
            total_proved_refs += len(chunk)

        if chunk_count == 0:
            lines.append("def refs_0 : List Ref := []")
            lines.append("theorem refs_0_ok : refs_0.all Ref.ok = true := by decide")
            lines.append("")
        lines.append(f"end BrLaw.Norms.{mod}Refs\n")
        (LEAN_NORMS_DIR / f"{mod}Refs.lean").write_text("\n".join(lines), encoding="utf-8")

    # 3. Proved Fault Certificates (BrLaw/Faults/Proved.lean)
    all_mods = sorted(mod_by_slug.values())
    flines = (
        ["import BrLaw.Kernel.Basic", "import BrLaw.Kernel.Fault", "import BrLaw.Norms.Inactive"]
        + [f"import BrLaw.Norms.{m}" for m in all_mods]
        + [
            "",
            "/-! Proved structural, cross-reference, and STF unconstitutionality fault certificates.",
            "    Every fault below carries a kernel-verified certificate (`Fault.holds = true`). -/",
            "",
            "namespace BrLaw.Faults.Proved",
            "",
        ]
    )

    fault_defs: list[str] = []
    for k, f in enumerate(faults):
        c_slug, t_slug = f["citing_norm"], f["target_norm"]
        if c_slug not in norms:
            continue
        c_mod = mod_by_slug[c_slug]
        c_aid, c_rel = split_art_sub(f["citing_path"])
        if c_aid not in arts_by_norm[c_slug]:
            continue

        # Target can be either a loaded norm's Art or an Inactive external norm
        if t_slug in inactive_defs:
            target_art_expr = f"BrLaw.Norms.Inactive.{t_slug}"
            t_aid, t_rel = "", ""
            t_in_loaded = False
        elif t_slug in norms:
            t_mod = mod_by_slug[t_slug]
            t_aid, t_rel = split_art_sub(f["target_path"])
            if t_aid not in arts_by_norm[t_slug]:
                continue
            target_art_expr = f"BrLaw.Norms.{t_mod}.{art_lean_ident(t_aid)}"
            t_in_loaded = True
        else:
            continue

        c_idx_s = (
            "none"
            if c_rel == ""
            else f"some {sub_vig_idx[c_slug][c_aid].get(c_rel, sub_any_idx[c_slug][c_aid].get(c_rel, 0))}"
        )
        fk_ctor = FAULT_KIND_MAP.get(f["kind"])
        if not fk_ctor:
            continue

        witness_idx_expr = "none"
        witness_sub = ""
        dup_count_expr = "none"

        if f["kind"] == "refToInactive" and t_in_loaded and t_rel != "":
            w_idx = sub_any_idx[t_slug][t_aid].get(t_rel)
            if w_idx is None:
                continue
            witness_idx_expr = f"some {w_idx}"
            witness_sub = t_rel
        elif f["kind"] in ("heldUnconstitutional", "heldUnconstitutionalPartial") and t_in_loaded and t_rel != "":
            w_idx = sub_any_idx[t_slug][t_aid].get(t_rel)
            if w_idx is None:
                continue
            witness_idx_expr = f"some {w_idx}"
            witness_sub = t_rel
        elif f["kind"] == "parUnicoVsPar1" and t_in_loaded:
            parts = t_rel.split("/")
            swapped = "/".join("par1" if s == "paru" else ("paru" if s == "par1" else s) for s in parts)
            w_idx = sub_any_idx[t_slug][t_aid].get(swapped)
            if w_idx is None:
                continue
            witness_idx_expr = f"some {w_idx}"
            witness_sub = swapped
        elif f["kind"] == "duplicateDesignation" and t_in_loaded and t_rel == "":
            dup_count_expr = f"some {arts_by_norm[t_slug][t_aid]['occurrences']}"

        fname = f"fault_{k:03d}_{f['cid']}"
        fault_defs.append(fname)
        flines += [
            f"def {fname} : Fault :=",
            f"  {{ cid := {lean_str(f['cid'])}",
            f"    kind := {fk_ctor}",
            f"    citing := {{ art := BrLaw.Norms.{c_mod}.{art_lean_ident(c_aid)}, path := {lean_str(c_rel)}, idx := {c_idx_s} }}",
            f"    targetArt := {target_art_expr}",
            f"    targetSub := {lean_str(t_rel)}",
            f"    witnessIdx := {witness_idx_expr}",
            f"    witnessSub := {lean_str(witness_sub)}",
            f"    dupCount := {dup_count_expr}",
            f"    phrase := {lean_str(f['phrase'])}",
            f"    detail := {lean_str(f['detail'][:220])}",
            f"    quote := {lean_str(f['quote'][:200])}",
            "  }",
            "",
            f"theorem {fname}_holds : {fname}.holds = true := by decide",
            "",
        ]

    # Chunk allFaults_hold if > 80 faults
    chunk_f_names: list[str] = []
    for ci in range(0, len(fault_defs), 60):
        ch = fault_defs[ci : ci + 60]
        cname = f"faultBatch_{ci // 60}"
        chunk_f_names.append(cname)
        flines += [
            f"def {cname} : List Fault := [",
            *[f"  {fn}{',' if i + 1 < len(ch) else ''}" for i, fn in enumerate(ch)],
            "]",
            f"theorem {cname}_hold : {cname}.all Fault.holds = true := by decide",
            "",
        ]

    flines += [
        f"def allFaults : List Fault := {' ++ '.join(chunk_f_names) if chunk_f_names else '[]'}",
        "",
        "theorem allFaults_hold : allFaults.all Fault.holds = true := by",
        "  simp [allFaults, List.all_append" + ("".join(f", {c}_hold" for c in chunk_f_names)) + "]",
        "",
        "end BrLaw.Faults.Proved\n",
    ]
    (LEAN_FAULTS_DIR / "Proved.lean").write_text("\n".join(flines), encoding="utf-8")

    # 4. Layer 3 Statutory Definition Rules with Kernel-Verified Coverage (BrLaw/Rules/Definitions.lean)
    defs_path = BUILD_DIR / "definitions.jsonl"
    def_items_by_art: dict[tuple[str, str], list[dict]] = defaultdict(list)
    if defs_path.exists():
        for line in defs_path.read_text(encoding="utf-8").splitlines():
            if not line.strip():
                continue
            d = json.loads(line)
            if d["norm"] in norms:
                aid, rel = split_art_sub(d["path"])
                if aid in arts_by_norm[d["norm"]]:
                    def_items_by_art[(d["norm"], aid)].append({**d, "rel": rel})

    needed_def_mods = sorted({mod_by_slug[s] for (s, _) in def_items_by_art})
    rlines = (
        ["import BrLaw.Kernel.Basic", "import BrLaw.Kernel.Norm"]
        + [f"import BrLaw.Norms.{m}" for m in needed_def_mods]
        + [
            "",
            "/-! Layer 3 statutory definition rules extracted across the corpus, each grounded",
            "    on an indexed subdivision and kernel-proved valid via `Coverage.ok = true`. -/",
            "",
            "namespace BrLaw.Rules.Definitions",
            "",
        ]
    )
    cov_names: list[str] = []
    total_def_rules = 0
    for idx_cov, ((slug, aid), items) in enumerate(sorted(def_items_by_art.items())):
        mod = mod_by_slug[slug]
        art_ident = art_lean_ident(aid)
        cname = f"cov_{idx_cov:03d}_{slug}_{art_ident}"
        cov_names.append(cname)
        rlines += [
            f"def {cname} : Coverage :=",
            f"  {{ art := BrLaw.Norms.{mod}.{art_ident}",
            "    items := [",
        ]
        for j, it in enumerate(items):
            rel = it["rel"]
            idx_expr = "none" if rel == "" else f"some {sub_vig_idx[slug][aid].get(rel, sub_any_idx[slug][aid].get(rel, 0))}"
            comma = "," if j + 1 < len(items) else ""
            rlines.append(
                f"      {{ loc := {{ art := BrLaw.Norms.{mod}.{art_ident}, path := {lean_str(rel)}, idx := {idx_expr} }}, "
                f"rules := [{{ kind := .definicao, who := {lean_str(it['term'])}, what := {lean_str(it['definition'][:180])}, "
                f"scope := {lean_str(it['short_name'])}, quote := {lean_str(it['quote'][:180])} }}] }}{comma}"
            )
            total_def_rules += 1
        rlines += [
            "    ] }",
            "",
            f"theorem {cname}_ok : {cname}.ok = true := by decide",
            "",
        ]
    rlines += [
        "def allDefinitionCoverages : List Coverage := [",
        *[f"  {cn}{',' if i + 1 < len(cov_names) else ''}" for i, cn in enumerate(cov_names)],
        "]",
        "",
        "theorem allDefinitionCoverages_ok : allDefinitionCoverages.all Coverage.ok = true := by",
        "  simp [allDefinitionCoverages" + ("".join(f", {c}_ok" for c in cov_names)) + "]",
        "",
        "end BrLaw.Rules.Definitions\n",
    ]
    (LEAN_RULES_DIR / "Definitions.lean").write_text("\n".join(rlines), encoding="utf-8")

    # 5. Root BrLaw.lean
    root_lines = [
        "import BrLaw.Kernel.Basic",
        "import BrLaw.Kernel.Fault",
        "import BrLaw.Kernel.Norm",
        "import BrLaw.Norms.Inactive",
    ]
    for m in all_mods:
        root_lines.append(f"import BrLaw.Norms.{m}")
        root_lines.append(f"import BrLaw.Norms.{m}Refs")
    root_lines.append("import BrLaw.Faults.Proved")
    root_lines.append("import BrLaw.Rules.Definitions")
    root_lines.append("")
    (ROOT / "BrLaw.lean").write_text("\n".join(root_lines), encoding="utf-8")

    print(
        f"[gen] Generated {len(norms)} norms ({total_arts:,} Art defs), "
        f"{total_proved_refs:,} proved refs, {len(fault_defs)} proved fault certificates, "
        f"and {total_def_rules} kernel-grounded Layer 3 definition rules."
    )


if __name__ == "__main__":
    main()
