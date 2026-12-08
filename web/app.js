/* CompilaLei — Minimal Benchmark UI Controller */
const state = {
  overview: null,
  analytics: null,
  watchdog: null,
  showcase: [],
  faults: [],
  filtered: [],
  selectedId: null,
  norms: [],
  definitions: null,
  activeMetric: 'all',
  filters: { q: '', kind: '', norm: '', blame: '', tier: 'tier_1_public', customFn: null },
  graph: { mode: 'broken', data: null, nodes: [], edges: [], selected: null },
};

const KIND_PT = {
  refToInactive: 'Remissão a revogado/vetado',
  heldUnconstitutional: 'STF Inconstitucional (Total)',
  heldUnconstitutionalPartial: 'STF Inconstitucional Parcial',
  parUnicoVsPar1: 'Parágrafo único → § 1º',
  danglingRef: 'Remissão inexistente',
  duplicateDesignation: 'Duplicidade LC 95',
  extinctCurrencyOrIndex: 'Moeda/índice extinto',
  contradicao: 'Contradição lógica (IA)',
  lacunaDeRamos: 'Lacuna de faixas (IA)',
  condicaoVacua: 'Condição vaga/vácua (IA)',
  definicaoCircular: 'Definição circular (IA)',
  definicaoConflitante: 'Definição conflitante (IA)',
  erroDeRedacaoGrave: 'Erro de redação (IA)',
};

const esc = (s) =>
  String(s ?? '')
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;');

const fmt = (n) => Number(n ?? 0).toLocaleString('pt-BR');

function hiPhrase(quote, phrase) {
  const safe = esc(quote || '');
  if (!phrase || phrase.length < 3) return safe;
  try {
    return safe.replace(new RegExp(phrase.replace(/[.*+?^${}()|[\]\\]/g, '\\$&'), 'gi'), (m) => `<mark>${m}</mark>`);
  } catch {
    return safe;
  }
}

async function getJSON(url, opts) {
  const r = await fetch(url, opts);
  const d = await r.json();
  if (!r.ok) throw new Error(d.error || `HTTP ${r.status}`);
  return d;
}

/* ---------- Top Navigation & Sub-Views ---------- */
function openTab(tab) {
  document.querySelectorAll('.nav-link').forEach((b) => {
    const on = b.dataset.tab === tab;
    b.classList.toggle('active', on);
    b.setAttribute('aria-selected', on ? 'true' : 'false');
  });
  document.querySelectorAll('.view').forEach((v) => v.classList.toggle('active', v.id === `view-${tab}`));
}

function openSubView(sv) {
  document.querySelectorAll('#view-erros .sw-btn').forEach((b) => b.classList.toggle('active', b.dataset.subview === sv));
  document.querySelectorAll('#view-erros .subview').forEach((el) => el.classList.toggle('active', el.id === `subview-${sv}`));
  if (sv === 'grafo' && !state.graph.data) loadGraph(state.graph.mode);
}

function openCorpusView(cv) {
  document.querySelectorAll('#view-corpus .sw-btn').forEach((b) => b.classList.toggle('active', b.dataset.cview === cv));
  document.querySelectorAll('#view-corpus .csubview').forEach((el) => el.classList.toggle('active', el.id === `csubview-${cv}`));
}

document.querySelectorAll('.nav-link').forEach((b) => b.addEventListener('click', () => openTab(b.dataset.tab)));
document.querySelectorAll('#view-erros .sw-btn').forEach((b) => b.addEventListener('click', () => openSubView(b.dataset.subview)));
document.querySelectorAll('#view-corpus .sw-btn').forEach((b) => b.addEventListener('click', () => openCorpusView(b.dataset.cview)));
document.getElementById('brand-home').addEventListener('click', (e) => { e.preventDefault(); openTab('erros'); openSubView('lista'); });
const ctaRadar = document.getElementById('cta-open-radar');
if (ctaRadar) ctaRadar.addEventListener('click', () => openTab('radar'));

/* ---------- Metric Strip (Quiet Clickable Filters) ---------- */
function renderMetrics() {
  const ov = state.overview;
  const hi = state.analytics?.highlights || {};
  const v = ov.by_verification || {};

  document.getElementById('nav-count-faults').textContent = fmt(ov.faults_total);
  document.getElementById('nav-count-norms').textContent = fmt(ov.norms_count);
  document.getElementById('nav-count-radar').textContent = fmt(state.watchdog?.bills_checked || 0);

  document.getElementById('summary-subtitle').innerHTML =
    `<strong>${fmt(ov.norms_count)} leis e decretos</strong> · ${fmt(ov.total_provisions)} dispositivos · ` +
    `${fmt(ov.refs_proved_vigente)} remissões provadas vigentes no kernel Lean 4 (${fmt(ov.refs_cross_norm_vigente)} entre normas distintas).`;

  const pills = [
    { id: 'all', label: 'Todos', count: ov.faults_total, dot: '#111827', fn: null },
    { id: 'lean', label: 'Provados em Lean', count: v.proved_lean || 0, dot: '#0F766E', fn: (f) => f.verification === 'proved_lean' },
    { id: 'stf', label: 'STF Inconstitucionais', count: (hi.stf_total || 0) + (hi.stf_partial || 0), dot: '#DC2626', fn: (f) => f.verification === 'stf_proved' },
    { id: 'sem', label: 'Semântica IA (2x)', count: v.semantic_two_pass || 0, dot: '#B45309', fn: (f) => f.verification === 'semantic_two_pass' },
    { id: 'tax', label: 'Reforma Tributária', count: hi.tax_reform || 0, dot: '#0F766E', fn: (f) => ['lc214_2025', 'lc227_2026'].includes(f.citing_norm) },
    { id: 'veto', label: 'Citam Vetados', count: hi.veto_broken || 0, dot: '#DC2626', fn: (f) => f.target_status === 'vetado' },
    { id: 'decrees', label: 'Decretos Federais', count: hi.decrees || 0, dot: '#7C3AED', fn: (f) => String(f.citing_norm).startsWith('dec') },
  ];

  const strip = document.getElementById('metric-strip');
  strip.innerHTML = pills
    .map(
      (p) => `
    <button type="button" class="m-pill ${state.activeMetric === p.id ? 'active' : ''}" data-mid="${p.id}">
      <span class="m-dot" style="background:${state.activeMetric === p.id ? '#FFFFFF' : p.dot};"></span>
      <span>${esc(p.label)}</span>
      <strong>${fmt(p.count)}</strong>
    </button>
  `
    )
    .join('');

  strip.querySelectorAll('.m-pill').forEach((btn) => {
    btn.addEventListener('click', () => {
      const id = btn.dataset.mid;
      const found = pills.find((x) => x.id === id);
      state.activeMetric = id;
      state.filters.blame = '';
      state.filters.customFn = found ? found.fn : null;
      openSubView('lista');
      renderMetrics();
      applyFilters();
    });
  });
}

