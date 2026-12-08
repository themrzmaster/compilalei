#!/usr/bin/env python3
"""Render shareable permalink pages (`/erro/<cid>`) and 1200x630 SVG social cards (`/api/card/<cid>.svg`).

Shared by both `tools/serve_ui.py` (live HTTP server) and `tools/export_static.py` (static bundle).
"""
from __future__ import annotations

import html
import textwrap
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import emenda_gen  # noqa: E402


KIND_LABELS = {
    "refToInactive": ("Remissão a dispositivo revogado ou vetado", "#991B1B", "#FEF2F2"),
    "parUnicoVsPar1": ("Parágrafo único renumerado", "#92400E", "#FFFBEB"),
    "danglingRef": ("Remissão a dispositivo inexistente", "#991B1B", "#FEF2F2"),
    "duplicateDesignation": ("Numeração duplicada (LC 95/1998)", "#92400E", "#FFFBEB"),
    "heldUnconstitutional": ("Inconstitucional (STF)", "#991B1B", "#FEF2F2"),
    "heldUnconstitutionalPartial": ("Inconstitucional parcial (STF)", "#92400E", "#FFFBEB"),
    "definicaoConflitante": ("Divergência conceitual entre leis", "#1D4ED8", "#EFF6FF"),
    "erroDeRedacaoGrave": ("Lacuna ou sobreposição redacional", "#92400E", "#FFFBEB"),
    "definicaoCircular": ("Definição circular", "#6B21A8", "#FAF5FF"),
    "extinctCurrencyOrIndex": ("Moeda ou índice extinto", "#3F3F46", "#F4F4F5"),
}


def esc(s: str) -> str:
    return html.escape(str(s or ""))


def render_svg_card(fault: dict) -> str:
    """Render a crisp 1200x630 editorial SVG card for WhatsApp, LinkedIn, and X."""
    kind = fault.get("kind", "")
    klabel, fg, bg = KIND_LABELS.get(kind, (kind, "#18181B", "#F4F4F5"))
    short = fault.get("citing_short", fault.get("citing_norm", ""))
    loc = emenda_gen.human_path(fault.get("citing_path", ""))
    header_line = f"{short} · {loc}"
    title_lines = textwrap.wrap(fault.get("title", ""), width=46)[:2]
    quote_clean = (fault.get("quote") or fault.get("detail") or "").replace("\n", " ")
    quote_lines = textwrap.wrap(f'"{quote_clean[:230]}"', width=78)[:3]
    blame = fault.get("introduced_by") or "Texto oficial da Câmara"
    ver = fault.get("verification", "")
    seal = "Provado em Lean 4 (0 sorry)" if ver in ("proved_lean", "stf_proved") else "Revisão semântica verificada"
    tier_txt = "Confirmado (Tier 1)" if fault.get("verified_tier") == "tier_1_public" else "Corpus completo (Tier 2)"

    t_svg = "\n".join(
        f'<text x="72" y="{205 + i * 52}" font-family="Georgia, serif" font-size="40" font-weight="500" fill="#18181B">{esc(ln)}</text>'
        for i, ln in enumerate(title_lines)
    )
    q_base = 205 + len(title_lines) * 52 + 46
    q_svg = "\n".join(
        f'<text x="96" y="{q_base + i * 32}" font-family="Georgia, serif" font-size="22" fill="#3F3F46">{esc(ln)}</text>'
        for i, ln in enumerate(quote_lines)
    )
    q_h = max(64, len(quote_lines) * 32 + 28)

    return f"""<svg xmlns="http://www.w3.org/2000/svg" width="1200" height="630" viewBox="0 0 1200 630">
  <rect width="1200" height="630" fill="#FAFAF9"/>
  <rect x="28" y="28" width="1144" height="574" rx="14" fill="#FFFFFF" stroke="#E4E4E7" stroke-width="2"/>
  <rect x="72" y="74" width="{min(560, len(klabel) * 11 + 42)}" height="36" rx="18" fill="{bg}"/>
  <text x="92" y="98" font-family="ui-monospace, SFMono-Regular, Menlo, monospace" font-size="16" font-weight="600" fill="{fg}">{esc(klabel)}</text>
  <text x="1128" y="98" text-anchor="end" font-family="ui-monospace, SFMono-Regular, Menlo, monospace" font-size="15" fill="#0D5C46">{esc(seal)}</text>
  <text x="72" y="148" font-family="Inter, -apple-system, sans-serif" font-size="21" font-weight="600" fill="#52525B">{esc(header_line)}</text>
  {t_svg}
  <rect x="72" y="{q_base - 28}" width="4" height="{q_h}" fill="#A1A1AA"/>
  {q_svg}
  <line x1="72" y1="518" x2="1128" y2="518" stroke="#E4E4E7" stroke-width="1.5"/>
  <text x="72" y="558" font-family="Inter, -apple-system, sans-serif" font-size="18" fill="#52525B">Origem: <tspan fill="#18181B" font-weight="600">{esc(blame)}</tspan></text>
  <text x="1128" y="558" text-anchor="end" font-family="ui-monospace, SFMono-Regular, Menlo, monospace" font-size="17" fill="#52525B">CompilaLei · {esc(tier_txt)}</text>
</svg>
"""


