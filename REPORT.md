# lean-br-law — Tier 1 Federal Formal Verification Report

Snapshot fetched: `2026-12-29T17:00:17.326310+00:00` from Câmara dos Deputados (`normaatualizada`) & Senado Federal Dados Abertos.
Verified in **Lean 4.36.0** (pure core, zero `sorryAx`, zero `native_decide`, zero custom axioms).

## Headline Figures

- **Norms formalized:** 176 flagship Brazilian federal codes & landmark statutes
- **Total provisions parsed:** 86,879
- **Cross-references kernel-proved `.vigente`:** 16,933 (of which **2,635 cross-statute**)
- **Total faults detected:** 615 (**530 kernel-proved** in Lean 4 + 85 mechanical)
- **Layer 3 statutory definitions kernel-grounded (`BrLaw/Rules/Definitions.lean`):** 648 definitions, **51 cross-statute term collisions**

## Fault Breakdown

| Fault Kind | Count | Verification | Description |
|---|---:|---|---|
| `refToInactive` | 382 | Kernel-proved | Live `.vigente` provision cites a `.revogado`, `.vetado`, or `.inconstitucional` provision or repealed external statute (Lei 8.666/93, CPC/73, etc.) |
| `heldUnconstitutional` | 37 | Kernel-proved | Provision held unconstitutional by STF (`ADI`/`ADPF`/`Tema RG`) still printed in compiled code |
| `parUnicoVsPar1` | 33 | Kernel-proved | Live provision cites `Parágrafo único` after target article was renumbered to `§ 1º` |
| `danglingRef` | 43 | Kernel-proved | Live provision cites a subdivision that does not exist in target article |
| `duplicateDesignation` | 24 | Kernel-proved | Two or more provisions share the exact same canonical LC 95/1998 path |
| `extinctCurrencyOrIndex` | 85 | Mechanical | Live provision references extinct Brazilian currency/index (`cruzeiros`, `BTN`, `UFIR`, etc.) |

## Corpus Coverage (176 Brazilian Federal Norms)