function renderShowcase() {
  const grid = document.getElementById('showcase-grid');
  if (!grid || !state.showcase.length) return;
  grid.innerHTML = state.showcase
    .map(
      (c) => `
      <button type="button" class="sc-card" data-cid="${esc(c.id)}">
        <div class="sc-top">
          <span class="sc-tag">${esc(c.tag)}</span>
          <span>${c.verification === 'semantic_two_pass' ? 'Semântica' : 'Lean 4'}</span>
        </div>
        <div class="sc-law">${esc(c.law)} · ${esc(c.loc)}</div>
        <div class="sc-blurb">${esc(c.blurb)}</div>
      </button>
    `
    )
    .join('');

  grid.querySelectorAll('.sc-card').forEach((btn) => {
    btn.addEventListener('click', () => {
      focusFaultById(btn.dataset.cid);
    });
  });
}

function focusFaultById(cid) {
  if (!cid) return;
  const hit = state.faults.find((x) => x.id === cid);
  if (!hit) return;
  openTab('erros');
  openSubView('lista');
  state.activeMetric = 'all';
  state.filters = {
    q: '',
    kind: '',
    norm: '',
    blame: '',
    tier: hit.verified_tier === 'tier_1_public' ? 'tier_1_public' : '',
    customFn: null,
  };
  document.getElementById('q-input').value = '';
  document.getElementById('sel-kind').value = '';
  document.getElementById('sel-norm').value = '';
  document.getElementById('sel-tier').value = state.filters.tier;
  state.selectedId = cid;
  renderMetrics();
  applyFilters();
  const row = document.querySelector(`.item-row[data-id="${CSS.escape(cid)}"]`);
  if (row) row.scrollIntoView({ block: 'center', behavior: 'smooth' });
  document.getElementById('fault-detail').scrollIntoView({ block: 'nearest', behavior: 'smooth' });
}

/* ---------- Explorer Filters & Master-Detail ---------- */
function clearFilters() {
  state.activeMetric = 'all';
  state.filters = { q: '', kind: '', norm: '', blame: '', tier: 'tier_1_public', customFn: null };
  document.getElementById('q-input').value = '';
  document.getElementById('sel-kind').value = '';
  document.getElementById('sel-norm').value = '';
  document.getElementById('sel-tier').value = 'tier_1_public';
  renderMetrics();
  applyFilters();
}

function applyFilters() {
  const { q, kind, norm, blame, tier, customFn } = state.filters;
  const ql = q.trim().toLowerCase();

  state.filtered = state.faults.filter((f) => {
    if (tier && f.verified_tier !== tier) return false;
    if (customFn && !customFn(f)) return false;
    if (kind && f.kind !== kind) return false;
    if (norm && f.citing_norm !== norm && f.target_norm !== norm) return false;
    if (blame && f.introduced_by !== blame) return false;
    if (ql) {
      const hay = `${f.title} ${f.detail} ${f.quote} ${f.citing_short} ${f.citing_path} ${f.target_path} ${f.phrase} ${f.introduced_by || ''}`.toLowerCase();
      if (!hay.includes(ql)) return false;
    }
    return true;
  });

  const dirty = Boolean(ql || kind || norm || blame || customFn || tier !== 'tier_1_public');
  document.getElementById('btn-reset').hidden = !dirty;
  document.getElementById('list-count').textContent =
    `${fmt(state.filtered.length)} de ${fmt(state.faults.length)}` + (blame ? ` · Origem: ${blame}` : '');

  if (!state.filtered.some((x) => x.id === state.selectedId)) {
    state.selectedId = state.filtered[0]?.id || null;
  }
  renderList();
  renderDetail();
}

function tagFor(f) {
  if (f.kind === 'heldUnconstitutional') return ['tag-red', 'STF Total'];
  if (f.kind === 'heldUnconstitutionalPartial') return ['tag-amber', 'STF Parcial'];
  if (f.verification === 'semantic_two_pass') return ['tag-amber', 'Semântica IA'];
  if (f.verification === 'proved_lean') return ['tag-lean', KIND_PT[f.kind] || f.kind];
  return ['tag-gray', KIND_PT[f.kind] || f.kind];
}

function renderList() {
  const el = document.getElementById('fault-list');
  if (!state.filtered.length) {
    el.innerHTML = `<div class="empty">Nenhum erro encontrado com esses filtros.</div>`;
    return;
  }
  el.innerHTML = state.filtered
    .map((f) => {
      const [cls, lbl] = tagFor(f);
      const act = f.id === state.selectedId ? 'active' : '';
      return `
        <div class="item-row ${act}" data-id="${esc(f.id)}">
          <div class="item-row-top">
            <span class="item-loc">${esc(f.citing_short)} · ${esc(f.citing_path)}</span>
            <span class="tag ${cls}">${esc(lbl)}</span>
          </div>
          <div class="item-title">${esc(f.title)}</div>
          ${f.introduced_by ? `<div class="item-blame">Origem: ${esc(f.introduced_by)}</div>` : ''}
        </div>
      `;
    })
    .join('');

  el.querySelectorAll('.item-row').forEach((row) => {
    row.addEventListener('click', () => {
      state.selectedId = row.dataset.id;
      renderList();
      renderDetail();
    });
  });
}

function artIdOf(path) {
  const p = String(path || '').split('/');
  return ['adct', 'dl_intro', 'dec_intro'].includes(p[0]) ? p.slice(0, 2).join('/') : p[0];
}

