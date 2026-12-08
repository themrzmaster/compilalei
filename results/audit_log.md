# Registro de Auditoria e Verificação (CompilaLei)

Este documento registra os números reais após a triagem contra os textos oficiais da Câmara dos Deputados (HTML `normaatualizada`), separando o que está pronto para publicação (`tier_1_public`) do que exige contexto adicional (`tier_2_corpus`) e listando falsos positivos removidos.

## Resumo do Corpus

- Normas analisadas: **170** (leis, códigos, LCs, decretos-leis e decretos federais)
- Achados formais e mecânicos mantidos: **603** (`tier_1_public`: **401** | `tier_2_corpus`: **202**)
- Artefatos descartados na triagem formal automática: **24**
- Achados semânticos mantidos após revisão jurídica: **16** (`tier_1_public`: **6** | `tier_2_corpus`: **10**)
- Candidatos semânticos descartados na revisão manual da Fase 0: **14**
- Falhas na verificação contra HTML oficial (`tier_1_public`): **0**

## Distribuição dos Achados `tier_1_public` (Prontos para Publicação)

| Categoria | Quantidade |
|---|---:|
| `refToInactive` | 301 |
| `heldUnconstitutional` | 34 |
| `parUnicoVsPar1` | 30 |
| `danglingRef` | 22 |
| `heldUnconstitutionalPartial` | 10 |
| `duplicateDesignation` | 4 |
| Semânticos (`tier_1_public`) | 6 |

## Falsos Positivos Semânticos Removidos na Fase 0

Manter um registro público do que foi cortado evita inflar números e protege a credibilidade técnica do projeto.

- **`cf88` `adct/art130/par3/incIII`** (`definicaoConflitante`): False positive: CF art. 195, V = CBS and art. 153, VIII = Imposto Seletivo (identical).
- **`dec3048_1999` `art9/par7/incVI`** (`definicaoConflitante`): False positive: unrelated domain homonym ('bloco' ship cleaning vs. oil concession block).
- **`lc214_2025` `art118/par3`** (`contradicao`): False positive: inciso I already sets CBS cashback at 100%; § 3º prevents exceeding 100%.
- **`lc214_2025` `art233/par10`** (`lacunaDeRamos`): False positive: ISS (CF art. 156, III) is extinguished on Dec 31, 2032, so no ISS deduction applies in 2033.
- **`lc214_2025` `art260`** (`erroDeRedacaoGrave`): Already tracked formally as Câmara compilation duplicate on art260.
- **`lc214_2025` `art312/incIII`** (`condicaoVacua`): False positive: standard mathematical notation (1 - alíquota percentual).
- **`lc214_2025` `art444/par4/incII`** (`erroDeRedacaoGrave`): Already formally proved in Lean 4 as duplicateDesignation (avoid double counting).
- **`lc214_2025` `art462/par4/incII`** (`erroDeRedacaoGrave`): Already formally proved in Lean 4 as duplicateDesignation (avoid double counting).
- **`lc227_2026` `art62/par6/incII`** (`lacunaDeRamos`): False positive: mirrors CNJ Res. 185/2013 art. 10 § 2º (any outage between 23h-24h extends deadline).
- **`lei12350_2010` `art2/incIII`** (`definicaoCircular`): False positive: defines the LOC corporate legal name, not a circular concept.
- **`lei12351_2010` `art2/incVII`** (`definicaoConflitante`): False positive: scoped statutory definition ('contratado' in pre-salt sharing regime).
- **`dec9580_2018` `art105/incIII`** (`definicaoConflitante`): False positive: unrelated domain homonym ('patrocinador' sports tax incentive vs. clinical trial).
- **`dec9580_2018` `art876/par2/incI`** (`definicaoConflitante`): False positive: scoped statutory definitions of 'rendimentos' per tax regime.
- **`lc214_2025` `art117/par2/incIII`** (`erroDeRedacaoGrave`): False positive: stylistic preposition ('somatório de X a Y'), no legal ambiguity.