| Norm | URN | Arts/Anexos | Provisions | Vigente | Inactive | Proved Refs | Faults |
|---|---|---:|---:|---:|---:|---:|---:|
| **CF/1988** | `urn:lex:br:federal:constituicao:1988-10-05;1988` | 434 | 3,606 | 3,541 | 65 | 815 | 19 |
| **LC 214/2025** | `urn:lex:br:federal:lei.complementar:2025-01-16;214` | 606 | 4,321 | 4,262 | 59 | 1,910 | 7 |
| **LC 227/2026 (CG-IBS)** | `urn:lex:br:federal:lei.complementar:2026-01-13;227` | 182 | 1,360 | 1,359 | 1 | 489 | 1 |
| **CC/2002** | `urn:lex:br:federal:lei:2002-01-10;10406` | 2,093 | 3,870 | 3,758 | 112 | 272 | 3 |
| **CPC/2015** | `urn:lex:br:federal:lei:2015-03-16;13105` | 1,075 | 3,925 | 3,892 | 33 | 315 | 6 |
| **CP/1940** | `urn:lex:br:federal:decreto.lei:1940-12-07;2848` | 433 | 1,362 | 1,303 | 59 | 150 | 2 |
| **CPP/1941** | `urn:lex:br:federal:decreto.lei:1941-10-03;3689` | 853 | 2,133 | 2,050 | 83 | 341 | 20 |
| **CTN/1966** | `urn:lex:br:federal:lei:1966-10-25;5172` | 245 | 815 | 779 | 36 | 90 | 6 |
| **CLT/1943** | `urn:lex:br:federal:decreto.lei:1943-05-01;5452` | 1,043 | 3,002 | 2,689 | 313 | 265 | 44 |
| **CDC/1990** | `urn:lex:br:federal:lei:1990-09-11;8078` | 131 | 474 | 430 | 44 | 60 | 4 |
| **CTB/1997** | `urn:lex:br:federal:lei:1997-09-23;9503` | 393 | 1,631 | 1,477 | 154 | 215 | 16 |
| **CE/1965** | `urn:lex:br:federal:lei:1965-07-15;4737` | 385 | 1,308 | 1,275 | 33 | 77 | 2 |
| **CFlorestal/2012** | `urn:lex:br:federal:lei:2012-05-25;12651` | 91 | 563 | 542 | 21 | 91 | 6 |
| **LINDB/1942** | `urn:lex:br:federal:decreto.lei:1942-09-04;4657` | 30 | 89 | 79 | 10 | 0 | 0 |
| **LC 95/1998** | `urn:lex:br:federal:lei.complementar:1998-02-26;95` | 20 | 93 | 83 | 10 | 7 | 0 |
| **LRF (LC 101/2000)** | `urn:lex:br:federal:lei.complementar:2000-05-04;101` | 83 | 542 | 511 | 31 | 167 | 12 |
| **Simples (LC 123/2006)** | `urn:lex:br:federal:lei.complementar:2006-12-14;123` | 147 | 1,049 | 918 | 131 | 355 | 5 |
| **Lei 14.133/2021** | `urn:lex:br:federal:lei:2021-04-01;14133` | 196 | 1,435 | 1,408 | 27 | 239 | 1 |
| **LGPD (Lei 13.709/2018)** | `urn:lex:br:federal:lei:2018-08-14;13709` | 81 | 458 | 434 | 24 | 97 | 0 |
| **Lei S.A. (6.404/1976)** | `urn:lex:br:federal:lei:1976-12-15;6404` | 314 | 1,508 | 1,468 | 40 | 156 | 2 |
| **Falências (11.101/2005)** | `urn:lex:br:federal:lei:2005-02-09;11101` | 261 | 1,138 | 1,106 | 32 | 388 | 20 |
| **Improbidade (8.429/1992)** | `urn:lex:br:federal:lei:1992-06-02;8429` | 35 | 256 | 218 | 38 | 87 | 0 |
| **LPA (9.784/1999)** | `urn:lex:br:federal:lei:1999-01-29;9784` | 80 | 222 | 215 | 7 | 4 | 0 |
| **ECA (8.069/1990)** | `urn:lex:br:federal:lei:1990-07-13;8069` | 330 | 1,252 | 1,237 | 15 | 186 | 7 |
| **Marco Civil (12.965/2014)** | `urn:lex:br:federal:lei:2014-04-23;12965` | 32 | 141 | 141 | 0 | 13 | 0 |
| **Estatais (13.303/2016)** | `urn:lex:br:federal:lei:2016-06-30;13303` | 98 | 616 | 605 | 11 | 88 | 4 |
| **Concessões (8.987/1995)** | `urn:lex:br:federal:lei:1995-02-13;8987` | 52 | 229 | 218 | 11 | 27 | 3 |
| **PPPs (11.079/2004)** | `urn:lex:br:federal:lei:2004-12-30;11079` | 33 | 202 | 196 | 6 | 42 | 7 |
| **ACP (7.347/1985)** | `urn:lex:br:federal:lei:1985-07-24;7347` | 23 | 56 | 56 | 0 | 2 | 1 |
| **MS (12.016/2009)** | `urn:lex:br:federal:lei:2009-08-07;12016` | 29 | 75 | 71 | 4 | 6 | 5 |
| **Sigilo Bancário (LC 105/2001)** | `urn:lex:br:federal:lei.complementar:2001-01-10;105` | 13 | 89 | 89 | 0 | 2 | 0 |
| **Previdência Complementar (LC 109/2001)** | `urn:lex:br:federal:lei.complementar:2001-05-29;109` | 79 | 274 | 271 | 3 | 33 | 0 |
| **Inelegibilidades (LC 64/1990)** | `urn:lex:br:federal:lei.complementar:1990-05-18;64` | 33 | 170 | 164 | 6 | 21 | 2 |
| **Lei do ISS (LC 116/2003)** | `urn:lex:br:federal:lei.complementar:2003-07-31;116` | 12 | 85 | 79 | 6 | 16 | 0 |
| **Lei Kandir (LC 87/1996)** | `urn:lex:br:federal:lei.complementar:1996-09-13;87` | 40 | 298 | 281 | 17 | 48 | 2 |
| **Custeio da Seguridade (8.212/1991)** | `urn:lex:br:federal:lei:1991-07-24;8212` | 116 | 682 | 553 | 129 | 183 | 9 |
| **Juizados Especiais (9.099/1995)** | `urn:lex:br:federal:lei:1995-09-26;9099` | 99 | 228 | 227 | 1 | 36 | 0 |
| **Benefícios Previdenciários (8.213/1991)** | `urn:lex:br:federal:lei:1991-07-24;8213` | 191 | 823 | 726 | 97 | 174 | 7 |
| **Arcabouço Fiscal (LC 200/2023)** | `urn:lex:br:federal:lei.complementar:2023-08-30;200` | 23 | 110 | 109 | 1 | 112 | 4 |
| **Estatuto dos Servidores (8.112/1990)** | `urn:lex:br:federal:lei:1990-12-11;8112` | 263 | 862 | 805 | 57 | 111 | 8 |
| **Direitos Autorais (9.610/1998)** | `urn:lex:br:federal:lei:1998-02-19;9610` | 123 | 381 | 378 | 3 | 42 | 0 |
| **Direito Financeiro (4.320/1964)** | `urn:lex:br:federal:lei:1964-03-17;4320` | 116 | 283 | 282 | 1 | 10 | 0 |
| **Lei de Execução Penal (7.210/1984)** | `urn:lex:br:federal:lei:1984-07-11;7210` | 219 | 727 | 703 | 24 | 71 | 1 |
| **Registros Públicos (6.015/1973)** | `urn:lex:br:federal:lei:1973-12-31;6015` | 315 | 947 | 902 | 45 | 127 | 2 |
| **LDB — Educação (9.394/1996)** | `urn:lex:br:federal:lei:1996-12-20;9394` | 121 | 655 | 626 | 29 | 65 | 1 |
| **Lei Orgânica da Saúde / SUS (8.080/1990)** | `urn:lex:br:federal:lei:1990-09-19;8080` | 93 | 389 | 355 | 34 | 17 | 1 |
| **Mercado de Valores / CVM (6.385/1976)** | `urn:lex:br:federal:lei:1976-12-07;6385` | 43 | 270 | 262 | 8 | 41 | 0 |
| **Sistema Financeiro Nacional (4.595/1964)** | `urn:lex:br:federal:lei:1964-12-31;4595` | 65 | 274 | 237 | 37 | 37 | 4 |
| **Crimes Ambientais (9.605/1998)** | `urn:lex:br:federal:lei:1998-02-12;9605` | 88 | 313 | 292 | 21 | 11 | 0 |
| **Execução Fiscal (6.830/1980)** | `urn:lex:br:federal:lei:1980-09-22;6830` | 42 | 163 | 161 | 2 | 13 | 0 |
| **Propriedade Industrial (9.279/1996)** | `urn:lex:br:federal:lei:1996-05-14;9279` | 248 | 632 | 626 | 6 | 120 | 0 |
| **Crimes contra Ordem Tributária (8.137/1990)** | `urn:lex:br:federal:lei:1990-12-27;8137` | 24 | 78 | 61 | 17 | 13 | 6 |
| **Lei de Drogas (11.343/2006)** | `urn:lex:br:federal:lei:2006-08-23;11343` | 100 | 396 | 352 | 44 | 99 | 2 |
| **Partidos Políticos (9.096/1995)** | `urn:lex:br:federal:lei:1995-09-19;9096` | 84 | 333 | 286 | 47 | 28 | 11 |
| **Lei Antitruste / CADE (12.529/2011)** | `urn:lex:br:federal:lei:2011-11-30;12529` | 130 | 517 | 504 | 13 | 106 | 6 |
| **Lei Anticorrupção (12.846/2013)** | `urn:lex:br:federal:lei:2013-08-01;12846` | 31 | 116 | 113 | 3 | 7 | 4 |
| **Crimes Hediondos (8.072/1990)** | `urn:lex:br:federal:lei:1990-07-25;8072` | 13 | 52 | 48 | 4 | 40 | 2 |
| **Lei das Eleições (9.504/1997)** | `urn:lex:br:federal:lei:1997-09-30;9504` | 152 | 805 | 734 | 71 | 105 | 22 |
| **Lei Maria da Penha (11.340/2006)** | `urn:lex:br:federal:lei:2006-08-07;11340` | 57 | 200 | 195 | 5 | 21 | 0 |
| **Lei de Acesso à Informação (12.527/2011)** | `urn:lex:br:federal:lei:2011-11-18;12527` | 49 | 244 | 231 | 13 | 18 | 4 |
| **Vigilância Sanitária / ANVISA (9.782/1999)** | `urn:lex:br:federal:lei:1999-01-26;9782` | 52 | 194 | 181 | 13 | 40 | 1 |
| **Estatuto da Cidade (10.257/2001)** | `urn:lex:br:federal:lei:2001-07-10;10257` | 62 | 299 | 287 | 12 | 40 | 0 |
| **Estatuto da Pessoa Idosa (10.741/2003)** | `urn:lex:br:federal:lei:2003-10-01;10741` | 118 | 318 | 317 | 1 | 11 | 0 |
| **Lei do Inquilinato (8.245/1991)** | `urn:lex:br:federal:lei:1991-10-18;8245` | 91 | 325 | 319 | 6 | 52 | 0 |
| **Estatuto da Pessoa com Deficiência (13.146/2015)** | `urn:lex:br:federal:lei:2015-07-06;13146` | 130 | 427 | 422 | 5 | 64 | 0 |
| **Lei do Petróleo / ANP (9.478/1997)** | `urn:lex:br:federal:lei:1997-08-06;9478` | 109 | 541 | 507 | 34 | 133 | 1 |
| **Organizações Criminosas (12.850/2013)** | `urn:lex:br:federal:lei:2013-08-02;12850` | 36 | 165 | 165 | 0 | 18 | 2 |
| **Energia Elétrica / ANEEL (9.427/1996)** | `urn:lex:br:federal:lei:1996-12-26;9427` | 38 | 236 | 221 | 15 | 45 | 8 |
| **Telecomunicações / ANATEL (9.472/1997)** | `urn:lex:br:federal:lei:1997-07-16;9472` | 227 | 680 | 646 | 34 | 63 | 3 |
| **PIS Não Cumulativo (10.637/2002)** | `urn:lex:br:federal:lei:2002-12-30;10637` | 69 | 304 | 257 | 47 | 79 | 3 |
| **Lei de Arbitragem (9.307/1996)** | `urn:lex:br:federal:lei:1996-09-23;9307` | 47 | 147 | 145 | 2 | 19 | 1 |
| **Tributação de Offshores e Fundos (14.754/2023)** | `urn:lex:br:federal:lei:2023-12-12;14754` | 48 | 326 | 325 | 1 | 113 | 0 |
| **IRPJ / CSLL (9.249/1995)** | `urn:lex:br:federal:lei:1995-12-26;9249` | 38 | 189 | 169 | 20 | 34 | 3 |
| **Legislação Tributária Federal (9.430/1996)** | `urn:lex:br:federal:lei:1996-12-27;9430` | 103 | 476 | 434 | 42 | 93 | 4 |
| **Apostas de Quota Fixa / Bets (14.790/2023)** | `urn:lex:br:federal:lei:2023-12-29;14790` | 64 | 133 | 74 | 59 | 1 | 1 |
| **Arranjos de Pagamento / Pix (12.865/2013)** | `urn:lex:br:federal:lei:2013-10-09;12865` | 46 | 235 | 229 | 6 | 48 | 4 |
| **COFINS Não Cumulativa (10.833/2003)** | `urn:lex:br:federal:lei:2003-12-29;10833` | 115 | 621 | 588 | 33 | 246 | 9 |
| **PIS/COFINS Cumulativo (9.718/1998)** | `urn:lex:br:federal:lei:1998-11-27;9718` | 20 | 137 | 104 | 33 | 36 | 0 |
| **Governo Digital (14.129/2021)** | `urn:lex:br:federal:lei:2021-03-29;14129` | 55 | 259 | 253 | 6 | 31 | 0 |
| **Lei da Liberdade Econômica (13.874/2019)** | `urn:lex:br:federal:lei:2019-09-20;13874` | 21 | 133 | 127 | 6 | 34 | 0 |
| **Pesquisa Clínica com Seres Humanos (14.874/2024)** | `urn:lex:br:federal:lei:2024-05-28;14874` | 65 | 326 | 326 | 0 | 21 | 0 |
| **Marco Regulatório das OSCs (13.019/2014)** | `urn:lex:br:federal:lei:2014-07-31;13019` | 100 | 489 | 398 | 91 | 38 | 4 |
| **Lei 1.079/1950** | `urn:lex:br:federal:lei:1950-04-10;1079` | 88 | 137 | 137 | 0 | 13 | 0 |
| **LC 160/2017** | `urn:lex:br:federal:lei.complementar:2017-08-07;160` | 11 | 36 | 36 | 0 | 23 | 1 |
| **Lei 6.766/1979** | `urn:lex:br:federal:lei:1979-12-19;6766` | 67 | 278 | 273 | 5 | 40 | 1 |
| **Lei 10.522/2002** | `urn:lex:br:federal:lei:2002-07-19;10522` | 68 | 382 | 358 | 24 | 121 | 3 |
| **Lei 10.931/2004** | `urn:lex:br:federal:lei:2004-08-02;10931` | 69 | 228 | 225 | 3 | 46 | 0 |
| **Lei 11.326/2006** | `urn:lex:br:federal:lei:2006-07-24;11326` | 7 | 39 | 39 | 0 | 10 | 0 |
| **Lei 6.938/1981** | `urn:lex:br:federal:lei:1981-08-31;6938` | 43 | 193 | 178 | 15 | 13 | 3 |
| **Lei 4.591/1964** | `urn:lex:br:federal:lei:1964-12-16;4591` | 86 | 435 | 424 | 11 | 106 | 1 |
| **Lei 9.826/1999** | `urn:lex:br:federal:lei:1999-08-23;9826` | 9 | 33 | 32 | 1 | 2 | 0 |
| **LC 7/1970** | `urn:lex:br:federal:lei.complementar:1970-09-07;7` | 14 | 35 | 33 | 2 | 2 | 0 |
| **Lei 9.311/1996** | `urn:lex:br:federal:lei:1996-10-24;9311` | 21 | 124 | 123 | 1 | 70 | 10 |
| **Lei 8.036/1990** | `urn:lex:br:federal:lei:1990-05-11;8036` | 49 | 362 | 342 | 20 | 113 | 1 |
| **LC 63/1990** | `urn:lex:br:federal:lei.complementar:1990-01-11;63` | 12 | 49 | 49 | 0 | 16 | 1 |
| **Lei 11.033/2004** | `urn:lex:br:federal:lei:2004-12-21;11033` | 24 | 103 | 95 | 8 | 36 | 0 |
| **Lei 5.764/1971** | `urn:lex:br:federal:lei:1971-12-16;5764` | 119 | 354 | 350 | 4 | 2 | 1 |
| **Lei 9.440/1997** | `urn:lex:br:federal:lei:1997-03-14;9440` | 23 | 141 | 125 | 16 | 62 | 0 |
| **Lei 11.096/2005** | `urn:lex:br:federal:lei:2005-01-13;11096` | 27 | 111 | 102 | 9 | 53 | 2 |
| **Lei 10.865/2004** | `urn:lex:br:federal:lei:2004-04-30;10865` | 55 | 378 | 354 | 24 | 139 | 10 |
| **Lei 10.485/2002** | `urn:lex:br:federal:lei:2002-07-03;10485` | 7 | 35 | 35 | 0 | 10 | 0 |
| **Lei 11.488/2007** | `urn:lex:br:federal:lei:2007-06-15;11488` | 42 | 96 | 83 | 13 | 25 | 0 |
| **Lei 12.973/2014** | `urn:lex:br:federal:lei:2014-05-13;12973` | 118 | 409 | 393 | 16 | 221 | 9 |
| **Lei 9.532/1997** | `urn:lex:br:federal:lei:1997-12-10;9532` | 83 | 293 | 266 | 27 | 43 | 4 |
| **Lei 9.985/2000** | `urn:lex:br:federal:lei:2000-07-18;9985` | 62 | 253 | 246 | 7 | 7 | 0 |
| **Lei 11.952/2009** | `urn:lex:br:federal:lei:2009-06-25;11952` | 44 | 202 | 186 | 16 | 66 | 1 |
| **Lei 13.431/2017** | `urn:lex:br:federal:lei:2017-04-04;13431` | 29 | 109 | 109 | 0 | 9 | 0 |
| **Lei 10.973/2004** | `urn:lex:br:federal:lei:2004-12-02;10973` | 42 | 220 | 206 | 14 | 41 | 2 |
| **Lei 9.514/1997** | `urn:lex:br:federal:lei:1997-11-20;9514` | 53 | 176 | 160 | 16 | 58 | 9 |
| **Lei 12.351/2010** | `urn:lex:br:federal:lei:2010-12-22;12351` | 82 | 349 | 327 | 22 | 108 | 12 |
| **LC 24/1975** | `urn:lex:br:federal:lei.complementar:1975-01-07;24` | 16 | 37 | 37 | 0 | 7 | 0 |
| **Lei 10.826/2003** | `urn:lex:br:federal:lei:2003-12-22;10826` | 42 | 166 | 157 | 9 | 58 | 4 |
| **DL 406/1968** | `urn:lex:br:federal:decreto.lei:1968-12-31;406` | 14 | 140 | 136 | 4 | 0 | 1 |
| **Lei 9.432/1997** | `urn:lex:br:federal:lei:1997-01-08;9432` | 26 | 119 | 112 | 7 | 16 | 0 |
| **LC 192/2022** | `urn:lex:br:federal:lei.complementar:2022-03-11;192` | 12 | 55 | 53 | 2 | 54 | 1 |
| **Lei 13.043/2014** | `urn:lex:br:federal:lei:2014-11-13;13043` | 105 | 314 | 301 | 13 | 71 | 3 |
| **Lei 13.800/2019** | `urn:lex:br:federal:lei:2019-01-04;13800` | 33 | 179 | 173 | 6 | 23 | 0 |
| **DL 201/1967** | `urn:lex:br:federal:decreto.lei:1967-02-27;201` | 9 | 72 | 71 | 1 | 1 | 0 |
| **Lei 11.107/2005** | `urn:lex:br:federal:lei:2005-04-06;11107` | 22 | 95 | 89 | 6 | 2 | 0 |
| **Lei 10.147/2000** | `urn:lex:br:federal:lei:2000-12-21;10147` | 7 | 27 | 26 | 1 | 16 | 0 |
| **LC 187/2021** | `urn:lex:br:federal:lei.complementar:2021-12-16;187` | 48 | 262 | 256 | 6 | 89 | 0 |
| **Lei 8.248/1991** | `urn:lex:br:federal:lei:1991-10-23;8248` | 19 | 134 | 99 | 35 | 34 | 6 |
| **DL 37/1966** | `urn:lex:br:federal:decreto.lei:1966-11-18;37` | 178 | 590 | 559 | 31 | 21 | 8 |
| **Lei 11.051/2004** | `urn:lex:br:federal:lei:2004-12-29;11051` | 37 | 94 | 92 | 2 | 34 | 1 |
| **Lei 11.196/2005** | `urn:lex:br:federal:lei:2005-11-21;11196` | 148 | 611 | 569 | 42 | 330 | 10 |
| **Lei 11.508/2007** | `urn:lex:br:federal:lei:2007-07-20;11508` | 43 | 209 | 175 | 34 | 60 | 1 |
| **Lei 11.945/2009** | `urn:lex:br:federal:lei:2009-06-04;11945` | 34 | 119 | 112 | 7 | 64 | 4 |
| **Lei 11.898/2009** | `urn:lex:br:federal:lei:2009-01-08;11898` | 28 | 83 | 79 | 4 | 32 | 0 |
| **Lei 12.249/2010** | `urn:lex:br:federal:lei:2010-06-11;12249` | 152 | 549 | 513 | 36 | 162 | 12 |
| **Lei 12.431/2011** | `urn:lex:br:federal:lei:2011-06-24;12431` | 64 | 231 | 223 | 8 | 28 | 3 |
| **Lei 12.350/2010** | `urn:lex:br:federal:lei:2010-12-20;12350` | 68 | 355 | 349 | 6 | 97 | 3 |
| **Lei 12.598/2012** | `urn:lex:br:federal:lei:2012-03-21;12598` | 23 | 126 | 126 | 0 | 28 | 1 |
| **Lei 12.599/2012** | `urn:lex:br:federal:lei:2012-03-23;12599` | 27 | 102 | 97 | 5 | 8 | 1 |
| **Lei 13.097/2015** | `urn:lex:br:federal:lei:2015-01-19;13097` | 173 | 397 | 347 | 50 | 123 | 7 |
| **Lei 12.715/2012** | `urn:lex:br:federal:lei:2012-09-17;12715` | 83 | 317 | 297 | 20 | 84 | 6 |
| **Lei 13.586/2017** | `urn:lex:br:federal:lei:2017-12-28;13586` | 11 | 73 | 70 | 3 | 34 | 0 |
| **Lei 12.546/2011** | `urn:lex:br:federal:lei:2011-12-14;12546` | 61 | 309 | 245 | 64 | 215 | 14 |
| **Lei 14.148/2021** | `urn:lex:br:federal:lei:2021-05-03;14148` | 24 | 117 | 116 | 1 | 27 | 0 |
| **Lei 9.250/1995** | `urn:lex:br:federal:lei:1995-12-26;9250` | 47 | 297 | 282 | 15 | 65 | 9 |
| **Lei 12.813/2013** | `urn:lex:br:federal:lei:2013-05-16;12813` | 15 | 51 | 48 | 3 | 18 | 0 |
| **Lei 4.117/1962** | `urn:lex:br:federal:lei:1962-08-27;4117` | 132 | 373 | 332 | 41 | 10 | 2 |
| **Lei 12.690/2012** | `urn:lex:br:federal:lei:2012-07-19;12690` | 30 | 107 | 98 | 9 | 18 | 0 |
| **Lei 4.863/1965** | `urn:lex:br:federal:lei:1965-11-29;4863` | 42 | 135 | 125 | 10 | 6 | 3 |
| **Lei 9.393/1996** | `urn:lex:br:federal:lei:1996-12-19;9393` | 25 | 115 | 115 | 0 | 30 | 0 |
| **Lei 4.728/1965** | `urn:lex:br:federal:lei:1965-07-14;4728` | 87 | 363 | 343 | 20 | 37 | 5 |
| **LC 8/1970** | `urn:lex:br:federal:lei.complementar:1970-12-03;8` | 9 | 23 | 18 | 5 | 0 | 0 |
| **Lei 7.689/1988** | `urn:lex:br:federal:lei:1988-12-15;7689` | 13 | 40 | 37 | 3 | 10 | 7 |
| **Lei 10.214/2001** | `urn:lex:br:federal:lei:2001-03-27;10214` | 12 | 31 | 29 | 2 | 2 | 0 |
| **Lei 8.894/1994** | `urn:lex:br:federal:lei:1994-06-21;8894` | 11 | 31 | 31 | 0 | 8 | 2 |
| **Lei 12.858/2013** | `urn:lex:br:federal:lei:2013-09-09;12858` | 6 | 14 | 14 | 0 | 10 | 0 |
| **Decreto 9.830/2019 (Regulamento da LINDB)** | `urn:lex:br:federal:decreto:2019-06-10;9830` | 25 | 101 | 100 | 1 | 24 | 0 |
| **Decreto 11.246/2022 (Agente de Contratação — Lei 14.133)** | `urn:lex:br:federal:decreto:2022-10-27;11246` | 32 | 136 | 136 | 0 | 46 | 0 |
| **Decreto 9.580/2018 (RIR — Regulamento do Imposto de Renda)** | `urn:lex:br:federal:decreto:2018-11-22;9580` | 1,055 | 4,944 | 4,943 | 1 | 1,254 | 9 |
| **Decreto 12.002/2024 (Redação de Atos Normativos)** | `urn:lex:br:federal:decreto:2024-04-22;12002` | 78 | 543 | 540 | 3 | 18 | 0 |
| **Decreto 9.203/2017 (Governança Pública Federal)** | `urn:lex:br:federal:decreto:2017-11-22;9203` | 32 | 110 | 99 | 11 | 4 | 0 |
| **Decreto 7.724/2012 (Regulamento da LAI)** | `urn:lex:br:federal:decreto:2012-05-16;7724` | 80 | 365 | 360 | 5 | 60 | 1 |
| **Decreto 6.759/2009 (Regulamento Aduaneiro)** | `urn:lex:br:federal:decreto:2009-02-05;6759` | 861 | 3,070 | 3,002 | 68 | 520 | 4 |
| **Decreto 8.726/2016 (Regulamento das OSCs)** | `urn:lex:br:federal:decreto:2016-04-27;8726` | 102 | 598 | 564 | 34 | 95 | 2 |
| **Decreto 7.212/2010 (RIPI — Regulamento do IPI)** | `urn:lex:br:federal:decreto:2010-06-15;7212` | 656 | 2,672 | 2,583 | 89 | 563 | 11 |
| **Decreto 6.514/2008 (Infrações Ambientais)** | `urn:lex:br:federal:decreto:2008-07-22;6514` | 183 | 626 | 580 | 46 | 70 | 7 |
| **Decreto 8.945/2016 (Regulamento da Lei das Estatais)** | `urn:lex:br:federal:decreto:2016-12-27;8945` | 79 | 427 | 426 | 1 | 39 | 0 |
| **Decreto 70.235/1972 (PAF — Processo Administrativo Fiscal)** | `urn:lex:br:federal:decreto:1972-03-06;70235` | 76 | 266 | 240 | 26 | 32 | 0 |
| **Decreto 10.543/2020 (Assinaturas Eletrônicas)** | `urn:lex:br:federal:decreto:2020-11-13;10543` | 15 | 81 | 80 | 1 | 3 | 0 |
| **Decreto 11.531/2023 (Convênios e Transferegov)** | `urn:lex:br:federal:decreto:2023-05-16;11531` | 31 | 208 | 207 | 1 | 13 | 0 |
| **Decreto 3.048/1999 (Regulamento da Previdência Social)** | `urn:lex:br:federal:decreto:1999-05-06;3048` | 496 | 2,793 | 2,554 | 239 | 688 | 25 |
| **Decreto 11.430/2023 (Cotas para Mulheres — Lei 14.133)** | `urn:lex:br:federal:decreto:2023-03-08;11430` | 9 | 40 | 37 | 3 | 9 | 0 |
| **Decreto 7.983/2013 (SINAPI / Obras Públicas)** | `urn:lex:br:federal:decreto:2013-04-08;7983` | 20 | 70 | 69 | 1 | 11 | 6 |
| **Decreto 7.892/2013 (Antigo SRP)** | `urn:lex:br:federal:decreto:2013-01-23;7892` | 29 | 141 | 140 | 1 | 14 | 11 |
| **Decreto 8.538/2015 (Tratamento Favorecido ME/EPP)** | `urn:lex:br:federal:decreto:2015-10-06;8538` | 17 | 102 | 102 | 0 | 25 | 7 |
| **Decreto 10.411/2020 (Análise de Impacto Regulatório)** | `urn:lex:br:federal:decreto:2020-06-30;10411` | 25 | 139 | 137 | 2 | 16 | 0 |
| **LC 235/2026** | `urn:lex:br:federal:lei.complementar:2026-08-27;235` | 17 | 92 | 92 | 0 | 26 | 0 |
| **LC 229/2026** | `urn:lex:br:federal:lei.complementar:2026-03-30;229` | 4 | 4 | 4 | 0 | 8 | 0 |
| **Lei 15.588/2026** | `urn:lex:br:federal:lei:2026-12-15;15588` | 46 | 230 | 230 | 0 | 65 | 2 |
| **Lei 15.587/2026** | `urn:lex:br:federal:lei:2026-12-15;15587` | 3 | 3 | 3 | 0 | 0 | 0 |
| **LC 237/2026** | `urn:lex:br:federal:lei.complementar:2026-09-15;237` | 4 | 4 | 4 | 0 | 0 | 0 |
| **LC 240/2026** | `urn:lex:br:federal:lei.complementar:2026-12-04;240` | 5 | 5 | 5 | 0 | 3 | 0 |
| **Total** | | **21,714** | **86,879** | **82,941** | **3,938** | **16,933** | **615** |