function renderDetail() {
  const el = document.getElementById('fault-detail');
  const f = state.filtered.find((x) => x.id === state.selectedId);
  if (!f) {
    el.innerHTML = `<div class="empty">Selecione um erro à esquerda para inspecionar.</div>`;
    return;
  }

  const [cls, lbl] = tagFor(f);
  const showLink = ['refToInactive', 'danglingRef', 'parUnicoVsPar1'].includes(f.kind);

  el.innerHTML = `
    <div class="detail-eyebrow">
      <span class="tag ${cls}">${esc(lbl)}</span>
      <span class="tag tag-gray">${esc(KIND_PT[f.kind] || f.kind)}</span>
      <span class="tag ${f.verified_tier === 'tier_1_public' ? 'tag-lean' : 'tag-gray'}">${f.verified_tier === 'tier_1_public' ? 'Tier 1 · Confirmado' : 'Tier 2 · Corpus'}</span>
      ${f.introduced_by ? `<span class="tag tag-gray">Origem: ${esc(f.introduced_by)}</span>` : ''}
    </div>

    <h2 class="detail-title">${esc(f.title)}</h2>

    ${showLink ? `
      <div class="link-strip">
        <div class="link-box">
          <div class="lbl">Dispositivo citante</div>
          <div class="ref">${esc(f.citing_short)} · ${esc(f.citing_path)}</div>
          <div style="font-size:0.74rem; color:var(--teal); font-weight:600;">● VIGENTE</div>
        </div>
        <div class="link-sep">cita "${esc(f.phrase)}" →</div>
        <div class="link-box">
          <div class="lbl">Alvo citado</div>
          <div class="ref">${esc(f.target_short)} ${f.target_path ? '· ' + esc(f.target_path) : ''}</div>
          <div style="font-size:0.74rem; color:var(--red); font-weight:600;">✕ ${esc(String(f.target_status).toUpperCase())}</div>
        </div>
      </div>
    ` : ''}

    <div class="block">
      <div class="block-label">Diagnóstico</div>
      <p style="margin:0; color:var(--ink-2);">${esc(f.detail)}</p>
    </div>

    <div class="block">
      <div class="block-label">Texto oficial (${esc(f.citing_short)} · <code>${esc(f.citing_path)}</code>)</div>
      <blockquote class="quote-box">${hiPhrase(f.quote, f.phrase)}</blockquote>
    </div>

    ${f.fix ? `
      <div class="block">
        <div class="block-label">Correção sugerida</div>
        <div class="fix-note">${esc(f.fix)}</div>
      </div>
    ` : ''}

    ${f.lean_theorem ? `
      <div class="block">
        <div class="block-label">Prova verificada no kernel Lean 4</div>
        <div class="code-strip"><span class="kw">theorem</span> ${esc(f.lean_theorem)} : <span class="ok">holds = true</span> := <span class="kw">by decide</span></div>
      </div>
    ` : f.models ? `
      <div class="block">
        <div class="block-label">Auditoria semântica em duas leituras</div>
        <div class="code-strip">Pass 1: <span class="kw">${esc(f.models.pass1)}</span> · Pass 2 adversarial: <span class="ok">${esc(f.models.pass2)} (${esc(f.severity)})</span></div>
      </div>
    ` : ''}

    <div class="detail-actions">
      <button type="button" class="btn-subtle" id="act-emenda">Gerar emenda (LC 95)</button>
      <button type="button" class="btn-subtle" id="act-read">Ler artigo completo</button>
      <button type="button" class="btn-subtle" id="act-copy">Copiar parecer</button>
      <button type="button" class="btn-subtle" id="act-sim">Simular impacto</button>
      <a class="btn-subtle" href="/erro/${esc(f.id)}" target="_blank" rel="noopener">Cartão &amp; link ↗</a>
      ${f.citing_url ? `<a class="btn-subtle" href="${esc(f.citing_url)}" target="_blank" rel="noopener">Câmara ↗</a>` : ''}
    </div>
    <div id="emenda-slot"></div>
    <div id="art-slot"></div>
  `;

  document.getElementById('act-emenda').addEventListener('click', async () => {
    const slot = document.getElementById('emenda-slot');
    if (slot.innerHTML) { slot.innerHTML = ''; return; }
    slot.innerHTML = `<div class="emenda-box">Gerando minuta conforme LC 95/1998...</div>`;
    try {
      const em = await getJSON(`/api/emenda/${encodeURIComponent(f.id)}`);
      slot.innerHTML = `
        <div class="emenda-box">
          <div style="display:flex;justify-content:space-between;align-items:center;gap:0.5rem;">
            <strong style="font-size:0.82rem;">Proposta de emenda corretiva (LC 95/1998)</strong>
            <button type="button" class="btn-subtle" id="act-copy-emenda" style="padding:0.2rem 0.55rem;font-size:0.74rem;">Copiar minuta</button>
          </div>
          <p style="font-size:0.79rem;color:var(--muted);margin:0.35rem 0 0;">${esc(em.verification_note)}</p>
          <pre>${esc(em.draft)}</pre>
        </div>
      `;
      document.getElementById('act-copy-emenda').addEventListener('click', async (ev) => {
        await navigator.clipboard.writeText(em.draft);
        ev.currentTarget.textContent = '✓ Copiada';
        setTimeout(() => (ev.currentTarget.textContent = 'Copiar minuta'), 1400);
      });
    } catch (err) {
      slot.innerHTML = `<div class="emenda-box">Não disponível: ${esc(err.message)}</div>`;
    }
  });

  document.getElementById('act-read').addEventListener('click', async () => {
    const slot = document.getElementById('art-slot');
    if (slot.innerHTML) { slot.innerHTML = ''; return; }
    const aid = artIdOf(f.citing_path);
    slot.innerHTML = `<div class="article-drawer">Carregando ${esc(aid)}...</div>`;
    try {
      const d = await getJSON(`/api/norms/${encodeURIComponent(f.citing_norm)}/article/${encodeURIComponent(aid)}`);
      slot.innerHTML = `
        <div class="article-drawer">
          <div style="font-weight:600; font-size:0.79rem; margin-bottom:0.45rem;">${esc(d.short_name)} — ${esc(d.art_id)}</div>
          ${d.provisions.map((p) => `
            <div class="art-line ${p.path === f.citing_path ? 'focus' : ''} ${!['vigente', 'inconstitucionalParcial'].includes(p.status) ? 'inact' : ''}">
              <code class="muted">[${esc(p.path)} · ${esc(p.status)}]</code> ${esc(p.text)}
            </div>
          `).join('')}
        </div>
      `;
    } catch (err) {
      slot.innerHTML = `<div class="article-drawer">Não disponível: ${esc(err.message)}</div>`;
    }
  });

  document.getElementById('act-copy').addEventListener('click', async (e) => {
    const btn = e.currentTarget;
    const txt = [
      `[CompilaLei] ${f.title}`,
      `Norma: ${f.citing_short} (${f.citing_path})`,
      f.introduced_by ? `Origem: ${f.introduced_by}` : '',
      `Diagnóstico: ${f.detail}`,
      `Texto oficial: "${f.quote}"`,
      f.fix ? `Correção sugerida: ${f.fix}` : '',
      f.lean_theorem ? `Lean 4: theorem ${f.lean_theorem} : holds = true := by decide` : '',
    ].filter(Boolean).join('\n');
    await navigator.clipboard.writeText(txt);
    btn.textContent = '✓ Copiado';
    setTimeout(() => (btn.textContent = 'Copiar parecer'), 1500);
  });

  document.getElementById('act-sim').addEventListener('click', () => {
    openTab('radar');
    const s = document.getElementById('s-norm');
    if ([...s.options].some((o) => o.value === f.citing_norm)) {
      s.value = f.citing_norm;
      loadQuickPaths(f.citing_norm);
    }
    document.getElementById('s-path').value = f.citing_path;
    runSim();
  });
}

