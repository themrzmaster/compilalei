#!/usr/bin/env python3
"""Scaled cross-reference extractor, plural/range citation resolver, STF unconstitutionality
checker, and mechanical drafting analyzer for Brazilian federal norms.

Reads:
  registry/norms.json
  build/norms/<slug>.json
  build/stf_overlay.jsonl

Writes:
  build/refs.jsonl         (all extracted references, resolved across all loaded norms + inactive norms)
  build/faults.jsonl       (all proved-eligible & mechanical faults with exact quotes)
  build/summary.json       (counts and breakdown)

Usage:
    python3 tools/check_br.py
"""
from __future__ import annotations

import hashlib
import json
import re
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
REGISTRY_PATH = ROOT / "registry" / "norms.json"
NORMS_DIR = ROOT / "build" / "norms"
BUILD_DIR = ROOT / "build"
STF_OVERLAY_PATH = BUILD_DIR / "stf_overlay.jsonl"


# ---------- Roman helpers ----------

ROMAN_RE = re.compile(r"^M{0,3}(CM|CD|D?C{0,3})(XC|XL|L?X{0,3})(IX|IV|V?I{0,3})$")
ROMAN_VALS = {"I": 1, "V": 5, "X": 10, "L": 50, "C": 100, "D": 500, "M": 1000}


def roman_to_int(s: str) -> int | None:
    s = s.upper()
    if not s or not ROMAN_RE.match(s):
        return None
    total, prev = 0, 0
    for ch in reversed(s):
        v = ROMAN_VALS[ch]
        total += -v if v < prev else v
        prev = v
    return total


def int_to_roman(n: int) -> str:
    pairs = [
        (1000, "M"), (900, "CM"), (500, "D"), (400, "CD"),
        (100, "C"), (90, "XC"), (50, "L"), (40, "XL"),
        (10, "X"), (9, "IX"), (5, "V"), (4, "IV"), (1, "I"),
    ]
    out = []
    for val, sym in pairs:
        while n >= val:
            out.append(sym)
            n -= val
    return "".join(out)


# ---------- Portuguese number-word parser ----------

PT_UNITS = {
    "zero": 0, "um": 1, "uma": 1, "dois": 2, "duas": 2, "três": 3, "tres": 3,
    "quatro": 4, "cinco": 5, "seis": 6, "sete": 7, "oito": 8, "nove": 9,
    "dez": 10, "onze": 11, "doze": 12, "treze": 13, "quatorze": 14, "catorze": 14,
    "quinze": 15, "dezesseis": 16, "dezessete": 17, "dezoito": 18, "dezenove": 19,
}
PT_TENS = {
    "vinte": 20, "trinta": 30, "quarenta": 40, "cinquenta": 50, "cinqüenta": 50,
    "sessenta": 60, "setenta": 70, "oitenta": 80, "noventa": 90,
}
PT_HUNDREDS = {
    "cem": 100, "cento": 100, "duzentos": 200, "duzentas": 200,
    "trezentos": 300, "trezentas": 300, "quatrocentos": 400, "quatrocentas": 400,
    "quinhentos": 500, "quinhentas": 500, "seiscentos": 600, "seiscentas": 600,
    "setecentos": 700, "setecentas": 700, "oitocentos": 800, "oitocentas": 800,
    "novecentos": 900, "novecentas": 900,
}


def parse_pt_number(words: str) -> int | None:
    s = words.lower().strip()
    s = re.sub(r"\b(?:por\s+cento|reais|dias|meses|anos|horas|unidades|habitantes)\b.*$", "", s).strip()
    tokens = [t for t in re.split(r"[\s,]+", s) if t and t != "e"]
    if not tokens:
        return None
    total, cur = 0, 0
    for tok in tokens:
        if tok in PT_UNITS:
            cur += PT_UNITS[tok]
        elif tok in PT_TENS:
            cur += PT_TENS[tok]
        elif tok in PT_HUNDREDS:
            cur += PT_HUNDREDS[tok]
        elif tok == "mil":
            total += (cur if cur > 0 else 1) * 1000
            cur = 0
        else:
            return None
    return total + cur


# ---------- Citation regexes ----------

REPEAL_OR_HISTORICAL_RE = re.compile(
    r"^\s*(?:Ficam?\s+revogad[oa]s?|Revogam-se|Revoga-se|Acrescenta-se\s+[àa]\s+Lei|Ficam?\s+acrescid[oa]s?\s+[àa]\s+Lei)"
    r"|(?:na\s+reda[çc][ãa]o\s+(?:anterior|vigente\s+(?:at[ée]|em\s+\d{4}))"
    r"|refer[êe]ncia\s+expressa\s+[àa]\s+Lei"
    r"|passa\s+a\s+vigorar|passam\s+a\s+vigorar"
    r"|vig[êe]ncia\s+da\s+Lei\s+n[º°o.]?\s*(?:3\.071|5\.869|8\.666)"
    r"|sob\s+a\s+[ée]gide\s+da\s+Lei"
    r"|disposto\s+no\s+C[óo]digo\s+anterior"
    r"|anteriormente\s+vigente"
    r"|optar\s+por\s+licitar)",
    re.I,
)

