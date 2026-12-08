# Como contribuir

Este projeto depende de precisão. Um falso positivo publicado prejudica a credibilidade do corpus inteiro.

## 1. Reportar falso positivo

Se você encontrou um alerta incorreto na interface, no dossiê ou na extensão, abra uma issue informando:

- Norma e dispositivo (exemplo: `lc214_2025`, `art149/par2/incII`)
- Motivo pelo qual o texto oficial ou a regra jurídica resolve a questão
- Link para a página da Câmara ou do Planalto

O ideal é corrigir a causa na origem (`tools/parse_br.py`, `tools/check_br.py` ou `tools/triage_and_blame.py`) e registrar o caso em `results/audit_log.md`.

## 2. Adicionar novas leis ou decretos

1. Inclua a norma em `registry/norms.json` (ou use `tools/discover_scale.py` / `tools/discover_decrees.py`).
2. Rode o pipeline completo:

```bash
python3 tools/fetch.py
python3 tools/parse_br.py
python3 tools/stf_overlay.py
python3 tools/check_br.py
python3 tools/triage_and_blame.py
python3 tools/defs_br.py
python3 tools/gen_lean.py
```

3. Antes de abrir o Pull Request, passe por todos os checks abaixo:

```bash
lake build
./tools/audit.sh
python3 tools/verify_truth.py
python3 tools/build_extension.py
node tests/test_extension.mjs
```

## Regras para aceitar um PR

- `lake build` passa sem erros.
- `./tools/audit.sh` confirma zero `sorryAx`, zero `native_decide` e zero axiomas customizados.
- `python3 tools/verify_truth.py` fecha com `0` falhas em todos os itens `tier_1_public`.
- Nenhuma chave de API ou arquivo `.env.local` entra no commit.