/* ---------- Subview 1B: Ranking & Blame ---------- */
function renderRanking() {
  const blameTop = state.analytics?.blame?.top_sources?.slice(0, 14) || [];
  const normTop = state.analytics?.top_norms?.slice(0, 14) || [];

  const maxB = Math.max(1, ...blameTop.map((x) => x.count));
  const bEl = document.getElementById('blame-bars');
  bEl.innerHTML = blameTop
    .map(
      (b) => `
    <div class="rank-row" data-blame="${esc(b.source)}">
      <span class="rank-lbl" title="${esc(b.source)}">${esc(b.source)}</span>
      <span class="rank-track"><span class="rank-fill red" style="width:${(b.count / maxB) * 100}%"></span></span>
      <span class="rank-num">${b.count}</span>
    </div>
  `
    )
    .join('');
  bEl.querySelectorAll('.rank-row').forEach((r) => {
    r.addEventListener('click', () => {
      clearFilters();
      state.filters.blame = r.dataset.blame;
      openSubView('lista');
      applyFilters();
    });
  });

  const maxN = Math.max(1, ...normTop.map((x) => x.faults));
  const nEl = document.getElementById('norm-bars');
  nEl.innerHTML = normTop
    .map(
      (n) => `
    <div class="rank-row" data-slug="${esc(n.slug)}">
      <span class="rank-lbl" title="${esc(n.short_name)}">${esc(n.short_name)}</span>
      <span class="rank-track"><span class="rank-fill" style="width:${(n.faults / maxN) * 100}%"></span></span>
      <span class="rank-num">${n.faults}</span>
    </div>
  `
    )
    .join('');
  nEl.querySelectorAll('.rank-row').forEach((r) => {
    r.addEventListener('click', () => {
      clearFilters();
      state.filters.norm = r.dataset.slug;
      document.getElementById('sel-norm').value = r.dataset.slug;
      openSubView('lista');
      applyFilters();
    });
  });
}

/* ---------- Subview 1C: Interactive Legal Graph ---------- */
const G_COL = {
  cf: { fill: '#111827', stroke: '#D97706', text: '#FFF' },
  lc: { fill: '#0F766E', stroke: '#115E59', text: '#FFF' },
  lei: { fill: '#2563EB', stroke: '#1D4ED8', text: '#FFF' },
  dl: { fill: '#4B5563', stroke: '#374151', text: '#FFF' },
  decreto: { fill: '#7C3AED', stroke: '#6D28D9', text: '#FFF' },
  revogada: { fill: '#FEF2F2', stroke: '#DC2626', text: '#991B1B' },
};

async function loadGraph(mode) {
  state.graph.mode = mode;
  state.graph.selected = null;
  document.getElementById('graph-side').innerHTML = `<div class="empty">Calculando grafo...</div>`;
  const data = await getJSON(`/api/graph?mode=${encodeURIComponent(mode)}`);
  state.graph.data = data;
  layoutGraph(data);
}

function layoutGraph(data) {
  const W = 960, H = 600, cx = W / 2, cy = H / 2;
  const nodes = data.nodes.map((n, i) => {
    const a = (2 * Math.PI * i) / Math.max(1, data.nodes.length);
    const rad = n.id === 'cf88' ? 0 : n.is_ghost ? 245 : 165 + (i % 3) * 42;
    const r = n.id === 'cf88' ? 26 : Math.max(10, Math.min(22, 8.5 + Math.sqrt(n.degree || 1) * 1.1));
    return { ...n, r, x: cx + Math.cos(a) * rad, y: cy + Math.sin(a) * rad, vx: 0, vy: 0 };
  });
  const byId = Object.fromEntries(nodes.map((n) => [n.id, n]));
  const edges = data.edges.filter((e) => byId[e.source] && byId[e.target]);

  const kRep = nodes.length > 40 ? 3800 : 6400;
  for (let it = 0; it < 120; it++) {
    const cool = 1 - it / 130;
    for (let i = 0; i < nodes.length; i++) {
      for (let j = i + 1; j < nodes.length; j++) {
        const a = nodes[i], b = nodes[j];
        const dx = a.x - b.x, dy = a.y - b.y;
        const d2 = dx * dx + dy * dy + 1, d = Math.sqrt(d2);
        const f = (kRep / d2) * cool;
        a.vx += (dx / d) * f; a.vy += (dy / d) * f;
        b.vx -= (dx / d) * f; b.vy -= (dy / d) * f;
      }
    }
    for (const e of edges) {
      const a = byId[e.source], b = byId[e.target];
      const dx = b.x - a.x, dy = b.y - a.y, d = Math.sqrt(dx * dx + dy * dy) || 1;
      const f = (d - 140) * 0.03 * cool;
      a.vx += (dx / d) * f; a.vy += (dy / d) * f;
      b.vx -= (dx / d) * f; b.vy -= (dy / d) * f;
    }
    for (const n of nodes) {
      if (n.id === 'cf88') { n.x = cx; n.y = cy; continue; }
      n.vx += (cx - n.x) * 0.008; n.vy += (cy - n.y) * 0.008;
      n.x = Math.max(55, Math.min(W - 55, n.x + n.vx * 0.45));
      n.y = Math.max(40, Math.min(H - 40, n.y + n.vy * 0.45));
      n.vx *= 0.65; n.vy *= 0.65;
    }
  }
  state.graph.nodes = nodes;
  state.graph.edges = edges;
  drawGraph();
  const pick = byId['cf88'] || byId['inactive_lei8666_1993'] || nodes[0];
  if (pick) focusNode(pick.id);
}