EXT_NORM_AFTER_RE = re.compile(
    r"^\s*,?\s*(?:d[oa]s?\s+)?("
    r"Constitui[çc][ãa]o(?:\s+(?:de\s+19\d\d|anterior|Estadual|do\s+Estado|Federal|da\s+Rep[úu]blica))?"
    r"|Ato\s+das\s+Disposi[çc][õo]es\s+Constitucionais\s+Transit[óo]rias|ADC\s*T\b"
    r"|L\s*ei\s+Complementar\s+(?:n[º°o.]?\s*)?([\d.]+)(?:(?:\s*,\s*de\s+[^,;.]+?|\s*/\s*)(\d{4}))?"
    r"|L\s*ei\s+(?:n[º°o.]?\s*)?([\d.]+)(?:(?:\s*,\s*de\s+[^,;.]+?|\s*/\s*)(\d{4}))?"
    r"|Decreto\s*-\s*Lei\s+(?:n[º°o.]?\s*)?([\d.]+)(?:(?:\s*,\s*de\s+[^,;.]+?|\s*/\s*)(\d{4}))?"
    r"|Decreto\s+(?:n[º°o.]?\s*)?([\d.]+)(?:(?:\s*,\s*de\s+[^,;.]+?|\s*/\s*)(\d{4}))?"
    r"|C[óo]digo\s+(?:Civil\s+anterior|Civil|Penal|Tribut[áa]rio\s+Nacional|de\s+Processo\s+Civil|de\s+Processo\s+Penal|de\s+Defesa\s+do\s+Consumidor|Eleitoral|de\s+Tr[âa]nsito\s+Brasileiro|de\s+Tr[âa]nsito|Florestal)"
    r"|Consolida[çc][ãa]o\s+das\s+Leis\s+do\s+Trabalho|CLT\b"
    r"|Estatuto\s+da\s+Crian[çc]a\s+e\s+do\s+Adolescente|ECA\b"
    r"|Emenda\s+Constitucional\s+n[º°o.]?\s*(\d+)"
    r"|Medida\s+Provis[óo]ria\s+n[º°o.]?\s*([\d.]+)"
    r"|desta\s+Lei\s+Complementar|desta\s+Lei|desta\s+Constitui[çc][ãa]o|deste\s+C[óo]digo|desta\s+Consolida[çc][ãa]o|deste\s+Estatuto|deste\s+Decreto-Lei|deste\s+Ato(?:\s+das\s+Disposi[çc][õo]es\s+Constitucionais\s+Transit[óo]rias)?"
    r")",
    re.I,
)

ANY_EXTERNAL_LAW_AFTER_RE = re.compile(
    r"^\s*,?\s*(?:d[oa]s?\s+)?(?:L\s*eis?\s+(?:Complementar(?:es)?\s+)?n[º°o.]?s?|Decretos?(?:\s*-\s*Lei)?\s+n[º°o.]?s?|Emendas?\s+Constitucion(?:al|ais)|Medidas?\s+Provis[óo]rias?|Resolu[çc][ãa]o|Portaria|Instru[çc][ãa]o\s+Normativa|C[óo]digo\s+|CLT\b|CTN\b|CPC\b|CPP\b|CTB\b|CDC\b|Estatuto\s+d|Regimento\s+Interno|Consolida[çc][ãa]o\s+das\s+Leis|Constitui[çc][ãa]o\s+(?:Estadual|do\s+Estado|de\s+19\d\d|anterior)|(?:mesm|referid|mencionad|citad)[oa]s?\s+(?:Leis?|C[óo]digo|Decreto|Constitui[çc][ãa]o|Emenda|Medida|norma|diploma|Estatuto))",
    re.I,
)

ALIAS_TO_SLUG = [
    ("código civil", "lei10406_2002"),
    ("codigo civil", "lei10406_2002"),
    ("código de processo civil", "lei13105_2015"),
    ("codigo de processo civil", "lei13105_2015"),
    ("código penal", "dl2848_1940"),
    ("codigo penal", "dl2848_1940"),
    ("código de processo penal", "dl3689_1941"),
    ("codigo de processo penal", "dl3689_1941"),
    ("código tributário nacional", "lei5172_1966"),
    ("codigo tributario nacional", "lei5172_1966"),
    ("consolidação das leis do trabalho", "dl5452_1943"),
    ("consolidacao das leis do trabalho", "dl5452_1943"),
    ("código de defesa do consumidor", "lei8078_1990"),
    ("codigo de defesa do consumidor", "lei8078_1990"),
    ("código de trânsito", "lei9503_1997"),
    ("codigo de transito", "lei9503_1997"),
    ("código eleitoral", "lei4737_1965"),
    ("codigo eleitoral", "lei4737_1965"),
    ("código florestal", "lei12651_2012"),
    ("codigo florestal", "lei12651_2012"),
    ("estatuto da criança e do adolescente", "lei8069_1990"),
]


COORD_CITE_BETWEEN_RE = re.compile(
    r"^(?:[\s,.;:\-–—()\"“”'º°§]+|"
    r"\b(?:e|ou|a|ao|aos|[àa]s?|no|na|nos|nas|do|da|dos|das|de|art\.?|arts\.?|caput|"
    r"par[áa]grafo|par[áa]grafos|[úu]nico|inciso|incisos|al[íi]nea|al[íi]neas|item|itens|"
    r"este|[úu]ltimo|conforme|reda[çc][ãa]o|dada|pela|pelo|todos|ambos|ambas|"
    r"[IVXLCDM]+(?:-[A-Za-z0-9]+)?|\d+(?:\.\d{3})*(?:-[A-Za-z]+)?|[a-z])\b)*$",
    re.I,
)


