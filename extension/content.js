/* CompilaLei no Planalto — Content Script (Manifest V3)
 * Works on planalto.gov.br/ccivil_03/* and www2.camara.leg.br/legin/*
 * Also exports pure matching helpers when loaded under Node tests.
 */
(function (root) {
  const ART_START_RE = /^\s*Art\.?\s*(\d+(?:\.\d{3})*)(?:º|°|\.)?(?:-([A-Za-z]+(?:-[A-Za-z]+)?))?\.?(?!\s*,)/i;

  function detectNormFromUrl(url, urlMap) {
    const low = String(url || '').toLowerCase();
    for (const item of urlMap || []) {
      if (low.includes(item.token)) return item.slug;
    }
    return null;
  }

  function extractArtKey(text, inAdct) {
    const m = ART_START_RE.exec(String(text || ''));
    if (!m) return null;
    const digits = m[1].replace(/\./g, '');
    const suf = m[2] ? '-' + m[2].toUpperCase() : '';
    const base = 'art' + parseInt(digits, 10) + suf;
    return inAdct ? 'adct/' + base : base;
  }

  function groupByArtKey(faults) {
    const map = new Map();
    for (const f of faults || []) {
      const k = f.art_key;
      if (!k) continue;
      if (!map.has(k)) map.set(k, []);
      map.get(k).push(f);
    }
    return map;
  }

  function scanElements(elements, normData, onMatch) {
    const byArt = groupByArtKey(normData.faults);
    const seen = new Set();
    let inAdct = false;
    let matched = 0;

    for (const el of elements) {
      const txt = (el.textContent || '').replace(/\s+/g, ' ').trim();
      if (!txt) continue;
      if (!inAdct && txt.length < 100 && /^ATO DAS DISPOSIÇÕES CONSTITUCIONAIS TRANSITÓRIAS/i.test(txt)) {
        inAdct = true;
        continue;
      }
      const key = extractArtKey(txt, inAdct);
      if (!key || seen.has(key)) continue;
      const list = byArt.get(key);
      if (list && list.length) {
        seen.add(key);
        matched += list.length;
        if (onMatch) onMatch(el, key, list);
      }
    }
    return { matchedFaults: matched, matchedArticles: seen.size };
  }

  // Export for automated Node E2E tests
  if (typeof module !== 'undefined' && module.exports) {
    module.exports = { detectNormFromUrl, extractArtKey, groupByArtKey, scanElements };
    return;
  }

  // Browser runtime
  let activePop = null;
  function closePop() {
    if (activePop) { activePop.remove(); activePop = null; }
  }

  function showPopover(shortName, items) {
    closePop();
    const box = document.createElement('div');
    box.className = 'veritas-popover';
    const rows = items.map((f) => {
      const p = document.createElement('div');
      p.style.marginBottom = '8px';
      const st = document.createElement('strong');
      st.textContent = `[${f.label}] ${f.path}`;
      const br = document.createElement('br');
      const sp = document.createElement('span');
      sp.textContent = f.title;
      const meta = document.createElement('div');
      meta.style.fontSize = '11px';
      meta.style.color = '#52525b';
      meta.textContent = `Origem: ${f.blame || 'Texto oficial'} · ${f.verification}`;
      p.append(st, br, sp, meta);
      return p;
    });

    const head = document.createElement('div');
    head.className = 'veritas-pop-head';
    const hTitle = document.createElement('strong');
    hTitle.textContent = `CompilaLei · ${shortName}`;
    const btn = document.createElement('button');
    btn.className = 'veritas-pop-close';
    btn.textContent = '×';
    btn.addEventListener('click', closePop);
    head.append(hTitle, btn);

    const foot = document.createElement('div');
    foot.className = 'veritas-pop-meta';
    foot.textContent = 'Verificação formal (Tier 1 · confirmado contra texto oficial).';

    box.append(head, ...rows, foot);
    document.body.appendChild(box);
    activePop = box;
  }

  async function init() {
    try {
      const res = await fetch(chrome.runtime.getURL('data/index.json'));
      const index = await res.json();
      const slug = detectNormFromUrl(window.location.href, index.url_map);
      if (!slug || !index.norms[slug]) return;
      const normData = index.norms[slug];
      const blocks = document.querySelectorAll('p, div, li');
      const stats = scanElements(blocks, normData, (el, key, items) => {
        const pill = document.createElement('button');
        pill.type = 'button';
        pill.className = `veritas-pill ${items[0].tone || 'amber'}`;
        pill.textContent =
          items.length === 1
            ? `CompilaLei · ${items[0].label}`
            : `CompilaLei · ${items.length} alertas`;
        pill.addEventListener('click', (ev) => {
          ev.stopPropagation();
          showPopover(normData.short_name, items);
        });
        el.appendChild(pill);
      });

      window.__VERITAS_STATE__ = { slug, shortName: normData.short_name, ...stats, faults: normData.faults };

      chrome.runtime.onMessage.addListener((msg, _sender, sendResponse) => {
        if (msg && msg.type === 'VERITAS_STATUS') {
          sendResponse(window.__VERITAS_STATE__ || null);
        } else if (msg && msg.type === 'VERITAS_TOGGLE') {
          document.documentElement.classList.toggle('veritas-hidden');
          sendResponse({ hidden: document.documentElement.classList.contains('veritas-hidden') });
        }
      });
    } catch (_err) {
      // Fail silently on unrelated pages
    }
  }

  init();
})(typeof globalThis !== 'undefined' ? globalThis : window);
