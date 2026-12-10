#!/usr/bin/env python3
"""LC 95/1998-aware parser for Brazilian federal norms (Câmara normaatualizada HTML).

Produces one structured JSON file per norm in build/norms/<slug>.json containing:
- metadata (urn, kind, status, senado_id, short_name)
- every parsed provision with canonical path (e.g. "art5/incII", "adct/art78/par1", "anexo_XIV")
- exact status ("vigente", "revogado", "vetado", etc.)
- editorial provenance notes (amending law/EC/LC)
- raw lines per article for raw-text proof verification (Words.lean style)

Usage:
    python3 tools/parse_br.py
"""
from __future__ import annotations

import json
import re
from collections import Counter
from html.parser import HTMLParser
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
REGISTRY_PATH = ROOT / "registry" / "norms.json"
HTML_DIR = ROOT / "src" / "html"
OUT_DIR = ROOT / "build" / "norms"

# ---------- HTML -> Paragraph Extractor ----------

class CamaraHTMLParser(HTMLParser):
    """Extract top-level paragraphs/headings while skipping table cell interiors and images."""

    BLOCK_TAGS = {"p", "h1", "h2", "h3", "h4", "h5", "h6", "li"}

    def __init__(self) -> None:
        super().__init__(convert_charrefs=True)
        self.table_depth = 0
        self.in_block = False
        self.block_tag = ""
        self.strike_depth = 0
        self.buf: list[str] = []
        self.struck_chars = 0
        self.total_chars = 0
        self.blocks: list[dict] = []

    def handle_starttag(self, tag: str, attrs: list[tuple[str, str | None]]) -> None:
        t = tag.lower()
        if t == "table":
            self.table_depth += 1
            return
        if self.table_depth > 0:
            return
        if t in self.BLOCK_TAGS:
            self._flush()
            self.in_block = True
            self.block_tag = t
            self.buf = []
            self.struck_chars = 0
            self.total_chars = 0
            self.strike_depth = 0
        elif self.in_block:
            if t in ("strike", "s", "del"):
                self.strike_depth += 1
            elif t == "span":
                style = dict(attrs).get("style") or ""
                if "line-through" in style.lower():
                    self.strike_depth += 1
            elif t == "br":
                self.buf.append(" ")

    def handle_endtag(self, tag: str) -> None:
        t = tag.lower()
        if t == "table":
            self.table_depth = max(0, self.table_depth - 1)
            return
        if self.table_depth > 0:
            return
        if t in self.BLOCK_TAGS and self.in_block:
            self._flush()
            self.in_block = False
        elif self.in_block and t in ("strike", "s", "del"):
            self.strike_depth = max(0, self.strike_depth - 1)
        elif self.in_block and t == "span" and self.strike_depth > 0:
            self.strike_depth = max(0, self.strike_depth - 1)

    def handle_data(self, data: str) -> None:
        if self.table_depth > 0 or not self.in_block:
            return
        self.buf.append(data)
        n = len(data.strip())
        self.total_chars += n
        if self.strike_depth > 0:
            self.struck_chars += n

    def _flush(self) -> None:
        if not self.in_block:
            return
        raw = "".join(self.buf)
        text = re.sub(r"[\xa0\s]+", " ", raw).strip()
        if text:
            struck = self.total_chars > 0 and (self.struck_chars >= self.total_chars * 0.6)
            self.blocks.append({
                "tag": self.block_tag,
                "text": text,
                "struck": struck,
            })


# ---------- Roman Numerals ----------

ROMAN_RE = re.compile(
    r"^M{0,3}(CM|CD|D?C{0,3})(XC|XL|L?X{0,3})(IX|IV|V?I{0,3})$"
)

def roman_to_int(s: str) -> int | None:
    s = s.upper()
    if not s or not ROMAN_RE.match(s):
        return None
    vals = {"I": 1, "V": 5, "X": 10, "L": 50, "C": 100, "D": 500, "M": 1000}
    total = 0
    prev = 0
    for ch in reversed(s):
        v = vals[ch]
        total += -v if v < prev else v
        prev = v
    return total