def render_permalink_html(
    fault: dict,
    norm_meta: dict,
    citing_prov: dict | None,
    base_url: str = "",
    card_path: str | None = None,
) -> str:
    """Render standalone `/erro/<cid>` HTML page with OG tags and LC 95/1998 amendment draft."""
    cid = fault["id"]
    kind = fault.get("kind", "")
    klabel, fg, bg = KIND_LABELS.get(kind, (kind, "#18181B", "#F4F4F5"))
    short = fault.get("citing_short", fault.get("citing_norm", ""))
    loc = emenda_gen.human_path(fault.get("citing_path", ""))
    title = fault.get("title", "")
    detail = fault.get("detail", "")
    quote = (citing_prov or {}).get("text") or fault.get("quote") or ""
    blame = fault.get("introduced_by") or "Texto oficial"
    url_camara = fault.get("citing_url") or norm_meta.get("camara_html_url") or ""
    em = emenda_gen.generate_emenda(fault, norm_meta, citing_prov)
    ver = fault.get("verification", "")
    seal = "Provado em Lean 4 (zero sorry)" if ver in ("proved_lean", "stf_proved") else "Revisão semântica verificada"
    tier_label = "Confirmado para publicação (Tier 1)" if fault.get("verified_tier") == "tier_1_public" else "Corpus completo (Tier 2)"
    img_url = card_path or f"{base_url}/api/card/{cid}.svg"
    page_url = f"{base_url}/erro/{cid}"

    lean_block = ""
    if fault.get("lean_theorem"):
        lean_block = f"""
        <div class="meta-item">
          <div class="lbl">Teorema Lean 4</div>
          <div class="val mono">{esc(fault['lean_theorem'])}</div>
        </div>
        """

    return f"""<!doctype html>
<html lang="pt-BR">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>{esc(short)} ({esc(loc)}) | CompilaLei</title>
  <link rel="icon" type="image/png" href="/assets/favicon.png" />
  <meta name="description" content="{esc(title)}" />
  <meta property="og:type" content="article" />
  <meta property="og:title" content="{esc(short)} ({esc(loc)}): {esc(title)}" />
  <meta property="og:description" content="{esc(detail[:220])}" />
  <meta property="og:image" content="{esc(img_url)}" />
  <meta property="og:url" content="{esc(page_url)}" />
  <meta name="twitter:card" content="summary_large_image" />
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&family=JetBrains+Mono:wght@400;500&family=Newsreader:wght@400;500;600&display=swap" rel="stylesheet" />
  <style>
    body {{ margin:0; background:#fafaf9; color:#18181b; font-family:'Inter',-apple-system,sans-serif; font-size:15px; line-height:1.6; }}
    .wrap {{ max-width:760px; margin:0 auto; padding:2rem 1.25rem 4rem; }}
    .top {{ display:flex; justify-content:space-between; align-items:center; padding-bottom:1rem; border-bottom:1px solid #e4e4e7; margin-bottom:1.75rem; font-size:.85rem; }}
    .top a {{ color:#52525b; text-decoration:none; }}
    .top a:hover {{ color:#18181b; }}
    .pill {{ display:inline-block; padding:.2rem .65rem; border-radius:999px; font-size:.76rem; font-family:'JetBrains Mono',monospace; font-weight:500; background:{bg}; color:{fg}; }}
    .seal {{ font-family:'JetBrains Mono',monospace; font-size:.76rem; color:#166534; margin-left:.6rem; }}
    h1 {{ font-family:'Newsreader',Georgia,serif; font-size:1.9rem; font-weight:500; line-height:1.22; margin:.75rem 0; }}
    .loc {{ font-family:'JetBrains Mono',monospace; font-size:.86rem; color:#52525b; margin-bottom:1rem; }}
    .card {{ background:#fff; border:1px solid #e4e4e7; border-radius:10px; padding:1.4rem 1.5rem; margin-bottom:1.25rem; }}
    .meta {{ display:grid; grid-template-columns:repeat(2,1fr); gap:1rem; padding:.9rem 0; border-top:1px solid #e4e4e7; border-bottom:1px solid #e4e4e7; margin:1rem 0; font-size:.85rem; }}
    .lbl {{ font-size:.72rem; text-transform:uppercase; letter-spacing:.04em; color:#71717a; }}
    .val {{ font-weight:500; margin-top:.15rem; word-break:break-word; }}
    .mono {{ font-family:'JetBrains Mono',monospace; font-size:.78rem; }}
    blockquote {{ margin:1rem 0; padding:.8rem 1rem; background:#f4f4f5; border-left:3px solid #a1a1aa; font-family:'Newsreader',Georgia,serif; font-size:1rem; white-space:pre-line; }}
    pre {{ background:#18181b; color:#f4f4f5; padding:1rem; border-radius:8px; overflow-x:auto; font-family:'JetBrains Mono',monospace; font-size:.8rem; white-space:pre-wrap; }}
    .actions {{ display:flex; flex-wrap:wrap; gap:.6rem; margin-top:1rem; }}
    .btn {{ display:inline-flex; align-items:center; padding:.45rem .85rem; border-radius:6px; font-size:.82rem; font-weight:500; text-decoration:none; border:1px solid #d4d4d8; color:#18181b; background:#fff; cursor:pointer; font-family:inherit; }}
    .btn.primary {{ background:#18181b; color:#fff; border-color:#18181b; }}
    .preview-img {{ width:100%; border:1px solid #e4e4e7; border-radius:8px; margin-top:.75rem; }}
    @media (max-width:600px) {{ .meta {{ grid-template-columns:1fr; }} }}
  </style>
</head>
<body>
  <div class="wrap">
    <nav class="top">
      <a href="/" style="display:inline-flex;align-items:center;gap:0.5rem;font-weight:600;color:#141413;">
        <img src="/assets/logo-mark.png" alt="CompilaLei" width="24" height="24" style="border-radius:5px;" />
        <span>&larr; CompilaLei</span>
      </a>
      <a href="/dossie">Dossiê Reforma Tributária</a>
    </nav>

    <article class="card">
      <div>
        <span class="pill">{esc(klabel)}</span>
        <span class="seal">{esc(seal)}</span>
      </div>
      <h1>{esc(title)}</h1>
      <div class="loc">{esc(short)} · {esc(loc)}</div>
      <p>{esc(detail)}</p>

      <div class="meta">
        <div class="meta-item">
          <div class="lbl">Origem atribuída</div>
          <div class="val">{esc(blame)}</div>
        </div>
        <div class="meta-item">
          <div class="lbl">Nível de verificação</div>
          <div class="val">{esc(tier_label)}</div>
        </div>
        {lean_block}
        <div class="meta-item">
          <div class="lbl">Fonte oficial</div>
          <div class="val">{f'<a href="{esc(url_camara)}" target="_blank" rel="noopener">Abrir texto na Câmara</a>' if url_camara else 'Corpus oficial'}</div>
        </div>
      </div>

      <div class="lbl">Texto oficial citado</div>
      <blockquote>{esc(quote)}</blockquote>

      <div class="actions">
        <a class="btn primary" href="/#erro={esc(cid)}">Abrir no explorador</a>
        <a class="btn" href="{esc(img_url)}" target="_blank" rel="noopener">Abrir cartão SVG</a>
        <button class="btn" onclick="navigator.clipboard.writeText(window.location.href).then(()=>this.textContent='Link copiado')">Copiar link</button>
      </div>
    </article>

    <section class="card">
      <div class="lbl">Proposta de emenda corretiva (LC 95/1998)</div>
      <p style="font-size:.88rem;color:#52525b;margin:.35rem 0 .75rem;">{esc(em['verification_note'])}</p>
      <pre id="emenda-pre">{esc(em['draft'])}</pre>
      <div class="actions">
        <button class="btn" onclick="navigator.clipboard.writeText(document.getElementById('emenda-pre').textContent).then(()=>this.textContent='Minuta copiada')">Copiar minuta</button>
      </div>
    </section>

    <section class="card">
      <div class="lbl">Cartão de compartilhamento (WhatsApp / LinkedIn / X)</div>
      <img class="preview-img" src="{esc(img_url)}" alt="Cartão editorial de {esc(short)} {esc(loc)}" />
    </section>
  </div>
</body>
</html>
"""
