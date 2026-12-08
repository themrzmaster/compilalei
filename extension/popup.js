chrome.tabs.query({ active: true, currentWindow: true }, (tabs) => {
  const tab = tabs[0];
  const st = document.getElementById('status');
  const list = document.getElementById('list');
  const btn = document.getElementById('toggle');
  if (!tab || !tab.id) { st.textContent = 'Abra uma lei no Planalto ou na Câmara.'; return; }

  chrome.tabs.sendMessage(tab.id, { type: 'VERITAS_STATUS' }, (resp) => {
    if (chrome.runtime.lastError || !resp) {
      st.textContent = 'Nenhum alerta Tier 1 registrado para esta URL.';
      return;
    }
    st.textContent = `${resp.shortName}: ${resp.matchedFaults} alertas verificados em ${resp.matchedArticles} artigos.`;
    list.hidden = false;
    btn.hidden = false;
    list.innerHTML = '';
    for (const f of (resp.faults || []).slice(0, 8)) {
      const div = document.createElement('div');
      div.className = 'item';
      const strong = document.createElement('strong');
      strong.textContent = `${f.path} · ${f.label}`;
      const p = document.createElement('div');
      p.textContent = f.title;
      div.append(strong, p);
      list.appendChild(div);
    }
    btn.addEventListener('click', () => {
      chrome.tabs.sendMessage(tab.id, { type: 'VERITAS_TOGGLE' }, (r) => {
        btn.textContent = r && r.hidden ? 'Mostrar marcações na página' : 'Ocultar marcações na página';
      });
    });
  });
});