function drawGraph() {
  const svg = document.getElementById('graph-svg');
  const { nodes, edges, selected } = state.graph;
  const byId = Object.fromEntries(nodes.map((n) => [n.id, n]));
  const near = new Set();
  if (selected) {
    near.add(selected);
    edges.forEach((e) => {
      if (e.source === selected) near.add(e.target);
      if (e.target === selected) near.add(e.source);
    });
  }

  const eHtml = edges.map((e) => {
    const a = byId[e.source], b = byId[e.target];
    const bad = e.broken > 0;
    const hit = !selected || e.source === selected || e.target === selected;
    const mx = (a.x + b.x) / 2 + (b.y - a.y) * 0.08;
    const my = (a.y + b.y) / 2 - (b.x - a.x) * 0.08;
    return `<path d="M ${a.x.toFixed(1)} ${a.y.toFixed(1)} Q ${mx.toFixed(1)} ${my.toFixed(1)} ${b.x.toFixed(1)} ${b.y.toFixed(1)}" fill="none" stroke="${bad ? '#DC2626' : (hit && selected ? '#0F766E' : '#CBD5E1')}" stroke-width="${bad ? 1.8 : 1.2}" stroke-opacity="${hit ? (bad ? 0.85 : 0.55) : 0.07}" ${bad ? 'stroke-dasharray="5,3"' : ''} />`;
  }).join('');

  const nHtml = nodes.map((n) => {
    const c = G_COL[n.kind] || G_COL.lei;
    const isSel = n.id === selected;
    const op = !selected || near.has(n.id) ? 1 : 0.18;
    const lbl = n.label.length > 17 ? n.label.slice(0, 16) + '…' : n.label;
    return `
      <g class="gn" data-id="${esc(n.id)}" transform="translate(${n.x.toFixed(1)},${n.y.toFixed(1)})" style="cursor:pointer; opacity:${op};">
        ${isSel ? `<circle r="${n.r + 5}" fill="none" stroke="#111827" stroke-width="2"/>` : ''}
        <circle r="${n.r}" fill="${c.fill}" stroke="${c.stroke}" stroke-width="${n.is_ghost ? 2 : 1.5}" ${n.is_ghost ? 'stroke-dasharray="3,2"' : ''}/>
        <text y="${n.r + 12}" text-anchor="middle" font-family="Inter, sans-serif" font-size="10" font-weight="${isSel ? '700' : '500'}" fill="#111827">${esc(lbl)}</text>
        ${n.faults ? `<text y="3.5" text-anchor="middle" font-family="JetBrains Mono, monospace" font-size="9" font-weight="600" fill="${c.text}">${n.faults}</text>` : ''}
      </g>
    `;
  }).join('');

  svg.innerHTML = `<g>${eHtml}</g><g>${nHtml}</g>`;
  svg.querySelectorAll('.gn').forEach((g) => {
    const id = g.dataset.id;
    let drag = false, moved = false;
    g.addEventListener('pointerdown', (e) => { drag = true; moved = false; g.setPointerCapture(e.pointerId); });
    g.addEventListener('pointermove', (e) => {
      if (!drag) return;
      moved = true;
      const rc = svg.getBoundingClientRect();
      const nd = state.graph.nodes.find((x) => x.id === id);
      if (nd) {
        nd.x = Math.max(40, Math.min(920, ((e.clientX - rc.left) / rc.width) * 960));
        nd.y = Math.max(30, Math.min(570, ((e.clientY - rc.top) / rc.height) * 600));
        drawGraph();
      }
    });
    g.addEventListener('pointerup', () => { if (drag && !moved) focusNode(id); drag = false; });
  });
}

function focusNode(id) {
  state.graph.selected = id;
  drawGraph();
  const byId = Object.fromEntries(state.graph.nodes.map((n) => [n.id, n]));
  const n = byId[id];
  if (!n) return;
  const inc = state.graph.edges.filter((e) => e.target === id).sort((a, b) => b.broken * 5 + b.ok - (a.broken * 5 + a.ok));
  const out = state.graph.edges.filter((e) => e.source === id).sort((a, b) => b.broken * 5 + b.ok - (a.broken * 5 + a.ok));

  const side = document.getElementById('graph-side');
  side.innerHTML = `
    <div style="display:flex; gap:0.4rem; margin-bottom:0.45rem;">
      <span class="tag ${n.is_ghost ? 'tag-red' : 'tag-lean'}">${n.is_ghost ? 'Revogada' : esc(n.kind.toUpperCase())}</span>
      ${n.faults ? `<span class="tag tag-red">${n.faults} erro(s)</span>` : ''}
    </div>
    <h3 style="margin:0 0 0.25rem; font-family:var(--font-serif); font-size:1.2rem;">${esc(n.label)}</h3>
    <p class="muted" style="margin:0 0 0.85rem;">${esc(n.title)}</p>
    <div style="display:flex; gap:0.45rem; flex-wrap:wrap; margin-bottom:1rem;">
      ${!n.is_ghost && n.faults ? `<button class="btn-solid" id="gn-err" style="padding:0.35rem 0.7rem; font-size:0.77rem;">Ver erros</button>` : ''}
      ${!n.is_ghost ? `<button class="btn-subtle" id="gn-sim" style="padding:0.35rem 0.7rem; font-size:0.77rem;">Simular veto</button>` : ''}
    </div>
    <div class="block-label">Quem cita (${inc.length})</div>
    ${inc.slice(0, 8).map((e) => `<div class="rel-row ${e.broken ? 'bad' : ''}" data-go="${esc(e.source)}"><span>${esc(byId[e.source]?.label || e.source)}</span><span class="muted">${e.broken ? `${e.broken} quebr.` : `${e.ok} ok`}</span></div>`).join('') || '<div class="muted" style="margin-bottom:0.7rem;">Nenhuma no recorte.</div>'}
    <div class="block-label" style="margin-top:0.85rem;">O que cita (${out.length})</div>
    ${out.slice(0, 8).map((e) => `<div class="rel-row ${e.broken ? 'bad' : ''}" data-go="${esc(e.target)}"><span>${esc(byId[e.target]?.label || e.target)}</span><span class="muted">${e.broken ? `${e.broken} quebr.` : `${e.ok} ok`}</span></div>`).join('') || '<div class="muted">Nenhuma no recorte.</div>'}
  `;
  side.querySelectorAll('.rel-row').forEach((r) => r.addEventListener('click', () => focusNode(r.dataset.go)));
  const eb = document.getElementById('gn-err');
  if (eb) eb.addEventListener('click', () => { clearFilters(); state.filters.norm = id; document.getElementById('sel-norm').value = id; openSubView('lista'); applyFilters(); });
  const sb = document.getElementById('gn-sim');
  if (sb) sb.addEventListener('click', () => { openTab('radar'); document.getElementById('s-norm').value = id; loadQuickPaths(id); });
}