# ---------- LC 95/1998 Regexes ----------

# Art. 1º / Art. 10. / Art. 100-A. / Art. 359-M-A. / Art. 1.040.
ART_RE = re.compile(
    r"^(Art\.?\s*(\d+(?:\.\d{3})*)(?:º|°|\.)?(?:-([A-Za-z]+(?:-[A-Za-z]+)?))?\.?)(?!\s*,)\s*(.*)$"
)
# § 1º / § 10. / § 2º-A. / Parágrafo único.
PAR_RE = re.compile(
    r"^(?:(§\s*(\d+)(?:º|°|\.)?(?:-([A-Za-z]+(?:-[A-Za-z]+)?))?\.?)|(Par[áa]grafo\s+[úu]nico\.?))\s*(.*)$",
    re.I,
)
# I - / IV-A - / LXXVIII - / XII-A (Vide ...)
INC_RE = re.compile(
    r"^(([IVXLCDM]+)(?:-([A-Za-z0-9]+))?)\s*(?:[-–—]\s*|(?=\((?:Revogad|Vetad|Vide|Suprimid)))(.*)$",
    re.I,
)
# a) / b-1)
ALI_RE = re.compile(
    r"^(([a-z])(?:-([A-Za-z0-9]+))?\))\s*(.*)$"
)
# 1. / 2. (items under alíneas)
ITE_RE = re.compile(
    r"^((\d+)\.)\s+(.*)$"
)
# ANEXO I / ANEXO XIV (Revogado...)
ANEXO_RE = re.compile(
    r"^ANEXO\s+([IVXLCDM]+(?:-?[A-Za-z0-9]*)?)\b(.*)$"
)
# Structural headers (non-normative dividers)
STRUCT_HEADER_RE = re.compile(
    r"^(?:PARTE\s+|LIVRO\s+|T[ÍI]TULO\s+|CAP[ÍI]TULO\s+|SE[ÇC][ÃA]O\s+|SUBSE[ÇC][ÃA]O\s+|DISPOSI[ÇC][ÕO]ES\s+|PRE[ÂA]MBULO\b)",
    re.I,
)
# Amending lead-in that introduces quoted text of *another* statute
AMEND_LEADIN_RE = re.compile(
    r"(?:passa\s+a\s+vigorar|passam\s+a\s+vigorar|fica\s+acresc|ficam\s+acresc|com\s+a\s+seguinte\s+reda[çc][ãa]o|com\s+as\s+seguintes\s+altera[çc][õo]es|seguinte\s+cap[íi]tulo|seguinte\s+artigo|seguintes\s+artigos).*:\s*$",
    re.I,
)