def resolve_external_target(
    after_text: str,
    cur_slug: str,
    cur_scope: str,
    loaded_slugs: set[str],
    norms_by_key: dict[tuple[str, str], str],
    inactive_by_key: dict[tuple[str, str], dict],
) -> tuple[str | None, str, str | None, bool, bool]:
    """Returns (target_slug, target_scope, ext_inactive_status, explicit_scope, via_tail)."""
    # Strip optional Latin/connector modifier right before norm name (", in fine", ", caput")
    after_norm = re.sub(r"^\s*,?\s*(?:in\s+fine|caput|todos|ambos|ambas)\b\s*,?", "", after_text, flags=re.I)
    via_tail = False
    m = EXT_NORM_AFTER_RE.match(after_norm)
    if not m:
        if ANY_EXTERNAL_LAW_AFTER_RE.match(after_norm):
            return None, "", None, True, False
        clause = re.split(r";|(?<!\bart)(?<!\barts)(?<!\bn)\.(?:\s+[A-ZÁÉÍÓÚÂÊÔÃÕ]|$)", after_text, maxsplit=1)[0]
        if not re.search(r"\bdest[ae]\s+(?:Lei|C[óo]digo|Constitui[çc][ãa]o|Ato|Consolida[çc][ãa]o|Estatuto|Decreto-Lei)\b", clause, re.I):
            m_tail = re.search(
                r"\b(?:d[oa]s?|pela)\s+(Constitui[çc][ãa]o(?:\s+(?:de\s+19\d\d|anterior|Estadual|do\s+Estado|Federal|da\s+Rep[úu]blica))?|Ato\s+das\s+Disposi[çc][õo]es\s+Constitucionais\s+Transit[óo]rias|ADC\s*T\b|Emenda\s+Constitucional\s+n[º°o.]?\s*\d+|Lei\s+Complementar\s+n[º°o.]?\s*[\d.]+|Lei\s+n[º°o.]?\s*[\d.]+|Decreto\s*-\s*Lei\s+n[º°o.]?\s*[\d.]+|C[óo]digo\s+(?:Civil\s+anterior|Civil|Penal|Tribut[áa]rio\s+Nacional|de\s+Processo\s+Civil|de\s+Processo\s+Penal|de\s+Defesa\s+do\s+Consumidor|Eleitoral|de\s+Tr[âa]nsito|Florestal)|Consolida[çc][ãa]o\s+das\s+Leis\s+do\s+Trabalho|CLT\b|(?:mesm|referid|mencionad|citad)[oa]\s+(?:Lei|C[óo]digo|Decreto|Emenda|norma|diploma|Estatuto))",
                clause,
                re.I,
            )
            if m_tail:
                between = clause[: m_tail.start()]
                if len(between) <= 260 and not re.search(
                    r"\b(?:ser[áa]|dever[áa]|poder[áa]|aplicam-se|observar[áa]|ficam?|n[ãa]o\s+(?:se\s+aplica|exclui|poder[áa]))\b",
                    between,
                    re.I,
                ):
                    tail_slice = clause[m_tail.start() :]
                    via_tail = True
                    if re.search(r"Emenda\s+Constitucional\s+n[º°o.]?\s*\d+", tail_slice, re.I) and "pela" in tail_slice[:10].lower():
                        return ("cf88", "", None, True, True) if "cf88" in loaded_slugs else (None, "", None, True, True)
                    m = EXT_NORM_AFTER_RE.match(tail_slice)
                    if not m:
                        return None, "", None, True, True

    if not m:
        return cur_slug, cur_scope, None, False, False

    matched = m.group(1)
    low = matched.lower().strip()

    if re.search(r"constitui[çc][ãa]o\s+(?:de\s+19\d\d|anterior|estadual|do\s+estado)", low):
        return None, "", None, True, via_tail
    if "código civil anterior" in low or "codigo civil anterior" in low:
        return None, "", None, True, via_tail

    if low.startswith(("desta lei", "deste código", "deste codigo", "desta consolida", "deste estatuto", "deste decreto-lei")):
        return cur_slug, "", None, True, via_tail
    if low.startswith("desta constitui"):
        return cur_slug, "", None, True, via_tail
    if low.startswith("deste ato") or "disposições constitucionais transitórias" in low or re.sub(r"\s+", "", low) == "adct":
        return ("cf88", "adct", None, True, via_tail) if "cf88" in loaded_slugs else (None, "", None, True, via_tail)
    if low.startswith("constitui"):
        return ("cf88", "", None, True, via_tail) if "cf88" in loaded_slugs else (None, "", None, True, via_tail)

    if low == "clt":
        return ("dl5452_1943", "", None, True, via_tail) if "dl5452_1943" in loaded_slugs else (None, "", None, True, via_tail)
    if low == "eca":
        return ("lei8069_1990", "", None, True, via_tail) if "lei8069_1990" in loaded_slugs else (None, "", None, True, via_tail)
    for alias, slug in ALIAS_TO_SLUG:
        if alias in low:
            return (slug, "", None, True, via_tail) if slug in loaded_slugs else (None, "", None, True, via_tail)

    kind_num: tuple[str, str] | None = None
    if m.group(2):
        kind_num = ("lc", m.group(2).replace(".", ""))
    elif m.group(4):
        kind_num = ("lei", m.group(4).replace(".", ""))
    elif m.group(6):
        kind_num = ("dl", m.group(6).replace(".", ""))

    if kind_num:
        if kind_num in norms_by_key:
            return norms_by_key[kind_num], "", None, True, via_tail
        if kind_num in inactive_by_key:
            info = inactive_by_key[kind_num]
            return info["slug"], "", info["status"], True, via_tail
        return None, "", None, True, via_tail

    return None, "", None, True, via_tail


# 1. Single explicit citation chain (handles optional ", caput," before inciso)
FULL_CHAIN_RE = re.compile(
    r"(?:(?:al[íi]nea\s+[\"“']?([a-z])[\"”']?\s+d[oa]\s+)?"
    r"(?:inciso\s+([IVXLCDM]+(?:-[A-Za-z0-9]+)?)\s+d[oa]\s+)?"
    r"(?:(?:§\s*(\d+)(?:º|°)?(?:-([A-Za-z]+))?|(par[áa]grafo\s+[úu]nico)|caput)\s+d[oa]\s+)"
    r"|(?:"
    r"(?:al[íi]nea\s+[\"“']?([a-z])[\"”']?\s+d[oa]\s+)?"
    r"inciso\s+([IVXLCDM]+(?:-[A-Za-z0-9]+)?)\s+d[oa]\s+"
    r"))?"
    r"art\.\s*(\d+(?:\.\d{3})*)(?:º|°)?(?:-([A-Za-z]+(?:-[A-Za-z]+)?))?"
    r"(?:\s*,\s*(?:§\s*(\d+)(?:º|°)?(?:-([A-Za-z]+))?|(par[áa]grafo\s+[úu]nico)|caput))?"
    r"(?:\s*,\s*(?:inciso\s+)?([IVXLCDM]+(?:-[A-Za-z0-9]+)?)\b(?!\s+d[oa]\s+(?:caput|§|par[áa]grafo|art\.)))?",
    re.I,
)

# 2. Plural article ranges & lists: "arts. 47 a 56", "arts. 158 e 159", "arts. 148, 149 e 150"
PLURAL_ARTS_RANGE_RE = re.compile(
    r"\barts\.\s*(\d+(?:\.\d{3})*)(?:º|°)?\s+a\s+(\d+(?:\.\d{3})*)(?:º|°)?\b",
    re.I,
)
PLURAL_ARTS_LIST_RE = re.compile(
    r"\barts\.\s*(\d+(?:\.\d{3})*(?:º|°)?(?:-[A-Za-z]+)?(?:\s*,\s*\d+(?:\.\d{3})*(?:º|°)?(?:-[A-Za-z]+)?)*\s+e\s+\d+(?:\.\d{3})*(?:º|°)?(?:-[A-Za-z]+)?)",
    re.I,
)