## Cross-Statute Legal Definition Collisions (Layer 3)

| Term | Norms | Sample Definitions |
|---|---|---|
| **empregador domestico** | dec3048_1999, lei8212_1991, lei8213_1991 | `Decreto 3.048/1999 (Regulamento da Previdência Social) art12/incII`: aquele que admite a seu serviço, mediante remuneração, sem finalidade lucrativa, empregado... **vs.** `Custeio da Seguridade (8.212/1991) art15/incII`: a pessoa ou família que admite a seu serviço, sem finalidade lucrativa, empregado doméstic... |
| **empresa** | dec3048_1999, lei8212_1991, lei8213_1991 | `Decreto 3.048/1999 (Regulamento da Previdência Social) art12/incI`: a firma individual ou a sociedade que assume o risco de atividade econômica urbana ou rura... **vs.** `Custeio da Seguridade (8.212/1991) art15/incI`: a firma individual ou sociedade que assume o risco de atividade econômica urbana ou rural,... |
| **exercicio do direito de anular** | dec3048_1999, lei8213_1991, lei9784_1999 | `Decreto 3.048/1999 (Regulamento da Previdência Social) art347-A/par2`: Considera-se exercício do direito de anular qualquer medida de autoridade administrativa q... **vs.** `Benefícios Previdenciários (8.213/1991) art103-A/par2`: Considera-se exercício do direito de anular qualquer medida de autoridade administrativa q... |
| **inovacao** | lc123_2006, lei10973_2004, lei12598_2012 | `Simples (LC 123/2006) art64/incI`: a concepção de um novo produto ou processo de fabricação, bem como a agregação de novas fu... **vs.** `Lei 10.973/2004 art2/incIV`: introdução de novidade ou aperfeiçoamento no ambiente produtivo e social que resulte em no... |
| **pessoa com deficiencia** | dec3048_1999, lc214_2025, lei13146_2015 | `Decreto 3.048/1999 (Regulamento da Previdência Social) art70-D/par3`: Considera-se pessoa com deficiência aquela que tem impedimentos de longo prazo de natureza... **vs.** `LC 214/2025 art149/par1`: Considera-se pessoa com deficiência aquela com impedimento de longo prazo de natureza físi... |
| **acordo de adesao** | dec11430_2023, dec11531_2023 | `Decreto 11.430/2023 (Cotas para Mulheres — Lei 14.133) art2/incI`: instrumento por meio do qual é formalizada cooperação entre a administração pública federa... **vs.** `Decreto 11.531/2023 (Convênios e Transferegov) art2/incXIV`: instrumento de cooperação para a execução de ações de interesse recíproco e em mútua colab... |
| **administracao** | dec11430_2023, lei14133_2021 | `Decreto 11.430/2023 (Cotas para Mulheres — Lei 14.133) art2/incII`: órgão ou entidade por meio do qual a administração pública federal atua como contratante;... **vs.** `Lei 14.133/2021 art6/incIV`: órgão ou entidade por meio do qual a Administração Pública atua;... |
| **administracao publica** | lei13019_2014, lei14133_2021 | `Marco Regulatório das OSCs (13.019/2014) art2/incII`: União, Estados, Distrito Federal, Municípios e respectivas autarquias, fundações, empresas... **vs.** `Lei 14.133/2021 art6/incIII`: administração direta e indireta da União, dos Estados, do Distrito Federal e dos Município... |
| **agencia de fomento** | lc123_2006, lei10973_2004 | `Simples (LC 123/2006) art64/incII`: órgão ou instituição de natureza pública ou privada que tenha entre os seus objetivos o fi... **vs.** `Lei 10.973/2004 art2/incI`: órgão ou instituição de natureza pública ou privada que tenha entre os seus objetivos o fi... |
| **ata de registro de precos** | dec7892_2013, lei14133_2021 | `Decreto 7.892/2013 (Antigo SRP) art2/incII`: documento vinculativo, obrigacional, com característica de compromisso para futura contrat... **vs.** `Lei 14.133/2021 art6/incXLVI`: documento vinculativo e obrigacional, com característica de compromisso para futura contra... |
| **autenticidade** | dec7724_2012, lei12527_2011 | `Decreto 7.724/2012 (Regulamento da LAI) art3/incVIII`: qualidade da informação que tenha sido produzida, expedida, recebida ou modificada por det... **vs.** `Lei de Acesso à Informação (12.527/2011) art4/incVII`: qualidade da informação que tenha sido produzida, expedida, recebida ou modificada por det... |
| **autoridade** | lei14133_2021, lei9784_1999 | `Lei 14.133/2021 art6/incVI`: agente público dotado de poder de decisão;... **vs.** `LPA (9.784/1999) art1/par2/incIII`: o servidor ou agente público dotado de poder de decisão.... |
| **bens remanescentes** | dec11531_2023, lei13019_2014 | `Decreto 11.531/2023 (Convênios e Transferegov) art2/incVIII`: materiais permanentes adquiridos, produzidos ou transformados com recursos do convênio ou ... **vs.** `Marco Regulatório das OSCs (13.019/2014) art2/incXIII`: os de natureza permanente adquiridos com recursos financeiros envolvidos na parceria, nece... |
| **bloco** | dec3048_1999, lei9478_1997 | `Decreto 3.048/1999 (Regulamento da Previdência Social) art9/par7/incVI`: a atividade de limpeza e conservação de embarcações mercantes e de seus tanques, incluindo... **vs.** `Lei do Petróleo / ANP (9.478/1997) art6/incXIII`: parte de uma bacia sedimentar, formada por um prisma vertical de profundidade indeterminad... |
| **companheira ou companheiro** | dec3048_1999, lei8213_1991 | `Decreto 3.048/1999 (Regulamento da Previdência Social) art16/par5`: Considera-se companheira ou companheiro a pessoa que mantenha união estável com o segurado... **vs.** `Benefícios Previdenciários (8.213/1991) art16/par3`: Considera-se companheira ou companheiro a pessoa que, sem ser casada, mantém união estável... |
| **contratado** | lei12351_2010, lei14133_2021 | `Lei 12.351/2010 art2/incVII`: a Petrobras, quando for realizada a contratação direta, nos termos do art. 8º, inciso I, d... **vs.** `Lei 14.133/2021 art6/incVIII`: pessoa física ou jurídica, ou consórcio de pessoas jurídicas, signatária de contrato com a... |
| **dados cadastrais** | lei12850_2013, lei8069_1990 | `Organizações Criminosas (12.850/2013) art10-A/par1/incII`: informações referentes a nome e endereço de assinante ou de usuário registrado ou autentic... **vs.** `ECA (8.069/1990) art190-A/par2/incII`: informações referentes a nome e endereço de assinante ou de usuário registrado ou autentic... |
| **dados de conexao** | lei12850_2013, lei8069_1990 | `Organizações Criminosas (12.850/2013) art10-A/par1/incI`: informações referentes a hora, data, início, término, duração, endereço de Protocolo de In... **vs.** `ECA (8.069/1990) art190-A/par2/incI`: informações referentes a hora, data, início, término, duração, endereço de Protocolo de In... |
| **desenvolvimento** | lei12598_2012, lei9478_1997 | `Lei 12.598/2012 art2/incVI`: concepção ou projeto de novo Prode ou seu aperfeiçoamento, incluindo, quando for o caso, p... **vs.** `Lei do Petróleo / ANP (9.478/1997) art6/incXVII`: conjunto de operações e investimentos destinados a viabilizar as atividades de produção de... |
| **disponibilidade** | dec7724_2012, lei12527_2011 | `Decreto 7.724/2012 (Regulamento da LAI) art3/incVII`: qualidade da informação que pode ser conhecida e utilizada por indivíduos, equipamentos ou... **vs.** `Lei de Acesso à Informação (12.527/2011) art4/incVI`: qualidade da informação que pode ser conhecida e utilizada por indivíduos, equipamentos ou... |
| **distribuicao** | lei9478_1997, lei9610_1998 | `Lei do Petróleo / ANP (9.478/1997) art6/incXX`: atividade de comercialização por atacado com a rede varejista ou com grandes consumidores ... **vs.** `Direitos Autorais (9.610/1998) art5/incIV`: a colocação à disposição do público do original ou cópia de obras literárias, artísticas o... |
| **doacao** | lc227_2026, lei10406_2002 | `LC 227/2026 (CG-IBS) art147/incVI`: qualquer ato jurídico gratuito em razão do qual o doador transfira bens ou direitos a outr... **vs.** `CC/2002 art538`: Considera-se doação o contrato em que uma pessoa, por liberalidade, transfere do seu patri... |
| **documento** | dec7724_2012, lei12527_2011 | `Decreto 7.724/2012 (Regulamento da LAI) art3/incIII`: unidade de registro de informações, qualquer que seja o suporte ou formato;... **vs.** `Lei de Acesso à Informação (12.527/2011) art4/incII`: unidade de registro de informações, qualquer que seja o suporte ou formato;... |
| **editor** | dec9580_2018, lei9610_1998 | `Decreto 9.580/2018 (RIR — Regulamento do Imposto de Renda) art341/par1/incI`: pessoa física ou jurídica que adquire o direito de reprodução de livros e lhes confere tra... **vs.** `Direitos Autorais (9.610/1998) art5/incX`: a pessoa física ou jurídica à qual se atribui o direito exclusivo de reprodução da obra e ... |
| **eliminacao** | dec3048_1999, lei13709_2018 | `Decreto 3.048/1999 (Regulamento da Previdência Social) art64/par1-A/incI`: a adoção de medidas de controle que efetivamente impossibilitem a exposição ao agente prej... **vs.** `LGPD (Lei 13.709/2018) art5/incXIV`: exclusão de dado ou de conjunto de dados armazenados em banco de dados, independentemente ... |
| **empregado** | dec3048_1999, dl5452_1943 | `Decreto 3.048/1999 (Regulamento da Previdência Social) art18/incI`: pelo empregador, por meio da formalização do contrato de trabalho e, a partir da obrigator... **vs.** `CLT/1943 art3`: Considera-se empregado toda pessoa física que prestar serviços de natureza não eventual a ... |
| **entidade** | lei14133_2021, lei9784_1999 | `Lei 14.133/2021 art6/incII`: unidade de atuação dotada de personalidade jurídica;... **vs.** `LPA (9.784/1999) art1/par2/incII`: a unidade de atuação dotada de personalidade jurídica;... |
| **estabelecimento** | lei10406_2002, lei11101_2005 | `CC/2002 art1142`: Considera-se estabelecimento todo complexo de bens organizado, para exercício da empresa, ... **vs.** `Falências (11.101/2005) art167-B/incVI`: qualquer local de operações em que o devedor desenvolva uma atividade econômica não transi... |
| **informacao** | dec7724_2012, lei12527_2011 | `Decreto 7.724/2012 (Regulamento da LAI) art3/incI`: dados, processados ou não, que podem ser utilizados para produção e transmissão de conheci... **vs.** `Lei de Acesso à Informação (12.527/2011) art4/incI`: dados, processados ou não, que podem ser utilizados para produção e transmissão de conheci... |
| **informacao pessoal** | dec7724_2012, lei12527_2011 | `Decreto 7.724/2012 (Regulamento da LAI) art3/incV`: informação relacionada à pessoa natural identificada ou identificável, relativa à intimida... **vs.** `Lei de Acesso à Informação (12.527/2011) art4/incIV`: aquela relacionada à pessoa natural identificada ou identificável;... |
| **informacao sigilosa** | dec7724_2012, lei12527_2011 | `Decreto 7.724/2012 (Regulamento da LAI) art3/incIV`: informação submetida temporariamente à restrição de acesso público em razão de sua impresc... **vs.** `Lei de Acesso à Informação (12.527/2011) art4/incIII`: aquela submetida temporariamente à restrição de acesso público em razão de sua imprescindi... |
| **instituicao cientifica e tecnologica** | lc123_2006, lei12598_2012 | `Simples (LC 123/2006) art64/incIII`: ICT: órgão ou entidade da administração pública que tenha por missão institucional, dentre... **vs.** `Lei 12.598/2012 art2/incX`: ICT - órgão ou entidade da administração pública definida nos termos do inciso V do caput ... |
| **integridade** | dec7724_2012, lei12527_2011 | `Decreto 7.724/2012 (Regulamento da LAI) art3/incIX`: qualidade da informação não modificada, inclusive quanto à origem, trânsito e destino;... **vs.** `Lei de Acesso à Informação (12.527/2011) art4/incVIII`: qualidade da informação não modificada, inclusive quanto à origem, trânsito e destino;... |
| **operador** | lei12351_2010, lei13709_2018 | `Lei 12.351/2010 art2/incVI`: o responsável pela condução e execução, direta ou indireta, de todas as atividades de expl... **vs.** `LGPD (Lei 13.709/2018) art5/incVII`: pessoa natural ou jurídica, de direito público ou privado, que realiza o tratamento de dad... |
| **orgao** | lei14133_2021, lei9784_1999 | `Lei 14.133/2021 art6/incI`: unidade de atuação integrante da estrutura da Administração Pública;... **vs.** `LPA (9.784/1999) art1/par2/incI`: a unidade de atuação integrante da estrutura da Administração direta e da estrutura da Adm... |
| **para o contribuinte individual** | dec3048_1999, lei8212_1991 | `Decreto 3.048/1999 (Regulamento da Previdência Social) art214/incIII`: a remuneração auferida em uma ou mais empresas ou pelo exercício de sua atividade por cont... **vs.** `Custeio da Seguridade (8.212/1991) art28/incIII`: a remuneração auferida em uma ou mais empresas ou pelo exercício de sua atividade por cont... |
| **para o empregado domestico** | dec3048_1999, lei8212_1991 | `Decreto 3.048/1999 (Regulamento da Previdência Social) art214/incII`: a remuneração registrada na Carteira Profissional e/ou na Carteira de Trabalho e Previdênc... **vs.** `Custeio da Seguridade (8.212/1991) art28/incII`: a remuneração registrada na Carteira de Trabalho e Previdência Social, observadas as norma... |
| **para o segurado facultativo** | dec3048_1999, lei8212_1991 | `Decreto 3.048/1999 (Regulamento da Previdência Social) art214/incVI`: o valor por ele declarado, observados os limites a que se referem os §§ 3º e 5º;... **vs.** `Custeio da Seguridade (8.212/1991) art28/incIV`: o valor por ele declarado, observado o limite máximo a que se refere o § 5º.... |
| **primariedade** | dec7724_2012, lei12527_2011 | `Decreto 7.724/2012 (Regulamento da LAI) art3/incX`: qualidade da informação coletada na fonte, com o máximo de detalhamento possível, sem modi... **vs.** `Lei de Acesso à Informação (12.527/2011) art4/incIX`: qualidade da informação coletada na fonte, com o máximo de detalhamento possível, sem modi... |
| **receita-base da uniao** | cf88, lc214_2025 | `CF/1988 adct/art130/par3/incIII`: a receita da União com a contribuição prevista no art. 195, V, e com o imposto previsto no... **vs.** `LC 214/2025 art367/incIII`: a receita da União com a CBS e com o Imposto Seletivo, apurada como proporção do PIB;... |
| **receita-base dos entes subnacionais** | cf88, lc214_2025 | `CF/1988 adct/art130/par3/incIV`: a receita dos Estados, do Distrito Federal e dos Municípios com o imposto previsto no art.... **vs.** `LC 214/2025 art367/incIV`: a receita dos Estados, do Distrito Federal e dos Municípios com o IBS, deduzida da parcela... |
| **receita-base total** | cf88, lc214_2025 | `CF/1988 adct/art130/par3/incV`: a soma da Receita-Base da União com a Receita-Base dos Entes Subnacionais, sendo essa últi... **vs.** `LC 214/2025 art367/incV`: a soma da Receita-Base da União com a Receita-Base dos Entes Subnacionais, sendo essa últi... |
| **renda ativa propria** | lei12973_2014, lei14754_2023 | `Lei 12.973/2014 art84/incI`: aquela obtida diretamente pela pessoa jurídica mediante a exploração de atividade econômic... **vs.** `Tributação de Offshores e Fundos (14.754/2023) art5/par6/incI`: as receitas obtidas diretamente pela entidade controlada mediante a exploração de atividad... |
| **renda total** | lei12973_2014, lei14754_2023 | `Lei 12.973/2014 art84/incII`: somatório das receitas operacionais e não operacionais, conforme definido na legislação co... **vs.** `Tributação de Offshores e Fundos (14.754/2023) art5/par6/incII`: somatório de todas as receitas, incluídas as não operacionais.... |
| **rendimentos** | lei13800_2019, lei14754_2023 | `Lei 13.800/2019 art2/incVI`: o resultado auferido do investimento dos ativos do fundo patrimonial;... **vs.** `Tributação de Offshores e Fundos (14.754/2023) art3/par1/incII`: remuneração produzida pelas aplicações financeiras no exterior, incluídos, de forma exempl... |
| **residuos solidos** | dec6759_2009, lc214_2025 | `Decreto 6.759/2009 (Regulamento Aduaneiro) art636-A/par1/incI`: material, substância, objeto ou bem descartado resultante de atividades humanas em socieda... **vs.** `LC 214/2025 art170/par1/incI`: material, substância, objeto ou bem descartado resultante de atividades humanas em socieda... |
| **sistema de registro de precos** | dec7892_2013, lei14133_2021 | `Decreto 7.892/2013 (Antigo SRP) art2/incI`: conjunto de procedimentos para registro formal de preços relativos à prestação de serviços... **vs.** `Lei 14.133/2021 art6/incXLV`: conjunto de procedimentos para realização, mediante contratação direta ou licitação nas mo... |
| **teto de referencia da uniao** | cf88, lc214_2025 | `CF/1988 adct/art130/par3/incI`: a média da receita no período de 2012 a 2021, apurada como proporção do PIB, do imposto pr... **vs.** `LC 214/2025 art367/incI`: a média da receita no período de 2012 a 2021, apurada como proporção do PIB, do imposto pr... |
| **teto de referencia total** | cf88, lc214_2025 | `CF/1988 adct/art130/par3/incII`: a média da receita no período de 2012 a 2021, apurada como proporção do PIB, dos impostos ... **vs.** `LC 214/2025 art367/incII`: a média da receita no período de 2012 a 2021, apurada como proporção do PIB, dos impostos ... |
| **tratamento da informacao** | dec7724_2012, lei12527_2011 | `Decreto 7.724/2012 (Regulamento da LAI) art3/incVI`: conjunto de ações referentes à produção, recepção, classificação, utilização, acesso, repr... **vs.** `Lei de Acesso à Informação (12.527/2011) art4/incV`: conjunto de ações referentes à produção, recepção, classificação, utilização, acesso, repr... |
| **trust** | lc227_2026, lei14754_2023 | `LC 227/2026 (CG-IBS) art147/incVIII`: figura contratual definida no art. 12 da Lei nº 14.754, de 12 de dezembro de 2023.... **vs.** `Tributação de Offshores e Fundos (14.754/2023) art12/incI`: figura contratual regida por lei estrangeira que dispõe sobre a relação jurídica entre o i... |