# Editorial trailing notes in parentheses: (Redação dada...), (Incluído...), (Revogado...), (Vide...), (VETADO), (“Caput”...)
EDITORIAL_NOTE_RE = re.compile(
    r"\((?:[\"“']?Caput[\"”']?\s+d[oa]|Primitiv[oa]\s+|Artigo\s+|Par[áa]grafo\s+|Inciso\s+|Al[íi]nea\s+|Item\s+|Dispositivo\s+|Reda[çc][ãa]o\s+dada|Inclu[íi]d[oa]|Acrescid[oa]|Alterad[oa]|Revogad[oa]|Suprimid[oa]|Vetad[oa]|VETADO|Vide|Vig[êe]ncia|Produ[çc][ãa]o\s+de\s+efeito|Declarad[oa]|Efic[áa]cia\s+suspensa|Renumerad[oa]|Express[ãa]o|Texto\s+|Nota:|Mantid[oa]\s+pelo)[^)]*(?:\)\.e\s+com\s+nova\s+reda[çc][ãa]o[^)]*)?\)?[.;:]?(?:\s+(?:e|ou))?\s*$",
    re.I,
)
# Consolidation-decree legal-basis source attributions at the end of provisions (e.g. RIR/RIPI/Aduaneiro):
# "(Lei nº 7.713, de 1988, art. 3º, § 4º):", "(Decreto-Lei nº 5.844, de 1943, art. 49, parágrafo único); e"
LEGAL_BASIS_NOTE_RE = re.compile(
    r"\((?:L\s*ei(?:\s+Complementar)?\s+(?:n[º°o.]?\s*)?\d|Decreto(?:\s*-\s*Lei)?\s+(?:n[º°o.]?\s*)?\d|Medida\s+Provis[óo]ria\s+(?:n[º°o.]?\s*)?\d|Constitui[çc][ãa]o\b|Emenda\s+Constitucional\b|Ato\s+(?:das\s+Disposi[çc][õo]es|Complementar|Institucional)|C[óo]digo\s+|Consolida[çc][ãa]o\s+|Resolu[çc][ãa]o\s+|Conv[êe]nio\s+|Conven[çc][ãa]o\s+|Acordo\s+|Protocolo\s+|Tratado\s+|Estatuto\s+|Portaria\s+|Instru[çc][ãa]o\s+|Regulamento\s+|Regimento\s+)[^)]*\)[.;:]?(?:\s+(?:e|ou))?\s*$",
    re.I,
)
# Plural repealed article range: "Arts. 1.768 a 1.773. (Revogados pela Lei ...)"
ARTS_RANGE_RE = re.compile(
    r"^(Arts\.?\s*(\d+(?:\.\d{3})*)(?:º|°)?\s+a\s+(\d+(?:\.\d{3})*)(?:º|°)?\.?)\s*(.*)$",
    re.I,
)


def strip_editorial_notes(text: str, is_decree: bool = False) -> tuple[str, list[str]]:
    """Strip trailing editorial (and consolidation-decree legal-basis) parenthetical annotations."""
    notes: list[str] = []
    cur = text.strip()
    while True:
        m = EDITORIAL_NOTE_RE.search(cur)
        if not m and is_decree:
            m = LEGAL_BASIS_NOTE_RE.search(cur)
        if not m:
            break
        notes.insert(0, m.group(0).strip())
        cur = cur[: m.start()].strip()
    return cur, notes


def classify_status(body: str, notes: list[str], struck: bool) -> str:
    """Determine provision lifecycle status accurately for Brazilian legislation."""
    if struck:
        return "revogado"
    clean = body.strip(" .;:")
    all_notes = " ".join(notes)

    # Check if the provision body is empty/only editorial note
    if not clean:
        # Distinguish veto overridden (would have substantive text, so clean wouldn't be empty)
        if re.search(r"\b(?:VETAD[OA]S?)\b", all_notes, re.I) and not re.search(
            r"mantid[oa]s?\s+pelo\s+Congresso|rejeitad[oa]s?", all_notes, re.I
        ):
            return "vetado"
        if re.search(r"\b(?:Revogad[oa]s?|Suprimid[oa]s?)\b", all_notes, re.I):
            return "revogado"
        if re.search(r"inconstitucion(?:al|ais)", all_notes, re.I):
            return "inconstitucional"

    # Inline pure markers when regex didn't strip due to punctuation
    if re.fullmatch(r"\(?\s*VETAD[OA]S?(?:\s+[^)]*)?\)?\.?;?", clean, re.I):
        return "vetado"
    if re.fullmatch(r"\(?\s*(?:Revogad[oa]s?|Suprimid[oa]s?)(?:\s+[^)]*)?\)?\.?;?", clean, re.I):
        return "revogado"

    # Check STF suspension / unconstitutionality explicitly noted in Câmara compilation
    if re.search(r"declarad[oa]\s+inconstitucional", all_notes, re.I) and not re.search(
        r"sem\s+redu[çc][ãa]o\s+de\s+texto|interpreta[çc][ãa]o\s+conforme", all_notes, re.I
    ):
        return "inconstitucional"
    if re.search(r"efic[áa]cia\s+suspensa", all_notes, re.I):
        return "suspenso"

    return "vigente"