# 3. Plural incisos within *deste artigo* / *deste parágrafo* / *do art. X*:
#    "incisos I, III e VI do caput deste artigo", "incisos I a IV deste artigo"
PLURAL_INC_RANGE_RE = re.compile(
    r"\bincisos\s+([IVXLCDM]+)\s+a\s+([IVXLCDM]+)\s+d(?:o\s+caput\s+deste\s+artigo|este\s+(artigo|par[áa]grafo))\b",
    re.I,
)
PLURAL_INC_LIST_RE = re.compile(
    r"\bincisos\s+([IVXLCDM]+(?:\s*,\s*[IVXLCDM]+)*\s+e\s+[IVXLCDM]+)\s+d(?:o\s+caput\s+deste\s+artigo|este\s+(artigo|par[áa]grafo))\b",
    re.I,
)

# 4. Plural paragraphs within *deste artigo*: "§§ 1º e 2º deste artigo", "§§ 1º a 4º deste artigo"
PLURAL_PAR_RANGE_RE = re.compile(
    r"§§\s*(\d+)(?:º|°)?\s+a\s+(\d+)(?:º|°)?\s+deste\s+artigo\b",
    re.I,
)
PLURAL_PAR_LIST_RE = re.compile(
    r"§§\s*(\d+(?:º|°)?(?:\s*,\s*\d+(?:º|°)?)*\s+e\s+\d+(?:º|°)?)\s+deste\s+artigo\b",
    re.I,
)

# 5. Relative single paragraph/inciso
REL_PAR_RE = re.compile(
    r"(?:inciso\s+([IVXLCDM]+(?:-[A-Za-z0-9]+)?)\s+d[oa]\s+)?"
    r"(?:§\s*(\d+)(?:º|°)?(?:-([A-Za-z]+))?|(par[áa]grafo\s+[úu]nico))\s+deste\s+artigo\b",
    re.I,
)
REL_INC_RE = re.compile(
    r"(?:al[íi]nea\s+[\"“']?([a-z])[\"”']?\s+d[oa]\s+)?"
    r"inciso\s+([IVXLCDM]+(?:-[A-Za-z0-9]+)?)\s+d(?:o\s+caput\s+deste\s+artigo|este\s+(artigo|par[áa]grafo))\b",
    re.I,
)

ANEXO_REF_RE = re.compile(r"\bAnexo\s+([IVXLCDM]+)\b(?!\s+(?:I|II|III)\b)", re.I)

BARE_LAW_RE = re.compile(
    r"\b(Lei\s+Complementar|Lei|Decreto-Lei)\s+n[º°o.]?\s*([\d.]+)(?:\s*,\s*de\s+[^,;.()]+?|\s*/\s*)(\d{4})\b",
    re.I,
)

FIG_WORD_RE = re.compile(r"(?<![\d.,hH:])(\d{1,3}(?:\.\d{3})*|\d{1,6})\s*\(([A-Za-zÀ-ÿ\s,-]{3,55})\)")
EXTINCT_RE = re.compile(
    r"\b(UFIR|BTN|BTNF|OTN|MVR|cruzado\s+novo|cruzados\s+novos|cruzeiro\s+real|cruzeiros\s+reais|cruzeiros)\b",
    re.I,
)


def get_citing_art(path: str) -> tuple[str, str]:
    parts = path.split("/")
    if parts[0] in ("adct", "dl_intro", "dec_intro"):
        return parts[0], "/".join(parts[:2])
    return "", parts[0]


def get_citing_par(path: str) -> str | None:
    parts = path.split("/")
    for i, part in enumerate(parts):
        if part.startswith("par"):
            return "/".join(parts[: i + 1])
    return None


def make_cid(kind: str, citing_norm: str, citing_path: str, target: str, phrase: str) -> str:
    return hashlib.sha1(f"{kind}|{citing_norm}|{citing_path}|{target}|{phrase}".encode()).hexdigest()[:12]


