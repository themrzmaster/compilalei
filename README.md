# CompilaLei

Verificação formal de leis e decretos federais brasileiros em Lean 4.

O projeto aplica à legislação brasileira o mesmo verificador formal usado com IA na matemática de ponta (inclusive na prova formal da Hipótese de Riemann verificada no kernel do Lean em novembro de 2026 e em problemas abertos de Erdős). Ele baixa os textos oficiais atualizados da Câmara dos Deputados e os metadados do Senado Federal, converte a estrutura da Lei Complementar nº 95/1998 (artigos, parágrafos, incisos, alíneas, itens e anexos) em módulos Lean 4 e prova teoremas sobre referências cruzadas, dispositivos revogados ou vetados, numeração duplicada e decisões do STF.

Inspirado no [lean-us-law](https://github.com/lexifina/lean-us-law), adaptado para a técnica legislativa brasileira.

## O que o verificador encontrou

No estado atual do corpus (**170 normas federais**, **86.341 dispositivos**):

- **16.782** referências válidas provadas no kernel do Lean 4
- **504** certificados formais de falha provados sem `sorryAx` e sem `native_decide`
- **407** achados classificados como `tier_1_public` (conferidos contra o HTML oficial da Câmara e prontos para citação)
- **44** dispositivos declarados inconstitucionais pelo STF (34 totais, 10 parciais) ainda impressos nos textos compilados

Quatro exemplos reais que você pode conferir no texto oficial:

1. **LC 214/2025, art. 149, § 2º, inciso II (Reforma Tributária):** a LC 227/2026 deu nova redação ao inciso mantendo a referência aos custos de adaptação *"a que se refere o § 3º deste artigo"*. A própria LC 227/2026 revogou o § 3º.
2. **LC 214/2025, art. 182, parágrafo único:** a LC 227/2026 criou o inciso XVII (*operações de proteção patrimonial mutualista*), mas o parágrafo único continuou fechando o regime específico financeiro aos *"incisos I a XVI"*.
3. **LC 227/2026, art. 66, § 1º (Comitê Gestor do IBS):** declara nulo o auto de infração lavrado sem observar o *"parágrafo único do art. 330 da LC 214/2025"*. A mesma LC 227/2026 renumerou esse parágrafo único para `§ 1º`.
4. **Lei 14.133/2021, art. 184, § 4º (Licitações):** a derrubada parcial de vetos em julho de 2025 ativou o § 4º remetendo ao § 1º do mesmo artigo, que continuou vetado. Além disso, a revogação da Lei 8.666/1993, da Lei do Pregão (10.520/2002) e do RDC (12.462/2011) pela Lei 14.133 deixou **69** dispositivos (em 22 leis e decretos federais) ainda apontando para essas normas revogadas.

O dossiê técnico da Reforma Tributária fica em `web/dossie.html` (servido em `/dossie`). O registro dos falsos positivos descartados na revisão manual está em [results/audit_log.md](results/audit_log.md).

## Como reproduzir as provas em Lean 4

Você precisa do [elan](https://github.com/leanprover/elan) (a versão exata do Lean está travada em `lean-toolchain`) e de Python 3.11+.

```bash
git clone https://github.com/themrzmaster/compilalei.git
cd compilalei

# Compila os 170 módulos normativos e todas as provas
lake build

# Audita os axiomas usados pelos teoremas (aceita apenas propext, Classical.choice e Quot.sound)
./tools/audit.sh
```

Para baixar os textos oficiais do zero e refazer toda a cadeia de parsing, triagem e geração de código Lean:

```bash
python3 tools/fetch.py
python3 tools/parse_br.py
python3 tools/stf_overlay.py
python3 tools/check_br.py
python3 tools/triage_and_blame.py
python3 tools/defs_br.py
python3 tools/gen_lean.py
lake build && ./tools/audit.sh
python3 tools/verify_truth.py
```

### Interface web, simulador de vetos e linter de PLs

```bash
python3 tools/serve_ui.py --port 4888
```

Abra `http://127.0.0.1:4888`. A interface traz:

- Explorador de achados filtrado por padrão para `Tier 1` (confirmados), com leitura do artigo completo, geração de minuta de emenda pela LC 95/1998 (`/api/emenda/<cid>`) e cartões compartilháveis (`/erro/<cid>` e `/api/card/<cid>.svg`)
- Dossiê da Reforma Tributária em `/dossie`
- Ranking de origem (*blame*) mostrando quais leis, emendas, vetos ou ADIs introduziram mais quebras
- Grafo interativo de dependências entre leis federais
- Linter de projetos de lei (`PL`, `PLP`, `PEC`) conectado à API de Dados Abertos da Câmara (`tools/lint_bill.py` e `tools/watchdog.py`)
- Simulador de impacto de revogação, veto ou renumeração de parágrafo único

Para testar um projeto da Câmara direto pelo terminal (requer `pdftotext` do pacote `poppler`):

```bash
python3 tools/lint_bill.py PLP 73 2025
```

### Extensão para navegador (Planalto e Câmara)

A pasta `extension/` contém uma extensão Manifest V3 sem telemetria que marca alertas `tier_1_public` nas páginas de `planalto.gov.br/ccivil_03/*` e `www2.camara.leg.br/legin/*`.

1. Abra `chrome://extensions`
2. Ative o **Modo do desenvolvedor**
3. Clique em **Carregar sem compactação** e selecione a pasta `extension/`

Para rodar os testes da extensão contra arquivos HTML reais salvos em `src/html/`:

```bash
node tests/test_extension.mjs
```

### Atualização diária automática (GitHub Actions + Vercel)

O workflow [.github/workflows/daily-sync.yml](.github/workflows/daily-sync.yml) roda todos os dias às 06h00 (horário de Brasília) e também pode ser disparado manualmente na aba **Actions** do GitHub:

1. Consulta a API do Senado (`tools/sync_new_laws.py`) para descobrir novas Leis Complementares e Leis Ordinárias substantivas sancionadas no ano.
2. Atualiza os textos oficiais da Câmara de todo o corpus (`tools/fetch.py --force --workers 12`) para capturar alterações, revogações, derrubadas de veto e anotações do STF.
3. Recompila as provas em Lean 4 (`lake build && ./tools/audit.sh`) e exige `0` falhas na conferência contra HTML oficial (`tools/verify_truth.py`).
4. Atualiza o monitor de PLs da Câmara (`tools/watchdog.py`), o dossiê, a extensão e o bundle da Vercel (`public/` + `api/_data/`).
5. Se houve mudança no acervo ou nos projetos monitorados, faz commit na branch `main`, disparando o redeploy automático na Vercel.

## O que o projeto prova e o que ele não prova

- **Prova formal (Lean 4):** existência de dispositivos, status (`vigente`, `revogado`, `vetado`, `inconstitucional`), referências quebradas, duplicidade de numeração e descompasso entre `parágrafo único` e `§ 1º`. O verificador não usa heurística nessa etapa.
- **Camada semântica (opcional, `tools/semantic_audit.py`):** usa modelos de linguagem em duas passagens para buscar lacunas e divergências conceituais. Como LLMs erram interpretação jurídica (por exemplo, confundir o fim do ISS em 2032 ou regras processuais do CNJ), nenhum achado semântico entra em `tier_1_public` sem conferência humana do artigo inteiro.
- **Erros de compilação de portais:** quando o HTML atualizado da Câmara imprime um artigo duplicado que não veio duplicado no texto sancionado (como ocorre no `Art. 260` da LC 214/2025), o registro marca a falha como `erro_compilacao_camara` fora da contagem de erros legislativos.

## Estrutura do repositório

```text
BrLaw/
  Kernel/          # Tipos base (Art, Loc, Ref, Fault, Status) e provas de solidez
  Norms/           # Módulos Lean gerados para as 170 normas federais
  Faults/          # Certificados formais de falha (Proved.lean)
  Rules/           # Definições legais ancoradas no kernel
BillLint/          # Motor de verificação de projetos de lei + casos de demonstração
registry/          # Lista das 170 normas (norms.json) e decisões do STF (stf_holdings.json)
tools/             # Fetcher, parser LC 95, verificador, triagem, blame, linter, UI e exportador
web/               # Interface web e dossiê da Reforma Tributária
extension/         # Extensão Chrome (Manifest V3) para Planalto e Câmara
results/           # Relatórios públicos, blame_ranking.json, watchdog.json e audit_log.md
tests/             # Testes automatizados da extensão
```

## Como contribuir

Achou um falso positivo? Abra uma issue apontando a norma, o dispositivo e o trecho oficial. Cortar erros do parser vale tanto quanto achar novos bugs em leis. Veja [CONTRIBUTING.md](CONTRIBUTING.md) para detalhes sobre como adicionar normas e rodar a suíte de verificação.

## Licença

MIT. Veja [LICENSE](LICENSE).