def norm_art_num(num_str: str, suffix: str | None) -> tuple[str, int]:
    digits = num_str.replace(".", "")
    n = int(digits)
    key = f"art{n}"
    if suffix:
        key += f"-{suffix.upper()}"
    return key, n


def norm_par_num(num_str: str | None, suffix: str | None, is_unico: bool) -> str:
    if is_unico:
        return "paru"
    key = f"par{int(num_str)}"  # type: ignore[arg-type]
    if suffix:
        key += f"-{suffix.upper()}"
    return key


def parse_norm(norm_meta: dict) -> dict:
    slug = norm_meta["slug"]
    is_decree = norm_meta.get("kind") == "decreto"
    html_path = HTML_DIR / f"{slug}.html"
    raw_html = html_path.read_text(encoding="utf-8", errors="replace")

    parser = CamaraHTMLParser()
    parser.feed(raw_html)
    blocks = parser.blocks

    provisions: list[dict] = []
    raw_lines_by_art: dict[str, list[str]] = {}
    anexos_seen: set[str] = set()

    scope = ""  # "" for main body, "adct" for ADCT in CF/88
    in_anexos = False
    in_quoted_amendment = False
    last_outer_art_num = 0

    cur_art: str | None = None
    cur_par: str | None = None
    cur_inc: str | None = None
    cur_ali: str | None = None

    def prefix(path: str) -> str:
        return f"{scope}/{path}" if scope else path

    def record_raw(line: str) -> None:
        if cur_art:
            raw_lines_by_art.setdefault(cur_art, []).append(line)

    for idx, blk in enumerate(blocks):
        text = blk["text"]
        struck = blk["struck"]

        # 1. Detect ADCT boundary in CF/88 (after Art. 250)
        if (
            norm_meta.get("has_adct")
            and scope == ""
            and last_outer_art_num >= 240
            and text.upper().startswith("ATO DAS DISPOSIÇÕES CONSTITUCIONAIS TRANSITÓRIAS")
            and len(text) < 80
        ):
            scope = "adct"
            last_outer_art_num = 0
            cur_art = cur_par = cur_inc = cur_ali = None
            in_quoted_amendment = False
            continue

        # 1b. Detect CLT / Federal Decree enacting-decree -> Regulamento body transition
        # (e.g. "Art. 1º Fica aprovado o Regulamento..." followed by "REGULAMENTO..." and "Art. 1º ...")
        if (
            norm_meta.get("kind") in ("dl", "decreto")
            and scope == ""
            and 1 <= last_outer_art_num <= 12
            and re.match(r"^(?:CONSOLIDA[ÇC][ÃA]O\s+DAS\s+LEIS\s+DO\s+TRABALHO|REGULAMENTO\b|ANEXO\s*$)", text, re.I)
            and len(text) < 120
        ):
            intro_scope = "dl_intro" if norm_meta.get("kind") == "dl" else "dec_intro"
            if not any(pr["path"].startswith(intro_scope + "/") for pr in provisions):
                for prev_p in provisions:
                    prev_p["path"] = f"{intro_scope}/" + prev_p["path"]
                    prev_p["parent"] = f"{intro_scope}/" + prev_p["parent"] if prev_p["parent"] else intro_scope
                last_outer_art_num = 0
                cur_art = cur_par = cur_inc = cur_ali = None
                continue

        # 2. Detect ANEXO section (after main articles)
        m_anexo = ANEXO_RE.match(text)
        if m_anexo and last_outer_art_num >= 10 and not in_quoted_amendment:
            # In LC 214, Anexo XVIII..XXIII wrap sub-tables labelled "ANEXO I" etc.
            # Only treat top-level Anexo headers (short lines, not already inside an annex unless sequential Roman)
            anexo_roman = m_anexo.group(1).upper()
            rest = m_anexo.group(2).strip()
            if len(text) < 160:
                in_anexos = True
                anexo_key = f"anexo_{anexo_roman}"
                if anexo_key not in anexos_seen:
                    anexos_seen.add(anexo_key)
                    clean_rest, notes = strip_editorial_notes(rest, is_decree)
                    st = classify_status(clean_rest if clean_rest else "ANEXO", notes, struck)
                    if re.search(r"\bRevogad[oa]\b", rest, re.I):
                        st = "revogado"
                    elif re.search(r"\bVETADO\b", rest, re.I) and not re.search(r"mantid[oa]", rest, re.I):
                        st = "vetado"
                    provisions.append({
                        "path": anexo_key,
                        "level": "anexo",
                        "parent": "",
                        "num": anexo_roman,
                        "raw_num": f"ANEXO {anexo_roman}",
                        "status": st,
                        "text": text,
                        "clean_text": clean_rest,
                        "notes": notes,
                        "line_idx": idx,
                    })
            continue

        if in_anexos:
            continue

        # 3. Handle quoted amendment blocks (e.g., Art. 178 of Lei 14.133 inserting Penal Code Art. 337-E..P)
        starts_quote = text.startswith(('"', "“", "‘", "'"))
        if in_quoted_amendment:
            # Exit quoted amendment if we hit the next sequential outer article (not starting with a quote)
            m_art_check = ART_RE.match(text)
            if m_art_check and not starts_quote:
                _, cand_n = norm_art_num(m_art_check.group(2), m_art_check.group(3))
                # If candidate article number continues the outer statute sequence
                if last_outer_art_num <= cand_n <= last_outer_art_num + 25:
                    in_quoted_amendment = False
                else:
                    # Still an unquoted continuation of amended external statute (e.g. Art. 337-F inside Art. 178)
                    record_raw(text)
                    continue
            elif STRUCT_HEADER_RE.match(text) and not starts_quote and not re.search(r'["”]\s*$', text):
                # Could be a Chapter header inside the quoted amendment (e.g. CAPÍTULO II-B DOS CRIMES EM LICITAÇÕES)
                # Stay in quoted amendment unless next article resumes outer sequence
                record_raw(text)
                continue
            else:
                record_raw(text)
                if re.search(r'["”]\s*\(?NR\)?\.?\s*$', text) or re.search(r'\(NR\)\s*["”]\.?\s*$', text):
                    # Closing quote of an amended block; if next block is quoted it will re-enter via starts_quote
                    in_quoted_amendment = False
                continue

        if starts_quote and cur_art is not None:
            # Quoted external text inside an amending article
            in_quoted_amendment = True
            record_raw(text)
            continue

        # 4. Structural headers (Título, Capítulo, Seção...) — skip as non-provision dividers
        if STRUCT_HEADER_RE.match(text) and len(text) < 160 and not ART_RE.match(text):
            continue

        # 4b. Plural repealed/vetoed article range ("Arts. 1.768 a 1.773. (Revogados...)")
        m_arts_range = ARTS_RANGE_RE.match(text)
        if m_arts_range:
            raw_r, start_s, end_s, body_r = (
                m_arts_range.group(1),
                m_arts_range.group(2),
                m_arts_range.group(3),
                m_arts_range.group(4),
            )
            a1 = int(start_s.replace(".", ""))
            a2 = int(end_s.replace(".", ""))
            if 0 < a2 - a1 <= 100:
                clean_r, notes_r = strip_editorial_notes(body_r, is_decree)
                st_r = classify_status(clean_r, notes_r, struck)
                for n in range(a1, a2 + 1):
                    full_a = prefix(f"art{n}")
                    provisions.append({
                        "path": full_a,
                        "level": "artigo",
                        "parent": scope,
                        "num": str(n),
                        "raw_num": f"Art. {n}",
                        "ord_mark": "",
                        "status": st_r,
                        "text": text,
                        "clean_text": clean_r,
                        "notes": notes_r,
                        "line_idx": idx,
                    })
                last_outer_art_num = max(last_outer_art_num, a2)
                cur_art = prefix(f"art{a2}")
                cur_par = cur_inc = cur_ali = None
                continue

        # 5. Match Artigo (guard against enumeration lines like "Art. 1º, art. 2º e art. 4º...")
        m_art = ART_RE.match(text) if not re.match(r"^Art\.?\s*\d+(?:\.\d{3})*(?:º|°|\.)?(?:-[A-Za-z]+)?\s*,", text) else None
        if m_art:
            raw_num, num_s, suf, body = (
                m_art.group(1),
                m_art.group(2),
                m_art.group(3),
                m_art.group(4),
            )
            ord_mark = "º" if "º" in raw_num else ("°" if "°" in raw_num else "")
            art_key, art_n = norm_art_num(num_s, suf)

            # Guard against stray external-statute Art. jumping wildly (e.g. Art. 337-E after Art. 178 without quote)
            if last_outer_art_num > 0 and art_n > last_outer_art_num + 50 and cur_art is not None:
                in_quoted_amendment = True
                record_raw(text)
                continue

            full_art = prefix(art_key)
            clean_body, notes = strip_editorial_notes(body, is_decree)
            st = classify_status(clean_body, notes, struck)

            cur_art = full_art
            cur_par = None
            cur_inc = None
            cur_ali = None
            if art_n >= last_outer_art_num or (last_outer_art_num - art_n <= 2):
                last_outer_art_num = max(last_outer_art_num, art_n)

            record_raw(text)
            provisions.append({
                "path": full_art,
                "level": "artigo",
                "parent": scope,
                "num": f"{art_n}{'-' + suf.upper() if suf else ''}",
                "raw_num": raw_num.strip(),
                "ord_mark": ord_mark,
                "status": st,
                "text": text,
                "clean_text": clean_body,
                "notes": notes,
                "line_idx": idx,
            })

            if AMEND_LEADIN_RE.search(clean_body):
                in_quoted_amendment = True
            continue

        # Ignore preamble/signature lines before the first article
        if cur_art is None:
            continue

        # 6. Match Parágrafo (§ 1º / Parágrafo único)
        m_par = PAR_RE.match(text)
        if m_par:
            is_unico = m_par.group(4) is not None
            raw_num = (m_par.group(4) if is_unico else m_par.group(1)).strip()
            num_s = m_par.group(2)
            ord_mark = "º" if "º" in raw_num else ("°" if "°" in raw_num else "")
            suf = m_par.group(3)
            body = m_par.group(5)

            par_key = norm_par_num(num_s, suf, is_unico)
            full_par = f"{cur_art}/{par_key}"
            clean_body, notes = strip_editorial_notes(body, is_decree)
            st = classify_status(clean_body, notes, struck)

            cur_par = full_par
            cur_inc = None
            cur_ali = None
            record_raw(text)
            provisions.append({
                "path": full_par,
                "level": "paragrafo",
                "parent": cur_art,
                "num": "unico" if is_unico else f"{int(num_s)}{'-' + suf.upper() if suf else ''}",
                "raw_num": raw_num,
                "ord_mark": ord_mark,
                "status": st,
                "text": text,
                "clean_text": clean_body,
                "notes": notes,
                "line_idx": idx,
            })
            if AMEND_LEADIN_RE.search(clean_body):
                in_quoted_amendment = True
            continue

        # 7. Match Inciso (I -, II -, IV-A -)
        m_inc = INC_RE.match(text)
        if m_inc and roman_to_int(m_inc.group(2)) is not None:
            raw_num = m_inc.group(1).strip()
            rom = m_inc.group(2).upper()
            suf = m_inc.group(3)
            body = m_inc.group(4)

            inc_key = f"inc{rom}" + (f"-{suf.upper()}" if suf else "")
            parent = cur_par if cur_par else cur_art
            full_inc = f"{parent}/{inc_key}"
            clean_body, notes = strip_editorial_notes(body, is_decree)
            st = classify_status(clean_body, notes, struck)

            cur_inc = full_inc
            cur_ali = None
            record_raw(text)
            provisions.append({
                "path": full_inc,
                "level": "inciso",
                "parent": parent,
                "num": rom + (f"-{suf.upper()}" if suf else ""),
                "raw_num": raw_num,
                "ord_mark": "",
                "status": st,
                "text": text,
                "clean_text": clean_body,
                "notes": notes,
                "line_idx": idx,
            })
            continue

        # 8. Match Alínea (a), b), c-1))
        m_ali = ALI_RE.match(text)
        if m_ali:
            raw_num = m_ali.group(1).strip()
            let = m_ali.group(2).lower()
            suf = m_ali.group(3)
            body = m_ali.group(4)

            ali_key = f"ali_{let}" + (f"-{suf.lower()}" if suf else "")
            parent = cur_inc or cur_par or cur_art
            full_ali = f"{parent}/{ali_key}"
            clean_body, notes = strip_editorial_notes(body, is_decree)
            st = classify_status(clean_body, notes, struck)

            cur_ali = full_ali
            record_raw(text)
            provisions.append({
                "path": full_ali,
                "level": "alinea",
                "parent": parent,
                "num": let + (f"-{suf.lower()}" if suf else ""),
                "raw_num": raw_num,
                "ord_mark": "",
                "status": st,
                "text": text,
                "clean_text": clean_body,
                "notes": notes,
                "line_idx": idx,
            })
            continue

        # 9. Match Item (1., 2. under an alínea)
        m_ite = ITE_RE.match(text)
        if m_ite and cur_ali is not None:
            raw_num = m_ite.group(1).strip()
            num_s = m_ite.group(2)
            body = m_ite.group(3)

            ite_key = f"ite{int(num_s)}"
            full_ite = f"{cur_ali}/{ite_key}"
            clean_body, notes = strip_editorial_notes(body, is_decree)
            st = classify_status(clean_body, notes, struck)

            record_raw(text)
            provisions.append({
                "path": full_ite,
                "level": "item",
                "parent": cur_ali,
                "num": str(int(num_s)),
                "raw_num": raw_num,
                "ord_mark": "",
                "status": st,
                "text": text,
                "clean_text": clean_body,
                "notes": notes,
                "line_idx": idx,
            })
            continue

        # Otherwise: continuation line / footnote / signature — record as raw context
        record_raw(text)

    # Propagate inactive parent status to descendants
    status_by_path: dict[str, str] = {}
    for p in provisions:
        # If duplicate path, keep first unless a later one is vigente
        if p["path"] not in status_by_path or p["status"] == "vigente":
            status_by_path[p["path"]] = p["status"]

    for p in provisions:
        if p["status"] == "vigente":
            cur = p["path"]
            while "/" in cur:
                cur = cur.rsplit("/", 1)[0]
                anc_st = status_by_path.get(cur, "vigente")
                if anc_st != "vigente":
                    p["status"] = anc_st
                    break

    counts_level = Counter(p["level"] for p in provisions)
    counts_status = Counter(p["status"] for p in provisions)

    return {
        "slug": slug,
        "lean_module": norm_meta["lean_module"],
        "urn": norm_meta["urn"],
        "kind": norm_meta["kind"],
        "short_name": norm_meta["short_name"],
        "title": norm_meta["title"],
        "status": norm_meta.get("status", "vigente"),
        "stats": {
            "total_provisions": len(provisions),
            "by_level": dict(counts_level),
            "by_status": dict(counts_status),
        },
        "provisions": provisions,
        "raw_lines_by_art": raw_lines_by_art,
    }


def main() -> None:
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    reg = json.loads(REGISTRY_PATH.read_text(encoding="utf-8"))

    total_prov = 0
    for norm in reg["norms"]:
        parsed = parse_norm(norm)
        out_path = OUT_DIR / f"{norm['slug']}.json"
        out_path.write_text(json.dumps(parsed, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        st = parsed["stats"]
        total_prov += st["total_provisions"]
        print(
            f"[parse] {norm['slug']:14s} | {st['total_provisions']:5d} provisions | "
            f"levels={st['by_level']} | status={st['by_status']}"
        )
    print(f"\nTotal provisions parsed across {len(reg['norms'])} norms: {total_prov:,}")


if __name__ == "__main__":
    main()
