import assert from 'node:assert/strict';
import fs from 'node:fs';
import path from 'node:path';
import { createRequire } from 'node:module';

const require = createRequire(import.meta.url);
const ext = require('../extension/content.js');

const ROOT = path.resolve(path.dirname(new URL(import.meta.url).pathname), '..');
const index = JSON.parse(fs.readFileSync(path.join(ROOT, 'extension/data/index.json'), 'utf8'));

// 1. URL detection across both Planalto and Câmara formats
const urlCases = [
  ['https://www.planalto.gov.br/ccivil_03/leis/lcp/lcp214.htm', 'lc214_2025'],
  ['https://www.planalto.gov.br/ccivil_03/leis/lcp/lcp227.htm', 'lc227_2026'],
  ['https://www.planalto.gov.br/ccivil_03/constituicao/constituicaocompilado.htm', 'cf88'],
  ['https://www.planalto.gov.br/ccivil_03/_ato2019-2022/2021/lei/l14133.htm', 'lei14133_2021'],
  ['https://www2.camara.leg.br/legin/fed/leicom/2025/leicomplementar-214-16-janeiro-2025-796905-normaatualizada-pl.html', 'lc214_2025'],
  ['https://www.planalto.gov.br/ccivil_03/decreto-lei/del3689compilado.htm', 'dl3689_1941'],
];
for (const [url, expected] of urlCases) {
  const got = ext.detectNormFromUrl(url, index.url_map);
  assert.equal(got, expected, `URL match failed for ${url}: got ${got}, expected ${expected}`);
}
console.log(`[ok] URL matching passed (${urlCases.length}/${urlCases.length} Planalto + Camara URLs)`);

// Helper: extract paragraph text blocks from real HTML
function parseParagraphBlocks(html) {
  const blocks = [];
  const stripped = html.replace(/<table[\s\S]*?<\/table>/gi, ' ');
  const re = /<(?:p|h[1-6]|li|div)\b[^>]*>([\s\S]*?)<\/(?:p|h[1-6]|li|div)>/gi;
  let m;
  while ((m = re.exec(stripped)) !== null) {
    const txt = m[1]
      .replace(/<[^>]+>/g, ' ')
      .replace(/&nbsp;/g, ' ')
      .replace(/&ordm;/g, 'º')
      .replace(/&#186;/g, 'º')
      .replace(/&sect;/g, '§')
      .replace(/&ccedil;/g, 'ç')
      .replace(/&atilde;/g, 'ã')
      .replace(/&otilde;/g, 'õ')
      .replace(/&oacute;/g, 'ó')
      .replace(/&aacute;/g, 'á')
      .replace(/&eacute;/g, 'é')
      .replace(/&iacute;/g, 'í')
      .replace(/&uacute;/g, 'ú')
      .replace(/\s+/g, ' ')
      .trim();
    if (txt) blocks.push({ textContent: txt });
  }
  return blocks;
}

// 2. Run content.js scanner against real saved Câmara HTML files
const htmlChecks = [
  { slug: 'lc214_2025', mustHit: ['art149', 'art182', 'art252', 'art341-F', 'art444', 'art462'] },
  { slug: 'cf88', mustHit: ['art29', 'art100', 'adct/art107', 'adct/art120'] },
  { slug: 'lei14133_2021', mustHit: ['art184'] },
];

for (const chk of htmlChecks) {
  const rawHtml = fs.readFileSync(path.join(ROOT, `src/html/${chk.slug}.html`), 'utf8');
  const blocks = parseParagraphBlocks(rawHtml);
  const hitKeys = new Set();
  const res = ext.scanElements(blocks, index.norms[chk.slug], (_el, key) => {
    hitKeys.add(key);
  });
  for (const k of chk.mustHit) {
    assert.ok(hitKeys.has(k), `Extension missed expected tier_1 article ${chk.slug}:${k} (found: ${[...hitKeys].join(', ')})`);
  }
  console.log(`[ok] DOM scan ${chk.slug}: matched ${res.matchedFaults} faults across ${res.matchedArticles} articles`);
}

console.log('ALL CHROME EXTENSION E2E TESTS PASSED!');