def main() -> None:
    reg = json.loads(REGISTRY_PATH.read_text(encoding="utf-8"))

    norms: dict[str, dict] = {}
    norm_year: dict[str, int] = {}
    norms_by_key: dict[tuple[str, str], str] = {}
    for nm in reg["norms"]:
        slug = nm["slug"]
        npath = NORMS_DIR / f"{slug}.json"
        if not npath.exists():
            continue
        norms[slug] = json.loads(npath.read_text(encoding="utf-8"))
        norm_year[slug] = int(nm.get("year") or 1988)
        if nm.get("number"):
            norms_by_key[(nm["kind"], nm["number"])] = slug

    loaded_slugs = set(norms.keys())

    inactive_by_key: dict[tuple[str, str], dict] = {}
    inactive_by_slug: dict[str, dict] = {}
    for inm in reg.get("known_inactive_norms", []):
        islug = f"inactive_{inm['kind']}{inm['number']}_{inm['year']}"
        entry = dict(inm, slug=islug)
        inactive_by_key[(inm["kind"], inm["number"])] = entry
        inactive_by_slug[islug] = entry

    # Lookup tables per norm
    prov_status: dict[str, dict[str, str]] = {}
    prov_counts: dict[str, Counter] = {}
    for slug, nd in norms.items():
        st_map: dict[str, str] = {}
        cnt: Counter = Counter()
        # Map parent caputs that explicitly frame all child incisos as citations to one external statute
        # (e.g. Lei 8.072/1990 Art. 1º: "...todos tipificados no Decreto-Lei nº 2.848... - Código Penal:")
        parent_ext_norm: dict[str, str] = {}
        for p in nd["provisions"]:
            if p["level"] == "artigo" and p["clean_text"].rstrip().endswith(":"):
                ct = p["clean_text"]
                if re.search(r"(?:tipificad[oa]s?|previst[oa]s?|definid[oa]s?)\s+no\s+(?:Decreto-Lei\s+n[º°o.]?\s*2\.848|C[óo]digo\s+Penal)", ct, re.I):
                    parent_ext_norm[p["path"]] = "dl2848_1940"

        for p in nd["provisions"]:
            path = p["path"]
            cnt[path] += 1
            if path not in st_map or p["status"] == "vigente":
                st_map[path] = p["status"]
        prov_status[slug] = st_map
        prov_counts[slug] = cnt

    refs: list[dict] = []
    faults: list[dict] = []

    def add_fault(
        family: str,
        kind: str,
        proved_eligible: bool,
        citing_norm: str,
        citing_path: str,
        target_norm: str,
        target_path: str,
        phrase: str,
        detail: str,
        quote: str,
        evidence: dict | None = None,
    ) -> None:
        faults.append({
            "cid": make_cid(kind, citing_norm, citing_path, f"{target_norm}:{target_path}", phrase),
            "family": family,
            "kind": kind,
            "proved_eligible": proved_eligible,
            "citing_norm": citing_norm,
            "citing_path": citing_path,
            "target_norm": target_norm,
            "target_path": target_path,
            "phrase": phrase,
            "detail": detail,
            "quote": quote[:400],
            "evidence": evidence or {},
        })

    # ---------- 0. STF Unconstitutionality Holdings Still Printed as Live ----------
    if STF_OVERLAY_PATH.exists():
        for line in STF_OVERLAY_PATH.read_text(encoding="utf-8").splitlines():
            if not line.strip():
                continue
            h = json.loads(line)
            if h["norm_slug"] in norms and h["effect"] in ("inconstitucional", "inconstitucionalParcial") and h.get("was_printed_live"):
                is_partial = h["effect"] == "inconstitucionalParcial"
                fk = "heldUnconstitutionalPartial" if is_partial else "heldUnconstitutional"
                label = "Partially held unconstitutional (expression struck down)" if is_partial else "Held wholly unconstitutional"
                add_fault(
                    family="outdated",
                    kind=fk,
                    proved_eligible=True,
                    citing_norm=h["norm_slug"],
                    citing_path=h["path"],
                    target_norm=h["norm_slug"],
                    target_path=h["path"],
                    phrase=h["case_id"],
                    detail=f"{label} by STF ({h['case_id']}) while still printed in compiled code: {h['summary'][:200]}",
                    quote=h.get("quote", ""),
                    evidence={"case_id": h["case_id"], "source": h["source"], "partial": is_partial},
                )

    # ---------- 1. Structural & Reference Checks Per Norm ----------
    for slug, nd in norms.items():
        st_map = prov_status[slug]
        cnt = prov_counts[slug]

        # 1a. Duplicate designations (proved in Lean)
        seen_dup: set[str] = set()
        # Map parent caputs that explicitly frame all child incisos as citations to one external statute
        # (e.g. Lei 8.072/1990 Art. 1º: "...todos tipificados no Decreto-Lei nº 2.848... - Código Penal:")
        parent_ext_norm: dict[str, str] = {}
        for p in nd["provisions"]:
            if p["level"] == "artigo" and p["clean_text"].rstrip().endswith(":"):
                ct = p["clean_text"]
                if re.search(r"(?:tipificad[oa]s?|previst[oa]s?|definid[oa]s?)\s+no\s+(?:Decreto-Lei\s+n[º°o.]?\s*2\.848|C[óo]digo\s+Penal)", ct, re.I):
                    parent_ext_norm[p["path"]] = "dl2848_1940"

        for p in nd["provisions"]:
            path = p["path"]
            if cnt[path] > 1 and path not in seen_dup:
                seen_dup.add(path)
                hits = [x for x in nd["provisions"] if x["path"] == path]
                # Skip duplicate only-revogado/vetado placeholder entries if all occurrences are inactive
                if not any(h["status"] == "vigente" for h in hits):
                    continue
                add_fault(
                    family="numbering",
                    kind="duplicateDesignation",
                    proved_eligible=True,
                    citing_norm=slug,
                    citing_path=path,
                    target_norm=slug,
                    target_path=path,
                    phrase=p["raw_num"],
                    detail=f"{cnt[path]} provisions share exact designation path '{path}'",
                    quote=" || ".join(h["text"][:150] for h in hits[:2]),
                    evidence={"count": cnt[path]},
                )

        # Repeal-only articles (exclude their child incisos from refToInactive)
        repeal_arts: set[str] = set()
        # Map parent caputs that explicitly frame all child incisos as citations to one external statute
        # (e.g. Lei 8.072/1990 Art. 1º: "...todos tipificados no Decreto-Lei nº 2.848... - Código Penal:")
        parent_ext_norm: dict[str, str] = {}
        for p in nd["provisions"]:
            if p["level"] == "artigo" and p["clean_text"].rstrip().endswith(":"):
                ct = p["clean_text"]
                if re.search(r"(?:tipificad[oa]s?|previst[oa]s?|definid[oa]s?)\s+no\s+(?:Decreto-Lei\s+n[º°o.]?\s*2\.848|C[óo]digo\s+Penal)", ct, re.I):
                    parent_ext_norm[p["path"]] = "dl2848_1940"

        for p in nd["provisions"]:
            if p["level"] == "artigo" and re.match(
                r"^\s*(?:Ficam?\s+revogad[oa]s?|Revogam-se|Revoga-se)\b", p["clean_text"], re.I
            ):
                repeal_arts.add(p["path"])

        # Transitional articles explicitly referencing their direct predecessor code
        transitional_exclude: set[tuple[str, str]] = set()
        if slug == "lei10406_2002":
            for n in range(2028, 2046):
                transitional_exclude.add((f"art{n}", "inactive_lei3071_1916"))
        if slug == "lei13105_2015":
            for n in range(1045, 1073):
                transitional_exclude.add((f"art{n}", "inactive_lei5869_1973"))
        if slug == "lei14133_2021":
            for n in range(189, 195):
                transitional_exclude.add((f"art{n}", "inactive_lei8666_1993"))
                transitional_exclude.add((f"art{n}", "inactive_lei10520_2002"))
                transitional_exclude.add((f"art{n}", "inactive_lei12462_2011"))
        if slug == "lei11101_2005":
            for n in range(190, 202):
                transitional_exclude.add((f"art{n}", "inactive_dl7661_1945"))

        # Map parent caputs that explicitly frame all child incisos as citations to one external statute
        # (e.g. Lei 8.072/1990 Art. 1º: "...todos tipificados no Decreto-Lei nº 2.848... - Código Penal:")
        parent_ext_norm: dict[str, str] = {}
        for p in nd["provisions"]:
            if p["level"] == "artigo" and p["clean_text"].rstrip().endswith(":"):
                ct = p["clean_text"]
                if re.search(r"(?:tipificad[oa]s?|previst[oa]s?|definid[oa]s?)\s+no\s+(?:Decreto-Lei\s+n[º°o.]?\s*2\.848|C[óo]digo\s+Penal)", ct, re.I):
                    parent_ext_norm[p["path"]] = "dl2848_1940"

        for p in nd["provisions"]:
            if p["status"] not in ("vigente", "inconstitucionalParcial"):
                continue
            path = p["path"]
            txt = p["clean_text"]
            if not txt or txt.lstrip().startswith(","):
                continue

            # Mechanical: figure-word mismatch
            for m in FIG_WORD_RE.finditer(txt):
                num_val = int(m.group(1).replace(".", ""))
                word_part = m.group(2).strip()
                parsed_w = parse_pt_number(word_part)
                if parsed_w is not None and parsed_w != num_val:
                    add_fault(
                        family="wording",
                        kind="figureSlip",
                        proved_eligible=False,
                        citing_norm=slug,
                        citing_path=path,
                        target_norm=slug,
                        target_path=path,
                        phrase=m.group(0),
                        detail=f"Figure '{num_val}' disagrees with written-out Portuguese '{word_part}' (= {parsed_w})",
                        quote=txt[max(0, m.start() - 60) : min(len(txt), m.end() + 80)],
                    )

            # Mechanical: extinct currencies/indices
            for m in EXTINCT_RE.finditer(txt):
                add_fault(
                    family="outdated",
                    kind="extinctCurrencyOrIndex",
                    proved_eligible=False,
                    citing_norm=slug,
                    citing_path=path,
                    target_norm=slug,
                    target_path=path,
                    phrase=m.group(0),
                    detail=f"Live provision references extinct Brazilian currency/index '{m.group(0)}'",
                    quote=txt[max(0, m.start() - 60) : min(len(txt), m.end() + 80)],
                )

            # Cross-reference extraction
            cur_scope, cur_art = get_citing_art(path)
            if cur_art in repeal_arts or REPEAL_OR_HISTORICAL_RE.search(txt):
                continue
            cur_par = get_citing_par(path)
            seen_refs: set[tuple[str, str]] = set()

            def record_ref(
                target_norm: str,
                target_path: str,
                phrase: str,
                ext_status_override: str | None = None,
            ) -> None:
                key = (target_norm, target_path)
                if key in seen_refs:
                    return
                seen_refs.add(key)

                if (cur_art, target_norm) in transitional_exclude:
                    return

                # Skip pre-enacted alias collisions (e.g. a 1990 law saying "Código Civil" meant CC/1916, not CC/2002!)
                if target_norm != slug and target_norm in norm_year:
                    # Only enforce cross-norm dangling checks if explicit norm number was cited OR citing norm is newer/amended
                    pass

                if ext_status_override is not None:
                    info = inactive_by_slug[target_norm]
                    refs.append({
                        "citing_norm": slug,
                        "citing_path": path,
                        "target_norm": target_norm,
                        "target_path": "",
                        "phrase": phrase,
                        "resolved": False,
                        "fault_kind": "refToInactive",
                    })
                    add_fault(
                        family="reference",
                        kind="refToInactive",
                        proved_eligible=True,
                        citing_norm=slug,
                        citing_path=path,
                        target_norm=target_norm,
                        target_path="",
                        phrase=phrase,
                        detail=f"Live provision cites repealed statute {info['short_name']} ({info['repealed_by']})",
                        quote=txt[:300],
                        evidence={"target_status": ext_status_override, "target_urn": info["urn"]},
                    )
                    return

                t_map = prov_status.get(target_norm)
                if t_map is None:
                    return

                st = t_map.get(target_path)
                if st in ("vigente", "inconstitucionalParcial"):
                    refs.append({
                        "citing_norm": slug,
                        "citing_path": path,
                        "target_norm": target_norm,
                        "target_path": target_path,
                        "phrase": phrase,
                        "resolved": True,
                        "fault_kind": None,
                    })
                    return

                if st is not None:
                    refs.append({
                        "citing_norm": slug,
                        "citing_path": path,
                        "target_norm": target_norm,
                        "target_path": target_path,
                        "phrase": phrase,
                        "resolved": False,
                        "fault_kind": "refToInactive",
                    })
                    add_fault(
                        family="reference",
                        kind="refToInactive",
                        proved_eligible=True,
                        citing_norm=slug,
                        citing_path=path,
                        target_norm=target_norm,
                        target_path=target_path,
                        phrase=phrase,
                        detail=f"Cites '{target_norm}:{target_path}' whose status is '{st}'",
                        quote=txt[:300],
                        evidence={"target_status": st},
                    )
                    return

                # Check paru <-> par1 mismatch anywhere in path
                parts = target_path.split("/")
                swapped_par1 = "/".join("par1" if s == "paru" else s for s in parts)
                swapped_paru = "/".join("paru" if s == "par1" else s for s in parts)
                if "paru" in parts and swapped_par1 in t_map:
                    fk = "parUnicoVsPar1"
                    detail = f"Cites 'parágrafo único' ({target_path}), but article now has numbered '§ 1º' ({swapped_par1})"
                elif "par1" in parts and swapped_paru in t_map:
                    fk = "parUnicoVsPar1"
                    detail = f"Cites '§ 1º' ({target_path}), but article only has 'parágrafo único' ({swapped_paru})"
                else:
                    # Skip bare-alias mismatches when an older statute (e.g. 1940 CP) says "Código de Processo Civil" (1939/1973 CPC)
                    if target_norm != slug and norm_year.get(slug, 2000) < norm_year.get(target_norm, 0) and not re.search(r"n[º°o.]?\s*\d", txt[max(0, txt.find(phrase)): txt.find(phrase) + 120]):
                        return
                    fk = "danglingRef"
                    anc = ""
                    for cut in range(len(parts) - 1, 0, -1):
                        cand = "/".join(parts[:cut])
                        if cand in t_map:
                            anc = cand
                            break
                    detail = f"Cites '{target_norm}:{target_path}' which does not exist (nearest existing: '{anc or 'NONE'}')"

                refs.append({
                    "citing_norm": slug,
                    "citing_path": path,
                    "target_norm": target_norm,
                    "target_path": target_path,
                    "phrase": phrase,
                    "resolved": False,
                    "fault_kind": fk,
                })
                add_fault(
                    family="reference",
                    kind=fk,
                    proved_eligible=True,
                    citing_norm=slug,
                    citing_path=path,
                    target_norm=target_norm,
                    target_path=target_path,
                    phrase=phrase,
                    detail=detail,
                    quote=txt[:300],
                )

            # 2a. Single explicit chains
            for m in FULL_CHAIN_RE.finditer(txt):
                before = txt[max(0, m.start() - 50) : m.start()]
                if re.search(r"\bde\s+seu\s+$", before, re.I):
                    continue
                # Skip statute-first parenthetical citations like "(Constituição, art. 151, parágrafo único)" or "(Lei nº 8.210, ..., art. 4º)"
                if re.search(r"\(\s*(?:Constitui[çc][ãa]o|L\s*ei(?:\s+Complementar)?|Decreto(?:\s*-\s*Lei)?|Medida\s+Provis[óo]ria|C[óo]digo)[^)]*$", before, re.I):
                    continue
                if re.search(r",\s*L\s*ei\s+n[º°o.]?\s*[\d.]+[^;]*$", before, re.I):
                    continue
                after = txt[m.end() : m.end() + 300]
                t_norm, t_scope, ext_st, explicit_scope, via_tail = resolve_external_target(
                    after, slug, cur_scope, loaded_slugs, norms_by_key, inactive_by_key
                )
                if t_norm is None:
                    continue
                # Inherit parent caput default external statute for bare parenthetical "(art. 121, § 2º)" (e.g. Lei 8.072)
                if not explicit_scope and t_norm == slug and cur_art in parent_ext_norm and before.rstrip().endswith("("):
                    t_norm = parent_ext_norm[cur_art]
                    t_scope = ""
                    explicit_scope = True

                art_num = m.group(8).replace(".", "")
                art_suf = m.group(9)
                art_seg = f"art{int(art_num)}" + (f"-{art_suf.upper()}" if art_suf else "")

                par_n = m.group(3) or m.group(10)
                par_suf = m.group(4) or m.group(11)
                par_u = m.group(5) or m.group(12)
                inc = m.group(2) or m.group(7) or m.group(13)
                ali = m.group(1) or m.group(6)
                if inc and roman_to_int(inc.split("-")[0]) is None:
                    inc = None

                sub_suffix = ""
                if par_u:
                    sub_suffix += "/paru"
                elif par_n:
                    sub_suffix += f"/par{int(par_n)}" + (f"-{par_suf.upper()}" if par_suf else "")
                if inc:
                    ip = inc.split("-")
                    inc_norm = ip[0].upper() + (f"-{ip[1].upper()}" if len(ip) > 1 else "")
                    sub_suffix += f"/inc{inc_norm}"
                if ali:
                    sub_suffix += f"/ali_{ali.lower()}"

                # Guard against distant m_tail stealing a valid self-reference in cur_slug
                if via_tail and t_norm != slug and ext_st is None:
                    self_cand = f"{cur_scope}/{art_seg}{sub_suffix}" if cur_scope else f"{art_seg}{sub_suffix}"
                    ext_cand = f"{t_scope}/{art_seg}{sub_suffix}" if t_scope else f"{art_seg}{sub_suffix}"
                    if prov_status.get(slug, {}).get(self_cand) in ("vigente", "inconstitucionalParcial") and ext_cand not in prov_status.get(t_norm, {}):
                        t_norm, t_scope = slug, cur_scope

                if t_norm == "cf88" and t_scope == "adct" and not explicit_scope:
                    cf_map = prov_status["cf88"]
                    cand_body = art_seg + sub_suffix
                    cand_adct = f"adct/{art_seg}{sub_suffix}"
                    if cand_body in cf_map and cand_adct not in cf_map:
                        t_scope = ""
                    elif cand_body not in cf_map and cand_adct not in cf_map and art_seg in cf_map:
                        t_scope = ""

                base = f"{t_scope}/{art_seg}" if t_scope else art_seg
                record_ref(t_norm, base + sub_suffix, m.group(0).strip(), ext_st)

            # 2b. Plural article ranges ("arts. 47 a 56")
            for m in PLURAL_ARTS_RANGE_RE.finditer(txt):
                after = txt[m.end() : m.end() + 220]
                t_norm, t_scope, ext_st, explicit_scope, _ = resolve_external_target(
                    after, slug, cur_scope, loaded_slugs, norms_by_key, inactive_by_key
                )
                if t_norm is None or ext_st is not None:
                    continue
                a1 = int(m.group(1).replace(".", ""))
                a2 = int(m.group(2).replace(".", ""))
                if 0 < a2 - a1 <= 20:
                    # Only record endpoints + any actually-existing/inactive articles inside range
                    # (don't falsely flag intentionally unused numbers in old ranges, DO flag inactive endpoints!)
                    t_map = prov_status.get(t_norm, {})
                    for n in range(a1, a2 + 1):
                        aseg = f"{t_scope}/art{n}" if t_scope else f"art{n}"
                        if n in (a1, a2) or aseg in t_map:
                            # If ADCT unqualified and exists in body, use body
                            if t_norm == "cf88" and t_scope == "adct" and not explicit_scope and f"art{n}" in t_map and aseg not in t_map:
                                aseg = f"art{n}"
                            if aseg in t_map:
                                record_ref(t_norm, aseg, m.group(0).strip())

            # 2c. Plural article lists ("arts. 158 e 159", "arts. 148, 149 e 150")
            for m in PLURAL_ARTS_LIST_RE.finditer(txt):
                after = txt[m.end() : m.end() + 220]
                t_norm, t_scope, ext_st, explicit_scope, via_tail = resolve_external_target(
                    after, slug, cur_scope, loaded_slugs, norms_by_key, inactive_by_key
                )
                if t_norm is None or ext_st is not None:
                    continue
                items = re.findall(r"(\d+(?:\.\d{3})*)(?:º|°)?(?:-([A-Za-z]+))?", m.group(1))
                t_map = prov_status.get(t_norm, {})
                for num_s, suf in items:
                    n = int(num_s.replace(".", ""))
                    aseg = f"art{n}" + (f"-{suf.upper()}" if suf else "")
                    full_a = f"{t_scope}/{aseg}" if t_scope else aseg
                    if t_norm == "cf88" and t_scope == "adct" and not explicit_scope and aseg in t_map and full_a not in t_map:
                        full_a = aseg
                    record_ref(t_norm, full_a, m.group(0).strip())

            # 2d. Plural incisos ("incisos I a IV deste artigo", "incisos I, III e VI deste artigo")
            for m in PLURAL_INC_RANGE_RE.finditer(txt):
                r1, r2 = roman_to_int(m.group(1)), roman_to_int(m.group(2))
                if r1 is None or r2 is None or not (0 < r2 - r1 <= 20):
                    continue
                anchor = (m.group(3) or "artigo").lower()
                base = cur_par if (anchor.startswith("par") and cur_par) else cur_art
                for n in range(r1, r2 + 1):
                    t_path = f"{base}/inc{int_to_roman(n)}"
                    if n in (r1, r2) or t_path in st_map:
                        record_ref(slug, t_path, m.group(0).strip())

            for m in PLURAL_INC_LIST_RE.finditer(txt):
                anchor = (m.group(2) or "artigo").lower()
                base = cur_par if (anchor.startswith("par") and cur_par) else cur_art
                for rom in re.findall(r"[IVXLCDM]+", m.group(1)):
                    if roman_to_int(rom) is not None:
                        record_ref(slug, f"{base}/inc{rom.upper()}", m.group(0).strip())

            # 2e. Plural paragraphs ("§§ 1º a 3º deste artigo", "§§ 1º e 2º deste artigo")
            for m in PLURAL_PAR_RANGE_RE.finditer(txt):
                p1, p2 = int(m.group(1)), int(m.group(2))
                if 0 < p2 - p1 <= 15:
                    for n in range(p1, p2 + 1):
                        t_path = f"{cur_art}/par{n}"
                        if n in (p1, p2) or t_path in st_map:
                            record_ref(slug, t_path, m.group(0).strip())

            for m in PLURAL_PAR_LIST_RE.finditer(txt):
                for pnum in re.findall(r"\d+", m.group(1)):
                    record_ref(slug, f"{cur_art}/par{int(pnum)}", m.group(0).strip())

            # 2f. Relative single paragraph / inciso
            for m in REL_PAR_RE.finditer(txt):
                inc, par_n, par_suf, par_u = m.group(1), m.group(2), m.group(3), m.group(4)
                t_path = cur_art + ("/paru" if par_u else f"/par{int(par_n)}" + (f"-{par_suf.upper()}" if par_suf else ""))
                if inc and roman_to_int(inc.split("-")[0]) is not None:
                    ip = inc.split("-")
                    t_path += "/inc" + ip[0].upper() + (f"-{ip[1].upper()}" if len(ip) > 1 else "")
                record_ref(slug, t_path, m.group(0).strip())

            for m in REL_INC_RE.finditer(txt):
                ali, inc, anchor = m.group(1), m.group(2), (m.group(3) or "artigo").lower()
                if roman_to_int(inc.split("-")[0]) is None:
                    continue
                ip = inc.split("-")
                inc_norm = ip[0].upper() + (f"-{ip[1].upper()}" if len(ip) > 1 else "")
                base = cur_par if (anchor.startswith("par") and cur_par) else cur_art
                t_path = f"{base}/inc{inc_norm}" + (f"/ali_{ali.lower()}" if ali else "")
                record_ref(slug, t_path, m.group(0).strip())

            # 2g. Anexo refs
            if any(k.startswith("anexo_") for k in st_map):
                for m in ANEXO_REF_RE.finditer(txt):
                    after = txt[m.end() : m.end() + 80]
                    if ANY_EXTERNAL_LAW_AFTER_RE.match(after):
                        continue
                    rom = m.group(1).upper()
                    if roman_to_int(rom) is not None:
                        record_ref(slug, f"anexo_{rom}", m.group(0).strip())

            # 2h. Bare mentions of known repealed flagship laws (Lei 8.666/93, CPC/73, CC/16, DL 7.661/45, etc.)
            for m in BARE_LAW_RE.finditer(txt):
                kind_str = m.group(1).lower()
                kind = "lc" if "complementar" in kind_str else ("dl" if "decreto" in kind_str else "lei")
                num = m.group(2).replace(".", "")
                if (kind, num) in inactive_by_key:
                    info = inactive_by_key[(kind, num)]
                    record_ref(info["slug"], "", m.group(0).strip(), info["status"])

    # Deduplicate faults
    uniq_faults: dict[str, dict] = {}
    for f in faults:
        uniq_faults.setdefault(f["cid"], f)
    fault_list = list(uniq_faults.values())

    with (BUILD_DIR / "refs.jsonl").open("w", encoding="utf-8") as fh:
        for r in refs:
            fh.write(json.dumps(r, ensure_ascii=False) + "\n")

    with (BUILD_DIR / "faults.jsonl").open("w", encoding="utf-8") as fh:
        for f in fault_list:
            fh.write(json.dumps(f, ensure_ascii=False) + "\n")

    resolved_refs = sum(1 for r in refs if r["resolved"])
    cross_norm_ok = sum(1 for r in refs if r["resolved"] and r["citing_norm"] != r["target_norm"])
    by_kind = Counter(f["kind"] for f in fault_list)
    by_norm = Counter(f["citing_norm"] for f in fault_list)
    proved_eligible = sum(1 for f in fault_list if f["proved_eligible"])

    summary = {
        "norms": len(norms),
        "total_provisions": sum(nd["stats"]["total_provisions"] for nd in norms.values()),
        "refs_total": len(refs),
        "refs_resolved_vigente": resolved_refs,
        "refs_cross_norm_vigente": cross_norm_ok,
        "refs_failed": len(refs) - resolved_refs,
        "faults_total": len(fault_list),
        "faults_proved_eligible": proved_eligible,
        "faults_by_kind": dict(by_kind),
        "faults_by_norm": dict(by_norm),
    }
    (BUILD_DIR / "summary.json").write_text(json.dumps(summary, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")

    print(f"=== CHECK SUMMARY ({len(norms)} NORMS) ===")
    print(json.dumps(summary, indent=2, ensure_ascii=False))
    print("\n=== TOP SAMPLES BY KIND ===")
    shown: Counter = Counter()
    for f in fault_list:
        k = f["kind"]
        if shown[k] < 5:
            shown[k] += 1
            print(f"  [{k:22s}] {f['citing_norm']:14s}:{f['citing_path']:18s} -> {f['target_norm']}:{f['target_path']} | {f['detail'][:100]}")


if __name__ == "__main__":
    main()