/* ---------- View 2: Radar do Congresso + Live Linter + Veto Simulator ---------- */
function renderWatchdog(wd) {
  state.watchdog = wd;
  document.getElementById('watchdog-meta').textContent = `${wd.bills_checked || 0} projetos verificados`;
  const feed = document.getElementById('watchdog-feed');
  if (!wd.items?.length) {
    feed.innerHTML = `<div class="empty">Nenhum projeto recente no radar ainda.</div>`;
    return;
  }
  feed.innerHTML = wd.items
    .map(
      (it) => `
    <div class="radar-card">
      <div class="radar-top">
        <strong>${esc(it.label)}</strong>
        <span class="tag ${it.passed ? 'tag-lean' : 'tag-red'}">${it.passed ? '✓ PASSOU []' : '✕ ERRO LEAN'}</span>
      </div>
      <div style="font-size:0.8rem; color:var(--ink-2); margin-bottom:0.35rem;">${esc(it.ementa)}</div>
      <div style="display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:0.4rem;">
        <span class="muted">Alvo: ${esc((it.targets || []).join(', '))}</span>
        <div style="display:flex; gap:0.4rem;">
          <button type="button" class="chip-btn radar-run" data-s="${esc(it.sigla)}" data-n="${esc(it.numero)}" data-a="${esc(it.ano)}">Ver prova Lean</button>
          ${it.url_inteiro_teor ? `<a class="chip-btn" href="${esc(it.url_inteiro_teor)}" target="_blank" rel="noopener">PDF ↗</a>` : ''}
        </div>
      </div>
    </div>
  `
    )
    .join('');

  feed.querySelectorAll('.radar-run').forEach((b) => {
    b.addEventListener('click', () => {
      document.getElementById('b-sigla').value = b.dataset.s;
      document.getElementById('b-num').value = b.dataset.n;
      document.getElementById('b-ano').value = b.dataset.a;
      document.getElementById('b-custom').value = '';
      runBillLint();
      window.scrollTo({ top: 0, behavior: 'smooth' });
    });
  });
}

async function runBillLint() {
  const btn = document.getElementById('b-submit');
  const out = document.getElementById('bill-output');
  const sigla = document.getElementById('b-sigla').value;
  const numero = document.getElementById('b-num').value.trim();
  const ano = document.getElementById('b-ano').value.trim();
  const text = document.getElementById('b-custom').value.trim();

  btn.disabled = true;
  btn.textContent = 'Verificando...';
  out.innerHTML = `<div class="empty" style="padding:1rem;">Baixando inteiro teor e executando Lean 4...</div>`;
  try {
    const res = await getJSON('/api/lint-bill', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify(text ? { text } : { sigla, numero, ano }),
    });
    if (!res.reports?.length) {
      out.innerHTML = `<div class="verdict" style="background:var(--amber-soft); color:var(--amber); border:1px solid var(--amber-border);"><span>Altera lei ainda fora do corpus de ${state.norms.length} normas.</span></div>`;
    } else {
      const ok = res.reports.every((r) => r.passed);
      out.innerHTML = `
        <div class="verdict ${ok ? 'pass' : 'fail'}">
          <span>${ok ? '✓ PASSOU NO LEAN 4 · Zero remissões quebradas' : '✕ QUEBRAS DETECTADAS PELO LEAN 4'}</span>
          <code>${ok ? '[]' : 'FAIL'}</code>
        </div>
        <p class="muted" style="margin:0 0 0.65rem;"><strong>${esc(res.bill_label.replace(/_/g, ' '))}</strong> — ${esc(res.ementa)}</p>
        ${res.reports.map((r) => `
          <div class="blast-card" style="border-left-color:${r.passed ? 'var(--teal)' : 'var(--red)'};">
            <div style="font-weight:600; margin-bottom:0.3rem;">${esc(r.target_short)} · ${r.ops.length} diretiva(s) · <code>${esc(r.lean_module)}</code></div>
            <div class="code-strip">$ lake env lean ${esc(r.lean_module)} → <span class="${r.passed ? 'ok' : ''}">${esc(r.lean_output)}</span></div>
          </div>
        `).join('')}
      `;
    }
  } catch (err) {
    out.innerHTML = `<div class="verdict fail"><span>Erro: ${esc(err.message)}</span></div>`;
  } finally {
    btn.disabled = false;
    btn.textContent = 'Verificar em Lean 4';
  }
}

async function loadQuickPaths(slug) {
  const wrap = document.getElementById('s-quick-paths');
  const dl = document.getElementById('s-path-list');
  try {
    const d = await getJSON(`/api/norms/${encodeURIComponent(slug)}/paths`);
    dl.innerHTML = d.items.map((x) => `<option value="${esc(x.path)}">${esc(x.path)} (${x.incoming_refs})</option>`).join('');
    wrap.innerHTML =
      `<span>Mais citados:</span> ` +
      d.items.slice(0, 5).map((x) => `<button type="button" class="chip-btn qp" data-p="${esc(x.path)}">${esc(x.path)} (${x.incoming_refs})</button>`).join('');
    wrap.querySelectorAll('.qp').forEach((b) => b.addEventListener('click', () => { document.getElementById('s-path').value = b.dataset.p; runSim(); }));
  } catch {
    wrap.innerHTML = '';
  }
}