## Selected Kernel-Proved Faults (Full list in `results/faults.csv` & `results/faults.json`)

| # | Kind | Citing | Target | Detail |
|---:|---|---|---|---|
| 1 | `heldUnconstitutional` | `cf88:art100/par10` | `cf88:art100/par10` | Held wholly unconstitutional by STF (ADIN nº 4.357) while still printed in compiled code: (Parágrafo acrescido pela Emenda Constitucional nº |
| 2 | `heldUnconstitutional` | `cf88:art100/par15` | `cf88:art100/par15` | Held wholly unconstitutional by STF (ADIs nºs 4.357 e 4.425) while still printed in compiled code: (Parágrafo acrescido pela Emenda Constitu |
| 3 | `heldUnconstitutional` | `cf88:adct/art78/par4` | `cf88:adct/art78/par4` | Held wholly unconstitutional by STF (ADI nº 2.356) while still printed in compiled code: (Artigo acrescido pela Emenda Constitucional nº 30, |
| 4 | `heldUnconstitutionalPartial` | `cf88:adct/art97/par1/incII` | `cf88:adct/art97/par1/incII` | Partially held unconstitutional (expression struck down) by STF (ADIs nºs 4.357 e 4.425) while still printed in compiled code: (Parágrafo ac |
| 5 | `heldUnconstitutional` | `cf88:adct/art97/par12/incII` | `cf88:adct/art97/par12/incII` | Held wholly unconstitutional by STF (ADIs nºs 4.357 e 4.425) while still printed in compiled code: (Parágrafo acrescido pela Emenda Constitu |
| 6 | `heldUnconstitutional` | `cf88:adct/art120/paru/incIII/ali_b` | `cf88:adct/art120/paru/incIII/ali_b` | Held wholly unconstitutional by STF (ADI nº 7.212) while still printed in compiled code: (Artigo acrescido pela Emenda Constitucional nº 123 |
| 7 | `heldUnconstitutional` | `dl3689_1941:art3-D` | `dl3689_1941:art3-D` | Held wholly unconstitutional by STF (ADIs nºs 6.298, 6.299, 6.300 e 6.305) while still printed in compiled code: (“Caput” do artigo declarad |
| 8 | `heldUnconstitutional` | `dl3689_1941:art157/par5` | `dl3689_1941:art157/par5` | Held wholly unconstitutional by STF (ADIs nºs 6.298, 6.299, 6.300 e 6.305) while still printed in compiled code: (Parágrafo acrescido pela L |
| 9 | `heldUnconstitutionalPartial` | `dl5452_1943:art235-C/par1` | `dl5452_1943:art235-C/par1` | Partially held unconstitutional (expression struck down) by STF (ADI nº 5.322) while still printed in compiled code: (Primitivo § 2º acresci |
| 10 | `heldUnconstitutionalPartial` | `dl5452_1943:art235-C/par8` | `dl5452_1943:art235-C/par8` | Partially held unconstitutional (expression struck down) by STF (ADI nº 5.322) while still printed in compiled code: (Parágrafo acrescido pe |
| 11 | `heldUnconstitutional` | `dl5452_1943:art235-C/par9` | `dl5452_1943:art235-C/par9` | Held wholly unconstitutional by STF (ADI nº 5.322) while still printed in compiled code: (Parágrafo acrescido pela Lei nº 12.619, de 30/4/20 |
| 12 | `heldUnconstitutional` | `dl5452_1943:art235-D/par1` | `dl5452_1943:art235-D/par1` | Held wholly unconstitutional by STF (ADI nº 5.322) while still printed in compiled code: (Parágrafo acrescido pela Lei nº 13.103, de 2/3/201 |
| 13 | `heldUnconstitutional` | `dl5452_1943:art235-D/par2` | `dl5452_1943:art235-D/par2` | Held wholly unconstitutional by STF (ADI nº 5.322) while still printed in compiled code: (Parágrafo acrescido pela Lei nº 13.103, de 2/3/201 |
| 14 | `heldUnconstitutional` | `dl5452_1943:art235-D/par5` | `dl5452_1943:art235-D/par5` | Held wholly unconstitutional by STF (ADI nº 5.322) while still printed in compiled code: (Parágrafo acrescido pela Lei nº 13.103, de 2/3/201 |
| 15 | `heldUnconstitutional` | `dl5452_1943:art235-E/incIII` | `dl5452_1943:art235-E/incIII` | Held wholly unconstitutional by STF (ADI nº 5.322) while still printed in compiled code: (Inciso acrescido pela Lei nº 13.103, de 2/3/2015,  |
| 16 | `heldUnconstitutional` | `dl5452_1943:art702/incI/ali_f` | `dl5452_1943:art702/incI/ali_f` | Held wholly unconstitutional by STF (ADI nº 6.188) while still printed in compiled code: (Alínea acrescida pelo Decreto-Lei nº 8.737, de 19/ |
| 17 | `heldUnconstitutional` | `dl5452_1943:art702/par3` | `dl5452_1943:art702/par3` | Held wholly unconstitutional by STF (ADI nº 6.188) while still printed in compiled code: (Parágrafo acrescido pela Lei nº 13.467, de 13/7/20 |
| 18 | `heldUnconstitutional` | `dl5452_1943:art702/par4` | `dl5452_1943:art702/par4` | Held wholly unconstitutional by STF (ADI nº 6.188) while still printed in compiled code: (Parágrafo acrescido pela Lei nº 13.467, de 13/7/20 |
| 19 | `heldUnconstitutional` | `dl5452_1943:art790-B` | `dl5452_1943:art790-B` | Held wholly unconstitutional by STF (ADI nº 5.766) while still printed in compiled code: (“Caput” do artigo acrescido pela Lei nº 10.537, de |
| 20 | `heldUnconstitutional` | `lc101_2000:art9/par3` | `lc101_2000:art9/par3` | Held wholly unconstitutional by STF (ADI nº 2.238) while still printed in compiled code: (Parágrafo declarado inconstitucional, em controle  |
| 21 | `heldUnconstitutional` | `lc101_2000:art23/par2` | `lc101_2000:art23/par2` | Held wholly unconstitutional by STF (ADI nº 2.238) while still printed in compiled code: (Parágrafo declarado inconstitucional, em controle  |
| 22 | `heldUnconstitutional` | `lc101_2000:art56` | `lc101_2000:art56` | Held wholly unconstitutional by STF (ADI nº 2.238) while still printed in compiled code: (“Caput” do artigo declarado inconstitucional, em c |
| 23 | `heldUnconstitutional` | `lc101_2000:art57` | `lc101_2000:art57` | Held wholly unconstitutional by STF (ADI nº 2.238) while still printed in compiled code: (“Caput” do artigo declarado inconstitucional, em c |
| 24 | `heldUnconstitutional` | `lei10406_2002:art1790` | `lei10406_2002:art1790` | Held wholly unconstitutional by STF (RE 878.694 / RE 646.721 (Tema 809)) while still printed in compiled code: STF declared unconstitutional |
| 25 | `heldUnconstitutional` | `lei10826_2003:art6/incIV` | `lei10826_2003:art6/incIV` | Held wholly unconstitutional by STF (ADC nº 38/2015) while still printed in compiled code: (Inciso com redação dada pela Medida Provisória n |
| 26 | `heldUnconstitutional` | `lei10826_2003:art14/paru` | `lei10826_2003:art14/paru` | Held wholly unconstitutional by STF (ADIn nº 3.112-1) while still printed in compiled code: (Parágrafo único declarado inconstitucional, em  |
| 27 | `heldUnconstitutional` | `lei10826_2003:art15/paru` | `lei10826_2003:art15/paru` | Held wholly unconstitutional by STF (ADIn nº 3.112-1) while still printed in compiled code: (Parágrafo único declarado inconstitucional, em  |
| 28 | `heldUnconstitutional` | `lei10826_2003:art21` | `lei10826_2003:art21` | Held wholly unconstitutional by STF (ADIn nº 3.112-1) while still printed in compiled code: (Artigo declarado inconstitucional, em controle  |
| 29 | `heldUnconstitutional` | `lei13105_2015:art144/incVIII` | `lei13105_2015:art144/incVIII` | Held wholly unconstitutional by STF (ADI nº 5.953) while still printed in compiled code: (Inciso declarado inconstitucional, em controle con |
| 30 | `heldUnconstitutionalPartial` | `lei13105_2015:art535/par3/incII` | `lei13105_2015:art535/par3/incII` | Partially held unconstitutional (expression struck down) by STF (ADI nº 5.492/2016) while still printed in compiled code: (Expressão “de ban |
| 31 | `heldUnconstitutionalPartial` | `lei13105_2015:art840/incI` | `lei13105_2015:art840/incI` | Partially held unconstitutional (expression struck down) by STF (ADI nº 5.492/2016) while still printed in compiled code: (Expressão “na fal |
| 32 | `heldUnconstitutional` | `lei4737_1965:art111` | `lei4737_1965:art111` | Held wholly unconstitutional by STF (ADIs nºs 7.228, 7.263 e 7.325) while still printed in compiled code: (Artigo com redação dada pela Lei  |
| 33 | `heldUnconstitutionalPartial` | `lei8069_1990:art247/par2` | `lei8069_1990:art247/par2` | Partially held unconstitutional (expression struck down) by STF (ADIN nº 869-2) while still printed in compiled code: (Expressão "ou a suspe |
| 34 | `heldUnconstitutional` | `lei8112_1990:art137/paru` | `lei8112_1990:art137/paru` | Held wholly unconstitutional by STF (ADI nº 2.975) while still printed in compiled code: (Parágrafo declarado inconstitucional, em controle  |
| 35 | `heldUnconstitutional` | `lei9096_1995:art11-A/par3/incIII` | `lei9096_1995:art11-A/par3/incIII` | Held wholly unconstitutional by STF (ADI nº 7.021) while still printed in compiled code: (Inciso declarado inconstitucional, em controle con |
| 36 | `heldUnconstitutionalPartial` | `lei9096_1995:art38/incIII` | `lei9096_1995:art38/incIII` | Partially held unconstitutional (expression struck down) by STF (ADIN 4.650) while still printed in compiled code: (Expressão “ou pessoa jur |
| 37 | `heldUnconstitutionalPartial` | `lei9096_1995:art39` | `lei9096_1995:art39` | Partially held unconstitutional (expression struck down) by STF (ADIN 4.650) while still printed in compiled code: (Expressão “e jurídicas”  |
| 38 | `heldUnconstitutionalPartial` | `lei9096_1995:art39/par5` | `lei9096_1995:art39/par5` | Partially held unconstitutional (expression struck down) by STF (ADIN 4.650) while still printed in compiled code: (Parágrafo acrescido pela |
| 39 | `heldUnconstitutionalPartial` | `lei9096_1995:art41` | `lei9096_1995:art41` | Partially held unconstitutional (expression struck down) by STF (ADIN nº 1.351-3) while still printed in compiled code: (Expressão “obedecen |
| 40 | `heldUnconstitutional` | `lei9096_1995:art44/par5-A` | `lei9096_1995:art44/par5-A` | Held wholly unconstitutional by STF (ADI nº 5.617) while still printed in compiled code: (Parágrafo acrescido pela Lei nº 13.165, de 29/9/20 |