function starSVG(res) {
  const items = res.findings.slice(0, 12);
  const W = 500, H = 200, cx = 250, cy = 100;
  const spokes = items.map((it, i) => {
    const ang = (2 * Math.PI * i) / items.length - Math.PI / 2;
    const x = cx + Math.cos(ang) * 185, y = cy + Math.sin(ang) * 74;
    const lbl = `${it.citing_short.split(' ')[0]} ${it.citing_path}`.slice(0, 20);
    return `
      <line x1="${cx}" y1="${cy}" x2="${x.toFixed(1)}" y2="${y.toFixed(1)}" stroke="#DC2626" stroke-width="1.4" stroke-dasharray="4,3"/>
      <circle cx="${x.toFixed(1)}" cy="${y.toFixed(1)}" r="5" fill="${it.cross_law ? '#DC2626' : '#B45309'}"/>
      <text x="${x.toFixed(1)}" y="${(y + (y < cy ? -9 : 14)).toFixed(1)}" text-anchor="middle" font-family="JetBrains Mono, monospace" font-size="8.5" fill="#111827">${esc(lbl)}</text>
    `;
  }).join('');
  return `<div style="background:var(--bg); border:1px solid var(--border); border-radius:8px; margin-bottom:0.65rem;"><svg viewBox="0 0 ${W} ${H}" style="width:100%; height:200px; display:block;">${spokes}<circle cx="${cx}" cy="${cy}" r="22" fill="#DC2626" stroke="#FFF" stroke-width="2.5"/><text x="${cx}" y="${cy + 3}" text-anchor="middle" font-family="JetBrains Mono, monospace" font-size="9" font-weight="600" fill="#FFF">${esc(res.path.slice(0, 10))}</text></svg></div>`;
}

async function runSim() {
  const slug = document.getElementById('s-norm').value;
  const path = document.getElementById('s-path').value.trim();
  const op = document.getElementById('s-op').value;
  const out = document.getElementById('sim-output');
  out.innerHTML = `<div class="empty" style="padding:1rem;">Simulando nas ${fmt(state.norms.length)} normas...</div>`;
  try {
    const res = await getJSON('/api/simulate', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ slug, path, op }),
    });
    if (res.passed) {
      out.innerHTML = `<div class="verdict pass"><span>✓ Zero remissões quebradas no corpus</span><code>[]</code></div>`;
    } else {
      out.innerHTML = `
        <div class="verdict fail"><span>✕ ${fmt(res.findings_count)} quebra(s) em ${fmt(res.affected_norms)} lei(s)</span><code>FAIL</code></div>
        ${starSVG(res)}
        ${res.findings.slice(0, 16).map((x) => `
          <div class="blast-card">
            <div style="font-family:var(--font-mono); font-size:0.75rem; font-weight:600;">${esc(x.citing_short)} · ${esc(x.citing_path)} ${x.cross_law ? '<span class="tag tag-red">OUTRA LEI</span>' : ''}</div>
            <div style="margin-top:0.15rem; color:var(--ink-2);">${esc(x.message)}</div>
          </div>
        `).join('')}
      `;
    }
  } catch (err) {
    out.innerHTML = `<div class="verdict fail"><span>${esc(err.message)}</span></div>`;
  }
}

/* ---------- View 3: Corpus & Definitions ---------- */
function renderCorpus() {
  const q = (document.getElementById('c-search').value || '').trim().toLowerCase();
  const k = document.getElementById('c-kind').value;
  const rows = state.norms.filter((n) => (!k || n.kind === k) && (!q || `${n.short_name} ${n.title} ${n.urn}`.toLowerCase().includes(q)));
  document.getElementById('c-count').textContent = `${fmt(rows.length)} de ${fmt(state.norms.length)}`;
  const km = { cf: 'CF/88', lc: 'LC', lei: 'Lei', dl: 'Decreto-Lei', decreto: 'Decreto' };

  document.getElementById('c-tbody').innerHTML = rows.map((n) => `
    <tr>
      <td><strong>${esc(n.short_name)}</strong><div class="muted" style="max-width:460px; white-space:nowrap; overflow:hidden; text-overflow:ellipsis;">${esc(n.title)}</div></td>
      <td><span class="tag tag-gray">${esc(km[n.kind] || n.kind)}</span></td>
      <td style="font-family:var(--font-mono); font-size:0.78rem;">${esc(n.year || '–')}</td>
      <td class="num">${fmt(n.stats?.total_provisions)}</td>
      <td class="num" style="color:var(--teal); font-weight:600;">${fmt(n.proved_refs)}</td>
      <td class="num" style="color:${n.fault_count ? 'var(--red)' : 'var(--muted)'}; font-weight:600;">${fmt(n.fault_count)}</td>
      <td>
        <div style="display:flex; gap:0.35rem; justify-content:flex-end;">
          ${n.fault_count ? `<button class="chip-btn c-jump" data-s="${esc(n.slug)}">Erros</button>` : ''}
          ${n.camara_html_url ? `<a class="chip-btn" href="${esc(n.camara_html_url)}" target="_blank" rel="noopener">Câmara ↗</a>` : ''}
        </div>
      </td>
    </tr>
  `).join('');

  document.querySelectorAll('.c-jump').forEach((b) => {
    b.addEventListener('click', () => {
      clearFilters();
      state.filters.norm = b.dataset.s;
      document.getElementById('sel-norm').value = b.dataset.s;
      openTab('erros');
      openSubView('lista');
      applyFilters();
    });
  });
}

function renderDefinitions() {
  const cols = state.definitions?.collisions || [];
  document.getElementById('def-col-count').textContent = `(${cols.length})`;
  document.getElementById('def-grid').innerHTML = cols.map((c) => `
    <div class="sheet">
      <div style="display:flex; justify-content:space-between; align-items:center;">
        <h2 style="font-family:var(--font-serif); font-size:1.15rem;">"${esc(c.term_key)}"</h2>
        <span class="tag tag-amber">${c.norm_count} normas</span>
      </div>
      <div class="def-pair">
        ${c.entries.slice(0, 3).map((e) => `
          <div class="def-item">
            <strong>${esc(e.short_name)} · ${esc(e.path)}</strong>
            <span>${esc(e.definition)}</span>
          </div>
        `).join('')}
      </div>
    </div>
  `).join('');
}

/* ---------- CSV Export ---------- */
function exportCSV() {
  const cols = ['id', 'verification', 'kind', 'citing_short', 'citing_path', 'target_short', 'target_path', 'introduced_by', 'detail', 'fix'];
  const ce = (v) => `"${String(v ?? '').replace(/"/g, '""')}"`;
  const csv = [cols.join(',')].concat(state.filtered.map((f) => cols.map((c) => ce(f[c])).join(','))).join('\n');
  const a = document.createElement('a');
  a.href = URL.createObjectURL(new Blob(['\uFEFF' + csv], { type: 'text/csv;charset=utf-8;' }));
  a.download = `compilalei-${state.filtered.length}.csv`;
  a.click();
}

/* ---------- Boot ---------- */
async function boot() {
  const [ov, an, wd, sc, fData, nData, dData, pre] = await Promise.all([
    getJSON('/api/overview'),
    getJSON('/api/analytics'),
    getJSON('/api/watchdog'),
    getJSON('/api/showcase'),
    getJSON('/api/faults'),
    getJSON('/api/norms'),
    getJSON('/api/definitions'),
    getJSON('/api/presets'),
  ]);

  state.overview = ov;
  state.analytics = an;
  state.watchdog = wd;
  state.showcase = sc.items || [];
  state.faults = fData.items;
  state.norms = nData.items;
  state.definitions = dData;

  const tierSel = document.getElementById('sel-tier');
  if (tierSel) {
    tierSel.options[0].textContent = `Confirmados · Tier 1 (${fmt(ov.tier_1_count)})`;
    tierSel.options[1].textContent = `Todo o corpus (${fmt(ov.faults_total)})`;
  }

  renderMetrics();
  renderShowcase();
  renderRanking();
  renderWatchdog(wd);
  renderDefinitions();

  const sn = [...state.norms].sort((a, b) => b.fault_count - a.fault_count || a.short_name.localeCompare(b.short_name));
  document.getElementById('sel-norm').innerHTML =
    `<option value="">Todas as normas (${state.norms.length})</option>` +
    sn.map((n) => `<option value="${esc(n.slug)}">${esc(n.short_name)} (${n.fault_count})</option>`).join('');

  const simSel = document.getElementById('s-norm');
  simSel.innerHTML = state.norms.map((n) => `<option value="${esc(n.slug)}">${esc(n.short_name)}</option>`).join('');
  if (state.norms.some((n) => n.slug === 'cf88')) simSel.value = 'cf88';
  loadQuickPaths(simSel.value);

  document.getElementById('bill-presets').innerHTML = pre.live_bill_presets
    .map((p, i) => `<button type="button" class="chip-btn bp" data-i="${i}">${esc(p.label.split(' ')[0] + ' ' + p.numero + '/' + p.ano)}</button>`).join('');
  document.querySelectorAll('.bp').forEach((b) => b.addEventListener('click', () => {
    const p = pre.live_bill_presets[Number(b.dataset.i)];
    document.getElementById('b-sigla').value = p.sigla;
    document.getElementById('b-num').value = p.numero;
    document.getElementById('b-ano').value = p.ano;
    document.getElementById('b-custom').value = '';
    runBillLint();
  }));

  document.getElementById('sim-presets').innerHTML = pre.simulator_presets
    .map((p, i) => `<button type="button" class="chip-btn sp" data-i="${i}">${esc(p.label.split(/[—:]/)[0].trim())}</button>`).join('');
  document.querySelectorAll('.sp').forEach((b) => b.addEventListener('click', () => {
    const p = pre.simulator_presets[Number(b.dataset.i)];
    simSel.value = p.slug;
    document.getElementById('s-path').value = p.path;
    document.getElementById('s-op').value = p.op;
    loadQuickPaths(p.slug);
    runSim();
  }));

  // Listeners
  document.getElementById('q-input').addEventListener('input', (e) => { state.filters.q = e.target.value; applyFilters(); });
  document.getElementById('sel-tier').addEventListener('change', (e) => { state.filters.tier = e.target.value; applyFilters(); });
  document.getElementById('sel-kind').addEventListener('change', (e) => { state.filters.kind = e.target.value; applyFilters(); });
  document.getElementById('sel-norm').addEventListener('change', (e) => { state.filters.norm = e.target.value; applyFilters(); });
  document.getElementById('btn-reset').addEventListener('click', clearFilters);
  document.getElementById('btn-csv').addEventListener('click', exportCSV);

  document.querySelectorAll('#g-mode-group .seg-opt').forEach((b) => b.addEventListener('click', () => {
    document.querySelectorAll('#g-mode-group .seg-opt').forEach((x) => x.classList.remove('active'));
    b.classList.add('active');
    loadGraph(b.dataset.gmode);
  }));
  document.getElementById('btn-g-reset').addEventListener('click', () => { if (state.graph.data) layoutGraph(state.graph.data); });

  simSel.addEventListener('change', () => loadQuickPaths(simSel.value));
  document.getElementById('sim-form').addEventListener('submit', (e) => { e.preventDefault(); runSim(); });
  document.getElementById('bill-form').addEventListener('submit', (e) => { e.preventDefault(); runBillLint(); });
  document.getElementById('c-search').addEventListener('input', renderCorpus);
  document.getElementById('c-kind').addEventListener('change', renderCorpus);

  document.addEventListener('keydown', (e) => {
    const tag = (document.activeElement?.tagName || '').toLowerCase();
    if (e.key === '/' && !['input', 'textarea', 'select'].includes(tag)) {
      e.preventDefault();
      openTab('erros'); openSubView('lista');
      document.getElementById('q-input').focus();
    } else if ((e.key === 'ArrowDown' || e.key === 'ArrowUp') && !['input', 'textarea', 'select'].includes(tag)) {
      if (!document.getElementById('subview-lista').classList.contains('active') || !state.filtered.length) return;
      e.preventDefault();
      const i = state.filtered.findIndex((x) => x.id === state.selectedId);
      const nx = e.key === 'ArrowDown' ? Math.min(state.filtered.length - 1, i + 1) : Math.max(0, i - 1);
      state.selectedId = state.filtered[nx].id;
      renderList(); renderDetail();
      const row = document.querySelector(`.item-row[data-id="${CSS.escape(state.selectedId)}"]`);
      if (row) row.scrollIntoView({ block: 'nearest' });
    }
  });

  const mHash = (window.location.hash || '').match(/erro=([A-Za-z0-9_-]+)/);
  if (mHash) {
    focusFaultById(mHash[1]);
  } else {
    applyFilters();
  }
  renderCorpus();
}

boot().catch((e) => {
  document.getElementById('summary-subtitle').textContent = `Erro ao carregar: ${e.message}`;
});
