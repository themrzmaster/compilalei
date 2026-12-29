import BrLaw.Kernel.Basic
import BrLaw.Kernel.Fault
import BrLaw.Norms.Inactive
import BrLaw.Norms.CF88
import BrLaw.Norms.DL201_1967
import BrLaw.Norms.DL2848_1940
import BrLaw.Norms.DL3689_1941
import BrLaw.Norms.DL37_1966
import BrLaw.Norms.DL406_1968
import BrLaw.Norms.DL4657_1942
import BrLaw.Norms.DL5452_1943
import BrLaw.Norms.Dec10411_2020
import BrLaw.Norms.Dec10543_2020
import BrLaw.Norms.Dec11246_2022
import BrLaw.Norms.Dec11430_2023
import BrLaw.Norms.Dec11531_2023
import BrLaw.Norms.Dec12002_2024
import BrLaw.Norms.Dec3048_1999
import BrLaw.Norms.Dec6514_2008
import BrLaw.Norms.Dec6759_2009
import BrLaw.Norms.Dec70235_1972
import BrLaw.Norms.Dec7212_2010
import BrLaw.Norms.Dec7724_2012
import BrLaw.Norms.Dec7892_2013
import BrLaw.Norms.Dec7983_2013
import BrLaw.Norms.Dec8538_2015
import BrLaw.Norms.Dec8726_2016
import BrLaw.Norms.Dec8945_2016
import BrLaw.Norms.Dec9203_2017
import BrLaw.Norms.Dec9580_2018
import BrLaw.Norms.Dec9830_2019
import BrLaw.Norms.LC101_2000
import BrLaw.Norms.LC105_2001
import BrLaw.Norms.LC109_2001
import BrLaw.Norms.LC116_2003
import BrLaw.Norms.LC123_2006
import BrLaw.Norms.LC160_2017
import BrLaw.Norms.LC187_2021
import BrLaw.Norms.LC192_2022
import BrLaw.Norms.LC200_2023
import BrLaw.Norms.LC214_2025
import BrLaw.Norms.LC227_2026
import BrLaw.Norms.LC229_2026
import BrLaw.Norms.LC235_2026
import BrLaw.Norms.LC237_2026
import BrLaw.Norms.LC240_2026
import BrLaw.Norms.LC24_1975
import BrLaw.Norms.LC63_1990
import BrLaw.Norms.LC64_1990
import BrLaw.Norms.LC7_1970
import BrLaw.Norms.LC87_1996
import BrLaw.Norms.LC8_1970
import BrLaw.Norms.LC95_1998
import BrLaw.Norms.Lei10147_2000
import BrLaw.Norms.Lei10214_2001
import BrLaw.Norms.Lei10257_2001
import BrLaw.Norms.Lei10406_2002
import BrLaw.Norms.Lei10485_2002
import BrLaw.Norms.Lei10522_2002
import BrLaw.Norms.Lei10637_2002
import BrLaw.Norms.Lei10741_2003
import BrLaw.Norms.Lei1079_1950
import BrLaw.Norms.Lei10826_2003
import BrLaw.Norms.Lei10833_2003
import BrLaw.Norms.Lei10865_2004
import BrLaw.Norms.Lei10931_2004
import BrLaw.Norms.Lei10973_2004
import BrLaw.Norms.Lei11033_2004
import BrLaw.Norms.Lei11051_2004
import BrLaw.Norms.Lei11079_2004
import BrLaw.Norms.Lei11096_2005
import BrLaw.Norms.Lei11101_2005
import BrLaw.Norms.Lei11107_2005
import BrLaw.Norms.Lei11196_2005
import BrLaw.Norms.Lei11326_2006
import BrLaw.Norms.Lei11340_2006
import BrLaw.Norms.Lei11343_2006
import BrLaw.Norms.Lei11488_2007
import BrLaw.Norms.Lei11508_2007
import BrLaw.Norms.Lei11898_2009
import BrLaw.Norms.Lei11945_2009
import BrLaw.Norms.Lei11952_2009
import BrLaw.Norms.Lei12016_2009
import BrLaw.Norms.Lei12249_2010
import BrLaw.Norms.Lei12350_2010
import BrLaw.Norms.Lei12351_2010
import BrLaw.Norms.Lei12431_2011
import BrLaw.Norms.Lei12527_2011
import BrLaw.Norms.Lei12529_2011
import BrLaw.Norms.Lei12546_2011
import BrLaw.Norms.Lei12598_2012
import BrLaw.Norms.Lei12599_2012
import BrLaw.Norms.Lei12651_2012
import BrLaw.Norms.Lei12690_2012
import BrLaw.Norms.Lei12715_2012
import BrLaw.Norms.Lei12813_2013
import BrLaw.Norms.Lei12846_2013
import BrLaw.Norms.Lei12850_2013
import BrLaw.Norms.Lei12858_2013
import BrLaw.Norms.Lei12865_2013
import BrLaw.Norms.Lei12965_2014
import BrLaw.Norms.Lei12973_2014
import BrLaw.Norms.Lei13019_2014
import BrLaw.Norms.Lei13043_2014
import BrLaw.Norms.Lei13097_2015
import BrLaw.Norms.Lei13105_2015
import BrLaw.Norms.Lei13146_2015
import BrLaw.Norms.Lei13303_2016
import BrLaw.Norms.Lei13431_2017
import BrLaw.Norms.Lei13586_2017
import BrLaw.Norms.Lei13709_2018
import BrLaw.Norms.Lei13800_2019
import BrLaw.Norms.Lei13874_2019
import BrLaw.Norms.Lei14129_2021
import BrLaw.Norms.Lei14133_2021
import BrLaw.Norms.Lei14148_2021
import BrLaw.Norms.Lei14754_2023
import BrLaw.Norms.Lei14790_2023
import BrLaw.Norms.Lei14874_2024
import BrLaw.Norms.Lei15587_2026
import BrLaw.Norms.Lei15588_2026
import BrLaw.Norms.Lei4117_1962
import BrLaw.Norms.Lei4320_1964
import BrLaw.Norms.Lei4591_1964
import BrLaw.Norms.Lei4595_1964
import BrLaw.Norms.Lei4728_1965
import BrLaw.Norms.Lei4737_1965
import BrLaw.Norms.Lei4863_1965
import BrLaw.Norms.Lei5172_1966
import BrLaw.Norms.Lei5764_1971
import BrLaw.Norms.Lei6015_1973
import BrLaw.Norms.Lei6385_1976
import BrLaw.Norms.Lei6404_1976
import BrLaw.Norms.Lei6766_1979
import BrLaw.Norms.Lei6830_1980
import BrLaw.Norms.Lei6938_1981
import BrLaw.Norms.Lei7210_1984
import BrLaw.Norms.Lei7347_1985
import BrLaw.Norms.Lei7689_1988
import BrLaw.Norms.Lei8036_1990
import BrLaw.Norms.Lei8069_1990
import BrLaw.Norms.Lei8072_1990
import BrLaw.Norms.Lei8078_1990
import BrLaw.Norms.Lei8080_1990
import BrLaw.Norms.Lei8112_1990
import BrLaw.Norms.Lei8137_1990
import BrLaw.Norms.Lei8212_1991
import BrLaw.Norms.Lei8213_1991
import BrLaw.Norms.Lei8245_1991
import BrLaw.Norms.Lei8248_1991
import BrLaw.Norms.Lei8429_1992
import BrLaw.Norms.Lei8894_1994
import BrLaw.Norms.Lei8987_1995
import BrLaw.Norms.Lei9096_1995
import BrLaw.Norms.Lei9099_1995
import BrLaw.Norms.Lei9249_1995
import BrLaw.Norms.Lei9250_1995
import BrLaw.Norms.Lei9279_1996
import BrLaw.Norms.Lei9307_1996
import BrLaw.Norms.Lei9311_1996
import BrLaw.Norms.Lei9393_1996
import BrLaw.Norms.Lei9394_1996
import BrLaw.Norms.Lei9427_1996
import BrLaw.Norms.Lei9430_1996
import BrLaw.Norms.Lei9432_1997
import BrLaw.Norms.Lei9440_1997
import BrLaw.Norms.Lei9472_1997
import BrLaw.Norms.Lei9478_1997
import BrLaw.Norms.Lei9503_1997
import BrLaw.Norms.Lei9504_1997
import BrLaw.Norms.Lei9514_1997
import BrLaw.Norms.Lei9532_1997
import BrLaw.Norms.Lei9605_1998
import BrLaw.Norms.Lei9610_1998
import BrLaw.Norms.Lei9718_1998
import BrLaw.Norms.Lei9782_1999
import BrLaw.Norms.Lei9784_1999
import BrLaw.Norms.Lei9826_1999
import BrLaw.Norms.Lei9985_2000

/-! Proved structural, cross-reference, and STF unconstitutionality fault certificates.
    Every fault below carries a kernel-verified certificate (`Fault.holds = true`). -/

namespace BrLaw.Faults.Proved

def fault_000_7a2486cabfa5 : Fault :=
  { cid := "7a2486cabfa5"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.CF88.art100, path := "par10", idx := some 24 }
    targetArt := BrLaw.Norms.CF88.art100
    targetSub := "par10"
    witnessIdx := some 24
    witnessSub := "par10"
    dupCount := none
    phrase := "ADIN nº 4.357"
    detail := "Held wholly unconstitutional by STF (ADIN nº 4.357) while still printed in compiled code: (Parágrafo acrescido pela Emenda Constitucional nº 62, de 2009, e declarado inconstitucional, em controle concentrado, pelo Suprem"
    quote := "Antes da expedição dos precatórios, o Tribunal solicitará à Fazenda Pública devedora, para resposta em até 30 (trinta) dias, sob pena de perda do direito de abatimento, informação sobre os débitos que"
  }

theorem fault_000_7a2486cabfa5_holds : fault_000_7a2486cabfa5.holds = true := by decide

def fault_001_868cf22e5262 : Fault :=
  { cid := "868cf22e5262"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.CF88.art100, path := "par15", idx := some 34 }
    targetArt := BrLaw.Norms.CF88.art100
    targetSub := "par15"
    witnessIdx := some 34
    witnessSub := "par15"
    dupCount := none
    phrase := "ADIs nºs 4.357 e 4.425"
    detail := "Held wholly unconstitutional by STF (ADIs nºs 4.357 e 4.425) while still printed in compiled code: (Parágrafo acrescido pela Emenda Constitucional nº 62, de 2009, e declarado inconstitucional, em controle concentrado, pe"
    quote := "Sem prejuízo do disposto neste artigo, lei complementar a esta Constituição Federal poderá estabelecer regime especial para pagamento de crédito de precatórios de Estados, Distrito Federal e Município"
  }

theorem fault_001_868cf22e5262_holds : fault_001_868cf22e5262.holds = true := by decide

def fault_002_3cffdc1f9dfc : Fault :=
  { cid := "3cffdc1f9dfc"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.CF88.adct_art78, path := "par4", idx := some 3 }
    targetArt := BrLaw.Norms.CF88.adct_art78
    targetSub := "par4"
    witnessIdx := some 3
    witnessSub := "par4"
    dupCount := none
    phrase := "ADI nº 2.356"
    detail := "Held wholly unconstitutional by STF (ADI nº 2.356) while still printed in compiled code: (Artigo acrescido pela Emenda Constitucional nº 30, de 2000, e declarado inconstitucional, em controle concentrado, pelo Supremo Tr"
    quote := "O Presidente do Tribunal competente deverá, vencido o prazo ou em caso de omissão no orçamento, ou preterição ao direito de precedência, a requerimento do credor, requisitar ou determinar o seqüestro "
  }

theorem fault_002_3cffdc1f9dfc_holds : fault_002_3cffdc1f9dfc.holds = true := by decide

def fault_003_c94361db06f7 : Fault :=
  { cid := "c94361db06f7"
    kind := .heldUnconstitutionalPartial
    citing := { art := BrLaw.Norms.CF88.adct_art97, path := "par1/incII", idx := some 2 }
    targetArt := BrLaw.Norms.CF88.adct_art97
    targetSub := "par1/incII"
    witnessIdx := some 2
    witnessSub := "par1/incII"
    dupCount := none
    phrase := "ADIs nºs 4.357 e 4.425"
    detail := "Partially held unconstitutional (expression struck down) by STF (ADIs nºs 4.357 e 4.425) while still printed in compiled code: (Parágrafo acrescido pela Emenda Constitucional nº 62, de 2009) (Expressão “índice oficial de"
    quote := "pela adoção do regime especial pelo prazo de até 15 (quinze) anos, caso em que o percentual a ser depositado na conta especial a que se refere o § 2º deste artigo corresponderá, anualmente, ao saldo t"
  }

theorem fault_003_c94361db06f7_holds : fault_003_c94361db06f7.holds = true := by decide

def fault_004_7a9f2e0d77ee : Fault :=
  { cid := "7a9f2e0d77ee"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.CF88.adct_art97, path := "par12/incII", idx := some 42 }
    targetArt := BrLaw.Norms.CF88.adct_art97
    targetSub := "par12/incII"
    witnessIdx := some 42
    witnessSub := "par12/incII"
    dupCount := none
    phrase := "ADIs nºs 4.357 e 4.425"
    detail := "Held wholly unconstitutional by STF (ADIs nºs 4.357 e 4.425) while still printed in compiled code: (Parágrafo acrescido pela Emenda Constitucional nº 62, de 2009, e declarado inconstitucional, por arrastamento, em contro"
    quote := "30 (trinta) salários mínimos para Municípios."
  }

theorem fault_004_7a9f2e0d77ee_holds : fault_004_7a9f2e0d77ee.holds = true := by decide

def fault_005_717a99846212 : Fault :=
  { cid := "717a99846212"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.CF88.adct_art120, path := "paru/incIII/ali_b", idx := some 8 }
    targetArt := BrLaw.Norms.CF88.adct_art120
    targetSub := "paru/incIII/ali_b"
    witnessIdx := some 8
    witnessSub := "paru/incIII/ali_b"
    dupCount := none
    phrase := "ADI nº 7.212"
    detail := "Held wholly unconstitutional by STF (ADI nº 7.212) while still printed in compiled code: (Artigo acrescido pela Emenda Constitucional nº 123, de 2022, e declarado inconstitucional, em controle concentrado, pelo Supremo T"
    quote := "à renúncia de receita que possa ocorrer."
  }

theorem fault_005_717a99846212_holds : fault_005_717a99846212.holds = true := by decide

def fault_006_89ff53e45552 : Fault :=
  { cid := "89ff53e45552"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.DL3689_1941.art3_D, path := "", idx := none }
    targetArt := BrLaw.Norms.DL3689_1941.art3_D
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "ADIs nºs 6.298, 6.299, 6.300 e 6.305"
    detail := "Held wholly unconstitutional by STF (ADIs nºs 6.298, 6.299, 6.300 e 6.305) while still printed in compiled code: (“Caput” do artigo declarado inconstitucional, em controle concentrado, pelo Supremo Tribunal Federal, pela"
    quote := "O juiz que, na fase de investigação, praticar qualquer ato incluído nas competências dos arts. 4º e 5º deste Código ficará impedido de funcionar no processo."
  }

theorem fault_006_89ff53e45552_holds : fault_006_89ff53e45552.holds = true := by decide

def fault_007_afba365f4263 : Fault :=
  { cid := "afba365f4263"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.DL3689_1941.art157, path := "par5", idx := some 4 }
    targetArt := BrLaw.Norms.DL3689_1941.art157
    targetSub := "par5"
    witnessIdx := some 4
    witnessSub := "par5"
    dupCount := none
    phrase := "ADIs nºs 6.298, 6.299, 6.300 e 6.305"
    detail := "Held wholly unconstitutional by STF (ADIs nºs 6.298, 6.299, 6.300 e 6.305) while still printed in compiled code: (Parágrafo acrescido pela Lei nº 13.964, de 24/12/2019, publicada na Edição Extra do DOU de 24/12/2019, em "
    quote := "O juiz que conhecer do conteúdo da prova declarada inadmissível não poderá proferir a sentença ou acórdão."
  }

theorem fault_007_afba365f4263_holds : fault_007_afba365f4263.holds = true := by decide

def fault_008_e44dbec3fd1e : Fault :=
  { cid := "e44dbec3fd1e"
    kind := .heldUnconstitutionalPartial
    citing := { art := BrLaw.Norms.DL5452_1943.art235_C, path := "par1", idx := some 0 }
    targetArt := BrLaw.Norms.DL5452_1943.art235_C
    targetSub := "par1"
    witnessIdx := some 0
    witnessSub := "par1"
    dupCount := none
    phrase := "ADI nº 5.322"
    detail := "Partially held unconstitutional (expression struck down) by STF (ADI nº 5.322) while still printed in compiled code: (Primitivo § 2º acrescido pela Lei nº 12.619, de 30/4/2012, renumerado e com redação dada pela Lei nº 1"
    quote := "Será considerado como trabalho efetivo o tempo em que o motorista empregado estiver à disposição do empregador, excluídos os intervalos para refeição, repouso e descanso e o tempo de espera."
  }

theorem fault_008_e44dbec3fd1e_holds : fault_008_e44dbec3fd1e.holds = true := by decide

def fault_009_bbd25a16b310 : Fault :=
  { cid := "bbd25a16b310"
    kind := .heldUnconstitutionalPartial
    citing := { art := BrLaw.Norms.DL5452_1943.art235_C, path := "par8", idx := some 7 }
    targetArt := BrLaw.Norms.DL5452_1943.art235_C
    targetSub := "par8"
    witnessIdx := some 7
    witnessSub := "par8"
    dupCount := none
    phrase := "ADI nº 5.322"
    detail := "Partially held unconstitutional (expression struck down) by STF (ADI nº 5.322) while still printed in compiled code: (Parágrafo acrescido pela Lei nº 12.619, de 30/4/2012, com redação dada pela Lei nº 13.103, de 2/3/2015"
    quote := "São considerados tempo de espera as horas em que o motorista profissional empregado ficar aguardando carga ou descarga do veículo nas dependências do embarcador ou do destinatário e o período gasto co"
  }

theorem fault_009_bbd25a16b310_holds : fault_009_bbd25a16b310.holds = true := by decide

def fault_010_d64efd91cd3f : Fault :=
  { cid := "d64efd91cd3f"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.DL5452_1943.art235_C, path := "par9", idx := some 8 }
    targetArt := BrLaw.Norms.DL5452_1943.art235_C
    targetSub := "par9"
    witnessIdx := some 8
    witnessSub := "par9"
    dupCount := none
    phrase := "ADI nº 5.322"
    detail := "Held wholly unconstitutional by STF (ADI nº 5.322) while still printed in compiled code: (Parágrafo acrescido pela Lei nº 12.619, de 30/4/2012, com redação dada pela Lei nº 13.103, de 2/3/2015, publicada no DOU de 3/3/20"
    quote := "As horas relativas ao tempo de espera serão indenizadas na proporção de 30% (trinta por cento) do salário-hora normal."
  }

theorem fault_010_d64efd91cd3f_holds : fault_010_d64efd91cd3f.holds = true := by decide

def fault_011_f3e2bebcd136 : Fault :=
  { cid := "f3e2bebcd136"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.DL5452_1943.art235_D, path := "par1", idx := some 3 }
    targetArt := BrLaw.Norms.DL5452_1943.art235_D
    targetSub := "par1"
    witnessIdx := some 3
    witnessSub := "par1"
    dupCount := none
    phrase := "ADI nº 5.322"
    detail := "Held wholly unconstitutional by STF (ADI nº 5.322) while still printed in compiled code: (Parágrafo acrescido pela Lei nº 13.103, de 2/3/2015, publicada no DOU de 3/3/2015, em vigor 45 dias após a publicação) (Parágrafo "
    quote := "É permitido o fracionamento do repouso semanal em 2 (dois) períodos, sendo um destes de, no mínimo, 30 (trinta) horas ininterruptas, a serem cumpridos na mesma semana e em continuidade a um período de"
  }

theorem fault_011_f3e2bebcd136_holds : fault_011_f3e2bebcd136.holds = true := by decide

def fault_012_4429f8601fce : Fault :=
  { cid := "4429f8601fce"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.DL5452_1943.art235_D, path := "par2", idx := some 4 }
    targetArt := BrLaw.Norms.DL5452_1943.art235_D
    targetSub := "par2"
    witnessIdx := some 4
    witnessSub := "par2"
    dupCount := none
    phrase := "ADI nº 5.322"
    detail := "Held wholly unconstitutional by STF (ADI nº 5.322) while still printed in compiled code: (Parágrafo acrescido pela Lei nº 13.103, de 2/3/2015, publicada no DOU de 3/3/2015, em vigor 45 dias após a publicação) (Parágrafo "
    quote := "A cumulatividade de descansos semanais em viagens de longa distância de que trata o caput fica limitada ao número de 3 (três) descansos consecutivos."
  }

theorem fault_012_4429f8601fce_holds : fault_012_4429f8601fce.holds = true := by decide

def fault_013_b61e78ceda9a : Fault :=
  { cid := "b61e78ceda9a"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.DL5452_1943.art235_D, path := "par5", idx := some 7 }
    targetArt := BrLaw.Norms.DL5452_1943.art235_D
    targetSub := "par5"
    witnessIdx := some 7
    witnessSub := "par5"
    dupCount := none
    phrase := "ADI nº 5.322"
    detail := "Held wholly unconstitutional by STF (ADI nº 5.322) while still printed in compiled code: (Parágrafo acrescido pela Lei nº 13.103, de 2/3/2015, publicada no DOU de 3/3/2015, em vigor 45 dias após a publicação) (Parágrafo "
    quote := "Nos casos em que o empregador adotar 2 (dois) motoristas trabalhando no mesmo veículo, o tempo de repouso poderá ser feito com o veículo em movimento, assegurado o repouso mínimo de 6 (seis) horas con"
  }

theorem fault_013_b61e78ceda9a_holds : fault_013_b61e78ceda9a.holds = true := by decide

def fault_014_ca6a47085188 : Fault :=
  { cid := "ca6a47085188"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.DL5452_1943.art235_E, path := "incIII", idx := some 2 }
    targetArt := BrLaw.Norms.DL5452_1943.art235_E
    targetSub := "incIII"
    witnessIdx := some 2
    witnessSub := "incIII"
    dupCount := none
    phrase := "ADI nº 5.322"
    detail := "Held wholly unconstitutional by STF (ADI nº 5.322) while still printed in compiled code: (Inciso acrescido pela Lei nº 13.103, de 2/3/2015, publicada no DOU de 3/3/2015, em vigor 45 dias após a publicação) (Inciso declar"
    quote := "nos casos em que o empregador adotar 2 (dois) motoristas no curso da mesma viagem, o descanso poderá ser feito com o veículo em movimento, respeitando-se os horários de jornada de trabalho, assegurado"
  }

theorem fault_014_ca6a47085188_holds : fault_014_ca6a47085188.holds = true := by decide

def fault_015_153c205b9568 : Fault :=
  { cid := "153c205b9568"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.DL5452_1943.art702, path := "incI/ali_f", idx := some 6 }
    targetArt := BrLaw.Norms.DL5452_1943.art702
    targetSub := "incI/ali_f"
    witnessIdx := some 6
    witnessSub := "incI/ali_f"
    dupCount := none
    phrase := "ADI nº 6.188"
    detail := "Held wholly unconstitutional by STF (ADI nº 6.188) while still printed in compiled code: (Alínea acrescida pelo Decreto-Lei nº 8.737, de 19/1/1946, com redação dada pela Lei nº 13.467, de 13/7/2017, publicada no DOU de 1"
    quote := "estabelecer ou alterar súmulas e outros enunciados de jurisprudência uniforme, pelo voto de pelo menos dois terços de seus membros, caso a mesma matéria já tenha sido decidida de forma idêntica por un"
  }

theorem fault_015_153c205b9568_holds : fault_015_153c205b9568.holds = true := by decide

def fault_016_8584333bb1ff : Fault :=
  { cid := "8584333bb1ff"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.DL5452_1943.art702, path := "par3", idx := some 22 }
    targetArt := BrLaw.Norms.DL5452_1943.art702
    targetSub := "par3"
    witnessIdx := some 22
    witnessSub := "par3"
    dupCount := none
    phrase := "ADI nº 6.188"
    detail := "Held wholly unconstitutional by STF (ADI nº 6.188) while still printed in compiled code: (Parágrafo acrescido pela Lei nº 13.467, de 13/7/2017, publicada no DOU de 14/7/2017, em vigor 120 dias após a publicação) (Parágra"
    quote := "As sessões de julgamento sobre estabelecimento ou alteração de súmulas e outros enunciados de jurisprudência deverão ser públicas, divulgadas com, no mínimo, trinta dias de antecedência, e deverão pos"
  }

theorem fault_016_8584333bb1ff_holds : fault_016_8584333bb1ff.holds = true := by decide

def fault_017_4547980cc9ed : Fault :=
  { cid := "4547980cc9ed"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.DL5452_1943.art702, path := "par4", idx := some 23 }
    targetArt := BrLaw.Norms.DL5452_1943.art702
    targetSub := "par4"
    witnessIdx := some 23
    witnessSub := "par4"
    dupCount := none
    phrase := "ADI nº 6.188"
    detail := "Held wholly unconstitutional by STF (ADI nº 6.188) while still printed in compiled code: (Parágrafo acrescido pela Lei nº 13.467, de 13/7/2017, publicada no DOU de 14/7/2017, em vigor 120 dias após a publicação) (Parágra"
    quote := "O estabelecimento ou a alteração de súmulas e outros enunciados de jurisprudência pelos Tribunais Regionais do Trabalho deverão observar o disposto na alínea f do inciso I e no § 3º deste artigo, com "
  }

theorem fault_017_4547980cc9ed_holds : fault_017_4547980cc9ed.holds = true := by decide

def fault_018_7e53f0f0c41b : Fault :=
  { cid := "7e53f0f0c41b"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.DL5452_1943.art790_B, path := "", idx := none }
    targetArt := BrLaw.Norms.DL5452_1943.art790_B
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "ADI nº 5.766"
    detail := "Held wholly unconstitutional by STF (ADI nº 5.766) while still printed in compiled code: (“Caput” do artigo acrescido pela Lei nº 10.537, de 27/8/2002, com redação dada pela Lei nº 13.467, de 13/7/2017, publicada no DOU "
    quote := "A responsabilidade pelo pagamento dos honorários periciais é da parte sucumbente na pretensão objeto da perícia, ainda que beneficiária da justiça gratuita."
  }

theorem fault_018_7e53f0f0c41b_holds : fault_018_7e53f0f0c41b.holds = true := by decide

def fault_019_9b9adffc7ec4 : Fault :=
  { cid := "9b9adffc7ec4"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.LC101_2000.art9, path := "par3", idx := some 3 }
    targetArt := BrLaw.Norms.LC101_2000.art9
    targetSub := "par3"
    witnessIdx := some 3
    witnessSub := "par3"
    dupCount := none
    phrase := "ADI nº 2.238"
    detail := "Held wholly unconstitutional by STF (ADI nº 2.238) while still printed in compiled code: (Parágrafo declarado inconstitucional, em controle concentrado, pelo Supremo Tribunal Federal, pela ADI nº 2.238, publicada no DOU "
    quote := "No caso de os Poderes Legislativo e Judiciário e o Ministério Público não promoverem a limitação no prazo estabelecido no caput, é o Poder Executivo autorizado a limitar os valores financeiros segundo"
  }

theorem fault_019_9b9adffc7ec4_holds : fault_019_9b9adffc7ec4.holds = true := by decide

def fault_020_7ed9a579488f : Fault :=
  { cid := "7ed9a579488f"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.LC101_2000.art23, path := "par2", idx := some 1 }
    targetArt := BrLaw.Norms.LC101_2000.art23
    targetSub := "par2"
    witnessIdx := some 1
    witnessSub := "par2"
    dupCount := none
    phrase := "ADI nº 2.238"
    detail := "Held wholly unconstitutional by STF (ADI nº 2.238) while still printed in compiled code: (Parágrafo declarado inconstitucional, em controle concentrado, pelo Supremo Tribunal Federal, pela ADI nº 2.238, publicada no DOU "
    quote := "É facultada a redução temporária da jornada de trabalho com adequação dos vencimentos à nova carga horária."
  }

theorem fault_020_7ed9a579488f_holds : fault_020_7ed9a579488f.holds = true := by decide

def fault_021_576194f392d3 : Fault :=
  { cid := "576194f392d3"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.LC101_2000.art56, path := "", idx := none }
    targetArt := BrLaw.Norms.LC101_2000.art56
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "ADI nº 2.238"
    detail := "Held wholly unconstitutional by STF (ADI nº 2.238) while still printed in compiled code: (“Caput” do artigo declarado inconstitucional, em controle concentrado, pelo Supremo Tribunal Federal, pela ADI nº 2.238 e pela ADI"
    quote := "As contas prestadas pelos Chefes do Poder Executivo incluirão, além das suas próprias, as dos Presidentes dos órgãos dos Poderes Legislativo e Judiciário e do Chefe do Ministério Público, referidos no"
  }

theorem fault_021_576194f392d3_holds : fault_021_576194f392d3.holds = true := by decide

def fault_022_0f691d9453ee : Fault :=
  { cid := "0f691d9453ee"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.LC101_2000.art57, path := "", idx := none }
    targetArt := BrLaw.Norms.LC101_2000.art57
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "ADI nº 2.238"
    detail := "Held wholly unconstitutional by STF (ADI nº 2.238) while still printed in compiled code: (“Caput” do artigo declarado inconstitucional, em controle concentrado, pelo Supremo Tribunal Federal, pela ADI nº 2.238, publicada"
    quote := "Os Tribunais de Contas emitirão parecer prévio conclusivo sobre as contas no prazo de sessenta dias do recebimento, se outro não estiver estabelecido nas constituições estaduais ou nas leis orgânicas "
  }

theorem fault_022_0f691d9453ee_holds : fault_022_0f691d9453ee.holds = true := by decide

def fault_023_a3dc76aec992 : Fault :=
  { cid := "a3dc76aec992"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.Lei10406_2002.art1790, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei10406_2002.art1790
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "RE 878.694 / RE 646.721 (Tema 809)"
    detail := "Held wholly unconstitutional by STF (RE 878.694 / RE 646.721 (Tema 809)) while still printed in compiled code: STF declared unconstitutional Art. 1.790 of the Código Civil (differentiation of succession regimes between s"
    quote := "A companheira ou o companheiro participará da sucessão do outro, quanto aos bens adquiridos onerosamente na vigência da união estável, nas condições seguintes:"
  }

theorem fault_023_a3dc76aec992_holds : fault_023_a3dc76aec992.holds = true := by decide

def fault_024_a748b14b884b : Fault :=
  { cid := "a748b14b884b"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.Lei10826_2003.art6, path := "incIV", idx := some 3 }
    targetArt := BrLaw.Norms.Lei10826_2003.art6
    targetSub := "incIV"
    witnessIdx := some 3
    witnessSub := "incIV"
    dupCount := none
    phrase := "ADC nº 38/2015"
    detail := "Held wholly unconstitutional by STF (ADC nº 38/2015) while still printed in compiled code: (Inciso com redação dada pela Medida Provisória nº 157, de 23/12/2003, convertida na Lei nº 10.867, de 12/5/2004) (Inciso declara"
    quote := "os integrantes das guardas municipais dos Municípios com mais de 50.000 (cinqüenta mil) e menos de 500.000 (quinhentos mil) habitantes, quando em serviço;"
  }

theorem fault_024_a748b14b884b_holds : fault_024_a748b14b884b.holds = true := by decide

def fault_025_af902e00ed79 : Fault :=
  { cid := "af902e00ed79"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.Lei10826_2003.art14, path := "paru", idx := some 0 }
    targetArt := BrLaw.Norms.Lei10826_2003.art14
    targetSub := "paru"
    witnessIdx := some 0
    witnessSub := "paru"
    dupCount := none
    phrase := "ADIn nº 3.112-1"
    detail := "Held wholly unconstitutional by STF (ADIn nº 3.112-1) while still printed in compiled code: (Parágrafo único declarado inconstitucional, em controle concentrado, pelo Supremo Tribunal Federal, pela ADIn nº 3.112-1, publi"
    quote := "O crime previsto neste artigo é inafiançável, salvo quando a arma de fogo estiver registrada em nome do agente."
  }

theorem fault_025_af902e00ed79_holds : fault_025_af902e00ed79.holds = true := by decide

def fault_026_ca305d2e59c0 : Fault :=
  { cid := "ca305d2e59c0"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.Lei10826_2003.art15, path := "paru", idx := some 0 }
    targetArt := BrLaw.Norms.Lei10826_2003.art15
    targetSub := "paru"
    witnessIdx := some 0
    witnessSub := "paru"
    dupCount := none
    phrase := "ADIn nº 3.112-1"
    detail := "Held wholly unconstitutional by STF (ADIn nº 3.112-1) while still printed in compiled code: (Parágrafo único declarado inconstitucional, em controle concentrado, pelo Supremo Tribunal Federal, pela ADIn nº 3.112-1, publi"
    quote := "O crime previsto neste artigo é inafiançável."
  }

theorem fault_026_ca305d2e59c0_holds : fault_026_ca305d2e59c0.holds = true := by decide

def fault_027_85fe3968fbdf : Fault :=
  { cid := "85fe3968fbdf"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.Lei10826_2003.art21, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei10826_2003.art21
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "ADIn nº 3.112-1"
    detail := "Held wholly unconstitutional by STF (ADIn nº 3.112-1) while still printed in compiled code: (Artigo declarado inconstitucional, em controle concentrado, pelo Supremo Tribunal Federal, pela ADIn nº 3.112-1, publicada no D"
    quote := "Os crimes previstos nos arts. 16, 17 e 18 são insuscetíveis de liberdade provisória."
  }

theorem fault_027_85fe3968fbdf_holds : fault_027_85fe3968fbdf.holds = true := by decide

def fault_028_34463e4d9dab : Fault :=
  { cid := "34463e4d9dab"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.Lei13105_2015.art144, path := "incVIII", idx := some 7 }
    targetArt := BrLaw.Norms.Lei13105_2015.art144
    targetSub := "incVIII"
    witnessIdx := some 7
    witnessSub := "incVIII"
    dupCount := none
    phrase := "ADI nº 5.953"
    detail := "Held wholly unconstitutional by STF (ADI nº 5.953) while still printed in compiled code: (Inciso declarado inconstitucional, em controle concentrado, pelo Supremo Tribunal Federal pela ADI nº 5.953, publicada no DOU de 4"
    quote := "em que figure como parte cliente do escritório de advocacia de seu cônjuge, companheiro ou parente, consanguíneo ou afim, em linha reta ou colateral, até o terceiro grau, inclusive, mesmo que patrocin"
  }

theorem fault_028_34463e4d9dab_holds : fault_028_34463e4d9dab.holds = true := by decide

def fault_029_73a66f2204dc : Fault :=
  { cid := "73a66f2204dc"
    kind := .heldUnconstitutionalPartial
    citing := { art := BrLaw.Norms.Lei13105_2015.art535, path := "par3/incII", idx := some 10 }
    targetArt := BrLaw.Norms.Lei13105_2015.art535
    targetSub := "par3/incII"
    witnessIdx := some 10
    witnessSub := "par3/incII"
    dupCount := none
    phrase := "ADI nº 5.492/2016"
    detail := "Partially held unconstitutional (expression struck down) by STF (ADI nº 5.492/2016) while still printed in compiled code: (Expressão “de banco oficial” declarada inconstitucional, em controle concentrado pelo Supremo Tri"
    quote := "por ordem do juiz, dirigida à autoridade na pessoa de quem o ente público foi citado para o processo, o pagamento de obrigação de pequeno valor será realizado no prazo de 2 (dois) meses contado da ent"
  }

theorem fault_029_73a66f2204dc_holds : fault_029_73a66f2204dc.holds = true := by decide

def fault_030_5bb1bc565f86 : Fault :=
  { cid := "5bb1bc565f86"
    kind := .heldUnconstitutionalPartial
    citing := { art := BrLaw.Norms.Lei13105_2015.art840, path := "incI", idx := some 0 }
    targetArt := BrLaw.Norms.Lei13105_2015.art840
    targetSub := "incI"
    witnessIdx := some 0
    witnessSub := "incI"
    dupCount := none
    phrase := "ADI nº 5.492/2016"
    detail := "Partially held unconstitutional (expression struck down) by STF (ADI nº 5.492/2016) while still printed in compiled code: (Expressão “na falta desses estabelecimentos” declarada inconstitucional, em controle concentrado,"
    quote := "as quantias em dinheiro, os papéis de crédito e as pedras e os metais preciosos, no Banco do Brasil, na Caixa Econômica Federal ou em banco do qual o Estado ou o Distrito Federal possua mais da metade"
  }

theorem fault_030_5bb1bc565f86_holds : fault_030_5bb1bc565f86.holds = true := by decide

def fault_031_eef913bb845b : Fault :=
  { cid := "eef913bb845b"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.Lei4737_1965.art111, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei4737_1965.art111
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "ADIs nºs 7.228, 7.263 e 7.325"
    detail := "Held wholly unconstitutional by STF (ADIs nºs 7.228, 7.263 e 7.325) while still printed in compiled code: (Artigo com redação dada pela Lei nº 14.211, de 1º/10/2021) (Artigo declarado inconstitucional, em controle concen"
    quote := "Se nenhum partido alcançar o quociente eleitoral, considerar-se-ão eleitos, até serem preenchidos todos os lugares, os candidatos mais votados."
  }

theorem fault_031_eef913bb845b_holds : fault_031_eef913bb845b.holds = true := by decide

def fault_032_1f61c2ff1331 : Fault :=
  { cid := "1f61c2ff1331"
    kind := .heldUnconstitutionalPartial
    citing := { art := BrLaw.Norms.Lei8069_1990.art247, path := "par2", idx := some 1 }
    targetArt := BrLaw.Norms.Lei8069_1990.art247
    targetSub := "par2"
    witnessIdx := some 1
    witnessSub := "par2"
    dupCount := none
    phrase := "ADIN nº 869-2"
    detail := "Partially held unconstitutional (expression struck down) by STF (ADIN nº 869-2) while still printed in compiled code: (Expressão \"ou a suspensão da programação da emissora até por dois dias, bem como da publicação do per"
    quote := "Se o fato for praticado por órgão de imprensa ou emissora de rádio ou televisão, além da pena prevista neste artigo, a autoridade judiciária poderá determinar a apreensão da publicação ou a suspensão "
  }

theorem fault_032_1f61c2ff1331_holds : fault_032_1f61c2ff1331.holds = true := by decide

def fault_033_fd0b351342ee : Fault :=
  { cid := "fd0b351342ee"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.Lei8112_1990.art137, path := "paru", idx := some 0 }
    targetArt := BrLaw.Norms.Lei8112_1990.art137
    targetSub := "paru"
    witnessIdx := some 0
    witnessSub := "paru"
    dupCount := none
    phrase := "ADI nº 2.975"
    detail := "Held wholly unconstitutional by STF (ADI nº 2.975) while still printed in compiled code: (Parágrafo declarado inconstitucional, em controle concentrado, pelo Supremo Tribunal Federal, pela ADI nº 2.975, publicada no DOU "
    quote := "Não poderá retornar ao serviço público federal o servidor que for demitido ou destituído do cargo em comissão por infringência do art. 132, incisos I, IV, VIII, X e XI."
  }

theorem fault_033_fd0b351342ee_holds : fault_033_fd0b351342ee.holds = true := by decide

def fault_034_abae1a971047 : Fault :=
  { cid := "abae1a971047"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.Lei9096_1995.art11_A, path := "par3/incIII", idx := some 5 }
    targetArt := BrLaw.Norms.Lei9096_1995.art11_A
    targetSub := "par3/incIII"
    witnessIdx := some 5
    witnessSub := "par3/incIII"
    dupCount := none
    phrase := "ADI nº 7.021"
    detail := "Held wholly unconstitutional by STF (ADI nº 7.021) while still printed in compiled code: (Inciso declarado inconstitucional, em controle concentrado, pelo Supremo Tribunal Federal, pela ADI nº 7.021, publicada no DOU de "
    quote := "a federação poderá ser constituída até a data final do período de realização das convenções partidárias;"
  }

theorem fault_034_abae1a971047_holds : fault_034_abae1a971047.holds = true := by decide

def fault_035_8148a82bb880 : Fault :=
  { cid := "8148a82bb880"
    kind := .heldUnconstitutionalPartial
    citing := { art := BrLaw.Norms.Lei9096_1995.art38, path := "incIII", idx := some 2 }
    targetArt := BrLaw.Norms.Lei9096_1995.art38
    targetSub := "incIII"
    witnessIdx := some 2
    witnessSub := "incIII"
    dupCount := none
    phrase := "ADIN 4.650"
    detail := "Partially held unconstitutional (expression struck down) by STF (ADIN 4.650) while still printed in compiled code: (Expressão “ou pessoa jurídica” declarada inconstitucional, em controle concentrado, pelo Supremo Tribuna"
    quote := "doações de pessoa física ou jurídica, efetuadas por intermédio de depósitos bancários diretamente na conta do Fundo Partidário;"
  }

theorem fault_035_8148a82bb880_holds : fault_035_8148a82bb880.holds = true := by decide

def fault_036_c4c3b3090edf : Fault :=
  { cid := "c4c3b3090edf"
    kind := .heldUnconstitutionalPartial
    citing := { art := BrLaw.Norms.Lei9096_1995.art39, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei9096_1995.art39
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "ADIN 4.650"
    detail := "Partially held unconstitutional (expression struck down) by STF (ADIN 4.650) while still printed in compiled code: (Expressão “e jurídicas” declarada inconstitucional, em controle concentrado, pelo Supremo Tribunal Feder"
    quote := "Ressalvado o disposto no art. 31, o partido político pode receber doações de pessoas físicas e jurídicas para constituição de seus fundos."
  }

theorem fault_036_c4c3b3090edf_holds : fault_036_c4c3b3090edf.holds = true := by decide

def fault_037_9057d646bd4e : Fault :=
  { cid := "9057d646bd4e"
    kind := .heldUnconstitutionalPartial
    citing := { art := BrLaw.Norms.Lei9096_1995.art39, path := "par5", idx := some 9 }
    targetArt := BrLaw.Norms.Lei9096_1995.art39
    targetSub := "par5"
    witnessIdx := some 9
    witnessSub := "par5"
    dupCount := none
    phrase := "ADIN 4.650"
    detail := "Partially held unconstitutional (expression struck down) by STF (ADIN 4.650) while still printed in compiled code: (Parágrafo acrescido pela Lei nº 12.034, de 29/9/2009) (Expressão “e jurídicas” declarada inconstituciona"
    quote := "Em ano eleitoral, os partidos políticos poderão aplicar ou distribuir pelas diversas eleições os recursos financeiros recebidos de pessoas físicas e jurídicas, observando-se o disposto no § 1º do art."
  }

theorem fault_037_9057d646bd4e_holds : fault_037_9057d646bd4e.holds = true := by decide

def fault_038_b6d861a9ec49 : Fault :=
  { cid := "b6d861a9ec49"
    kind := .heldUnconstitutionalPartial
    citing := { art := BrLaw.Norms.Lei9096_1995.art41, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei9096_1995.art41
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "ADIN nº 1.351-3"
    detail := "Partially held unconstitutional (expression struck down) by STF (ADIN nº 1.351-3) while still printed in compiled code: (Expressão “obedecendo aos seguintes critérios” declarada inconstitucional, em controle concentrado,"
    quote := "O Tribunal Superior Eleitoral, dentro de cinco dias, a contar da data do depósito a que se refere o § 1º do artigo anterior, fará a respectiva distribuição aos órgãos nacionais dos partidos, obedecend"
  }

theorem fault_038_b6d861a9ec49_holds : fault_038_b6d861a9ec49.holds = true := by decide

def fault_039_ebe9b1d6b20b : Fault :=
  { cid := "ebe9b1d6b20b"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.Lei9096_1995.art44, path := "par5-A", idx := some 18 }
    targetArt := BrLaw.Norms.Lei9096_1995.art44
    targetSub := "par5-A"
    witnessIdx := some 18
    witnessSub := "par5-A"
    dupCount := none
    phrase := "ADI nº 5.617"
    detail := "Held wholly unconstitutional by STF (ADI nº 5.617) while still printed in compiled code: (Parágrafo acrescido pela Lei nº 13.165, de 29/9/2015, e declarado inconstitucional, em controle concentrado, pelo Supremo Tribunal"
    quote := "A critério das agremiações partidárias, os recursos a que se refere o inciso V poderão ser acumulados em diferentes exercícios financeiros, mantidos em contas bancárias específicas, para utilização fu"
  }

theorem fault_039_ebe9b1d6b20b_holds : fault_039_ebe9b1d6b20b.holds = true := by decide

def fault_040_3c92d5e1da27 : Fault :=
  { cid := "3c92d5e1da27"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.Lei9096_1995.art44, path := "par7", idx := some 20 }
    targetArt := BrLaw.Norms.Lei9096_1995.art44
    targetSub := "par7"
    witnessIdx := some 20
    witnessSub := "par7"
    dupCount := none
    phrase := "ADI nº 5.617"
    detail := "Held wholly unconstitutional by STF (ADI nº 5.617) while still printed in compiled code: (Parágrafo acrescido pela Lei nº 13.165, de 29/9/2015, e declarado inconstitucional, em controle concentrado, pelo Supremo Tribunal"
    quote := "A critério da secretaria da mulher ou, inexistindo a secretaria, a critério da fundação de pesquisa e de doutrinação e educação política, os recursos a que se refere o inciso V do caput poderão ser ac"
  }

theorem fault_040_3c92d5e1da27_holds : fault_040_3c92d5e1da27.holds = true := by decide

def fault_041_e0af27663270 : Fault :=
  { cid := "e0af27663270"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.Lei9430_1996.art74, path := "par17", idx := some 36 }
    targetArt := BrLaw.Norms.Lei9430_1996.art74
    targetSub := "par17"
    witnessIdx := some 36
    witnessSub := "par17"
    dupCount := none
    phrase := "ADI nº 4.905"
    detail := "Held wholly unconstitutional by STF (ADI nº 4.905) while still printed in compiled code: (Parágrafo acrescido pela Lei nº 12.249, de 11/6/2010, com redação dada pela Medida Provisória nº 656, de 7/10/2014, convertida na "
    quote := "Será aplicada multa isolada de 50% (cinquenta por cento) sobre o valor do débito objeto de declaração de compensação não homologada, salvo no caso de falsidade da declaração apresentada pelo sujeito p"
  }

theorem fault_041_e0af27663270_holds : fault_041_e0af27663270.holds = true := by decide

def fault_042_0e08217084fe : Fault :=
  { cid := "0e08217084fe"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.Lei9472_1997.art19, path := "incXV", idx := some 14 }
    targetArt := BrLaw.Norms.Lei9472_1997.art19
    targetSub := "incXV"
    witnessIdx := some 14
    witnessSub := "incXV"
    dupCount := none
    phrase := "ADI nº 1.668/1997"
    detail := "Held wholly unconstitutional by STF (ADI nº 1.668/1997) while still printed in compiled code: (Inciso declarado inconstitucional, em controle concentrado, pelo Supremo Tribunal Federal, pela ADI nº 1.668/1997, publicada "
    quote := "realizar busca e apreensão de bens no âmbito de sua competência;"
  }

theorem fault_042_0e08217084fe_holds : fault_042_0e08217084fe.holds = true := by decide

def fault_043_f706615509ef : Fault :=
  { cid := "f706615509ef"
    kind := .heldUnconstitutionalPartial
    citing := { art := BrLaw.Norms.Lei9472_1997.art55, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei9472_1997.art55
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "ADI nº 1.668/1997"
    detail := "Partially held unconstitutional (expression struck down) by STF (ADI nº 1.668/1997) while still printed in compiled code: (Expressão \"serão disciplinados pela Agência\" declarada inconstitucional, em controle concentrado,"
    quote := "A consulta e o pregão serão disciplinados pela Agência, observadas as disposições desta Lei e, especialmente:"
  }

theorem fault_043_f706615509ef_holds : fault_043_f706615509ef.holds = true := by decide

def fault_044_3a60e5d2d45b : Fault :=
  { cid := "3a60e5d2d45b"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.Lei9504_1997.art6_A, path := "paru", idx := some 0 }
    targetArt := BrLaw.Norms.Lei9504_1997.art6_A
    targetSub := "paru"
    witnessIdx := some 0
    witnessSub := "paru"
    dupCount := none
    phrase := "ADI nº 7.021"
    detail := "Held wholly unconstitutional by STF (ADI nº 7.021) while still printed in compiled code: (Parágrafo único acrescido pela Lei nº 14.208, de 28/9/2021, e declarado inconstitucional, em controle concentrado, pelo Supremo Tr"
    quote := "É vedada a formação de federação de partidos após o prazo de realização das convenções partidárias."
  }

theorem fault_044_3a60e5d2d45b_holds : fault_044_3a60e5d2d45b.holds = true := by decide

def fault_045_c5c361ed21e0 : Fault :=
  { cid := "c5c361ed21e0"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.Lei9504_1997.art8, path := "par1", idx := some 0 }
    targetArt := BrLaw.Norms.Lei9504_1997.art8
    targetSub := "par1"
    witnessIdx := some 0
    witnessSub := "par1"
    dupCount := none
    phrase := "ADI nº 2.530"
    detail := "Held wholly unconstitutional by STF (ADI nº 2.530) while still printed in compiled code: (Parágrafo declarado inconstitucional, em controle concentrado, pelo Supremo Tribunal Federal, pela ADI nº 2.530, publicada no DOU "
    quote := "Aos detentores de mandato de Deputado Federal, Estadual ou Distrital, ou de Vereador, e aos que tenham exercido esses cargos em qualquer período da legislatura que estiver em curso, é assegurado o reg"
  }

theorem fault_045_c5c361ed21e0_holds : fault_045_c5c361ed21e0.holds = true := by decide

def fault_046_169f09528b52 : Fault :=
  { cid := "169f09528b52"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.Lei9504_1997.art24, path := "par1", idx := some 12 }
    targetArt := BrLaw.Norms.Lei9504_1997.art24
    targetSub := "par1"
    witnessIdx := some 12
    witnessSub := "par1"
    dupCount := none
    phrase := "ADI nº 4.650"
    detail := "Held wholly unconstitutional by STF (ADI nº 4.650) while still printed in compiled code: (Parágrafo único acrescido pela Lei nº 12.034, de 29/9/2009, e transformado em § 1º pela Lei nº 13.165, de 29/9/2015) (Parágrafo ún"
    quote := "Não se incluem nas vedações de que trata este artigo as cooperativas cujos cooperados não sejam concessionários ou permissionários de serviços públicos, desde que não estejam sendo beneficiadas com re"
  }

theorem fault_046_169f09528b52_holds : fault_046_169f09528b52.holds = true := by decide

def fault_047_8d26c6889fa4 : Fault :=
  { cid := "8d26c6889fa4"
    kind := .heldUnconstitutional
    citing := { art := BrLaw.Norms.Lei9504_1997.art59_A, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei9504_1997.art59_A
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "ADI nº 5.889"
    detail := "Held wholly unconstitutional by STF (ADI nº 5.889) while still printed in compiled code: (Artigo vetado pelo Presidente da República na Lei nº 13.165, de 29/9/2015, mantido pelo Congresso Nacional e publicado no DOU de 2"
    quote := "No processo de votação eletrônica, a urna imprimirá o registro de cada voto, que será depositado, de forma automática e sem contato manual do eleitor, em local previamente lacrado."
  }

theorem fault_047_8d26c6889fa4_holds : fault_047_8d26c6889fa4.holds = true := by decide

def fault_048_5541d26de8c2 : Fault :=
  { cid := "5541d26de8c2"
    kind := .parUnicoVsPar1
    citing := { art := BrLaw.Norms.CF88.art29, path := "incXIV", idx := some 43 }
    targetArt := BrLaw.Norms.CF88.art28
    targetSub := "paru"
    witnessIdx := some 0
    witnessSub := "par1"
    dupCount := none
    phrase := "art. 28, parágrafo único"
    detail := "Cites 'parágrafo único' (art28/paru), but article now has numbered '§ 1º' (art28/par1)"
    quote := "perda do mandato do Prefeito, nos termos do art. 28, parágrafo único."
  }

theorem fault_048_5541d26de8c2_holds : fault_048_5541d26de8c2.holds = true := by decide

def fault_049_f48ac99c65fc : Fault :=
  { cid := "f48ac99c65fc"
    kind := .parUnicoVsPar1
    citing := { art := BrLaw.Norms.CF88.art96, path := "incI/ali_e", idx := some 5 }
    targetArt := BrLaw.Norms.CF88.art169
    targetSub := "paru"
    witnessIdx := some 0
    witnessSub := "par1"
    dupCount := none
    phrase := "art. 169, parágrafo único"
    detail := "Cites 'parágrafo único' (art169/paru), but article now has numbered '§ 1º' (art169/par1)"
    quote := "prover, por concurso público de provas, ou de provas e títulos, obedecido o disposto no art. 169, parágrafo único, os cargos necessários à administração da justiça, exceto os de confiança assim defini"
  }

theorem fault_049_f48ac99c65fc_holds : fault_049_f48ac99c65fc.holds = true := by decide

def fault_050_6d662e3d5c81 : Fault :=
  { cid := "6d662e3d5c81"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.CF88.art100, path := "par14", idx := some 33 }
    targetArt := BrLaw.Norms.CF88.art100
    targetSub := "par9"
    witnessIdx := some 23
    witnessSub := "par9"
    dupCount := none
    phrase := "§ 9º deste artigo"
    detail := "Cites 'cf88:art100/par9' whose status is 'inconstitucional'"
    quote := "A cessão de precatórios, observado o disposto no § 9º deste artigo, somente produzirá efeitos após comunicação, por meio de petição protocolizada, ao Tribunal de origem e ao ente federativo devedor."
  }

theorem fault_050_6d662e3d5c81_holds : fault_050_6d662e3d5c81.holds = true := by decide

def fault_051_d4636602f5ea : Fault :=
  { cid := "d4636602f5ea"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.CF88.art100, path := "par29", idx := some 71 }
    targetArt := BrLaw.Norms.CF88.art100
    targetSub := "par9"
    witnessIdx := some 23
    witnessSub := "par9"
    dupCount := none
    phrase := "§§ 9º e 21 deste artigo"
    detail := "Cites 'cf88:art100/par9' whose status is 'inconstitucional'"
    quote := "É facultado ao credor de precatório dos Estados, do Distrito Federal e dos Municípios que não tenha sido pago em razão do disposto nos §§ 20 ou 23 deste artigo, sem prejuízo dos procedimentos previsto"
  }

theorem fault_051_d4636602f5ea_holds : fault_051_d4636602f5ea.holds = true := by decide

def fault_052_3dc88852b570 : Fault :=
  { cid := "3dc88852b570"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.CF88.adct_art10, path := "par3", idx := some 6 }
    targetArt := BrLaw.Norms.CF88.art233
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 233"
    detail := "Cites 'cf88:art233' whose status is 'revogado'"
    quote := "Na primeira comprovação do cumprimento das obrigações trabalhistas pelo empregador rural, na forma do art. 233, após a promulgação da Constituição, será certificada perante a Justiça do Trabalho a reg"
  }

theorem fault_052_3dc88852b570_holds : fault_052_3dc88852b570.holds = true := by decide

def fault_053_af504a329cf4 : Fault :=
  { cid := "af504a329cf4"
    kind := .parUnicoVsPar1
    citing := { art := BrLaw.Norms.CF88.adct_art22, path := "", idx := none }
    targetArt := BrLaw.Norms.CF88.art134
    targetSub := "paru"
    witnessIdx := some 0
    witnessSub := "par1"
    dupCount := none
    phrase := "art. 134, parágrafo único"
    detail := "Cites 'parágrafo único' (art134/paru), but article now has numbered '§ 1º' (art134/par1)"
    quote := "É assegurado aos defensores públicos investidos na função até a data de instalação da Assembléia Nacional Constituinte o direito de opção pela carreira, com a observância das garantias e vedações prev"
  }

theorem fault_053_af504a329cf4_holds : fault_053_af504a329cf4.holds = true := by decide

def fault_055_3589acc2e50a : Fault :=
  { cid := "3589acc2e50a"
    kind := .danglingRef
    citing := { art := BrLaw.Norms.CF88.adct_art71, path := "", idx := none }
    targetArt := BrLaw.Norms.CF88.adct_art60
    targetSub := "par3"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "§ 3º do art. 60"
    detail := "Cites 'cf88:adct/art60/par3' which does not exist (nearest existing: 'adct/art60')"
    quote := "É instituído, nos exercícios financeiros de 1994 e 1995, bem assim nos períodos de 01/01/1996 a 30/06/97 e 01/07/97 a 31/12/1999, o Fundo Social de Emergência, com o objetivo de saneamento financeiro "
  }

theorem fault_055_3589acc2e50a_holds : fault_055_3589acc2e50a.holds = true := by decide

def fault_056_1642b48f3bf2 : Fault :=
  { cid := "1642b48f3bf2"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.CF88.adct_art97, path := "", idx := none }
    targetArt := BrLaw.Norms.CF88.art100
    targetSub := "par15"
    witnessIdx := some 34
    witnessSub := "par15"
    dupCount := none
    phrase := "§ 15 do art. 100"
    detail := "Cites 'cf88:art100/par15' whose status is 'inconstitucional'"
    quote := "Até que seja editada a lei complementar de que trata o § 15 do art. 100 da Constituição Federal, os Estados, o Distrito Federal e os Municípios que, na data de publicação desta Emenda Constitucional, "
  }

theorem fault_056_1642b48f3bf2_holds : fault_056_1642b48f3bf2.holds = true := by decide

def fault_057_f6de27a8303d : Fault :=
  { cid := "f6de27a8303d"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.CF88.adct_art97, path := "par9/incII", idx := some 23 }
    targetArt := BrLaw.Norms.CF88.art100
    targetSub := "par9"
    witnessIdx := some 23
    witnessSub := "par9"
    dupCount := none
    phrase := "§ 9º do art. 100"
    detail := "Cites 'cf88:art100/par9' whose status is 'inconstitucional'"
    quote := "admitirão a habilitação de precatórios, ou parcela de cada precatório indicada pelo seu detentor, em relação aos quais não esteja pendente, no âmbito do Poder Judiciário, recurso ou impugnação de qual"
  }

theorem fault_057_f6de27a8303d_holds : fault_057_f6de27a8303d.holds = true := by decide

def fault_058_e0fd2bce1f35 : Fault :=
  { cid := "e0fd2bce1f35"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.CF88.adct_art106, path := "", idx := none }
    targetArt := BrLaw.Norms.CF88.adct_art108
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 107 a 114"
    detail := "Cites 'cf88:adct/art108' whose status is 'revogado'"
    quote := "Fica instituído o Novo Regime Fiscal no âmbito dos Orçamentos Fiscal e da Seguridade Social da União, que vigorará por vinte exercícios financeiros, nos termos dos arts. 107 a 114 deste Ato das Dispos"
  }

theorem fault_058_e0fd2bce1f35_holds : fault_058_e0fd2bce1f35.holds = true := by decide

def fault_059_6ee1b686011b : Fault :=
  { cid := "6ee1b686011b"
    kind := .parUnicoVsPar1
    citing := { art := BrLaw.Norms.CF88.adct_art107, path := "par6/incI", idx := some 13 }
    targetArt := BrLaw.Norms.CF88.art146
    targetSub := "paru/incIII"
    witnessIdx := some 10
    witnessSub := "par1/incIII"
    dupCount := none
    phrase := "inciso III do parágrafo único do art. 146"
    detail := "Cites 'parágrafo único' (art146/paru/incIII), but article now has numbered '§ 1º' (art146/par1/incIII)"
    quote := "transferências constitucionais estabelecidas no § 1º do art. 20, no inciso III do parágrafo único do art. 146, no § 5º do art. 153, no art. 157, nos incisos I e II do caput do art. 158, no art. 159 e "
  }

theorem fault_059_6ee1b686011b_holds : fault_059_6ee1b686011b.holds = true := by decide

def fault_060_c618edf17331 : Fault :=
  { cid := "c618edf17331"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.CF88.adct_art107_A, path := "par7", idx := some 9 }
    targetArt := BrLaw.Norms.CF88.adct_art107_A
    targetSub := "par3"
    witnessIdx := some 5
    witnessSub := "par3"
    dupCount := none
    phrase := "§ 3º deste artigo"
    detail := "Cites 'cf88:adct/art107-A/par3' whose status is 'inconstitucional'"
    quote := "Na situação prevista no § 3º deste artigo, para os precatórios não incluídos na proposta orçamentária de 2022, os valores necessários à sua quitação serão providenciados pela abertura de créditos adic"
  }

theorem fault_060_c618edf17331_holds : fault_060_c618edf17331.holds = true := by decide

def fault_061_8f1fa4362005 : Fault :=
  { cid := "8f1fa4362005"
    kind := .duplicateDesignation
    citing := { art := BrLaw.Norms.LC214_2025.art260, path := "", idx := none }
    targetArt := BrLaw.Norms.LC214_2025.art260
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := some 2
    phrase := "Art. 260."
    detail := "2 provisions share exact designation path 'art260'"
    quote := "Art. 260. Na operação de locação, cessão onerosa ou arrendamento de bem imóvel para uso residencial realizada por contribuinte sujeito ao regime regul || Art. 260. Na operação de locação, cessão onero"
  }

theorem fault_061_8f1fa4362005_holds : fault_061_8f1fa4362005.holds = true := by decide

def fault_062_014f7993b40e : Fault :=
  { cid := "014f7993b40e"
    kind := .duplicateDesignation
    citing := { art := BrLaw.Norms.LC214_2025.art260, path := "paru", idx := some 0 }
    targetArt := BrLaw.Norms.LC214_2025.art260
    targetSub := "paru"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Parágrafo único."
    detail := "2 provisions share exact designation path 'art260/paru'"
    quote := "Parágrafo único. O valor do redutor social previsto no caput deste artigo será atualizado mensalmente a partir da data de publicação desta Lei Complem || Parágrafo único. O valor do redutor social pre"
  }

theorem fault_062_014f7993b40e_holds : fault_062_014f7993b40e.holds = true := by decide

def fault_063_912051319f27 : Fault :=
  { cid := "912051319f27"
    kind := .duplicateDesignation
    citing := { art := BrLaw.Norms.LC214_2025.art444, path := "par4/incII", idx := some 5 }
    targetArt := BrLaw.Norms.LC214_2025.art444
    targetSub := "par4/incII"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "II"
    detail := "2 provisions share exact designation path 'art444/par4/incII'"
    quote := "II - não se comprove o ingresso do bem no estabelecimento de destino na Zona Franca de Manaus nos prazos estabelecidos em regulamento; e || II - o bem seja revendido para fora da Zona Franca de Manaus"
  }

theorem fault_063_912051319f27_holds : fault_063_912051319f27.holds = true := by decide

def fault_064_2eafe3a2debe : Fault :=
  { cid := "2eafe3a2debe"
    kind := .duplicateDesignation
    citing := { art := BrLaw.Norms.LC214_2025.art462, path := "par4/incII", idx := some 5 }
    targetArt := BrLaw.Norms.LC214_2025.art462
    targetSub := "par4/incII"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "II"
    detail := "2 provisions share exact designation path 'art462/par4/incII'"
    quote := "II - não se comprove o ingresso do bem no estabelecimento de destino na Área de Livre Comércio nos prazos estabelecidos em regulamento; e || II - o bem seja revendido para fora da Área de Livre Comérc"
  }

theorem fault_064_2eafe3a2debe_holds : fault_064_2eafe3a2debe.holds = true := by decide

def fault_065_c0638cadced2 : Fault :=
  { cid := "c0638cadced2"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.LC214_2025.art149, path := "par2/incII", idx := some 8 }
    targetArt := BrLaw.Norms.LC214_2025.art149
    targetSub := "par3"
    witnessIdx := some 9
    witnessSub := "par3"
    dupCount := none
    phrase := "§ 3º deste artigo"
    detail := "Cites 'lc214_2025:art149/par3' whose status is 'revogado'"
    quote := "na hipótese do inciso II do caput deste artigo, a automóvel cujo preço de venda ao consumidor, incluídos os tributos incidentes caso não houvesse as reduções e não incluídos os custos necessários para"
  }

theorem fault_065_c0638cadced2_holds : fault_065_c0638cadced2.holds = true := by decide

def fault_066_d89633363dd5 : Fault :=
  { cid := "d89633363dd5"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.LC214_2025.art252, path := "par7", idx := some 25 }
    targetArt := BrLaw.Norms.LC214_2025.art57
    targetSub := "par4"
    witnessIdx := some 31
    witnessSub := "par4"
    dupCount := none
    phrase := "§ 4º do art. 57"
    detail := "Cites 'lc214_2025:art57/par4' whose status is 'revogado'"
    quote := "Aplica-se o disposto no § 4º do art. 57 desta Lei Complementar às operações de alienação, locação, cessão onerosa e arrendamento de bem imóvel de propriedade de pessoa física sujeita ao regime regular"
  }

theorem fault_066_d89633363dd5_holds : fault_066_d89633363dd5.holds = true := by decide

def fault_067_6787e90ab710 : Fault :=
  { cid := "6787e90ab710"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.LC214_2025.art341_F, path := "par2/incIV", idx := some 11 }
    targetArt := BrLaw.Norms.LC214_2025.art341_F
    targetSub := "par2/incIII"
    witnessIdx := some 10
    witnessSub := "par2/incIII"
    dupCount := none
    phrase := "incisos I a III deste parágrafo"
    detail := "Cites 'lc214_2025:art341-F/par2/incIII' whose status is 'vetado'"
    quote := "conluio: o ajuste doloso entre 2 (duas) ou mais pessoas naturais ou jurídicas, visando a qualquer dos efeitos referidos nos incisos I a III deste parágrafo;"
  }

theorem fault_067_6787e90ab710_holds : fault_067_6787e90ab710.holds = true := by decide

def fault_068_57d6b5b30d56 : Fault :=
  { cid := "57d6b5b30d56"
    kind := .parUnicoVsPar1
    citing := { art := BrLaw.Norms.LC227_2026.art66, path := "par1", idx := some 5 }
    targetArt := BrLaw.Norms.LC214_2025.art330
    targetSub := "paru"
    witnessIdx := some 0
    witnessSub := "par1"
    dupCount := none
    phrase := "parágrafo único do art. 330"
    detail := "Cites 'parágrafo único' (art330/paru), but article now has numbered '§ 1º' (art330/par1)"
    quote := "É nulo, nos termos do inciso II do caput deste artigo, o auto de infração lavrado sem observância do disposto no parágrafo único do art. 330 da Lei Complementar nº 214, de 16 de janeiro de 2025."
  }

theorem fault_068_57d6b5b30d56_holds : fault_068_57d6b5b30d56.holds = true := by decide

def fault_069_6ebf4d07ce24 : Fault :=
  { cid := "6ebf4d07ce24"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei10406_2002.art1358_L, path := "par2", idx := some 1 }
    targetArt := BrLaw.Norms.Lei10406_2002.art1358_J
    targetSub := "par5"
    witnessIdx := some 17
    witnessSub := "par5"
    dupCount := none
    phrase := "§ 5º do art. 1.358-J"
    detail := "Cites 'lei10406_2002:art1358-J/par5' whose status is 'vetado'"
    quote := "O adquirente será solidariamente responsável com o alienante pelas obrigações de que trata o § 5º do art. 1.358-J deste Código caso não obtenha a declaração de inexistência de débitos referente à fraç"
  }

theorem fault_069_6ebf4d07ce24_holds : fault_069_6ebf4d07ce24.holds = true := by decide

def fault_070_cee24a5a1d82 : Fault :=
  { cid := "cee24a5a1d82"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei10406_2002.art1781, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei10406_2002.art1772
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 1.772"
    detail := "Cites 'lei10406_2002:art1772' whose status is 'revogado'"
    quote := "As regras a respeito do exercício da tutela aplicam-se ao da curatela, com a restrição do art. 1.772 e as desta Seção."
  }

theorem fault_070_cee24a5a1d82_holds : fault_070_cee24a5a1d82.holds = true := by decide

def fault_071_b428e179ba28 : Fault :=
  { cid := "b428e179ba28"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei13105_2015.art499, path := "paru", idx := some 0 }
    targetArt := BrLaw.Norms.Lei10406_2002.art757
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 441, 618 e 757"
    detail := "Cites 'lei10406_2002:art757' whose status is 'revogado'"
    quote := "Nas hipóteses de responsabilidade contratual previstas nos arts. 441, 618 e 757 da Lei nº 10.406, de 10 de janeiro de 2002 (Código Civil), e de responsabilidade subsidiária e solidária, se requerida a"
  }

theorem fault_071_b428e179ba28_holds : fault_071_b428e179ba28.holds = true := by decide

def fault_072_61c8807e3d49 : Fault :=
  { cid := "61c8807e3d49"
    kind := .parUnicoVsPar1
    citing := { art := BrLaw.Norms.Lei13105_2015.art1037, path := "par12/incII", idx := some 20 }
    targetArt := BrLaw.Norms.Lei13105_2015.art1030
    targetSub := "paru"
    witnessIdx := some 11
    witnessSub := "par1"
    dupCount := none
    phrase := "art. 1.030, parágrafo único"
    detail := "Cites 'parágrafo único' (art1030/paru), but article now has numbered '§ 1º' (art1030/par1)"
    quote := "do inciso III do § 10, o relator comunicará a decisão ao presidente ou ao vice-presidente que houver determinado o sobrestamento, para que o recurso especial ou o recurso extraordinário seja encaminha"
  }

theorem fault_072_61c8807e3d49_holds : fault_072_61c8807e3d49.holds = true := by decide

def fault_073_70a7bff0d0ec : Fault :=
  { cid := "70a7bff0d0ec"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei13105_2015.art1059, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12016_2009.art7
    targetSub := "par2"
    witnessIdx := some 4
    witnessSub := "par2"
    dupCount := none
    phrase := "art. 7º, § 2º"
    detail := "Cites 'lei12016_2009:art7/par2' whose status is 'inconstitucional'"
    quote := "À tutela provisória requerida contra a Fazenda Pública aplica-se o disposto nos arts. 1º a 4º da Lei nº 8.437, de 30 de junho de 1992, e no art. 7º, § 2º, da Lei nº 12.016, de 7 de agosto de 2009."
  }

theorem fault_073_70a7bff0d0ec_holds : fault_073_70a7bff0d0ec.holds = true := by decide

def fault_074_45d66d6240fc : Fault :=
  { cid := "45d66d6240fc"
    kind := .parUnicoVsPar1
    citing := { art := BrLaw.Norms.DL2848_1940.art58, path := "paru", idx := some 0 }
    targetArt := BrLaw.Norms.DL2848_1940.art44
    targetSub := "paru"
    witnessIdx := some 3
    witnessSub := "par1"
    dupCount := none
    phrase := "parágrafo único do art. 44"
    detail := "Cites 'parágrafo único' (art44/paru), but article now has numbered '§ 1º' (art44/par1)"
    quote := "A multa prevista no parágrafo único do art. 44 e no § 2º do art. 60 deste Código aplica-se independentemente de cominação na parte especial."
  }

theorem fault_074_45d66d6240fc_holds : fault_074_45d66d6240fc.holds = true := by decide

def fault_075_e997a70f235f : Fault :=
  { cid := "e997a70f235f"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.DL2848_1940.art147_A, path := "par1/incII", idx := some 2 }
    targetArt := BrLaw.Norms.DL2848_1940.art121
    targetSub := "par2-A"
    witnessIdx := some 14
    witnessSub := "par2-A"
    dupCount := none
    phrase := "§ 2º-A do art. 121"
    detail := "Cites 'dl2848_1940:art121/par2-A' whose status is 'revogado'"
    quote := "contra mulher por razões da condição de sexo feminino, nos termos do § 2º-A do art. 121 deste Código;"
  }

theorem fault_075_e997a70f235f_holds : fault_075_e997a70f235f.holds = true := by decide

def fault_076_cf76dcd7eec1 : Fault :=
  { cid := "cf76dcd7eec1"
    kind := .danglingRef
    citing := { art := BrLaw.Norms.DL3689_1941.art131, path := "incII", idx := some 1 }
    targetArt := BrLaw.Norms.DL2848_1940.art74
    targetSub := "incII"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 74, II"
    detail := "Cites 'dl2848_1940:art74/incII' which does not exist (nearest existing: 'art74')"
    quote := "se o terceiro, a quem tiverem sido transferidos os bens, prestar caução que assegure a aplicação do disposto no art. 74, II, b, segunda parte, do Código Penal;"
  }

theorem fault_076_cf76dcd7eec1_holds : fault_076_cf76dcd7eec1.holds = true := by decide

def fault_077_1ae5071391ea : Fault :=
  { cid := "1ae5071391ea"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.DL3689_1941.art211, path := "paru", idx := some 0 }
    targetArt := BrLaw.Norms.DL3689_1941.art538
    targetSub := "par2"
    witnessIdx := some 1
    witnessSub := "par2"
    dupCount := none
    phrase := "art. 538, § 2º"
    detail := "Cites 'dl3689_1941:art538/par2' whose status is 'revogado'"
    quote := "Tendo o depoimento sido prestado em plenário de julgamento, o juiz, no caso de proferir decisão na audiência (art. 538, § 2º), o tribunal (art. 561), ou o conselho de sentença, após a votação dos ques"
  }

theorem fault_077_1ae5071391ea_holds : fault_077_1ae5071391ea.holds = true := by decide

def fault_078_af2b753f9cd0 : Fault :=
  { cid := "af2b753f9cd0"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.DL3689_1941.art211, path := "paru", idx := some 0 }
    targetArt := BrLaw.Norms.DL3689_1941.art561
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 561"
    detail := "Cites 'dl3689_1941:art561' whose status is 'revogado'"
    quote := "Tendo o depoimento sido prestado em plenário de julgamento, o juiz, no caso de proferir decisão na audiência (art. 538, § 2º), o tribunal (art. 561), ou o conselho de sentença, após a votação dos ques"
  }

theorem fault_078_af2b753f9cd0_holds : fault_078_af2b753f9cd0.holds = true := by decide

def fault_079_d64a3fbba42f : Fault :=
  { cid := "d64a3fbba42f"
    kind := .parUnicoVsPar1
    citing := { art := BrLaw.Norms.DL3689_1941.art282, path := "par4", idx := some 5 }
    targetArt := BrLaw.Norms.DL3689_1941.art312
    targetSub := "paru"
    witnessIdx := some 0
    witnessSub := "par1"
    dupCount := none
    phrase := "parágrafo único do art. 312"
    detail := "Cites 'parágrafo único' (art312/paru), but article now has numbered '§ 1º' (art312/par1)"
    quote := "No caso de descumprimento de qualquer das obrigações impostas, o juiz, mediante requerimento do Ministério Público, de seu assistente ou do querelante, poderá substituir a medida, impor outra em cumul"
  }

theorem fault_079_d64a3fbba42f_holds : fault_079_d64a3fbba42f.holds = true := by decide

def fault_080_fb96603acdba : Fault :=
  { cid := "fb96603acdba"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.DL3689_1941.art362, path := "", idx := none }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 5.869, de 11 de janeiro de 1973"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "Verificando que o réu se oculta para não ser citado, o oficial de justiça certificará a ocorrência e procederá à citação com hora certa, na forma estabelecida nos arts. 227 a 229 da Lei nº 5.869, de 1"
  }

theorem fault_080_fb96603acdba_holds : fault_080_fb96603acdba.holds = true := by decide

def fault_081_4a8608725156 : Fault :=
  { cid := "4a8608725156"
    kind := .danglingRef
    citing := { art := BrLaw.Norms.DL3689_1941.art387, path := "incVI", idx := some 5 }
    targetArt := BrLaw.Norms.DL2848_1940.art73
    targetSub := "par1"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 73, § 1º"
    detail := "Cites 'dl2848_1940:art73/par1' which does not exist (nearest existing: 'art73')"
    quote := "determinará se a sentença deverá ser publicada na íntegra ou em resumo e designará o jornal em que será feita a publicação (art. 73, § 1º, do Código Penal)."
  }

theorem fault_081_4a8608725156_holds : fault_081_4a8608725156.holds = true := by decide

def fault_082_928c948d4190 : Fault :=
  { cid := "928c948d4190"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.DL3689_1941.art394, path := "par4", idx := some 6 }
    targetArt := BrLaw.Norms.DL3689_1941.art398
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 395 a 398"
    detail := "Cites 'dl3689_1941:art398' whose status is 'revogado'"
    quote := "As disposições dos arts. 395 a 398 deste Código aplicam-se a todos os procedimentos penais de primeiro grau, ainda que não regulados neste Código."
  }

theorem fault_082_928c948d4190_holds : fault_082_928c948d4190.holds = true := by decide

def fault_083_cd27f2670991 : Fault :=
  { cid := "cd27f2670991"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.DL3689_1941.art571, path := "incII", idx := some 1 }
    targetArt := BrLaw.Norms.DL3689_1941.art500
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 500"
    detail := "Cites 'dl3689_1941:art500' whose status is 'revogado'"
    quote := "as da instrução criminal dos processos de competência do juiz singular e dos processos especiais, salvo os dos Capítulos V e VII do Título II do Livro II, nos prazos a que se refere o art. 500;"
  }

theorem fault_083_cd27f2670991_holds : fault_083_cd27f2670991.holds = true := by decide

def fault_084_b852943e6ec7 : Fault :=
  { cid := "b852943e6ec7"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.DL3689_1941.art571, path := "incIII", idx := some 2 }
    targetArt := BrLaw.Norms.DL3689_1941.art537
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 537"
    detail := "Cites 'dl3689_1941:art537' whose status is 'revogado'"
    quote := "as do processo sumário, no prazo a que se refere o art. 537, ou, se verificadas depois desse prazo, logo depois de aberta a audiência e apregoadas as partes;"
  }

theorem fault_084_b852943e6ec7_holds : fault_084_b852943e6ec7.holds = true := by decide

def fault_085_ee75d5bc9f13 : Fault :=
  { cid := "ee75d5bc9f13"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.DL3689_1941.art571, path := "incVI", idx := some 5 }
    targetArt := BrLaw.Norms.DL3689_1941.art500
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 500"
    detail := "Cites 'dl3689_1941:art500' whose status is 'revogado'"
    quote := "as de instrução criminal dos processos de competência do Supremo Tribunal Federal e dos Tribunais de Apelação, nos prazos a que se refere o art. 500;"
  }

theorem fault_085_ee75d5bc9f13_holds : fault_085_ee75d5bc9f13.holds = true := by decide

def fault_086_35ea20e25bda : Fault :=
  { cid := "35ea20e25bda"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.DL3689_1941.art597, path := "", idx := none }
    targetArt := BrLaw.Norms.DL3689_1941.art393
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 393"
    detail := "Cites 'dl3689_1941:art393' whose status is 'revogado'"
    quote := "A apelação de sentença condenatória terá efeito suspensivo, salvo o disposto no art. 393, a aplicação provisória de interdições de direitos e de medidas de segurança (arts. 374 e 378), e o caso de sus"
  }

theorem fault_086_35ea20e25bda_holds : fault_086_35ea20e25bda.holds = true := by decide

def fault_087_1339aa68eac1 : Fault :=
  { cid := "1339aa68eac1"
    kind := .parUnicoVsPar1
    citing := { art := BrLaw.Norms.DL3689_1941.art625, path := "par3", idx := some 2 }
    targetArt := BrLaw.Norms.DL3689_1941.art624
    targetSub := "paru"
    witnessIdx := some 2
    witnessSub := "par1"
    dupCount := none
    phrase := "art. 624, parágrafo único"
    detail := "Cites 'parágrafo único' (art624/paru), but article now has numbered '§ 1º' (art624/par1)"
    quote := "Se o relator julgar insuficientemente instruído o pedido e inconveniente ao interesse da justiça que se apensem os autos originais, indeferi-lo-á in limine, dando recurso para as câmaras reunidas ou p"
  }

theorem fault_087_1339aa68eac1_holds : fault_087_1339aa68eac1.holds = true := by decide

def fault_088_6dbfdae0ff80 : Fault :=
  { cid := "6dbfdae0ff80"
    kind := .parUnicoVsPar1
    citing := { art := BrLaw.Norms.DL3689_1941.art660, path := "par6", idx := some 5 }
    targetArt := BrLaw.Norms.DL3689_1941.art289
    targetSub := "paru"
    witnessIdx := some 0
    witnessSub := "par1"
    dupCount := none
    phrase := "art. 289, parágrafo único"
    detail := "Cites 'parágrafo único' (art289/paru), but article now has numbered '§ 1º' (art289/par1)"
    quote := "Quando o paciente estiver preso em lugar que não seja o da sede do juízo ou do tribunal que conceder a ordem, o alvará de soltura será expedido pelo telégrafo, se houver, observadas as formalidades es"
  }

theorem fault_088_6dbfdae0ff80_holds : fault_088_6dbfdae0ff80.holds = true := by decide

def fault_089_b9b93e2521dc : Fault :=
  { cid := "b9b93e2521dc"
    kind := .parUnicoVsPar1
    citing := { art := BrLaw.Norms.DL3689_1941.art665, path := "paru", idx := some 0 }
    targetArt := BrLaw.Norms.DL3689_1941.art289
    targetSub := "paru"
    witnessIdx := some 0
    witnessSub := "par1"
    dupCount := none
    phrase := "art. 289, parágrafo único"
    detail := "Cites 'parágrafo único' (art289/paru), but article now has numbered '§ 1º' (art289/par1)"
    quote := "A ordem transmitida por telegrama obedecerá ao disposto no art. 289, parágrafo único, in fine."
  }

theorem fault_089_b9b93e2521dc_holds : fault_089_b9b93e2521dc.holds = true := by decide

def fault_090_37e3d35221dd : Fault :=
  { cid := "37e3d35221dd"
    kind := .danglingRef
    citing := { art := BrLaw.Norms.DL3689_1941.art688, path := "par1", idx := some 5 }
    targetArt := BrLaw.Norms.DL2848_1940.art37
    targetSub := "par3"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 37, § 3º"
    detail := "Cites 'dl2848_1940:art37/par3' which does not exist (nearest existing: 'art37')"
    quote := "O desconto, nos casos das letras b e c, será feito mediante ordem ao empregador, à repartição competente ou à administração da entidade paraestatal, e, antes de fixá-lo, o juiz requisitará informações"
  }

theorem fault_090_37e3d35221dd_holds : fault_090_37e3d35221dd.holds = true := by decide

def fault_091_4ef27b22bc02 : Fault :=
  { cid := "4ef27b22bc02"
    kind := .danglingRef
    citing := { art := BrLaw.Norms.DL3689_1941.art760, path := "", idx := none }
    targetArt := BrLaw.Norms.DL2848_1940.art78
    targetSub := "par3"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "§ 3º do art. 78"
    detail := "Cites 'dl2848_1940:art78/par3' which does not exist (nearest existing: 'art78')"
    quote := "Para a verificação da periculosidade, no caso do § 3º do art. 78 do Código Penal, observar-se-á o disposto no art. 757, no que for aplicável."
  }

theorem fault_091_4ef27b22bc02_holds : fault_091_4ef27b22bc02.holds = true := by decide

def fault_092_3f65437e5227 : Fault :=
  { cid := "3f65437e5227"
    kind := .danglingRef
    citing := { art := BrLaw.Norms.DL3689_1941.art761, path := "", idx := none }
    targetArt := BrLaw.Norms.DL2848_1940.art84
    targetSub := "par2"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 84, § 2º"
    detail := "Cites 'dl2848_1940:art84/par2' which does not exist (nearest existing: 'art84')"
    quote := "Para a providência determinada no art. 84, § 2º, do Código Penal, se as sentenças forem proferidas por juízes diferentes, será competente o juiz que tiver sentenciado por último ou a autoridade de jur"
  }

theorem fault_092_3f65437e5227_holds : fault_092_3f65437e5227.holds = true := by decide

def fault_093_1c7d62adc145 : Fault :=
  { cid := "1c7d62adc145"
    kind := .danglingRef
    citing := { art := BrLaw.Norms.DL3689_1941.art764, path := "", idx := none }
    targetArt := BrLaw.Norms.DL2848_1940.art88
    targetSub := "par1/incIII"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 88, § 1º, III"
    detail := "Cites 'dl2848_1940:art88/par1/incIII' which does not exist (nearest existing: 'art88')"
    quote := "O trabalho nos estabelecimentos referidos no art. 88, § 1º, III, do Código Penal, será educativo e remunerado, de modo que assegure ao internado meios de subsistência, quando cessar a internação."
  }

theorem fault_093_1c7d62adc145_holds : fault_093_1c7d62adc145.holds = true := by decide

def fault_094_f9d1285d1652 : Fault :=
  { cid := "f9d1285d1652"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei5172_1966.art74, path := "incIII", idx := some 2 }
    targetArt := BrLaw.Norms.Lei5172_1966.art52
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 52"
    detail := "Cites 'lei5172_1966:art52' whose status is 'revogado'"
    quote := "a circulação, como definida no art. 52;"
  }

theorem fault_094_f9d1285d1652_holds : fault_094_f9d1285d1652.holds = true := by decide

def fault_095_e587e76d038d : Fault :=
  { cid := "e587e76d038d"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei5172_1966.art91, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei5172_1966.art86
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 86"
    detail := "Cites 'lei5172_1966:art86' whose status is 'revogado'"
    quote := "Do Fundo de Participação dos Municípios a que se refere o art. 86, serão atribuídos: (“Caput” com redação dada pelo Ato Complementar nº 35, de 28/2/1967)"
  }

theorem fault_095_e587e76d038d_holds : fault_095_e587e76d038d.holds = true := by decide

def fault_096_e22971bf5b5d : Fault :=
  { cid := "e22971bf5b5d"
    kind := .danglingRef
    citing := { art := BrLaw.Norms.Lei5172_1966.art97, path := "incIII", idx := some 2 }
    targetArt := BrLaw.Norms.Lei5172_1966.art52
    targetSub := "par3/incI"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "inciso I do § 3º do art. 52"
    detail := "Cites 'lei5172_1966:art52/par3/incI' which does not exist (nearest existing: 'art52')"
    quote := "a definição do fato gerador da obrigação tributária principal, ressalvado o disposto no inciso I do § 3º do art. 52, e do seu sujeito passivo;"
  }

theorem fault_096_e22971bf5b5d_holds : fault_096_e22971bf5b5d.holds = true := by decide

def fault_097_25d965bd1930 : Fault :=
  { cid := "25d965bd1930"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei5172_1966.art213, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei5172_1966.art52
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 52"
    detail := "Cites 'lei5172_1966:art52' whose status is 'revogado'"
    quote := "Os Estados pertencentes a uma mesma região geoeconômica celebrarão entre si convênios para o estabelecimento de alíquota uniforme para o imposto a que se refere o art. 52."
  }

theorem fault_097_25d965bd1930_holds : fault_097_25d965bd1930.holds = true := by decide

def fault_098_5f225cb20ca7 : Fault :=
  { cid := "5f225cb20ca7"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei5172_1966.art213, path := "paru", idx := some 0 }
    targetArt := BrLaw.Norms.Lei5172_1966.art60
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 60"
    detail := "Cites 'lei5172_1966:art60' whose status is 'revogado'"
    quote := "Os Municípios de um mesmo Estado procederão igualmente, no que se refere à fixação da alíquota de que trata o art. 60."
  }

theorem fault_098_5f225cb20ca7_holds : fault_098_5f225cb20ca7.holds = true := by decide

def fault_099_e1ed44dcd43a : Fault :=
  { cid := "e1ed44dcd43a"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei5172_1966.art215, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei5172_1966.art52
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 52"
    detail := "Cites 'lei5172_1966:art52' whose status is 'revogado'"
    quote := "A lei estadual pode autorizar o Poder Executivo a reajustar, no exercício de 1967, a alíquota de imposto a que se refere o art. 52, dentro de limites e segundo critérios por ela estabelecidos."
  }

theorem fault_099_e1ed44dcd43a_holds : fault_099_e1ed44dcd43a.holds = true := by decide

def fault_100_f9b9f374f87a : Fault :=
  { cid := "f9b9f374f87a"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.DL5452_1943.art413, path := "paru", idx := some 2 }
    targetArt := BrLaw.Norms.DL5452_1943.art375
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 375"
    detail := "Cites 'dl5452_1943:art375' whose status is 'revogado'"
    quote := "Aplica-se à prorrogação do trabalho do menor o disposto no art. 375, no parágrafo único do art. 376, no art. 378 e no art. 384 desta Consolidação."
  }

theorem fault_100_f9b9f374f87a_holds : fault_100_f9b9f374f87a.holds = true := by decide

def fault_101_ea525ed0ba38 : Fault :=
  { cid := "ea525ed0ba38"
    kind := .danglingRef
    citing := { art := BrLaw.Norms.DL5452_1943.art413, path := "paru", idx := some 2 }
    targetArt := BrLaw.Norms.DL5452_1943.art376
    targetSub := "paru"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "parágrafo único do art. 376"
    detail := "Cites 'dl5452_1943:art376/paru' which does not exist (nearest existing: 'art376')"
    quote := "Aplica-se à prorrogação do trabalho do menor o disposto no art. 375, no parágrafo único do art. 376, no art. 378 e no art. 384 desta Consolidação."
  }

theorem fault_101_ea525ed0ba38_holds : fault_101_ea525ed0ba38.holds = true := by decide

def fault_102_a93b5fb6db13 : Fault :=
  { cid := "a93b5fb6db13"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.DL5452_1943.art413, path := "paru", idx := some 2 }
    targetArt := BrLaw.Norms.DL5452_1943.art378
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 378"
    detail := "Cites 'dl5452_1943:art378' whose status is 'revogado'"
    quote := "Aplica-se à prorrogação do trabalho do menor o disposto no art. 375, no parágrafo único do art. 376, no art. 378 e no art. 384 desta Consolidação."
  }

theorem fault_102_a93b5fb6db13_holds : fault_102_a93b5fb6db13.holds = true := by decide

def fault_103_9f40fae3b2f5 : Fault :=
  { cid := "9f40fae3b2f5"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.DL5452_1943.art413, path := "paru", idx := some 2 }
    targetArt := BrLaw.Norms.DL5452_1943.art384
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 384"
    detail := "Cites 'dl5452_1943:art384' whose status is 'revogado'"
    quote := "Aplica-se à prorrogação do trabalho do menor o disposto no art. 375, no parágrafo único do art. 376, no art. 378 e no art. 384 desta Consolidação."
  }

theorem fault_103_9f40fae3b2f5_holds : fault_103_9f40fae3b2f5.holds = true := by decide

def fault_104_cce2e13510da : Fault :=
  { cid := "cce2e13510da"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.DL5452_1943.art416, path := "", idx := none }
    targetArt := BrLaw.Norms.DL5452_1943.art422
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 422"
    detail := "Cites 'dl5452_1943:art422' whose status is 'revogado'"
    quote := "Os menores de 18 anos só poderão ser admitidos, como empregados, nas empresas ou estabelecimentos de fins econômicos e naqueles que lhes forem equiparados, quando possuidores da carteira a que se refe"
  }

theorem fault_104_cce2e13510da_holds : fault_104_cce2e13510da.holds = true := by decide

def fault_105_5d3b38521d90 : Fault :=
  { cid := "5d3b38521d90"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.DL5452_1943.art555, path := "ali_b", idx := some 1 }
    targetArt := BrLaw.Norms.DL5452_1943.art536
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 536"
    detail := "Cites 'dl5452_1943:art536' whose status is 'revogado'"
    quote := "que se recusar ao cumprimento de ato do Presidente da República, no uso da faculdade conferida pelo art. 536;"
  }

theorem fault_105_5d3b38521d90_holds : fault_105_5d3b38521d90.holds = true := by decide

def fault_106_f9a22f6821ac : Fault :=
  { cid := "f9a22f6821ac"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.DL5452_1943.art688, path := "", idx := none }
    targetArt := BrLaw.Norms.DL5452_1943.art686
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 686"
    detail := "Cites 'dl5452_1943:art686' whose status is 'revogado'"
    quote := "Aos juízes representantes classistas dos Tribunais Regionais aplicam-se as disposições do art. 663, sendo a nova escolha feita dentre os nomes constantes das listas a que se refere art. 685, ou na for"
  }

theorem fault_106_f9a22f6821ac_holds : fault_106_f9a22f6821ac.holds = true := by decide

def fault_107_53036bb89730 : Fault :=
  { cid := "53036bb89730"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.DL5452_1943.art702, path := "par1", idx := some 15 }
    targetArt := BrLaw.Norms.DL5452_1943.art902
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 902"
    detail := "Cites 'dl5452_1943:art902' whose status is 'revogado'"
    quote := "Quando adotada pela maioria de dois terços dos juízes do Tribunal Pleno, a decisão proferida nos embargos de que trata o inciso II, alínea “c” deste artigo, terá força de prejulgado, nos termos dos §§"
  }

theorem fault_107_53036bb89730_holds : fault_107_53036bb89730.holds = true := by decide

def fault_108_360cb3b47c9b : Fault :=
  { cid := "360cb3b47c9b"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.DL5452_1943.art836, path := "", idx := none }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 5.869, de 11 de janeiro de 1973"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "É vedado aos órgãos da Justiça do Trabalho conhecer de questões já decididas, excetuados os casos expressamente previstos neste Título e a ação rescisória, que será admitida na forma do disposto no Ca"
  }

theorem fault_108_360cb3b47c9b_holds : fault_108_360cb3b47c9b.holds = true := by decide

def fault_109_cf0199d4f994 : Fault :=
  { cid := "cf0199d4f994"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.DL5452_1943.art896_B, path := "", idx := none }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei no 5.869, de 11 de janeiro de 1973"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "Aplicam-se ao recurso de revista, no que couber, as normas da Lei no 5.869, de 11 de janeiro de 1973 (Código de Processo Civil), relativas ao julgamento dos recursos extraordinário e especial repetiti"
  }

theorem fault_109_cf0199d4f994_holds : fault_109_cf0199d4f994.holds = true := by decide

def fault_110_468c853b7371 : Fault :=
  { cid := "468c853b7371"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.DL5452_1943.art896_C, path := "par8", idx := some 7 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 5.869, de 11 de janeiro de 1973"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "O relator poderá admitir manifestação de pessoa, órgão ou entidade com interesse na controvérsia, inclusive como assistente simples, na forma da Lei nº 5.869, de 11 de janeiro de 1973 (Código de Proce"
  }

theorem fault_110_468c853b7371_holds : fault_110_468c853b7371.holds = true := by decide

def fault_111_2c11bba3b74a : Fault :=
  { cid := "2c11bba3b74a"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.DL5452_1943.art896_C, path := "par14", idx := some 15 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 543-B"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "Aos recursos extraordinários interpostos perante o Tribunal Superior do Trabalho será aplicado o procedimento previsto no art. 543-B da Lei nº 5.869, de 11 de janeiro de 1973 (Código de Processo Civil"
  }

theorem fault_111_2c11bba3b74a_holds : fault_111_2c11bba3b74a.holds = true := by decide

def fault_112_dcdc08c2208c : Fault :=
  { cid := "dcdc08c2208c"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.DL5452_1943.art896_C, path := "par14", idx := some 15 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "§ 1º do art. 543-B"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "Aos recursos extraordinários interpostos perante o Tribunal Superior do Trabalho será aplicado o procedimento previsto no art. 543-B da Lei nº 5.869, de 11 de janeiro de 1973 (Código de Processo Civil"
  }

theorem fault_112_dcdc08c2208c_holds : fault_112_dcdc08c2208c.holds = true := by decide

def fault_113_e96fb1d9949c : Fault :=
  { cid := "e96fb1d9949c"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.DL5452_1943.art896_C, path := "par14", idx := some 15 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 5.869, de 11 de janeiro de 1973"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "Aos recursos extraordinários interpostos perante o Tribunal Superior do Trabalho será aplicado o procedimento previsto no art. 543-B da Lei nº 5.869, de 11 de janeiro de 1973 (Código de Processo Civil"
  }

theorem fault_113_e96fb1d9949c_holds : fault_113_e96fb1d9949c.holds = true := by decide

def fault_114_88db23ace1e2 : Fault :=
  { cid := "88db23ace1e2"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei8078_1990.art43, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei8078_1990.art86
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 86"
    detail := "Cites 'lei8078_1990:art86' whose status is 'vetado'"
    quote := "O consumidor, sem prejuízo do disposto no art. 86, terá acesso às informações existentes em cadastros, fichas, registros e dados pessoais e de consumo arquivados sobre ele, bem como sobre as suas resp"
  }

theorem fault_114_88db23ace1e2_holds : fault_114_88db23ace1e2.holds = true := by decide

def fault_115_b60eb0fbfe93 : Fault :=
  { cid := "b60eb0fbfe93"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei8078_1990.art103, path := "par3", idx := some 5 }
    targetArt := BrLaw.Norms.Lei8078_1990.art96
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 96 a 99"
    detail := "Cites 'lei8078_1990:art96' whose status is 'vetado'"
    quote := "Os efeitos da coisa julgada de que cuida o art. 16, combinado com o art. 13 da Lei nº 7.347, de 24 de julho de 1985, não prejudicarão as ações de indenização por danos pessoalmente sofridos, propostas"
  }

theorem fault_115_b60eb0fbfe93_holds : fault_115_b60eb0fbfe93.holds = true := by decide

def fault_116_beb24b674ffc : Fault :=
  { cid := "beb24b674ffc"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9503_1997.art20, path := "incXI", idx := some 10 }
    targetArt := BrLaw.Norms.Lei9503_1997.art66
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 66"
    detail := "Cites 'lei9503_1997:art66' whose status is 'vetado'"
    quote := "fiscalizar o nível de emissão de poluentes e ruído produzidos pelos veículos automotores ou pela sua carga, de acordo com o estabelecido no art. 66, além de dar apoio, quando solicitado, às ações espe"
  }

theorem fault_116_beb24b674ffc_holds : fault_116_beb24b674ffc.holds = true := by decide

def fault_117_e84f981a9bb3 : Fault :=
  { cid := "e84f981a9bb3"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9503_1997.art21, path := "incXIII", idx := some 12 }
    targetArt := BrLaw.Norms.Lei9503_1997.art66
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 66"
    detail := "Cites 'lei9503_1997:art66' whose status is 'vetado'"
    quote := "fiscalizar o nível de emissão de poluentes e ruído produzidos pelos veículos automotores ou pela sua carga, de acordo com o estabelecido no art. 66, além de dar apoio às ações específicas dos órgãos a"
  }

theorem fault_117_e84f981a9bb3_holds : fault_117_e84f981a9bb3.holds = true := by decide

def fault_118_cfe5cfe12dc5 : Fault :=
  { cid := "cfe5cfe12dc5"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9503_1997.art22, path := "incXV", idx := some 14 }
    targetArt := BrLaw.Norms.Lei9503_1997.art66
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 66"
    detail := "Cites 'lei9503_1997:art66' whose status is 'vetado'"
    quote := "fiscalizar o nível de emissão de poluentes e ruído produzidos pelos veículos automotores ou pela sua carga, de acordo com o estabelecido no art. 66, além de dar apoio, quando solicitado, às ações espe"
  }

theorem fault_118_cfe5cfe12dc5_holds : fault_118_cfe5cfe12dc5.holds = true := by decide

def fault_119_1b658b24e5d8 : Fault :=
  { cid := "1b658b24e5d8"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9503_1997.art24, path := "incXX", idx := some 19 }
    targetArt := BrLaw.Norms.Lei9503_1997.art66
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 66"
    detail := "Cites 'lei9503_1997:art66' whose status is 'vetado'"
    quote := "fiscalizar o nível de emissão de poluentes e ruído produzidos pelos veículos automotores ou pela sua carga, de acordo com o estabelecido no art. 66, além de dar apoio às ações específicas de órgão amb"
  }

theorem fault_119_1b658b24e5d8_holds : fault_119_1b658b24e5d8.holds = true := by decide

def fault_120_8e7aad97470d : Fault :=
  { cid := "8e7aad97470d"
    kind := .parUnicoVsPar1
    citing := { art := BrLaw.Norms.Lei9503_1997.art129_B, path := "paru", idx := some 0 }
    targetArt := BrLaw.Norms.Lei14133_2021.art79
    targetSub := "paru/incIII"
    witnessIdx := some 7
    witnessSub := "par1/incIII"
    dupCount := none
    phrase := "inciso III do parágrafo único do art. 79"
    detail := "Cites 'parágrafo único' (art79/paru/incIII), but article now has numbered '§ 1º' (art79/par1/incIII)"
    quote := "O registro previsto no caput deste artigo será executado por empresas registradoras de contrato especializadas, na modalidade de credenciamento pelos órgãos executivos de trânsito dos Estados e do Dis"
  }

theorem fault_120_8e7aad97470d_holds : fault_120_8e7aad97470d.holds = true := by decide

def fault_121_05db640cfac2 : Fault :=
  { cid := "05db640cfac2"
    kind := .danglingRef
    citing := { art := BrLaw.Norms.Lei9503_1997.art255, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei9503_1997.art59
    targetSub := "paru"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "parágrafo único do art. 59"
    detail := "Cites 'lei9503_1997:art59/paru' which does not exist (nearest existing: 'art59')"
    quote := "Conduzir bicicleta em passeios onde não seja permitida a circulação desta, ou de forma agressiva, em desacordo com o disposto no parágrafo único do art. 59:"
  }

theorem fault_121_05db640cfac2_holds : fault_121_05db640cfac2.holds = true := by decide

def fault_122_d0b07807f625 : Fault :=
  { cid := "d0b07807f625"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9503_1997.art257, path := "par9", idx := some 8 }
    targetArt := BrLaw.Norms.Lei9503_1997.art258
    targetSub := "par3"
    witnessIdx := some 6
    witnessSub := "par3"
    dupCount := none
    phrase := "§ 3º do art. 258"
    detail := "Cites 'lei9503_1997:art258/par3' whose status is 'vetado'"
    quote := "O fato de o infrator ser pessoa jurídica não o exime do disposto no § 3º do art. 258 e no art. 259."
  }

theorem fault_122_d0b07807f625_holds : fault_122_d0b07807f625.holds = true := by decide

def fault_123_52989637f9a8 : Fault :=
  { cid := "52989637f9a8"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9503_1997.art259, path := "par4/incII", idx := some 9 }
    targetArt := BrLaw.Norms.Lei9503_1997.art233_A
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 232, 233, 233-A, 240 e 241"
    detail := "Cites 'lei9503_1997:art233-A' whose status is 'vetado'"
    quote := "previstas no art. 221, nos incisos VII e XXI do art. 230 e nos arts. 232, 233, 233-A, 240 e 241 deste Código, sem prejuízo da aplicação das penalidades e medidas administrativas cabíveis;"
  }

theorem fault_123_52989637f9a8_holds : fault_123_52989637f9a8.holds = true := by decide

def fault_124_b4017c601750 : Fault :=
  { cid := "b4017c601750"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9503_1997.art282, path := "par3", idx := some 2 }
    targetArt := BrLaw.Norms.Lei9503_1997.art259
    targetSub := "par1"
    witnessIdx := some 4
    witnessSub := "par1"
    dupCount := none
    phrase := "§ 1º do art. 259"
    detail := "Cites 'lei9503_1997:art259/par1' whose status is 'vetado'"
    quote := "Sempre que a penalidade de multa for imposta a condutor, à exceção daquela de que trata o § 1º do art. 259, a notificação será encaminhada ao proprietário do veículo, responsável pelo seu pagamento."
  }

theorem fault_124_b4017c601750_holds : fault_124_b4017c601750.holds = true := by decide

def fault_125_8b38374e1812 : Fault :=
  { cid := "8b38374e1812"
    kind := .parUnicoVsPar1
    citing := { art := BrLaw.Norms.Lei9503_1997.art286, path := "par1", idx := some 0 }
    targetArt := BrLaw.Norms.Lei9503_1997.art284
    targetSub := "paru"
    witnessIdx := some 0
    witnessSub := "par1"
    dupCount := none
    phrase := "parágrafo único do art. 284"
    detail := "Cites 'parágrafo único' (art284/paru), but article now has numbered '§ 1º' (art284/par1)"
    quote := "No caso de não provimento do recurso, aplicar-se-á o estabelecido no parágrafo único do art. 284."
  }

theorem fault_125_8b38374e1812_holds : fault_125_8b38374e1812.holds = true := by decide

def fault_126_97eb1dcf979a : Fault :=
  { cid := "97eb1dcf979a"
    kind := .parUnicoVsPar1
    citing := { art := BrLaw.Norms.Lei9503_1997.art316, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei9503_1997.art281
    targetSub := "paru/incII"
    witnessIdx := some 2
    witnessSub := "par1/incII"
    dupCount := none
    phrase := "inciso II do parágrafo único do art. 281"
    detail := "Cites 'parágrafo único' (art281/paru/incII), but article now has numbered '§ 1º' (art281/par1/incII)"
    quote := "O prazo de notificação previsto no inciso II do parágrafo único do art. 281 só entrará em vigor após duzentos e quarenta dias contados da publicação desta Lei."
  }

theorem fault_126_97eb1dcf979a_holds : fault_126_97eb1dcf979a.holds = true := by decide

def fault_127_f554850ceaad : Fault :=
  { cid := "f554850ceaad"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9503_1997.art319, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei9503_1997.art92
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 92"
    detail := "Cites 'lei9503_1997:art92' whose status is 'vetado'"
    quote := "Enquanto não forem baixadas novas normas pelo CONTRAN, continua em vigor o disposto no art. 92 do Regulamento do Código Nacional de Trânsito - Decreto nº 62.127, de 16 de janeiro de 1968."
  }

theorem fault_127_f554850ceaad_holds : fault_127_f554850ceaad.holds = true := by decide

def fault_128_345ad74782f4 : Fault :=
  { cid := "345ad74782f4"
    kind := .parUnicoVsPar1
    citing := { art := BrLaw.Norms.Lei9503_1997.art328, path := "par12", idx := some 19 }
    targetArt := BrLaw.Norms.Lei9503_1997.art320
    targetSub := "paru"
    witnessIdx := some 0
    witnessSub := "par1"
    dupCount := none
    phrase := "parágrafo único do art. 320"
    detail := "Cites 'parágrafo único' (art320/paru), but article now has numbered '§ 1º' (art320/par1)"
    quote := "Quitados os débitos, o saldo remanescente será depositado em conta específica do órgão responsável pela realização do leilão e ficará à disposição do antigo proprietário, devendo ser expedida notifica"
  }

theorem fault_128_345ad74782f4_holds : fault_128_345ad74782f4.holds = true := by decide

def fault_129_af970fb40ae8 : Fault :=
  { cid := "af970fb40ae8"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9503_1997.art333, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei9503_1997.art92
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 91 e 92"
    detail := "Cites 'lei9503_1997:art92' whose status is 'vetado'"
    quote := "O CONTRAN estabelecerá, em até cento e vinte dias após a nomeação de seus membros, as disposições previstas nos arts. 91 e 92, que terão de ser atendidas pelos órgãos e entidades executivos de trânsit"
  }

theorem fault_129_af970fb40ae8_holds : fault_129_af970fb40ae8.holds = true := by decide

def fault_130_492d61ddb334 : Fault :=
  { cid := "492d61ddb334"
    kind := .danglingRef
    citing := { art := BrLaw.Norms.Lei4737_1965.art116, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei4737_1965.art250
    targetSub := "par5"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 250, § 5º"
    detail := "Cites 'lei4737_1965:art250/par5' which does not exist (nearest existing: 'art250')"
    quote := "A Justiça Eleitoral fará ampla divulgação, através dos comunicados transmitidos em obediência ao disposto no art. 250, § 5º, pelo rádio e televisão, bem assim por meio de cartazes afixados em lugares "
  }

theorem fault_130_492d61ddb334_holds : fault_130_492d61ddb334.holds = true := by decide

def fault_131_f83a0e754614 : Fault :=
  { cid := "f83a0e754614"
    kind := .duplicateDesignation
    citing := { art := BrLaw.Norms.Lei12651_2012.art11_A, path := "par1/incV", idx := some 5 }
    targetArt := BrLaw.Norms.Lei12651_2012.art11_A
    targetSub := "par1/incV"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "V"
    detail := "2 provisions share exact designation path 'art11-A/par1/incV'"
    quote := "V - garantia da manutenção da qualidade da água e do solo, respeitadas as Áreas de Preservação Permanente; e || V - respeito às atividades tradicionais de sobrevivência das comunidades locais."
  }

theorem fault_131_f83a0e754614_holds : fault_131_f83a0e754614.holds = true := by decide

def fault_132_c39f5fc84204 : Fault :=
  { cid := "c39f5fc84204"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12651_2012.art2, path := "par1", idx := some 0 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "inciso II do art. 275"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "Na utilização e exploração da vegetação, as ações ou omissões contrárias às disposições desta Lei são consideradas uso irregular da propriedade, aplicando-se o procedimento sumário previsto no inciso "
  }

theorem fault_132_c39f5fc84204_holds : fault_132_c39f5fc84204.holds = true := by decide

def fault_133_48162a105ba0 : Fault :=
  { cid := "48162a105ba0"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12651_2012.art2, path := "par1", idx := some 0 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 5.869, de 11 de janeiro de 1973"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "Na utilização e exploração da vegetação, as ações ou omissões contrárias às disposições desta Lei são consideradas uso irregular da propriedade, aplicando-se o procedimento sumário previsto no inciso "
  }

theorem fault_133_48162a105ba0_holds : fault_133_48162a105ba0.holds = true := by decide

def fault_134_d1bc7e0692aa : Fault :=
  { cid := "d1bc7e0692aa"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12651_2012.art44, path := "par3", idx := some 6 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei4771_1965
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 44-B"
    detail := "Live provision cites repealed statute Código Florestal de 1965 (Lei 4.771/1965) (Lei nº 12.651/2012 (art. 83))"
    quote := "A Cota de Reserva Florestal - CRF emitida nos termos do art. 44-B da Lei nº 4.771, de 15 de setembro de 1965, passa a ser considerada, pelo efeito desta Lei, como Cota de Reserva Ambiental."
  }

theorem fault_134_d1bc7e0692aa_holds : fault_134_d1bc7e0692aa.holds = true := by decide

def fault_135_a872f879d398 : Fault :=
  { cid := "a872f879d398"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12651_2012.art44, path := "par3", idx := some 6 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei4771_1965
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 4.771, de 15 de setembro de 1965"
    detail := "Live provision cites repealed statute Código Florestal de 1965 (Lei 4.771/1965) (Lei nº 12.651/2012 (art. 83))"
    quote := "A Cota de Reserva Florestal - CRF emitida nos termos do art. 44-B da Lei nº 4.771, de 15 de setembro de 1965, passa a ser considerada, pelo efeito desta Lei, como Cota de Reserva Ambiental."
  }

theorem fault_135_a872f879d398_holds : fault_135_a872f879d398.holds = true := by decide

def fault_136_b32801ca80cd : Fault :=
  { cid := "b32801ca80cd"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12651_2012.art60, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei9605_1998.art59
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 59"
    detail := "Cites 'lei9605_1998:art59' whose status is 'vetado'"
    quote := "A assinatura de termo de compromisso para regularização de imóvel ou posse rural perante o órgão ambiental competente, mencionado no art. 59, suspenderá a punibilidade dos crimes previstos nos arts. 3"
  }

theorem fault_136_b32801ca80cd_holds : fault_136_b32801ca80cd.holds = true := by decide

def fault_137_be2c94437ec1 : Fault :=
  { cid := "be2c94437ec1"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.LC101_2000.art8, path := "", idx := none }
    targetArt := BrLaw.Norms.LC101_2000.art4
    targetSub := "incI/ali_c"
    witnessIdx := some 3
    witnessSub := "incI/ali_c"
    dupCount := none
    phrase := "alínea c do inciso I do art. 4º"
    detail := "Cites 'lc101_2000:art4/incI/ali_c' whose status is 'vetado'"
    quote := "Até trinta dias após a publicação dos orçamentos, nos termos em que dispuser a lei de diretrizes orçamentárias e observado o disposto na alínea c do inciso I do art. 4º, o Poder Executivo estabelecerá"
  }

theorem fault_137_be2c94437ec1_holds : fault_137_be2c94437ec1.holds = true := by decide

def fault_138_5d3f394cdb01 : Fault :=
  { cid := "5d3f394cdb01"
    kind := .parUnicoVsPar1
    citing := { art := BrLaw.Norms.LC101_2000.art48_A, path := "", idx := none }
    targetArt := BrLaw.Norms.LC101_2000.art48
    targetSub := "paru/incII"
    witnessIdx := some 2
    witnessSub := "par1/incII"
    dupCount := none
    phrase := "inciso II do parágrafo único do art. 48"
    detail := "Cites 'parágrafo único' (art48/paru/incII), but article now has numbered '§ 1º' (art48/par1/incII)"
    quote := "Para os fins a que se refere o inciso II do parágrafo único do art. 48, os entes da Federação disponibilizarão a qualquer pessoa física ou jurídica o acesso a informações referentes a:"
  }

theorem fault_138_5d3f394cdb01_holds : fault_138_5d3f394cdb01.holds = true := by decide

def fault_139_cbefb31392b5 : Fault :=
  { cid := "cbefb31392b5"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.LC101_2000.art53, path := "incIV", idx := some 3 }
    targetArt := BrLaw.Norms.LC101_2000.art4
    targetSub := "incII"
    witnessIdx := some 7
    witnessSub := "incII"
    dupCount := none
    phrase := "inciso II do art. 4º"
    detail := "Cites 'lc101_2000:art4/incII' whose status is 'vetado'"
    quote := "despesas com juros, na forma do inciso II do art. 4º;"
  }

theorem fault_139_cbefb31392b5_holds : fault_139_cbefb31392b5.holds = true := by decide

def fault_140_aa6e9989acb0 : Fault :=
  { cid := "aa6e9989acb0"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.LC101_2000.art55, path := "incI/ali_e", idx := some 5 }
    targetArt := BrLaw.Norms.LC101_2000.art4
    targetSub := "incII"
    witnessIdx := some 7
    witnessSub := "incII"
    dupCount := none
    phrase := "inciso II do art. 4º"
    detail := "Cites 'lc101_2000:art4/incII' whose status is 'vetado'"
    quote := "despesas de que trata o inciso II do art. 4º;"
  }

theorem fault_140_aa6e9989acb0_holds : fault_140_aa6e9989acb0.holds = true := by decide

def fault_141_a97d796e4212 : Fault :=
  { cid := "a97d796e4212"
    kind := .danglingRef
    citing := { art := BrLaw.Norms.LC101_2000.art55, path := "incIII/ali_b", idx := some 9 }
    targetArt := BrLaw.Norms.LC101_2000.art41
    targetSub := "incII"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "inciso II do art. 41"
    detail := "Cites 'lc101_2000:art41/incII' which does not exist (nearest existing: 'art41')"
    quote := "da inscrição em Restos a Pagar, das despesas: 1) liquidadas; 2) empenhadas e não liquidadas, inscritas por atenderem a uma das condições do inciso II do art. 41; 3) empenhadas e não liquidadas, inscri"
  }

theorem fault_141_a97d796e4212_holds : fault_141_a97d796e4212.holds = true := by decide

def fault_142_b2b20be2edd9 : Fault :=
  { cid := "b2b20be2edd9"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.LC101_2000.art59, path := "par1/incI", idx := some 7 }
    targetArt := BrLaw.Norms.LC101_2000.art4
    targetSub := "incII"
    witnessIdx := some 7
    witnessSub := "incII"
    dupCount := none
    phrase := "inciso II do art. 4º"
    detail := "Cites 'lc101_2000:art4/incII' whose status is 'vetado'"
    quote := "a possibilidade de ocorrência das situações previstas no inciso II do art. 4º e no art. 9º;"
  }

theorem fault_142_b2b20be2edd9_holds : fault_142_b2b20be2edd9.holds = true := by decide

def fault_143_ed5e68ff157a : Fault :=
  { cid := "ed5e68ff157a"
    kind := .parUnicoVsPar1
    citing := { art := BrLaw.Norms.LC101_2000.art73_B, path := "", idx := none }
    targetArt := BrLaw.Norms.LC101_2000.art48
    targetSub := "paru"
    witnessIdx := some 0
    witnessSub := "par1"
    dupCount := none
    phrase := "parágrafo único do art. 48"
    detail := "Cites 'parágrafo único' (art48/paru), but article now has numbered '§ 1º' (art48/par1)"
    quote := "Ficam estabelecidos os seguintes prazos para o cumprimento das determinações dispostas nos incisos II e III do parágrafo único do art. 48 e do art. 48-A:"
  }

theorem fault_143_ed5e68ff157a_holds : fault_143_ed5e68ff157a.holds = true := by decide

def fault_144_5937ba7526f8 : Fault :=
  { cid := "5937ba7526f8"
    kind := .parUnicoVsPar1
    citing := { art := BrLaw.Norms.LC101_2000.art73_C, path := "", idx := none }
    targetArt := BrLaw.Norms.LC101_2000.art48
    targetSub := "paru"
    witnessIdx := some 0
    witnessSub := "par1"
    dupCount := none
    phrase := "parágrafo único do art. 48"
    detail := "Cites 'parágrafo único' (art48/paru), but article now has numbered '§ 1º' (art48/par1)"
    quote := "O não atendimento, até o encerramento dos prazos previstos no art. 73-B, das determinações contidas nos incisos II e III do parágrafo único do art. 48 e no art. 48-A sujeita o ente à sanção prevista n"
  }

theorem fault_144_5937ba7526f8_holds : fault_144_5937ba7526f8.holds = true := by decide

def fault_145_9697dd610082 : Fault :=
  { cid := "9697dd610082"
    kind := .duplicateDesignation
    citing := { art := BrLaw.Norms.LC123_2006.art18, path := "par1", idx := some 0 }
    targetArt := BrLaw.Norms.LC123_2006.art18
    targetSub := "par1"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "§ 1º"
    detail := "2 provisions share exact designation path 'art18/par1'"
    quote := "§ 1º Para efeito de determinação da alíquota nominal, o sujeito passivo utilizará a receita bruta acumulada nos doze meses anteriores ao do período de || § 1ºA. A alíquota efetiva é o resultado de: RB"
  }

theorem fault_145_9697dd610082_holds : fault_145_9697dd610082.holds = true := by decide

def fault_146_85e70db8cfee : Fault :=
  { cid := "85e70db8cfee"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.LC123_2006.art31, path := "incI", idx := some 0 }
    targetArt := BrLaw.Norms.LC123_2006.art31
    targetSub := "par4"
    witnessIdx := some 12
    witnessSub := "par4"
    dupCount := none
    phrase := "§ 4º deste artigo"
    detail := "Cites 'lc123_2006:art31/par4' whose status is 'revogado'"
    quote := "na hipótese do inciso I do caput do art. 30 desta Lei Complementar, a partir de 1º de janeiro do ano-calendário subsequente, ressalvado o disposto no § 4º deste artigo;"
  }

theorem fault_146_85e70db8cfee_holds : fault_146_85e70db8cfee.holds = true := by decide

def fault_147_8dadad41efc6 : Fault :=
  { cid := "8dadad41efc6"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.LC123_2006.art43, path := "par2", idx := some 1 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 81"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "A não-regularização da documentação, no prazo previsto no § 1º deste artigo, implicará decadência do direito à contratação, sem prejuízo das sanções previstas no art. 81 da Lei nº 8.666, de 21 de junh"
  }

theorem fault_147_8dadad41efc6_holds : fault_147_8dadad41efc6.holds = true := by decide

def fault_148_905c3c6737a3 : Fault :=
  { cid := "905c3c6737a3"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.LC123_2006.art43, path := "par2", idx := some 1 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 8.666, de 21 de junho de 1993"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "A não-regularização da documentação, no prazo previsto no § 1º deste artigo, implicará decadência do direito à contratação, sem prejuízo das sanções previstas no art. 81 da Lei nº 8.666, de 21 de junh"
  }

theorem fault_148_905c3c6737a3_holds : fault_148_905c3c6737a3.holds = true := by decide

def fault_149_d018125d14f4 : Fault :=
  { cid := "d018125d14f4"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.LC123_2006.art49, path := "incIV", idx := some 3 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 8.666, de 21 de junho de 1993"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "a licitação for dispensável ou inexigível, nos termos dos arts. 24 e 25 da Lei nº 8.666, de 21 de junho de 1993, excetuando- se as dispensas tratadas pelos incisos I e II do art. 24 da mesma Lei, nas "
  }

theorem fault_149_d018125d14f4_holds : fault_149_d018125d14f4.holds = true := by decide

def fault_150_00f8cbdf6dd6 : Fault :=
  { cid := "00f8cbdf6dd6"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei14133_2021.art184, path := "par4", idx := some 9 }
    targetArt := BrLaw.Norms.Lei14133_2021.art184
    targetSub := "par1"
    witnessIdx := some 0
    witnessSub := "par1"
    dupCount := none
    phrase := "§ 1º deste artigo"
    detail := "Cites 'lei14133_2021:art184/par1' whose status is 'vetado'"
    quote := "Os saldos remanescentes e os rendimentos financeiros auferidos na forma do § 1º deste artigo serão obrigatoriamente computados a crédito do convênio e aplicados no objeto de sua finalidade e na amplia"
  }

theorem fault_150_00f8cbdf6dd6_holds : fault_150_00f8cbdf6dd6.holds = true := by decide

def fault_151_b63c9a180f5d : Fault :=
  { cid := "b63c9a180f5d"
    kind := .duplicateDesignation
    citing := { art := BrLaw.Norms.Lei6404_1976.art59, path := "par1", idx := some 9 }
    targetArt := BrLaw.Norms.Lei6404_1976.art59
    targetSub := "par1"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "§ 1º"
    detail := "2 provisions share exact designation path 'art59/par1'"
    quote := "§ 1º O conselho de administração ou a diretoria poderão deliberar sobre a emissão de debêntures não conversíveis em ações, exceto se houver disposição || § 1º Na companhia aberta, o conselho de admini"
  }

theorem fault_151_b63c9a180f5d_holds : fault_151_b63c9a180f5d.holds = true := by decide

def fault_152_c379a5f3038b : Fault :=
  { cid := "c379a5f3038b"
    kind := .parUnicoVsPar1
    citing := { art := BrLaw.Norms.Lei11101_2005.art7, path := "par1", idx := some 0 }
    targetArt := BrLaw.Norms.Lei11101_2005.art99
    targetSub := "paru"
    witnessIdx := some 13
    witnessSub := "par1"
    dupCount := none
    phrase := "parágrafo único do art. 99"
    detail := "Cites 'parágrafo único' (art99/paru), but article now has numbered '§ 1º' (art99/par1)"
    quote := "Publicado o edital previsto no art. 52, § 1º, ou no parágrafo único do art. 99 desta Lei, os credores terão o prazo de 15 (quinze) dias para apresentar ao administrador judicial suas habilitações ou s"
  }

theorem fault_152_c379a5f3038b_holds : fault_152_c379a5f3038b.holds = true := by decide

def fault_153_7f61434cdceb : Fault :=
  { cid := "7f61434cdceb"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11101_2005.art59, path := "par1", idx := some 0 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 584, inciso III"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "A decisão judicial que conceder a recuperação judicial constituirá título executivo judicial, nos termos do art. 584, inciso III, do caput da Lei nº 5.869, de 11 de janeiro de 1973 - Código de Process"
  }

theorem fault_153_7f61434cdceb_holds : fault_153_7f61434cdceb.holds = true := by decide

def fault_154_6c3d2b1724aa : Fault :=
  { cid := "6c3d2b1724aa"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11101_2005.art59, path := "par1", idx := some 0 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 5.869, de 11 de janeiro de 1973"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "A decisão judicial que conceder a recuperação judicial constituirá título executivo judicial, nos termos do art. 584, inciso III, do caput da Lei nº 5.869, de 11 de janeiro de 1973 - Código de Process"
  }

theorem fault_154_6c3d2b1724aa_holds : fault_154_6c3d2b1724aa.holds = true := by decide

def fault_155_5833279cf591 : Fault :=
  { cid := "5833279cf591"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11101_2005.art99, path := "incIX", idx := some 8 }
    targetArt := BrLaw.Norms.Lei11101_2005.art35
    targetSub := "incII/ali_a"
    witnessIdx := some 9
    witnessSub := "incII/ali_a"
    dupCount := none
    phrase := "alínea a do inciso II do caput do art. 35"
    detail := "Cites 'lei11101_2005:art35/incII/ali_a' whose status is 'vetado'"
    quote := "nomeará o administrador judicial, que desempenhará suas funções na forma do inciso III do caput do art. 22 desta Lei sem prejuízo do disposto na alínea a do inciso II do caput do art. 35 desta Lei;"
  }

theorem fault_155_5833279cf591_holds : fault_155_5833279cf591.holds = true := by decide

def fault_156_9363ebc836d1 : Fault :=
  { cid := "9363ebc836d1"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11101_2005.art134, path := "", idx := none }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 5.869, de 11 de janeiro de 1973"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "A ação revocatória correrá perante o juízo da falência e obedecerá ao procedimento ordinário previsto na Lei nº 5.869, de 11 de janeiro de 1973 - Código de Processo Civil."
  }

theorem fault_156_9363ebc836d1_holds : fault_156_9363ebc836d1.holds = true := by decide

def fault_157_f66b78e42cd4 : Fault :=
  { cid := "f66b78e42cd4"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11101_2005.art161, path := "par6", idx := some 5 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 584"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "A sentença de homologação do plano de recuperação extrajudicial constituirá título executivo judicial, nos termos do art. 584, inciso III do caput, da Lei nº 5.869, de 11 de janeiro de 1973 - Código d"
  }

theorem fault_157_f66b78e42cd4_holds : fault_157_f66b78e42cd4.holds = true := by decide

def fault_158_45affe02af82 : Fault :=
  { cid := "45affe02af82"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11101_2005.art161, path := "par6", idx := some 5 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 5.869, de 11 de janeiro de 1973"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "A sentença de homologação do plano de recuperação extrajudicial constituirá título executivo judicial, nos termos do art. 584, inciso III do caput, da Lei nº 5.869, de 11 de janeiro de 1973 - Código d"
  }

theorem fault_158_45affe02af82_holds : fault_158_45affe02af82.holds = true := by decide

def fault_159_ee68aa0eb924 : Fault :=
  { cid := "ee68aa0eb924"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11101_2005.art185, path := "", idx := none }
    targetArt := BrLaw.Norms.DL3689_1941.art537
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 531 a 540"
    detail := "Cites 'dl3689_1941:art537' whose status is 'revogado'"
    quote := "Recebida a denúncia ou a queixa, observar-se-á o rito previsto nos arts. 531 a 540 do Decreto-Lei nº 3.689, de 3 de outubro de 1941 - Código de Processo Penal."
  }

theorem fault_159_ee68aa0eb924_holds : fault_159_ee68aa0eb924.holds = true := by decide

def fault_160_fdd874f2ef6d : Fault :=
  { cid := "fdd874f2ef6d"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11101_2005.art185, path := "", idx := none }
    targetArt := BrLaw.Norms.DL3689_1941.art539
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 531 a 540"
    detail := "Cites 'dl3689_1941:art539' whose status is 'revogado'"
    quote := "Recebida a denúncia ou a queixa, observar-se-á o rito previsto nos arts. 531 a 540 do Decreto-Lei nº 3.689, de 3 de outubro de 1941 - Código de Processo Penal."
  }

theorem fault_160_fdd874f2ef6d_holds : fault_160_fdd874f2ef6d.holds = true := by decide

def fault_161_69371314f524 : Fault :=
  { cid := "69371314f524"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11101_2005.art185, path := "", idx := none }
    targetArt := BrLaw.Norms.DL3689_1941.art540
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 531 a 540"
    detail := "Cites 'dl3689_1941:art540' whose status is 'revogado'"
    quote := "Recebida a denúncia ou a queixa, observar-se-á o rito previsto nos arts. 531 a 540 do Decreto-Lei nº 3.689, de 3 de outubro de 1941 - Código de Processo Penal."
  }

theorem fault_161_69371314f524_holds : fault_161_69371314f524.holds = true := by decide

def fault_162_c92df02c8eac : Fault :=
  { cid := "c92df02c8eac"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11101_2005.art200, path := "", idx := none }
    targetArt := BrLaw.Norms.DL3689_1941.art503
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 503 a 512"
    detail := "Cites 'dl3689_1941:art503' whose status is 'revogado'"
    quote := "Ressalvado o disposto no art. 192 desta Lei, ficam revogados o Decreto-Lei nº 7.661, de 21 de junho de 1945, e os arts. 503 a 512 do Decreto-Lei nº 3.689, de 3 de outubro de 1941 - Código de Processo "
  }

theorem fault_162_c92df02c8eac_holds : fault_162_c92df02c8eac.holds = true := by decide

def fault_163_bed3b4ec192f : Fault :=
  { cid := "bed3b4ec192f"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11101_2005.art200, path := "", idx := none }
    targetArt := BrLaw.Norms.DL3689_1941.art504
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 503 a 512"
    detail := "Cites 'dl3689_1941:art504' whose status is 'revogado'"
    quote := "Ressalvado o disposto no art. 192 desta Lei, ficam revogados o Decreto-Lei nº 7.661, de 21 de junho de 1945, e os arts. 503 a 512 do Decreto-Lei nº 3.689, de 3 de outubro de 1941 - Código de Processo "
  }

theorem fault_163_bed3b4ec192f_holds : fault_163_bed3b4ec192f.holds = true := by decide

def fault_164_41bec824a952 : Fault :=
  { cid := "41bec824a952"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11101_2005.art200, path := "", idx := none }
    targetArt := BrLaw.Norms.DL3689_1941.art505
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 503 a 512"
    detail := "Cites 'dl3689_1941:art505' whose status is 'revogado'"
    quote := "Ressalvado o disposto no art. 192 desta Lei, ficam revogados o Decreto-Lei nº 7.661, de 21 de junho de 1945, e os arts. 503 a 512 do Decreto-Lei nº 3.689, de 3 de outubro de 1941 - Código de Processo "
  }

theorem fault_164_41bec824a952_holds : fault_164_41bec824a952.holds = true := by decide

def fault_165_7656c9399d91 : Fault :=
  { cid := "7656c9399d91"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11101_2005.art200, path := "", idx := none }
    targetArt := BrLaw.Norms.DL3689_1941.art506
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 503 a 512"
    detail := "Cites 'dl3689_1941:art506' whose status is 'revogado'"
    quote := "Ressalvado o disposto no art. 192 desta Lei, ficam revogados o Decreto-Lei nº 7.661, de 21 de junho de 1945, e os arts. 503 a 512 do Decreto-Lei nº 3.689, de 3 de outubro de 1941 - Código de Processo "
  }

theorem fault_165_7656c9399d91_holds : fault_165_7656c9399d91.holds = true := by decide

def fault_166_d4ebde488efe : Fault :=
  { cid := "d4ebde488efe"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11101_2005.art200, path := "", idx := none }
    targetArt := BrLaw.Norms.DL3689_1941.art507
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 503 a 512"
    detail := "Cites 'dl3689_1941:art507' whose status is 'revogado'"
    quote := "Ressalvado o disposto no art. 192 desta Lei, ficam revogados o Decreto-Lei nº 7.661, de 21 de junho de 1945, e os arts. 503 a 512 do Decreto-Lei nº 3.689, de 3 de outubro de 1941 - Código de Processo "
  }

theorem fault_166_d4ebde488efe_holds : fault_166_d4ebde488efe.holds = true := by decide

def fault_167_91433d35e443 : Fault :=
  { cid := "91433d35e443"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11101_2005.art200, path := "", idx := none }
    targetArt := BrLaw.Norms.DL3689_1941.art508
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 503 a 512"
    detail := "Cites 'dl3689_1941:art508' whose status is 'revogado'"
    quote := "Ressalvado o disposto no art. 192 desta Lei, ficam revogados o Decreto-Lei nº 7.661, de 21 de junho de 1945, e os arts. 503 a 512 do Decreto-Lei nº 3.689, de 3 de outubro de 1941 - Código de Processo "
  }

theorem fault_167_91433d35e443_holds : fault_167_91433d35e443.holds = true := by decide

def fault_168_18c290d9f5af : Fault :=
  { cid := "18c290d9f5af"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11101_2005.art200, path := "", idx := none }
    targetArt := BrLaw.Norms.DL3689_1941.art509
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 503 a 512"
    detail := "Cites 'dl3689_1941:art509' whose status is 'revogado'"
    quote := "Ressalvado o disposto no art. 192 desta Lei, ficam revogados o Decreto-Lei nº 7.661, de 21 de junho de 1945, e os arts. 503 a 512 do Decreto-Lei nº 3.689, de 3 de outubro de 1941 - Código de Processo "
  }

theorem fault_168_18c290d9f5af_holds : fault_168_18c290d9f5af.holds = true := by decide

def fault_169_b29fb8c24dde : Fault :=
  { cid := "b29fb8c24dde"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11101_2005.art200, path := "", idx := none }
    targetArt := BrLaw.Norms.DL3689_1941.art510
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 503 a 512"
    detail := "Cites 'dl3689_1941:art510' whose status is 'revogado'"
    quote := "Ressalvado o disposto no art. 192 desta Lei, ficam revogados o Decreto-Lei nº 7.661, de 21 de junho de 1945, e os arts. 503 a 512 do Decreto-Lei nº 3.689, de 3 de outubro de 1941 - Código de Processo "
  }

theorem fault_169_b29fb8c24dde_holds : fault_169_b29fb8c24dde.holds = true := by decide

def fault_170_4d39c37c638a : Fault :=
  { cid := "4d39c37c638a"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11101_2005.art200, path := "", idx := none }
    targetArt := BrLaw.Norms.DL3689_1941.art511
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 503 a 512"
    detail := "Cites 'dl3689_1941:art511' whose status is 'revogado'"
    quote := "Ressalvado o disposto no art. 192 desta Lei, ficam revogados o Decreto-Lei nº 7.661, de 21 de junho de 1945, e os arts. 503 a 512 do Decreto-Lei nº 3.689, de 3 de outubro de 1941 - Código de Processo "
  }

theorem fault_170_4d39c37c638a_holds : fault_170_4d39c37c638a.holds = true := by decide

def fault_171_2c038b74a39b : Fault :=
  { cid := "2c038b74a39b"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11101_2005.art200, path := "", idx := none }
    targetArt := BrLaw.Norms.DL3689_1941.art512
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 503 a 512"
    detail := "Cites 'dl3689_1941:art512' whose status is 'revogado'"
    quote := "Ressalvado o disposto no art. 192 desta Lei, ficam revogados o Decreto-Lei nº 7.661, de 21 de junho de 1945, e os arts. 503 a 512 do Decreto-Lei nº 3.689, de 3 de outubro de 1941 - Código de Processo "
  }

theorem fault_171_2c038b74a39b_holds : fault_171_2c038b74a39b.holds = true := by decide

def fault_172_530a00d7be7e : Fault :=
  { cid := "530a00d7be7e"
    kind := .duplicateDesignation
    citing := { art := BrLaw.Norms.Lei8069_1990.art260_E, path := "incII", idx := some 1 }
    targetArt := BrLaw.Norms.Lei8069_1990.art260_E
    targetSub := "incII"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "II"
    detail := "2 provisions share exact designation path 'art260-E/incII'"
    quote := "II - baixar os bens doados na declaração de bens e direitos, quando se tratar de pessoa física, e na escrituração, no caso de pessoa jurídica; e || II - considerar como valor dos bens doados:"
  }

theorem fault_172_530a00d7be7e_holds : fault_172_530a00d7be7e.holds = true := by decide

def fault_173_4cb51298ba6c : Fault :=
  { cid := "4cb51298ba6c"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei8069_1990.art89, path := "paru", idx := some 0 }
    targetArt := BrLaw.Norms.Lei8069_1990.art89_A
    targetSub := "paru"
    witnessIdx := some 9
    witnessSub := "paru"
    dupCount := none
    phrase := "parágrafo único do art. 89-A"
    detail := "Cites 'lei8069_1990:art89-A/paru' whose status is 'vetado'"
    quote := "Lei de cada ente da Federação disporá, respeitadas as disposições previstas no parágrafo único do art. 89-A desta Lei, sobre a perda da função de membro do respectivo Conselho dos Direitos da Criança "
  }

theorem fault_173_4cb51298ba6c_holds : fault_173_4cb51298ba6c.holds = true := by decide

def fault_174_0d235aa3ae0d : Fault :=
  { cid := "0d235aa3ae0d"
    kind := .parUnicoVsPar1
    citing := { art := BrLaw.Norms.Lei8069_1990.art90, path := "par2", idx := some 9 }
    targetArt := BrLaw.Norms.Lei8069_1990.art4
    targetSub := "paru"
    witnessIdx := some 0
    witnessSub := "par1"
    dupCount := none
    phrase := "parágrafo único do art. 4º"
    detail := "Cites 'parágrafo único' (art4/paru), but article now has numbered '§ 1º' (art4/par1)"
    quote := "Os recursos destinados à implementação e manutenção dos programas relacionados neste artigo serão previstos nas dotações orçamentárias dos órgãos públicos encarregados das áreas de Educação, Saúde e A"
  }

theorem fault_174_0d235aa3ae0d_holds : fault_174_0d235aa3ae0d.holds = true := by decide

def fault_175_3b33a08420f7 : Fault :=
  { cid := "3b33a08420f7"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei8069_1990.art198, path := "", idx := none }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 5.869, de 11 de janeiro de 1973"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "Nos procedimentos afetos à Justiça da Infância e da Juventude, inclusive os relativos à execução das medidas socioeducativas, adotar-se-á o sistema recursal da Lei nº 5.869, de 11 de janeiro de 1973 ("
  }

theorem fault_175_3b33a08420f7_holds : fault_175_3b33a08420f7.holds = true := by decide

def fault_176_81db3b01018f : Fault :=
  { cid := "81db3b01018f"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei8069_1990.art218, path := "", idx := none }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "§ 4º do art. 20"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "O juiz condenará a associação autora a pagar ao réu os honorários advocatícios arbitrados na conformidade do § 4º do art. 20 da Lei nº 5.869, de 11 de janeiro de 1973 - Código de Processo Civil, quand"
  }

theorem fault_176_81db3b01018f_holds : fault_176_81db3b01018f.holds = true := by decide

def fault_177_9fda4d3156aa : Fault :=
  { cid := "9fda4d3156aa"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei8069_1990.art218, path := "", idx := none }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 5.869, de 11 de janeiro de 1973"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "O juiz condenará a associação autora a pagar ao réu os honorários advocatícios arbitrados na conformidade do § 4º do art. 20 da Lei nº 5.869, de 11 de janeiro de 1973 - Código de Processo Civil, quand"
  }

theorem fault_177_9fda4d3156aa_holds : fault_177_9fda4d3156aa.holds = true := by decide

def fault_178_5cc46ab7d0e9 : Fault :=
  { cid := "5cc46ab7d0e9"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei13303_2016.art32, path := "incIV", idx := some 3 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei10520_2002
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 10.520, de 17 de julho de 2002"
    detail := "Live provision cites repealed statute Lei 10.520/2002 (Lei do Pregão) (Lei nº 14.133/2021 (art. 193, II))"
    quote := "adoção preferencial da modalidade de licitação denominada pregão, instituída pela Lei nº 10.520, de 17 de julho de 2002, para a aquisição de bens e serviços comuns, assim considerados aqueles cujos pa"
  }

theorem fault_178_5cc46ab7d0e9_holds : fault_178_5cc46ab7d0e9.holds = true := by decide

def fault_179_0905fb199a91 : Fault :=
  { cid := "0905fb199a91"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei13303_2016.art41, path := "", idx := none }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 8.666, de 21 de junho de 1993"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "Aplicam-se às licitações e contratos regidos por esta Lei as normas de direito penal contidas nos arts. 89 a 99 da Lei nº 8.666, de 21 de junho de 1993."
  }

theorem fault_179_0905fb199a91_holds : fault_179_0905fb199a91.holds = true := by decide

def fault_180_866fe5361c09 : Fault :=
  { cid := "866fe5361c09"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei13303_2016.art55, path := "incIII", idx := some 2 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "§ 2º do art. 3º"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "os critérios estabelecidos no art. 3º da Lei nº 8.248, de 23 de outubro de 1991, e no § 2º do art. 3º da Lei nº 8.666, de 21 de junho de 1993;"
  }

theorem fault_180_866fe5361c09_holds : fault_180_866fe5361c09.holds = true := by decide

def fault_181_73db9e68335b : Fault :=
  { cid := "73db9e68335b"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei13303_2016.art55, path := "incIII", idx := some 2 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 8.666, de 21 de junho de 1993"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "os critérios estabelecidos no art. 3º da Lei nº 8.248, de 23 de outubro de 1991, e no § 2º do art. 3º da Lei nº 8.666, de 21 de junho de 1993;"
  }

theorem fault_181_73db9e68335b_holds : fault_181_73db9e68335b.holds = true := by decide

def fault_182_a99cf787fa8a : Fault :=
  { cid := "a99cf787fa8a"
    kind := .parUnicoVsPar1
    citing := { art := BrLaw.Norms.Lei8987_1995.art27_A, path := "par1", idx := some 0 }
    targetArt := BrLaw.Norms.Lei8987_1995.art27
    targetSub := "paru/incI"
    witnessIdx := some 1
    witnessSub := "par1/incI"
    dupCount := none
    phrase := "inciso I do parágrafo único do art. 27"
    detail := "Cites 'parágrafo único' (art27/paru/incI), but article now has numbered '§ 1º' (art27/par1/incI)"
    quote := "Na hipótese prevista no caput, o poder concedente exigirá dos financiadores e dos garantidores que atendam às exigências de regularidade jurídica e fiscal, podendo alterar ou dispensar os demais requi"
  }

theorem fault_182_a99cf787fa8a_holds : fault_182_a99cf787fa8a.holds = true := by decide

def fault_183_739095db7509 : Fault :=
  { cid := "739095db7509"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei8987_1995.art38, path := "par1/incVII", idx := some 7 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 29"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "a concessionária não atender a intimação do poder concedente para, em 180 (cento e oitenta) dias, apresentar a documentação relativa a regularidade fiscal, no curso da concessão, na forma do art. 29 d"
  }

theorem fault_183_739095db7509_holds : fault_183_739095db7509.holds = true := by decide

def fault_184_a429d6ba4614 : Fault :=
  { cid := "a429d6ba4614"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei8987_1995.art38, path := "par1/incVII", idx := some 7 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 8.666, de 21 de junho de 1993"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "a concessionária não atender a intimação do poder concedente para, em 180 (cento e oitenta) dias, apresentar a documentação relativa a regularidade fiscal, no curso da concessão, na forma do art. 29 d"
  }

theorem fault_184_a429d6ba4614_holds : fault_184_a429d6ba4614.holds = true := by decide

def fault_185_7b94e0d7fdcb : Fault :=
  { cid := "7b94e0d7fdcb"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11079_2004.art3, path := "par3", idx := some 2 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 8.666, de 21 de junho de 1993"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "Continuam regidos exclusivamente pela Lei nº 8.666, de 21 de junho de 1993, e pelas leis que lhe são correlatas os contratos administrativos que não caracterizem concessão comum, patrocinada ou admini"
  }

theorem fault_185_7b94e0d7fdcb_holds : fault_185_7b94e0d7fdcb.holds = true := by decide

def fault_186_232515aee7b7 : Fault :=
  { cid := "232515aee7b7"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11079_2004.art5, path := "incVIII", idx := some 7 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 56"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "a prestação, pelo parceiro privado, de garantias de execução suficientes e compatíveis com os ônus e riscos envolvidos, observados os limites dos §§ 3º e 5º do art. 56 da Lei nº 8.666, de 21 de junho "
  }

theorem fault_186_232515aee7b7_holds : fault_186_232515aee7b7.holds = true := by decide

def fault_187_e26c73095162 : Fault :=
  { cid := "e26c73095162"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11079_2004.art5, path := "incVIII", idx := some 7 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 8.666, de 21 de junho de 1993"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "a prestação, pelo parceiro privado, de garantias de execução suficientes e compatíveis com os ônus e riscos envolvidos, observados os limites dos §§ 3º e 5º do art. 56 da Lei nº 8.666, de 21 de junho "
  }

theorem fault_187_e26c73095162_holds : fault_187_e26c73095162.holds = true := by decide

def fault_188_3547df628739 : Fault :=
  { cid := "3547df628739"
    kind := .parUnicoVsPar1
    citing := { art := BrLaw.Norms.Lei11079_2004.art5, path := "par2/incI", idx := some 13 }
    targetArt := BrLaw.Norms.Lei8987_1995.art27
    targetSub := "paru/incI"
    witnessIdx := some 1
    witnessSub := "par1/incI"
    dupCount := none
    phrase := "inciso I do parágrafo único do art. 27"
    detail := "Cites 'parágrafo único' (art27/paru/incI), but article now has numbered '§ 1º' (art27/par1/incI)"
    quote := "os requisitos e condições em que o parceiro público autorizará a transferência do controle ou a administração temporária da sociedade de propósito específico aos seus financiadores e garantidores com "
  }

theorem fault_188_3547df628739_holds : fault_188_3547df628739.holds = true := by decide

def fault_189_f752c29b70cc : Fault :=
  { cid := "f752c29b70cc"
    kind := .parUnicoVsPar1
    citing := { art := BrLaw.Norms.Lei11079_2004.art9, path := "par1", idx := some 0 }
    targetArt := BrLaw.Norms.Lei8987_1995.art27
    targetSub := "paru"
    witnessIdx := some 0
    witnessSub := "par1"
    dupCount := none
    phrase := "parágrafo único do art. 27"
    detail := "Cites 'parágrafo único' (art27/paru), but article now has numbered '§ 1º' (art27/par1)"
    quote := "A transferência do controle da sociedade de propósito específico estará condicionada à autorização expressa da Administração Pública, nos termos do edital e do contrato, observado o disposto no parágr"
  }

theorem fault_189_f752c29b70cc_holds : fault_189_f752c29b70cc.holds = true := by decide

def fault_190_331d6782e3b5 : Fault :=
  { cid := "331d6782e3b5"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11079_2004.art11, path := "incI", idx := some 0 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "inciso III do art. 31"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "exigência de garantia de proposta do licitante, observado o limite do inciso III do art. 31 da Lei nº 8.666, de 21 de junho de 1993;"
  }

theorem fault_190_331d6782e3b5_holds : fault_190_331d6782e3b5.holds = true := by decide

def fault_191_3b4f67211416 : Fault :=
  { cid := "3b4f67211416"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11079_2004.art11, path := "incI", idx := some 0 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 8.666, de 21 de junho de 1993"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "exigência de garantia de proposta do licitante, observado o limite do inciso III do art. 31 da Lei nº 8.666, de 21 de junho de 1993;"
  }

theorem fault_191_3b4f67211416_holds : fault_191_3b4f67211416.holds = true := by decide

def fault_192_e9bce63a1640 : Fault :=
  { cid := "e9bce63a1640"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei7347_1985.art19, path := "", idx := none }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 5.869, de 11 de janeiro de 1973"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "Aplica-se à ação civil pública, prevista nesta Lei, o Código de Processo Civil, aprovado pela Lei nº 5.869, de 11 de janeiro de 1973, naquilo em que não contrarie suas disposições."
  }

theorem fault_192_e9bce63a1640_holds : fault_192_e9bce63a1640.holds = true := by decide

def fault_193_55f8f1eaf0b5 : Fault :=
  { cid := "55f8f1eaf0b5"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12016_2009.art6, path := "par5", idx := some 4 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 267"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "Denega-se o mandado de segurança nos casos previstos pelo art. 267 da Lei nº 5.869, de 11 de janeiro de 1973 - Código de Processo Civil."
  }

theorem fault_193_55f8f1eaf0b5_holds : fault_193_55f8f1eaf0b5.holds = true := by decide

def fault_194_2afa8e516db9 : Fault :=
  { cid := "2afa8e516db9"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12016_2009.art6, path := "par5", idx := some 4 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 5.869, de 11 de janeiro de 1973"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "Denega-se o mandado de segurança nos casos previstos pelo art. 267 da Lei nº 5.869, de 11 de janeiro de 1973 - Código de Processo Civil."
  }

theorem fault_194_2afa8e516db9_holds : fault_194_2afa8e516db9.holds = true := by decide

def fault_195_db4591534960 : Fault :=
  { cid := "db4591534960"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12016_2009.art7, path := "par1", idx := some 3 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 5.869, de 11 de janeiro de 1973"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "Da decisão do juiz de primeiro grau que conceder ou denegar a liminar caberá agravo de instrumento, observado o disposto na Lei nº 5.869, de 11 de janeiro de 1973 - Código de Processo Civil."
  }

theorem fault_195_db4591534960_holds : fault_195_db4591534960.holds = true := by decide

def fault_196_f65b6c74260c : Fault :=
  { cid := "f65b6c74260c"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12016_2009.art7, path := "par5", idx := some 7 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 5.869, de 11 janeiro de 1973"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "As vedações relacionadas com a concessão de liminares previstas neste artigo se estendem à tutela antecipada a que se referem os arts. 273 e 461 da Lei nº 5.869, de 11 janeiro de 1973 - Código de Proc"
  }

theorem fault_196_f65b6c74260c_holds : fault_196_f65b6c74260c.holds = true := by decide

def fault_197_de5d5165c444 : Fault :=
  { cid := "de5d5165c444"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12016_2009.art24, path := "", idx := none }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 5.869, de 11 de janeiro de 1973"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "Aplicam-se ao mandado de segurança os arts. 46 a 49 da Lei nº 5.869, de 11 de janeiro de 1973 - Código de Processo Civil."
  }

theorem fault_197_de5d5165c444_holds : fault_197_de5d5165c444.holds = true := by decide

def fault_198_8d011c4c6220 : Fault :=
  { cid := "8d011c4c6220"
    kind := .parUnicoVsPar1
    citing := { art := BrLaw.Norms.LC64_1990.art1, path := "incII/ali_f", idx := some 49 }
    targetArt := BrLaw.Norms.LC64_1990.art5
    targetSub := "paru"
    witnessIdx := some 0
    witnessSub := "par1"
    dupCount := none
    phrase := "parágrafo único do art. 5°"
    detail := "Cites 'parágrafo único' (art5/paru), but article now has numbered '§ 1º' (art5/par1)"
    quote := "os que, detendo o controle de empresas ou grupo de empresas que atuem no Brasil, nas condições monopolísticas previstas no parágrafo único do art. 5° da lei citada na alínea anterior, não apresentarem"
  }

theorem fault_198_8d011c4c6220_holds : fault_198_8d011c4c6220.holds = true := by decide

def fault_199_cb05b0e0d4e9 : Fault :=
  { cid := "cb05b0e0d4e9"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.LC87_1996.art20, path := "par4", idx := some 5 }
    targetArt := BrLaw.Norms.LC87_1996.art28
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 28"
    detail := "Cites 'lc87_1996:art28' whose status is 'vetado'"
    quote := "Deliberação dos Estados, na forma do art. 28, poderá dispor que não se aplique, no todo ou em parte, a vedação prevista no parágrafo anterior."
  }

theorem fault_199_cb05b0e0d4e9_holds : fault_199_cb05b0e0d4e9.holds = true := by decide

def fault_200_adc14776bab8 : Fault :=
  { cid := "adc14776bab8"
    kind := .parUnicoVsPar1
    citing := { art := BrLaw.Norms.LC87_1996.art31, path := "par1/incII", idx := some 2 }
    targetArt := BrLaw.Norms.CF88.art158
    targetSub := "paru"
    witnessIdx := some 6
    witnessSub := "par1"
    dupCount := none
    phrase := "parágrafo único do art. 158"
    detail := "Cites 'parágrafo único' (art158/paru), but article now has numbered '§ 1º' (art158/par1)"
    quote := "vinte e cinco por cento aos respectivos Municípios, de acordo com os critérios previstos no parágrafo único do art. 158 da Constituição Federal."
  }

theorem fault_200_adc14776bab8_holds : fault_200_adc14776bab8.holds = true := by decide

def fault_201_6d566a31510f : Fault :=
  { cid := "6d566a31510f"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei8212_1991.art45_A, path := "par1/incII", idx := some 2 }
    targetArt := BrLaw.Norms.Lei8213_1991.art95
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 94 a 99"
    detail := "Cites 'lei8213_1991:art95' whose status is 'revogado'"
    quote := "da remuneração sobre a qual incidem as contribuições para o regime próprio de previdência social a que estiver filiado o interessado, no caso de indenização para fins da contagem recíproca de que trat"
  }

theorem fault_201_6d566a31510f_holds : fault_201_6d566a31510f.holds = true := by decide

def fault_202_9694db0c2c49 : Fault :=
  { cid := "9694db0c2c49"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei8212_1991.art88, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei8212_1991.art46
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 46"
    detail := "Cites 'lei8212_1991:art46' whose status is 'revogado'"
    quote := "Os prazos de prescrição de que goza a União aplicam-se à Seguridade Social, ressalvado o disposto no art. 46."
  }

theorem fault_202_9694db0c2c49_holds : fault_202_9694db0c2c49.holds = true := by decide

def fault_203_decd418b06cf : Fault :=
  { cid := "decd418b06cf"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei8212_1991.art97, path := "par1", idx := some 0 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 18"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "Na alienação a que se refere este artigo será observado o disposto no art. 18 e nos incisos I, II e III do art. 19, da Lei nº 8.666, de 21 de junho de 1993, alterada pelas Leis nºs 8.883, de 8 de junh"
  }

theorem fault_203_decd418b06cf_holds : fault_203_decd418b06cf.holds = true := by decide

def fault_204_1ff34c23e46b : Fault :=
  { cid := "1ff34c23e46b"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei8212_1991.art97, path := "par1", idx := some 0 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 19"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "Na alienação a que se refere este artigo será observado o disposto no art. 18 e nos incisos I, II e III do art. 19, da Lei nº 8.666, de 21 de junho de 1993, alterada pelas Leis nºs 8.883, de 8 de junh"
  }

theorem fault_204_1ff34c23e46b_holds : fault_204_1ff34c23e46b.holds = true := by decide

def fault_205_2e923ddae1f9 : Fault :=
  { cid := "2e923ddae1f9"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei8212_1991.art97, path := "par1", idx := some 0 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 8.666, de 21 de junho de 1993"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "Na alienação a que se refere este artigo será observado o disposto no art. 18 e nos incisos I, II e III do art. 19, da Lei nº 8.666, de 21 de junho de 1993, alterada pelas Leis nºs 8.883, de 8 de junh"
  }

theorem fault_205_2e923ddae1f9_holds : fault_205_2e923ddae1f9.holds = true := by decide

def fault_206_bb1e129ac283 : Fault :=
  { cid := "bb1e129ac283"
    kind := .duplicateDesignation
    citing := { art := BrLaw.Norms.Lei8213_1991.art73_A, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei8213_1991.art73_A
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := some 2
    phrase := "Art. 73-A."
    detail := "2 provisions share exact designation path 'art73-A'"
    quote := "Art. 73-A. No caso de salário-maternidade pago diretamente pela Previdência Social, o benefício será concedido no prazo de até 30 (trinta) dias, a con || Art. 73-A. (Vide Lei nº 15.371, de 31/3/2026)"
  }

theorem fault_206_bb1e129ac283_holds : fault_206_bb1e129ac283.holds = true := by decide

def fault_207_82acae301727 : Fault :=
  { cid := "82acae301727"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei8213_1991.art31, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei8213_1991.art86
    targetSub := "par5"
    witnessIdx := some 4
    witnessSub := "par5"
    dupCount := none
    phrase := "art. 86, § 5º"
    detail := "Cites 'lei8213_1991:art86/par5' whose status is 'vetado'"
    quote := "O valor mensal do auxílio-acidente integra o salário-de-contribuição, para fins de cálculo do salário-de-benefício de qualquer aposentadoria, observado, no que couber, o disposto no art. 29 e no art. "
  }

theorem fault_207_82acae301727_holds : fault_207_82acae301727.holds = true := by decide

def fault_208_d0c524ad78fb : Fault :=
  { cid := "d0c524ad78fb"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei8213_1991.art43, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei8213_1991.art43
    targetSub := "par3"
    witnessIdx := some 4
    witnessSub := "par3"
    dupCount := none
    phrase := "§§ 1°, 2° e 3° deste artigo"
    detail := "Cites 'lei8213_1991:art43/par3' whose status is 'revogado'"
    quote := "A aposentadoria por invalidez será devida a partir do dia imediato ao da cessação do auxílio-doença, ressalvado o disposto nos §§ 1°, 2° e 3° deste artigo."
  }

theorem fault_208_d0c524ad78fb_holds : fault_208_d0c524ad78fb.holds = true := by decide

def fault_209_02c8c7426b39 : Fault :=
  { cid := "02c8c7426b39"
    kind := .danglingRef
    citing := { art := BrLaw.Norms.Lei8213_1991.art77, path := "par2/incIV", idx := some 5 }
    targetArt := BrLaw.Norms.Lei8213_1991.art6
    targetSub := "incI"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 6º, I"
    detail := "Cites 'lei8213_1991:art6/incI' which does not exist (nearest existing: 'art6')"
    quote := "para filho ou irmão que tenha deficiência intelectual ou mental ou deficiência grave, pelo afastamento da deficiência, nos termos do regulamento; (Inciso acrescido pela Medida Provisória nº 664, de 30"
  }

theorem fault_209_02c8c7426b39_holds : fault_209_02c8c7426b39.holds = true := by decide

def fault_212_05befea6f2ab : Fault :=
  { cid := "05befea6f2ab"
    kind := .parUnicoVsPar1
    citing := { art := BrLaw.Norms.LC200_2023.art3, path := "par2/incI", idx := some 9 }
    targetArt := BrLaw.Norms.CF88.art146
    targetSub := "paru/incIII"
    witnessIdx := some 10
    witnessSub := "par1/incIII"
    dupCount := none
    phrase := "inciso III do parágrafo único do art. 146"
    detail := "Cites 'parágrafo único' (art146/paru/incIII), but article now has numbered '§ 1º' (art146/par1/incIII)"
    quote := "as transferências estabelecidas no § 1º do art. 20, no inciso III do parágrafo único do art. 146, no § 5º do art. 153, no art. 157, nos incisos I e II do caput do art. 158, no art. 159 e no § 6º do ar"
  }

theorem fault_212_05befea6f2ab_holds : fault_212_05befea6f2ab.holds = true := by decide

def fault_213_d51477fc63b6 : Fault :=
  { cid := "d51477fc63b6"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.LC200_2023.art3, path := "par2/incVI", idx := some 14 }
    targetArt := BrLaw.Norms.CF88.adct_art107_A
    targetSub := "par3"
    witnessIdx := some 5
    witnessSub := "par3"
    dupCount := none
    phrase := "§ 3º do art. 107-A"
    detail := "Cites 'cf88:adct/art107-A/par3' whose status is 'inconstitucional'"
    quote := "as despesas para cumprimento do disposto no § 20 do art. 100 da Constituição Federal e no § 3º do art. 107-A do Ato das Disposições Constitucionais Transitórias;"
  }

theorem fault_213_d51477fc63b6_holds : fault_213_d51477fc63b6.holds = true := by decide

def fault_214_d58a4f721fe7 : Fault :=
  { cid := "d58a4f721fe7"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei8112_1990.art78, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei8112_1990.art78
    targetSub := "par1"
    witnessIdx := some 0
    witnessSub := "par1"
    dupCount := none
    phrase := "§ 1º deste artigo"
    detail := "Cites 'lei8112_1990:art78/par1' whose status is 'revogado'"
    quote := "O pagamento da remuneração das férias será efetuado até 2 (dois) dias antes do início do respectivo período, observando-se o disposto no § 1º deste artigo."
  }

theorem fault_214_d58a4f721fe7_holds : fault_214_d58a4f721fe7.holds = true := by decide

def fault_215_9684f7bd085e : Fault :=
  { cid := "9684f7bd085e"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei8112_1990.art206_A, path := "paru/incIV", idx := some 4 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 8.666, de 21 de junho de 1993"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "prestar os exames médicos periódicos mediante contrato administrativo, observado o disposto na Lei nº 8.666, de 21 de junho de 1993, e demais normas pertinentes."
  }

theorem fault_215_9684f7bd085e_holds : fault_215_9684f7bd085e.holds = true := by decide

def fault_216_b9ce5fa09e50 : Fault :=
  { cid := "b9ce5fa09e50"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei8112_1990.art230, path := "par3/incII", idx := some 4 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 8.666, de 21 de junho de 1993"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "contratar, mediante licitação, na forma da Lei nº 8.666, de 21 de junho de 1993, operadoras de planos e seguros privados de assistência à saúde que possuam autorização de funcionamento do órgão regula"
  }

theorem fault_216_b9ce5fa09e50_holds : fault_216_b9ce5fa09e50.holds = true := by decide

def fault_217_66838fe3d85a : Fault :=
  { cid := "66838fe3d85a"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei8112_1990.art245, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei8112_1990.art88
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 87 a 90"
    detail := "Cites 'lei8112_1990:art88' whose status is 'revogado'"
    quote := "A licença especial disciplinada pelo art. 116 da Lei nº 1.711, de 1952, ou por outro diploma legal, fica transformada em licença-prêmio por assiduidade, na forma prevista nos arts. 87 a 90."
  }

theorem fault_217_66838fe3d85a_holds : fault_217_66838fe3d85a.holds = true := by decide

def fault_218_c52702c6c10b : Fault :=
  { cid := "c52702c6c10b"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei8112_1990.art245, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei8112_1990.art89
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 87 a 90"
    detail := "Cites 'lei8112_1990:art89' whose status is 'revogado'"
    quote := "A licença especial disciplinada pelo art. 116 da Lei nº 1.711, de 1952, ou por outro diploma legal, fica transformada em licença-prêmio por assiduidade, na forma prevista nos arts. 87 a 90."
  }

theorem fault_218_c52702c6c10b_holds : fault_218_c52702c6c10b.holds = true := by decide

def fault_219_aef7e189e391 : Fault :=
  { cid := "aef7e189e391"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei8112_1990.art245, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei8112_1990.art90
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 87 a 90"
    detail := "Cites 'lei8112_1990:art90' whose status is 'vetado'"
    quote := "A licença especial disciplinada pelo art. 116 da Lei nº 1.711, de 1952, ou por outro diploma legal, fica transformada em licença-prêmio por assiduidade, na forma prevista nos arts. 87 a 90."
  }

theorem fault_219_aef7e189e391_holds : fault_219_aef7e189e391.holds = true := by decide

def fault_220_3ef14ed905ab : Fault :=
  { cid := "3ef14ed905ab"
    kind := .danglingRef
    citing := { art := BrLaw.Norms.Lei8112_1990.art249, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei8112_1990.art231
    targetSub := "par1"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "§ 1º do art. 231"
    detail := "Cites 'lei8112_1990:art231/par1' which does not exist (nearest existing: 'art231')"
    quote := "Até a edição da lei prevista no § 1º do art. 231, os servidores abrangidos por esta Lei contribuirão na forma e nos percentuais atualmente estabelecidos para o servidor civil da União conforme regulam"
  }

theorem fault_220_3ef14ed905ab_holds : fault_220_3ef14ed905ab.holds = true := by decide

def fault_221_52f2a9ed9682 : Fault :=
  { cid := "52f2a9ed9682"
    kind := .parUnicoVsPar1
    citing := { art := BrLaw.Norms.Lei7210_1984.art53, path := "incIII", idx := some 2 }
    targetArt := BrLaw.Norms.Lei7210_1984.art41
    targetSub := "paru"
    witnessIdx := some 16
    witnessSub := "par1"
    dupCount := none
    phrase := "art. 41, parágrafo único"
    detail := "Cites 'parágrafo único' (art41/paru), but article now has numbered '§ 1º' (art41/par1)"
    quote := "suspensão ou restrição de direitos (art. 41, parágrafo único);"
  }

theorem fault_221_52f2a9ed9682_holds : fault_221_52f2a9ed9682.holds = true := by decide

def fault_222_c671fcf17ec8 : Fault :=
  { cid := "c671fcf17ec8"
    kind := .duplicateDesignation
    citing := { art := BrLaw.Norms.Lei6015_1973.art176, path := "par1/incII/ali_a", idx := some 3 }
    targetArt := BrLaw.Norms.Lei6015_1973.art176
    targetSub := "par1/incII/ali_a"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "a)"
    detail := "2 provisions share exact designation path 'art176/par1/incII/ali_a'"
    quote := "a) se rural, do código do imóvel, dos dados constantes do CCIR, da denominação e de suas características, confrontações, localização e área; (Alínea a || a) tratando-se de pessoa física, o estado civi"
  }

theorem fault_222_c671fcf17ec8_holds : fault_222_c671fcf17ec8.holds = true := by decide

def fault_223_77ad8f11bc90 : Fault :=
  { cid := "77ad8f11bc90"
    kind := .duplicateDesignation
    citing := { art := BrLaw.Norms.Lei6015_1973.art176, path := "par1/incII/ali_b", idx := some 4 }
    targetArt := BrLaw.Norms.Lei6015_1973.art176
    targetSub := "par1/incII/ali_b"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "b)"
    detail := "2 provisions share exact designation path 'art176/par1/incII/ali_b'"
    quote := "b) se urbano, de suas características e confrontações, localização, área, logradouro, número e de sua designação cadastral, se houver. (Alínea acresci || b) tratando-se de pessoa jurídica, a sede soci"
  }

theorem fault_223_77ad8f11bc90_holds : fault_223_77ad8f11bc90.holds = true := by decide

def fault_224_15b63f147904 : Fault :=
  { cid := "15b63f147904"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9394_1996.art81_A, path := "par2", idx := some 4 }
    targetArt := BrLaw.Norms.Lei9394_1996.art81_A
    targetSub := "incIII"
    witnessIdx := some 2
    witnessSub := "incIII"
    dupCount := none
    phrase := "incisos I, II e III do caput deste artigo"
    detail := "Cites 'lei9394_1996:art81-A/incIII' whose status is 'vetado'"
    quote := "O acesso ao regime escolar especial será condicionado à comprovação de que o educando se encontra em uma das situações previstas nos incisos I, II e III do caput deste artigo e de que a inclusão no re"
  }

theorem fault_224_15b63f147904_holds : fault_224_15b63f147904.holds = true := by decide

def fault_225_47ee4a82f67b : Fault :=
  { cid := "47ee4a82f67b"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei8080_1990.art32, path := "par1", idx := some 6 }
    targetArt := BrLaw.Norms.Lei8080_1990.art32
    targetSub := "incI"
    witnessIdx := some 0
    witnessSub := "incI"
    dupCount := none
    phrase := "inciso I deste artigo"
    detail := "Cites 'lei8080_1990:art32/incI' whose status is 'vetado'"
    quote := "Ao Sistema Único de Saúde - SUS caberá metade da receita de que trata o inciso I deste artigo, apurada mensalmente, a qual será destinada à recuperação de viciados."
  }

theorem fault_225_47ee4a82f67b_holds : fault_225_47ee4a82f67b.holds = true := by decide

def fault_226_b45121a4e624 : Fault :=
  { cid := "b45121a4e624"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei4595_1964.art4, path := "incXXX", idx := some 29 }
    targetArt := BrLaw.Norms.Lei4595_1964.art7
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 7º"
    detail := "Cites 'lei4595_1964:art7' whose status is 'revogado'"
    quote := "Expedir normas e regulamentação para as designações e demais efeitos do art. 7º, desta lei."
  }

theorem fault_226_b45121a4e624_holds : fault_226_b45121a4e624.holds = true := by decide

def fault_227_fbd84a18c4c7 : Fault :=
  { cid := "fbd84a18c4c7"
    kind := .danglingRef
    citing := { art := BrLaw.Norms.Lei4595_1964.art11, path := "par1", idx := some 8 }
    targetArt := BrLaw.Norms.Lei4595_1964.art44
    targetSub := "par8"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 44, § 8º"
    detail := "Cites 'lei4595_1964:art44/par8' which does not exist (nearest existing: 'art44')"
    quote := "No exercício das atribuições a que se refere o inciso VIII do art. 10 desta Lei, o Banco Central do Brasil poderá examinar os livros e documentos das pessoas naturais ou jurídicas que detenham o contr"
  }

theorem fault_227_fbd84a18c4c7_holds : fault_227_fbd84a18c4c7.holds = true := by decide

def fault_228_5386443c72bd : Fault :=
  { cid := "5386443c72bd"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei4595_1964.art19, path := "incX", idx := some 16 }
    targetArt := BrLaw.Norms.Lei4595_1964.art53
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 53"
    detail := "Cites 'lei4595_1964:art53' whose status is 'revogado'"
    quote := "financiar as atividades industriais e rurais, estas com o favorecimento referido no art. 4º, inciso IX, e art. 53, desta lei;"
  }

theorem fault_228_5386443c72bd_holds : fault_228_5386443c72bd.holds = true := by decide

def fault_229_bd2948794c27 : Fault :=
  { cid := "bd2948794c27"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei4595_1964.art24, path := "paru", idx := some 0 }
    targetArt := BrLaw.Norms.Lei4595_1964.art4
    targetSub := "incXIV"
    witnessIdx := some 13
    witnessSub := "incXIV"
    dupCount := none
    phrase := "art. 4º, inciso XIV"
    detail := "Cites 'lei4595_1964:art4/incXIV' whose status is 'revogado'"
    quote := "As Caixas Econômicas Estaduais equiparam-se, no que couber, às Caixas Econômicas Federais, para os efeitos da legislação em vigor, estando isentas do recolhimento a que se refere o art. 4º, inciso XIV"
  }

theorem fault_229_bd2948794c27_holds : fault_229_bd2948794c27.holds = true := by decide

def fault_230_abb410f2c4a6 : Fault :=
  { cid := "abb410f2c4a6"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei8137_1990.art9, path := "incII", idx := some 1 }
    targetArt := BrLaw.Norms.Lei8137_1990.art5
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 5º e 6º"
    detail := "Cites 'lei8137_1990:art5' whose status is 'revogado'"
    quote := "5.000 (cinco mil) até 200.000 (duzentos mil) BTN, nos crimes definidos nos arts. 5º e 6º;"
  }

theorem fault_230_abb410f2c4a6_holds : fault_230_abb410f2c4a6.holds = true := by decide

def fault_231_3d9fa62d2ff2 : Fault :=
  { cid := "3d9fa62d2ff2"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei8137_1990.art9, path := "incII", idx := some 1 }
    targetArt := BrLaw.Norms.Lei8137_1990.art6
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 5º e 6º"
    detail := "Cites 'lei8137_1990:art6' whose status is 'revogado'"
    quote := "5.000 (cinco mil) até 200.000 (duzentos mil) BTN, nos crimes definidos nos arts. 5º e 6º;"
  }

theorem fault_231_3d9fa62d2ff2_holds : fault_231_3d9fa62d2ff2.holds = true := by decide

def fault_232_1bd315b97505 : Fault :=
  { cid := "1bd315b97505"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11343_2006.art63_C, path := "incI/ali_c", idx := some 3 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "inciso II do caput do art. 24"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "venda direta, observado o disposto no inciso II do caput do art. 24 da Lei nº 8.666, de 21 de junho de 1993;"
  }

theorem fault_232_1bd315b97505_holds : fault_232_1bd315b97505.holds = true := by decide

def fault_233_8a1c32185bff : Fault :=
  { cid := "8a1c32185bff"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11343_2006.art63_C, path := "incI/ali_c", idx := some 3 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 8.666, de 21 de junho de 1993"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "venda direta, observado o disposto no inciso II do caput do art. 24 da Lei nº 8.666, de 21 de junho de 1993;"
  }

theorem fault_233_8a1c32185bff_holds : fault_233_8a1c32185bff.holds = true := by decide

def fault_234_19574394fa25 : Fault :=
  { cid := "19574394fa25"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9096_1995.art36, path := "incIII", idx := some 2 }
    targetArt := BrLaw.Norms.Lei9096_1995.art39
    targetSub := "par4"
    witnessIdx := some 8
    witnessSub := "par4"
    dupCount := none
    phrase := "art. 39, § 4º"
    detail := "Cites 'lei9096_1995:art39/par4' whose status is 'revogado'"
    quote := "no caso de recebimento de doações cujo valor ultrapasse os limites previstos no art. 39, § 4º, fica suspensa por dois anos a participação no fundo partidário e será aplicada ao partido multa correspon"
  }

theorem fault_234_19574394fa25_holds : fault_234_19574394fa25.holds = true := by decide

def fault_235_c5c77b39bd2e : Fault :=
  { cid := "c5c77b39bd2e"
    kind := .danglingRef
    citing := { art := BrLaw.Norms.Lei9096_1995.art39, path := "par5", idx := some 9 }
    targetArt := BrLaw.Norms.Lei9504_1997.art81
    targetSub := "par1"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "§ 1º do art. 81"
    detail := "Cites 'lei9504_1997:art81/par1' which does not exist (nearest existing: 'art81')"
    quote := "Em ano eleitoral, os partidos políticos poderão aplicar ou distribuir pelas diversas eleições os recursos financeiros recebidos de pessoas físicas e jurídicas, observando-se o disposto no § 1º do art."
  }

theorem fault_235_c5c77b39bd2e_holds : fault_235_c5c77b39bd2e.holds = true := by decide

def fault_236_ca2114b6fd76 : Fault :=
  { cid := "ca2114b6fd76"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9096_1995.art44, path := "par3", idx := some 15 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 8.666, de 21 de junho de 1993"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "Os recursos de que trata este artigo não estão sujeitos ao regime da Lei nº 8.666, de 21 de junho de 1993, tendo os partidos políticos autonomia para contratar e realizar despesas."
  }

theorem fault_236_ca2114b6fd76_holds : fault_236_ca2114b6fd76.holds = true := by decide

def fault_237_bba974a547dd : Fault :=
  { cid := "bba974a547dd"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9096_1995.art55_B, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei9096_1995.art44
    targetSub := "par5-A"
    witnessIdx := some 18
    witnessSub := "par5-A"
    dupCount := none
    phrase := "§ 5º-A do art. 44"
    detail := "Cites 'lei9096_1995:art44/par5-A' whose status is 'inconstitucional'"
    quote := "Os partidos que, nos termos da legislação anterior, ainda possuam saldo em conta bancária específica conforme o disposto no § 5º-A do art. 44 desta Lei poderão utilizá-lo na criação e na manutenção de"
  }

theorem fault_237_bba974a547dd_holds : fault_237_bba974a547dd.holds = true := by decide

def fault_238_3408cc942ab5 : Fault :=
  { cid := "3408cc942ab5"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12529_2011.art13, path := "incVI/ali_d", idx := some 9 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 839"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "requerer ao Poder Judiciário, por meio da Procuradoria Federal junto ao Cade, mandado de busca e apreensão de objetos, papéis de qualquer natureza, assim como de livros comerciais, computadores e arqu"
  }

theorem fault_238_3408cc942ab5_holds : fault_238_3408cc942ab5.holds = true := by decide

def fault_239_14e2b905940c : Fault :=
  { cid := "14e2b905940c"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12529_2011.art13, path := "incVI/ali_d", idx := some 9 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 5.869, de 11 de janeiro de 1973"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "requerer ao Poder Judiciário, por meio da Procuradoria Federal junto ao Cade, mandado de busca e apreensão de objetos, papéis de qualquer natureza, assim como de livros comerciais, computadores e arqu"
  }

theorem fault_239_14e2b905940c_holds : fault_239_14e2b905940c.holds = true := by decide

def fault_240_5160868b1c29 : Fault :=
  { cid := "5160868b1c29"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12529_2011.art27, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12529_2011.art26
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 23 e 26"
    detail := "Cites 'lei12529_2011:art26' whose status is 'vetado'"
    quote := "As taxas de que tratam os arts. 23 e 26 desta Lei serão recolhidas ao Tesouro Nacional na forma regulamentada pelo Poder Executivo."
  }

theorem fault_240_5160868b1c29_holds : fault_240_5160868b1c29.holds = true := by decide

def fault_241_e061e42cb453 : Fault :=
  { cid := "e061e42cb453"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12529_2011.art28, path := "incI", idx := some 0 }
    targetArt := BrLaw.Norms.Lei12529_2011.art26
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 23 e 26"
    detail := "Cites 'lei12529_2011:art26' whose status is 'vetado'"
    quote := "o produto resultante da arrecadação das taxas previstas nos arts. 23 e 26 desta Lei;"
  }

theorem fault_241_e061e42cb453_holds : fault_241_e061e42cb453.holds = true := by decide

def fault_242_f3a655039804 : Fault :=
  { cid := "f3a655039804"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12529_2011.art87, path := "", idx := none }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 8.666, de 21 de junho de 1993"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "Nos crimes contra a ordem econômica, tipificados na Lei nº 8.137, de 27 de dezembro de 1990, e nos demais crimes diretamente relacionados à prática de cartel, tais como os tipificados na Lei nº 8.666,"
  }

theorem fault_242_f3a655039804_holds : fault_242_f3a655039804.holds = true := by decide

def fault_243_84e2083d32be : Fault :=
  { cid := "84e2083d32be"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12529_2011.art98, path := "par3", idx := some 2 }
    targetArt := BrLaw.Norms.Lei12529_2011.art98
    targetSub := "par2"
    witnessIdx := some 1
    witnessSub := "par2"
    dupCount := none
    phrase := "§ 2º deste artigo"
    detail := "Cites 'lei12529_2011:art98/par2' whose status is 'revogado'"
    quote := "O depósito em dinheiro não suspenderá a incidência de juros de mora e atualização monetária, podendo o Cade, na hipótese do § 2º deste artigo, promover a execução para cobrança da diferença entre o va"
  }

theorem fault_243_84e2083d32be_holds : fault_243_84e2083d32be.holds = true := by decide

def fault_244_098632496051 : Fault :=
  { cid := "098632496051"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12846_2013.art17, path := "", idx := none }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 8.666, de 21 de junho de 1993"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "A administração pública poderá também celebrar acordo de leniência com a pessoa jurídica responsável pela prática de ilícitos previstos na Lei nº 8.666, de 21 de junho de 1993, com vistas à isenção ou"
  }

theorem fault_244_098632496051_holds : fault_244_098632496051.holds = true := by decide

def fault_245_b23d60d15660 : Fault :=
  { cid := "b23d60d15660"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12846_2013.art23, path := "", idx := none }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 8.666, de 21 de junho de 1993"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "Os órgãos ou entidades dos Poderes Executivo, Legislativo e Judiciário de todas as esferas de governo deverão informar e manter atualizados, para fins de publicidade, no Cadastro Nacional de Empresas "
  }

theorem fault_245_b23d60d15660_holds : fault_245_b23d60d15660.holds = true := by decide

def fault_246_149b714cb35f : Fault :=
  { cid := "149b714cb35f"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12846_2013.art30, path := "incII", idx := some 1 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 8.666, de 21 de junho de 1993"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "atos ilícitos alcançados pela Lei nº 8.666, de 21 de junho de 1993, ou outras normas de licitações e contratos da administração pública, inclusive no tocante ao Regime Diferenciado de Contratações Púb"
  }

theorem fault_246_149b714cb35f_holds : fault_246_149b714cb35f.holds = true := by decide

def fault_247_4d6c80ed4372 : Fault :=
  { cid := "4d6c80ed4372"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12846_2013.art30, path := "incII", idx := some 1 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei12462_2011
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 12.462, de 4 de agosto de 2011"
    detail := "Live provision cites repealed statute Lei 12.462/2011 (RDC - arts. 1º a 47-A revogados) (Lei nº 14.133/2021 (art. 193, II))"
    quote := "atos ilícitos alcançados pela Lei nº 8.666, de 21 de junho de 1993, ou outras normas de licitações e contratos da administração pública, inclusive no tocante ao Regime Diferenciado de Contratações Púb"
  }

theorem fault_247_4d6c80ed4372_holds : fault_247_4d6c80ed4372.holds = true := by decide

def fault_248_7dd4b739f249 : Fault :=
  { cid := "7dd4b739f249"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei8072_1990.art9, path := "", idx := none }
    targetArt := BrLaw.Norms.DL2848_1940.art223
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 223, caput"
    detail := "Cites 'dl2848_1940:art223' whose status is 'revogado'"
    quote := "As penas fixadas no art. 6º para os crimes capitulados nos arts. 157, § 3º, 158, § 2º, 159, caput e seus §§ 1º, 2º e 3º, 213, caput, e sua combinação com o art. 223, caput e parágrafo único, 214 e sua"
  }

theorem fault_248_7dd4b739f249_holds : fault_248_7dd4b739f249.holds = true := by decide

def fault_249_275d5a44e65c : Fault :=
  { cid := "275d5a44e65c"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei8072_1990.art9, path := "", idx := none }
    targetArt := BrLaw.Norms.DL2848_1940.art224
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 224"
    detail := "Cites 'dl2848_1940:art224' whose status is 'revogado'"
    quote := "As penas fixadas no art. 6º para os crimes capitulados nos arts. 157, § 3º, 158, § 2º, 159, caput e seus §§ 1º, 2º e 3º, 213, caput, e sua combinação com o art. 223, caput e parágrafo único, 214 e sua"
  }

theorem fault_249_275d5a44e65c_holds : fault_249_275d5a44e65c.holds = true := by decide

def fault_250_8ca40d6de66a : Fault :=
  { cid := "8ca40d6de66a"
    kind := .parUnicoVsPar1
    citing := { art := BrLaw.Norms.Lei9504_1997.art15, path := "par2", idx := some 5 }
    targetArt := BrLaw.Norms.Lei4737_1965.art8
    targetSub := "par1"
    witnessIdx := some 0
    witnessSub := "paru"
    dupCount := none
    phrase := "§ 1º do art. 8º"
    detail := "Cites '§ 1º' (art8/par1), but article only has 'parágrafo único' (art8/paru)"
    quote := "Aos candidatos a que se refere o § 1º do art. 8º, é permitido requerer novo número ao órgão de direção de seu partido, independentemente do sorteio a que se refere o § 2º do art. 100 da Lei nº 4.737, "
  }

theorem fault_250_8ca40d6de66a_holds : fault_250_8ca40d6de66a.holds = true := by decide

def fault_251_4879227d07bf : Fault :=
  { cid := "4879227d07bf"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9504_1997.art23, path := "par4/incII", idx := some 10 }
    targetArt := BrLaw.Norms.Lei9504_1997.art23
    targetSub := "par1/incI"
    witnessIdx := some 1
    witnessSub := "par1/incI"
    dupCount := none
    phrase := "inciso I do § 1º deste artigo"
    detail := "Cites 'lei9504_1997:art23/par1/incI' whose status is 'revogado'"
    quote := "depósitos em espécie devidamente identificados até o limite fixado no inciso I do § 1º deste artigo."
  }

theorem fault_251_4879227d07bf_holds : fault_251_4879227d07bf.holds = true := by decide

def fault_252_454b3c257bd6 : Fault :=
  { cid := "454b3c257bd6"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9504_1997.art73, path := "par7", idx := some 22 }
    targetArt := BrLaw.Norms.Lei8429_1992.art11
    targetSub := "incI"
    witnessIdx := some 0
    witnessSub := "incI"
    dupCount := none
    phrase := "art. 11, inciso I"
    detail := "Cites 'lei8429_1992:art11/incI' whose status is 'revogado'"
    quote := "As condutas enumeradas no caput caracterizam, ainda, atos de improbidade administrativa, a que se refere o art. 11, inciso I, da Lei nº 8.429, de 2 de junho de 1992, e sujeitando-se às disposições daq"
  }

theorem fault_252_454b3c257bd6_holds : fault_252_454b3c257bd6.holds = true := by decide

def fault_253_0fc82368876c : Fault :=
  { cid := "0fc82368876c"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12527_2011.art16, path := "par3", idx := some 6 }
    targetArt := BrLaw.Norms.Lei12527_2011.art35
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 35"
    detail := "Cites 'lei12527_2011:art35' whose status is 'vetado'"
    quote := "Negado o acesso à informação pela Controladoria-Geral da União, poderá ser interposto recurso à Comissão Mista de Reavaliação de Informações, a que se refere o art. 35."
  }

theorem fault_253_0fc82368876c_holds : fault_253_0fc82368876c.holds = true := by decide

def fault_254_3d3c48225ec2 : Fault :=
  { cid := "3d3c48225ec2"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12527_2011.art17, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12527_2011.art35
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 35"
    detail := "Cites 'lei12527_2011:art35' whose status is 'vetado'"
    quote := "No caso de indeferimento de pedido de desclassificação de informação protocolado em órgão da administração pública federal, poderá o requerente recorrer ao Ministro de Estado da área, sem prejuízo das"
  }

theorem fault_254_3d3c48225ec2_holds : fault_254_3d3c48225ec2.holds = true := by decide

def fault_255_b9f9fd82fef8 : Fault :=
  { cid := "b9f9fd82fef8"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12527_2011.art17, path := "par2", idx := some 1 }
    targetArt := BrLaw.Norms.Lei12527_2011.art35
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 35"
    detail := "Cites 'lei12527_2011:art35' whose status is 'vetado'"
    quote := "Indeferido o recurso previsto no caput que tenha como objeto a desclassificação de informação secreta ou ultrassecreta, caberá recurso à Comissão Mista de Reavaliação de Informações prevista no art. 3"
  }

theorem fault_255_b9f9fd82fef8_holds : fault_255_b9f9fd82fef8.holds = true := by decide

def fault_256_05e7f043bc1f : Fault :=
  { cid := "05e7f043bc1f"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12527_2011.art27, path := "par3", idx := some 10 }
    targetArt := BrLaw.Norms.Lei12527_2011.art35
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 35"
    detail := "Cites 'lei12527_2011:art35' whose status is 'vetado'"
    quote := "A autoridade ou outro agente público que classificar informação como ultrassecreta deverá encaminhar a decisão de que trata o art. 28 à Comissão Mista de Reavaliação de Informações, a que se refere o "
  }

theorem fault_256_05e7f043bc1f_holds : fault_256_05e7f043bc1f.holds = true := by decide

def fault_257_c60bb31f32f1 : Fault :=
  { cid := "c60bb31f32f1"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9782_1999.art23, path := "par8", idx := some 7 }
    targetArt := BrLaw.Norms.Lei9782_1999.art12
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 12"
    detail := "Cites 'lei9782_1999:art12' whose status is 'revogado'"
    quote := "O disposto no § 7º aplica-se ao contido nos §§ 1º a 8º do art. 12 e parágrafo único do art. 50 da Lei nº 6.360, de 1976, no § 2º do art. 3º do Decreto-Lei nº 986, de 21 de outubro de 1969, e § 3º do a"
  }

theorem fault_257_c60bb31f32f1_holds : fault_257_c60bb31f32f1.holds = true := by decide

def fault_258_01726e850479 : Fault :=
  { cid := "01726e850479"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9478_1997.art14, path := "par1", idx := some 0 }
    targetArt := BrLaw.Norms.Lei9478_1997.art12
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 12"
    detail := "Cites 'lei9478_1997:art12' whose status is 'vetado'"
    quote := "Durante o impedimento, o ex-Diretor que não tiver sido exonerado nos termos do art. 12 poderá continuar prestando serviço à ANP, ou a qualquer órgão da Administração Direta da União, mediante remunera"
  }

theorem fault_258_01726e850479_holds : fault_258_01726e850479.holds = true := by decide

def fault_259_a42f6d32ad40 : Fault :=
  { cid := "a42f6d32ad40"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12850_2013.art3, path := "par2", idx := some 9 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "parágrafo único do art. 61"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "No caso do § 1º, fica dispensada a publicação de que trata o parágrafo único do art. 61 da Lei nº 8.666, de 21 de junho de 1993, devendo ser comunicado o órgão de controle interno da realização da con"
  }

theorem fault_259_a42f6d32ad40_holds : fault_259_a42f6d32ad40.holds = true := by decide

def fault_260_139950ae1079 : Fault :=
  { cid := "139950ae1079"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12850_2013.art3, path := "par2", idx := some 9 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 8.666, de 21 de junho de 1993"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "No caso do § 1º, fica dispensada a publicação de que trata o parágrafo único do art. 61 da Lei nº 8.666, de 21 de junho de 1993, devendo ser comunicado o órgão de controle interno da realização da con"
  }

theorem fault_260_139950ae1079_holds : fault_260_139950ae1079.holds = true := by decide

def fault_261_f3e0f6a0e6b4 : Fault :=
  { cid := "f3e0f6a0e6b4"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9427_1996.art10, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei9427_1996.art6
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 6º"
    detail := "Cites 'lei9427_1996:art6' whose status is 'revogado'"
    quote := "Os cargos em comissão da autarquia serão exercidos, preferencialmente, por servidores ocupantes de cargo de carreira técnica ou profissional da autarquia, aplicando-se-lhes as mesmas restrições do art"
  }

theorem fault_261_f3e0f6a0e6b4_holds : fault_261_f3e0f6a0e6b4.holds = true := by decide

def fault_262_a48ddd2f781e : Fault :=
  { cid := "a48ddd2f781e"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9427_1996.art23, path := "", idx := none }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 8.666, de 21 de junho de 1993"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "As licitações realizadas para outorga de concessões devem observar o disposto nesta Lei, nas Leis nºs 8.987, de 13 de fevereiro de 1995, 9.074, de 7 de julho de 1995, e, como norma geral, a Lei nº 8.6"
  }

theorem fault_262_a48ddd2f781e_holds : fault_262_a48ddd2f781e.holds = true := by decide

def fault_263_48824411f0bd : Fault :=
  { cid := "48824411f0bd"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9427_1996.art23, path := "par1", idx := some 0 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 25"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "Nas licitações destinadas a contratar concessões e permissões de serviço público e uso de bem público é vedada a declaração de inexigibilidade prevista no art. 25 da Lei nº 8.666, de 21 de junho de 19"
  }

theorem fault_263_48824411f0bd_holds : fault_263_48824411f0bd.holds = true := by decide

def fault_264_f28997be1431 : Fault :=
  { cid := "f28997be1431"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9427_1996.art23, path := "par1", idx := some 0 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 8.666, de 21 de junho de 1993"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "Nas licitações destinadas a contratar concessões e permissões de serviço público e uso de bem público é vedada a declaração de inexigibilidade prevista no art. 25 da Lei nº 8.666, de 21 de junho de 19"
  }

theorem fault_264_f28997be1431_holds : fault_264_f28997be1431.holds = true := by decide

def fault_265_d189f7d6bf81 : Fault :=
  { cid := "d189f7d6bf81"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9427_1996.art26, path := "par11", idx := some 46 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "§ 1º do art. 56"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "Nos processos de outorga de autorização, inclusive na realização dos estudos e dos projetos, é facultada ao agente interessado a apresentação de qualquer uma das modalidades de garantia previstas no §"
  }

theorem fault_265_d189f7d6bf81_holds : fault_265_d189f7d6bf81.holds = true := by decide

def fault_266_a254723df955 : Fault :=
  { cid := "a254723df955"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9427_1996.art26, path := "par11", idx := some 46 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 8.666, de 21 de junho de 1993"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "Nos processos de outorga de autorização, inclusive na realização dos estudos e dos projetos, é facultada ao agente interessado a apresentação de qualquer uma das modalidades de garantia previstas no §"
  }

theorem fault_266_a254723df955_holds : fault_266_a254723df955.holds = true := by decide

def fault_267_fc5a0451c0ad : Fault :=
  { cid := "fc5a0451c0ad"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9427_1996.art29, path := "par2", idx := some 1 }
    targetArt := BrLaw.Norms.Lei9427_1996.art6
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 6º e 8º"
    detail := "Cites 'lei9427_1996:art6' whose status is 'revogado'"
    quote := "Para as nomeações de que trata o parágrafo anterior não terá aplicação o disposto nos arts. 6º e 8º desta Lei."
  }

theorem fault_267_fc5a0451c0ad_holds : fault_267_fc5a0451c0ad.holds = true := by decide

def fault_268_c4527a0ef063 : Fault :=
  { cid := "c4527a0ef063"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9427_1996.art29, path := "par2", idx := some 1 }
    targetArt := BrLaw.Norms.Lei9427_1996.art8
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 6º e 8º"
    detail := "Cites 'lei9427_1996:art8' whose status is 'revogado'"
    quote := "Para as nomeações de que trata o parágrafo anterior não terá aplicação o disposto nos arts. 6º e 8º desta Lei."
  }

theorem fault_268_c4527a0ef063_holds : fault_268_c4527a0ef063.holds = true := by decide

def fault_269_e33148404fd5 : Fault :=
  { cid := "e33148404fd5"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9472_1997.art103, path := "par2", idx := some 1 }
    targetArt := BrLaw.Norms.Lei9472_1997.art81
    targetSub := "paru"
    witnessIdx := some 2
    witnessSub := "paru"
    dupCount := none
    phrase := "parágrafo único do art. 81"
    detail := "Cites 'lei9472_1997:art81/paru' whose status is 'revogado'"
    quote := "São vedados os subsídios entre modalidades de serviços e segmentos de usuários, ressalvado o disposto no parágrafo único do art. 81 desta Lei."
  }

theorem fault_269_e33148404fd5_holds : fault_269_e33148404fd5.holds = true := by decide

def fault_270_33bea9c3cdd8 : Fault :=
  { cid := "33bea9c3cdd8"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei10637_2002.art8, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei10637_2002.art6
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 1º a 6º"
    detail := "Cites 'lei10637_2002:art6' whose status is 'revogado'"
    quote := "Permanecem sujeitas às normas da legislação da contribuição para o PIS/Pasep, vigentes anteriormente a esta Lei, não se lhes aplicando as disposições dos arts. 1º a 6º:"
  }

theorem fault_270_33bea9c3cdd8_holds : fault_270_33bea9c3cdd8.holds = true := by decide

def fault_271_b5f4cd3b90eb : Fault :=
  { cid := "b5f4cd3b90eb"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei10637_2002.art47, path := "par6/incI", idx := some 12 }
    targetArt := BrLaw.Norms.Lei10637_2002.art6
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 1º a 6º"
    detail := "Cites 'lei10637_2002:art6' whose status is 'revogado'"
    quote := "em relação ao PIS/Pasep, não se aplica o disposto nos arts. 1º a 6º;"
  }

theorem fault_271_b5f4cd3b90eb_holds : fault_271_b5f4cd3b90eb.holds = true := by decide

def fault_272_f69a50b5269a : Fault :=
  { cid := "f69a50b5269a"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei10637_2002.art68, path := "incII", idx := some 1 }
    targetArt := BrLaw.Norms.Lei10637_2002.art6
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 1º a 6º"
    detail := "Cites 'lei10637_2002:art6' whose status is 'revogado'"
    quote := "a partir de 1º de dezembro de 2002, em relação aos arts. 1º a 6º e 8º a 11;"
  }

theorem fault_272_f69a50b5269a_holds : fault_272_f69a50b5269a.holds = true := by decide

def fault_273_88256666d5a4 : Fault :=
  { cid := "88256666d5a4"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9307_1996.art33, path := "par1", idx := some 0 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei no 5.869, de 11 de janeiro de 1973"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "A demanda para a declaração de nulidade da sentença arbitral, parcial ou final, seguirá as regras do procedimento comum, previstas na Lei no 5.869, de 11 de janeiro de 1973 (Código de Processo Civil),"
  }

theorem fault_273_88256666d5a4_holds : fault_273_88256666d5a4.holds = true := by decide

def fault_274_8d0759bc1291 : Fault :=
  { cid := "8d0759bc1291"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9430_1996.art14, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei9249_1995.art13
    targetSub := "incI"
    witnessIdx := some 0
    witnessSub := "incI"
    dupCount := none
    phrase := "inciso I do art. 13"
    detail := "Cites 'lei9249_1995:art13/incI' whose status is 'revogado'"
    quote := "A partir do ano-calendário de 1997, ficam revogadas as normas previstas no art. 43 da Lei nº 8.981, de 20 de janeiro de 1995, com as alterações da Lei nº 9.065, de 20 de junho de 1995, bem como a auto"
  }

theorem fault_274_8d0759bc1291_holds : fault_274_8d0759bc1291.holds = true := by decide

def fault_275_ddfd9872d35c : Fault :=
  { cid := "ddfd9872d35c"
    kind := .danglingRef
    citing := { art := BrLaw.Norms.Lei14790_2023.art58, path := "incI", idx := some 0 }
    targetArt := BrLaw.Norms.Lei14790_2023.art39
    targetSub := "incVI"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "inciso VI do caput do art. 39"
    detail := "Cites 'lei14790_2023:art39/incVI' which does not exist (nearest existing: 'art39')"
    quote := "quanto ao inciso VI do caput do art. 39, a partir da data de vigência da regulamentação do Ministério da Fazenda que possibilite aos interessados a apresentação de pedido de autorização para a explora"
  }

theorem fault_275_ddfd9872d35c_holds : fault_275_ddfd9872d35c.holds = true := by decide

def fault_276_4405bd5428b2 : Fault :=
  { cid := "4405bd5428b2"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12865_2013.art18, path := "par4", idx := some 3 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei12462_2011
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 12.462, de 4 de agosto de 2011"
    detail := "Live provision cites repealed statute Lei 12.462/2011 (RDC - arts. 1º a 47-A revogados) (Lei nº 14.133/2021 (art. 193, II))"
    quote := "Para os fins previstos no § 3º, o Banco do Brasil S.A. ou suas subsidiárias poderão utilizar o Regime Diferenciado de Contratações Públicas (RDC), instituído pela Lei nº 12.462, de 4 de agosto de 2011"
  }

theorem fault_276_4405bd5428b2_holds : fault_276_4405bd5428b2.holds = true := by decide

def fault_277_10af317ba600 : Fault :=
  { cid := "10af317ba600"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12865_2013.art21, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei11508_2007.art2
    targetSub := "par4/incI"
    witnessIdx := some 11
    witnessSub := "par4/incI"
    dupCount := none
    phrase := "inciso I do § 4º do art. 2º"
    detail := "Cites 'lei11508_2007:art2/par4/incI' whose status is 'revogado'"
    quote := "O prazo de 48 (quarenta e oito) meses previsto no inciso I do § 4º do art. 2º da Lei nº 11.508, de 20 de julho de 2007, com a redação dada por esta Lei, aplica-se às Zonas de Processamento de Exportaç"
  }

theorem fault_277_10af317ba600_holds : fault_277_10af317ba600.holds = true := by decide

def fault_278_45d8a7ac0018 : Fault :=
  { cid := "45d8a7ac0018"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12865_2013.art40, path := "par3", idx := some 4 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "inciso V do caput do art. 269"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "O sujeito passivo que possuir ação judicial em curso na qual requer o restabelecimento de sua opção ou a sua reinclusão em outros parcelamentos, para fazer jus à inclusão dos débitos abrangidos pelos "
  }

theorem fault_278_45d8a7ac0018_holds : fault_278_45d8a7ac0018.holds = true := by decide

def fault_279_65a8a9083283 : Fault :=
  { cid := "65a8a9083283"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12865_2013.art40, path := "par3", idx := some 4 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 5.869, de 11 de janeiro de 1973"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "O sujeito passivo que possuir ação judicial em curso na qual requer o restabelecimento de sua opção ou a sua reinclusão em outros parcelamentos, para fazer jus à inclusão dos débitos abrangidos pelos "
  }

theorem fault_279_65a8a9083283_holds : fault_279_65a8a9083283.holds = true := by decide

def fault_281_a419fa977713 : Fault :=
  { cid := "a419fa977713"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei10833_2003.art58_B, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei10833_2003.art58
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 58"
    detail := "Cites 'lei10833_2003:art58' whose status is 'revogado'"
    quote := "Ficam reduzidas a 0% (zero por cento) as alíquotas da Contribuição para o PIS/Pasep e da Cofins em relação às receitas decorrentes da venda dos produtos de que trata o art. 58- A desta Lei auferidas p"
  }

theorem fault_281_a419fa977713_holds : fault_281_a419fa977713.holds = true := by decide

def fault_282_d57113cec501 : Fault :=
  { cid := "d57113cec501"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei10833_2003.art58_E, path := "incII", idx := some 1 }
    targetArt := BrLaw.Norms.Lei10833_2003.art58
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 58"
    detail := "Cites 'lei10833_2003:art58' whose status is 'revogado'"
    quote := "varejista que adquirir os produtos de que trata o art. 58- A desta Lei, diretamente de estabelecimento industrial, de importador ou diretamente de encomendante equiparado na forma do inciso III do cap"
  }

theorem fault_282_d57113cec501_holds : fault_282_d57113cec501.holds = true := by decide

def fault_283_55a98a96b797 : Fault :=
  { cid := "55a98a96b797"
    kind := .danglingRef
    citing := { art := BrLaw.Norms.Lei10833_2003.art58_L, path := "incI", idx := some 0 }
    targetArt := BrLaw.Norms.Lei10833_2003.art58
    targetSub := "par4"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "§ 4º do art. 58"
    detail := "Cites 'lei10833_2003:art58/par4' which does not exist (nearest existing: 'art58')"
    quote := "até 70% (setenta por cento) do preço de referência do produto, apurado na forma dos incisos I ou II do § 4º do art. 58- J desta Lei, adotando-se como residual, para cada tipo de produto, o menor valor"
  }

theorem fault_283_55a98a96b797_holds : fault_283_55a98a96b797.holds = true := by decide

def fault_284_651cc13da44d : Fault :=
  { cid := "651cc13da44d"
    kind := .danglingRef
    citing := { art := BrLaw.Norms.Lei10833_2003.art58_N, path := "paru", idx := some 2 }
    targetArt := BrLaw.Norms.Lei10833_2003.art58_A
    targetSub := "paru"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "parágrafo único do art. 58-A"
    detail := "Cites 'lei10833_2003:art58-A/paru' which does not exist (nearest existing: 'art58-A')"
    quote := "Quando a industrialização se der por encomenda, o imposto será devido na saída do estabelecimento que industrializar os produtos, observado o disposto no parágrafo único do art. 58-A desta Lei."
  }

theorem fault_284_651cc13da44d_holds : fault_284_651cc13da44d.holds = true := by decide

def fault_285_cc21b0b541af : Fault :=
  { cid := "cc21b0b541af"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei10833_2003.art58_O, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei10833_2003.art58
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 58"
    detail := "Cites 'lei10833_2003:art58' whose status is 'revogado'"
    quote := "A opção pelo regime especial previsto no art. 58- J desta Lei poderá ser exercida a qualquer tempo e produzirá efeitos a partir do primeiro dia do mês subsequente."
  }

theorem fault_285_cc21b0b541af_holds : fault_285_cc21b0b541af.holds = true := by decide

def fault_286_bb99fef455a4 : Fault :=
  { cid := "bb99fef455a4"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei10833_2003.art93, path := "incIV", idx := some 3 }
    targetArt := BrLaw.Norms.Lei10833_2003.art49
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 49 a 51"
    detail := "Cites 'lei10833_2003:art49' whose status is 'revogado'"
    quote := "aos arts. 49 a 51 e 53 a 58 desta Lei, a partir do 1º dia do quarto mês subseqüente ao de sua publicação;"
  }

theorem fault_286_bb99fef455a4_holds : fault_286_bb99fef455a4.holds = true := by decide

def fault_287_092b96903a86 : Fault :=
  { cid := "092b96903a86"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei10833_2003.art93, path := "incIV", idx := some 3 }
    targetArt := BrLaw.Norms.Lei10833_2003.art50
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 49 a 51"
    detail := "Cites 'lei10833_2003:art50' whose status is 'revogado'"
    quote := "aos arts. 49 a 51 e 53 a 58 desta Lei, a partir do 1º dia do quarto mês subseqüente ao de sua publicação;"
  }

theorem fault_287_092b96903a86_holds : fault_287_092b96903a86.holds = true := by decide

def fault_288_6e9bfbe7640f : Fault :=
  { cid := "6e9bfbe7640f"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei10833_2003.art93, path := "incV", idx := some 4 }
    targetArt := BrLaw.Norms.Lei10833_2003.art52
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 52"
    detail := "Cites 'lei10833_2003:art52' whose status is 'revogado'"
    quote := "ao art. 52 desta Lei, a partir do 1º dia do segundo mês subseqüente ao de publicação desta Lei;"
  }

theorem fault_288_6e9bfbe7640f_holds : fault_288_6e9bfbe7640f.holds = true := by decide

def fault_289_403ff01da3ad : Fault :=
  { cid := "403ff01da3ad"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei13019_2014.art66, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei13019_2014.art22
    targetSub := "incIX"
    witnessIdx := some 9
    witnessSub := "incIX"
    dupCount := none
    phrase := "inciso IX do art. 22"
    detail := "Cites 'lei13019_2014:art22/incIX' whose status is 'revogado'"
    quote := "A prestação de contas relativa à execução do termo de colaboração ou de fomento dar-se-á mediante a análise dos documentos previstos no plano de trabalho, nos termos do inciso IX do art. 22, além dos "
  }

theorem fault_289_403ff01da3ad_holds : fault_289_403ff01da3ad.holds = true := by decide

def fault_290_c9d5b06e3cc8 : Fault :=
  { cid := "c9d5b06e3cc8"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei13019_2014.art84, path := "", idx := none }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 8.666, de 21 de junho de 1993"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "Não se aplica às parcerias regidas por esta Lei o disposto na Lei nº 8.666, de 21 de junho de 1993."
  }

theorem fault_290_c9d5b06e3cc8_holds : fault_290_c9d5b06e3cc8.holds = true := by decide

def fault_291_a61a792fee50 : Fault :=
  { cid := "a61a792fee50"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei13019_2014.art84, path := "paru", idx := some 0 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 116"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "São regidos pelo art. 116 da Lei nº 8.666, de 21 de junho de 1993, convênios:"
  }

theorem fault_291_a61a792fee50_holds : fault_291_a61a792fee50.holds = true := by decide

def fault_292_ab4bc0d98beb : Fault :=
  { cid := "ab4bc0d98beb"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei13019_2014.art84, path := "paru", idx := some 0 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 8.666, de 21 de junho de 1993"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "São regidos pelo art. 116 da Lei nº 8.666, de 21 de junho de 1993, convênios:"
  }

theorem fault_292_ab4bc0d98beb_holds : fault_292_ab4bc0d98beb.holds = true := by decide

def fault_293_b8a53347bdf3 : Fault :=
  { cid := "b8a53347bdf3"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.LC160_2017.art10, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12973_2014.art30
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 30"
    detail := "Cites 'lei12973_2014:art30' whose status is 'revogado'"
    quote := "O disposto nos §§ 4º e 5º do art. 30 da Lei nº 12.973, de 13 de maio de 2014, aplica-se inclusive aos incentivos e aos benefícios fiscais ou financeiro-fiscais de ICMS instituídos em desacordo com o d"
  }

theorem fault_293_b8a53347bdf3_holds : fault_293_b8a53347bdf3.holds = true := by decide

def fault_294_0d405f79bfb1 : Fault :=
  { cid := "0d405f79bfb1"
    kind := .duplicateDesignation
    citing := { art := BrLaw.Norms.Lei6766_1979.art4, path := "incIII", idx := some 2 }
    targetArt := BrLaw.Norms.Lei6766_1979.art4
    targetSub := "incIII"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "III"
    detail := "2 provisions share exact designation path 'art4/incIII'"
    quote := "III - ao longo das faixas de domínio público das rodovias, a reserva de faixa não edificável de, no mínimo, 15 (quinze) metros de cada lado poderá ser || III-A. - ao longo da faixa de domínio das ferr"
  }

theorem fault_294_0d405f79bfb1_holds : fault_294_0d405f79bfb1.holds = true := by decide

def fault_295_658fe466820d : Fault :=
  { cid := "658fe466820d"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei10522_2002.art18, path := "incIII", idx := some 2 }
    targetArt := BrLaw.Norms.Lei7689_1988.art9
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 9º"
    detail := "Cites 'lei7689_1988:art9' whose status is 'inconstitucional'"
    quote := "à contribuição ao Fundo de Investimento Social - Finsocial, exigida das empresas exclusivamente vendedoras de mercadorias e mistas, com fundamento no art. 9º da Lei nº 7.689, de 1988, na alíquota supe"
  }

theorem fault_295_658fe466820d_holds : fault_295_658fe466820d.holds = true := by decide

def fault_296_11bab8a33176 : Fault :=
  { cid := "11bab8a33176"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei6938_1981.art9_A, path := "par7", idx := some 12 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei4771_1965
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 44-A"
    detail := "Live provision cites repealed statute Código Florestal de 1965 (Lei 4.771/1965) (Lei nº 12.651/2012 (art. 83))"
    quote := "As áreas que tenham sido instituídas na forma de servidão florestal, nos termos do art. 44-A da Lei nº 4.771, de 15 de setembro de 1965, passam a ser consideradas, pelo efeito desta Lei, como de servi"
  }

theorem fault_296_11bab8a33176_holds : fault_296_11bab8a33176.holds = true := by decide

def fault_297_2bf6ed9ea4b8 : Fault :=
  { cid := "2bf6ed9ea4b8"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei6938_1981.art9_A, path := "par7", idx := some 12 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei4771_1965
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 4.771, de 15 de setembro de 1965"
    detail := "Live provision cites repealed statute Código Florestal de 1965 (Lei 4.771/1965) (Lei nº 12.651/2012 (art. 83))"
    quote := "As áreas que tenham sido instituídas na forma de servidão florestal, nos termos do art. 44-A da Lei nº 4.771, de 15 de setembro de 1965, passam a ser consideradas, pelo efeito desta Lei, como de servi"
  }

theorem fault_297_2bf6ed9ea4b8_holds : fault_297_2bf6ed9ea4b8.holds = true := by decide

def fault_298_64eb0eac8a4a : Fault :=
  { cid := "64eb0eac8a4a"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9311_1996.art2, path := "incI", idx := some 0 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 890"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "o lançamento a débito, por instituição financeira, em contas correntes de depósito, em contas correntes de empréstimo, em contas de depósito de poupança, de depósito judicial e de depósitos em consign"
  }

theorem fault_298_64eb0eac8a4a_holds : fault_298_64eb0eac8a4a.holds = true := by decide

def fault_299_26557761dfb4 : Fault :=
  { cid := "26557761dfb4"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9311_1996.art2, path := "incI", idx := some 0 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei n° 5.869, de 11 de janeiro de 1973"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "o lançamento a débito, por instituição financeira, em contas correntes de depósito, em contas correntes de empréstimo, em contas de depósito de poupança, de depósito judicial e de depósitos em consign"
  }

theorem fault_299_26557761dfb4_holds : fault_299_26557761dfb4.holds = true := by decide

def fault_300_bbaccd9138b6 : Fault :=
  { cid := "bbaccd9138b6"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "incI", idx := some 0 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 890"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "nos lançamentos a débito em contas de depósito de poupança, de depósito judicial e de depósito em consignação de pagamento de que tratam os parágrafos do art. 890 da Lei n° 5.869, de 11 de janeiro de "
  }

theorem fault_300_bbaccd9138b6_holds : fault_300_bbaccd9138b6.holds = true := by decide

def fault_301_4aa7259b95cb : Fault :=
  { cid := "4aa7259b95cb"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "incI", idx := some 0 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei n° 5.869, de 11 de janeiro de 1973"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "nos lançamentos a débito em contas de depósito de poupança, de depósito judicial e de depósito em consignação de pagamento de que tratam os parágrafos do art. 890 da Lei n° 5.869, de 11 de janeiro de "
  }

theorem fault_301_4aa7259b95cb_holds : fault_301_4aa7259b95cb.holds = true := by decide

def fault_302_48f2c3a05712 : Fault :=
  { cid := "48f2c3a05712"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "incIII", idx := some 2 }
    targetArt := BrLaw.Norms.Lei4728_1965.art49
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 49 e 50"
    detail := "Cites 'lei4728_1965:art49' whose status is 'revogado'"
    quote := "nos lançamentos em contas correntes de depósito das sociedades corretoras de títulos, valores mobiliários e câmbio, das sociedades distribuidoras de títulos e valores mobiliários, das sociedades de in"
  }

theorem fault_302_48f2c3a05712_holds : fault_302_48f2c3a05712.holds = true := by decide

def fault_303_96898770307f : Fault :=
  { cid := "96898770307f"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "incIII", idx := some 2 }
    targetArt := BrLaw.Norms.Lei4728_1965.art50
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 49 e 50"
    detail := "Cites 'lei4728_1965:art50' whose status is 'revogado'"
    quote := "nos lançamentos em contas correntes de depósito das sociedades corretoras de títulos, valores mobiliários e câmbio, das sociedades distribuidoras de títulos e valores mobiliários, das sociedades de in"
  }

theorem fault_303_96898770307f_holds : fault_303_96898770307f.holds = true := by decide

def fault_304_90b5248df620 : Fault :=
  { cid := "90b5248df620"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "par10/incII", idx := some 26 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 890"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "as contas de depósitos judiciais e de depósitos em consignação em pagamento de que tratam os parágrafos do art. 890 da Lei nº 5.869, de 11 de janeiro de 1973;"
  }

theorem fault_304_90b5248df620_holds : fault_304_90b5248df620.holds = true := by decide

def fault_305_df203ff49d3e : Fault :=
  { cid := "df203ff49d3e"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "par10/incII", idx := some 26 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 5.869, de 11 de janeiro de 1973"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "as contas de depósitos judiciais e de depósitos em consignação em pagamento de que tratam os parágrafos do art. 890 da Lei nº 5.869, de 11 de janeiro de 1973;"
  }

theorem fault_305_df203ff49d3e_holds : fault_305_df203ff49d3e.holds = true := by decide

def fault_306_396295da2621 : Fault :=
  { cid := "396295da2621"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9311_1996.art16, path := "par2", idx := some 5 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 890"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "O disposto no § 1º deste artigo não se aplica às contas de depósito de poupança não integradas a contas correntes de depósito para investimento, cujos titulares sejam pessoas físicas, bem como às cont"
  }

theorem fault_306_396295da2621_holds : fault_306_396295da2621.holds = true := by decide

def fault_307_d6a3d2833e04 : Fault :=
  { cid := "d6a3d2833e04"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9311_1996.art16, path := "par2", idx := some 5 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 5.869, de 11 de janeiro de 1973"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "O disposto no § 1º deste artigo não se aplica às contas de depósito de poupança não integradas a contas correntes de depósito para investimento, cujos titulares sejam pessoas físicas, bem como às cont"
  }

theorem fault_307_d6a3d2833e04_holds : fault_307_d6a3d2833e04.holds = true := by decide

def fault_308_9c52ffe19feb : Fault :=
  { cid := "9c52ffe19feb"
    kind := .parUnicoVsPar1
    citing := { art := BrLaw.Norms.LC63_1990.art3, path := "par1/incII", idx := some 4 }
    targetArt := BrLaw.Norms.CF88.art146
    targetSub := "paru"
    witnessIdx := some 7
    witnessSub := "par1"
    dupCount := none
    phrase := "parágrafo único do art. 146"
    detail := "Cites 'parágrafo único' (art146/paru), but article now has numbered '§ 1º' (art146/par1)"
    quote := "nas hipóteses de tributação simplificada a que se refere o parágrafo único do art. 146 da Constituição Federal, e, em outras situações, em que se dispensem os controles de entrada, considerar-se-á com"
  }

theorem fault_308_9c52ffe19feb_holds : fault_308_9c52ffe19feb.holds = true := by decide

def fault_309_158b960acfe2 : Fault :=
  { cid := "158b960acfe2"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei5764_1971.art77, path := "incII", idx := some 1 }
    targetArt := BrLaw.Norms.Inactive.inactive_dl7661_1945
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Decreto-Lei n. 7.661, de 21 de junho de 1945"
    detail := "Live provision cites repealed statute Decreto-Lei 7.661/1945 (Antiga Lei de Falências) (Lei nº 11.101/2005 (art. 200))"
    quote := "proceder à venda dos bens necessários ao pagamento do passivo da sociedade, observadas, no que couber, as normas constantes dos artigos 117 e 118 do Decreto-Lei n. 7.661, de 21 de junho de 1945."
  }

theorem fault_309_158b960acfe2_holds : fault_309_158b960acfe2.holds = true := by decide

def fault_310_d7161a530350 : Fault :=
  { cid := "d7161a530350"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11096_2005.art13, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei11096_2005.art11
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 11"
    detail := "Cites 'lei11096_2005:art11' whose status is 'revogado'"
    quote := "As pessoas jurídicas de direito privado, mantenedoras de instituições de ensino superior, sem fins lucrativos, que adotarem as regras de seleção de estudantes bolsistas a que se refere o art. 11 desta"
  }

theorem fault_310_d7161a530350_holds : fault_310_d7161a530350.holds = true := by decide

def fault_311_0df7cd25e7be : Fault :=
  { cid := "0df7cd25e7be"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11096_2005.art14, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei11096_2005.art11
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 11"
    detail := "Cites 'lei11096_2005:art11' whose status is 'revogado'"
    quote := "Terão prioridade na distribuição dos recursos disponíveis no Fundo de Financiamento ao Estudante do Ensino Superior - FIES as instituições de direito privado que aderirem ao Prouni na forma do art. 5º"
  }

theorem fault_311_0df7cd25e7be_holds : fault_311_0df7cd25e7be.holds = true := by decide

def fault_313_bae1291854b7 : Fault :=
  { cid := "bae1291854b7"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei10865_2004.art15, path := "par9", idx := some 21 }
    targetArt := BrLaw.Norms.Lei10833_2003.art49
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 49"
    detail := "Cites 'lei10833_2003:art49' whose status is 'revogado'"
    quote := "As pessoas jurídicas de que trata o art. 49 da Lei nº 10.833, de 29 de dezembro de 2003, poderão descontar créditos, para fins de determinação da contribuição para o PIS/PASEP e da COFINS, em relação "
  }

theorem fault_313_bae1291854b7_holds : fault_313_bae1291854b7.holds = true := by decide

def fault_314_de2f6019a227 : Fault :=
  { cid := "de2f6019a227"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei10865_2004.art15, path := "par10", idx := some 22 }
    targetArt := BrLaw.Norms.Lei10833_2003.art52
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 52"
    detail := "Cites 'lei10833_2003:art52' whose status is 'revogado'"
    quote := "As pessoas jurídicas submetidas ao regime especial de que trata o art. 52 da Lei nº 10.833, de 29 de dezembro de 2003, poderão descontar créditos, para fins de determinação da contribuição para o PIS/"
  }

theorem fault_314_de2f6019a227_holds : fault_314_de2f6019a227.holds = true := by decide

def fault_315_40224363250d : Fault :=
  { cid := "40224363250d"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei10865_2004.art17, path := "par3-A", idx := some 10 }
    targetArt := BrLaw.Norms.Lei10865_2004.art17
    targetSub := "incVI"
    witnessIdx := some 5
    witnessSub := "incVI"
    dupCount := none
    phrase := "inciso VI deste artigo"
    detail := "Cites 'lei10865_2004:art17/incVI' whose status is 'revogado'"
    quote := "Os créditos de que trata o inciso VI deste artigo serão determinados conforme os incisos do art. 58-C da Lei nº 10.833, de 29 de dezembro de 2003."
  }

theorem fault_315_40224363250d_holds : fault_315_40224363250d.holds = true := by decide

def fault_316_a55bc909f11c : Fault :=
  { cid := "a55bc909f11c"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei10865_2004.art49, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei10833_2003.art55
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 55 a 58"
    detail := "Cites 'lei10833_2003:art55' whose status is 'revogado'"
    quote := "Os arts. 55 a 58 da Lei nº 10.833, de 29 de dezembro de 2003, produzem efeitos a partir de 1º de fevereiro de 2004, relativamente à hipótese de que trata o seu art. 52."
  }

theorem fault_316_a55bc909f11c_holds : fault_316_a55bc909f11c.holds = true := by decide

def fault_317_af41821c6a08 : Fault :=
  { cid := "af41821c6a08"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei10865_2004.art49, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei10833_2003.art56
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 55 a 58"
    detail := "Cites 'lei10833_2003:art56' whose status is 'revogado'"
    quote := "Os arts. 55 a 58 da Lei nº 10.833, de 29 de dezembro de 2003, produzem efeitos a partir de 1º de fevereiro de 2004, relativamente à hipótese de que trata o seu art. 52."
  }

theorem fault_317_af41821c6a08_holds : fault_317_af41821c6a08.holds = true := by decide

def fault_318_b14886e842ee : Fault :=
  { cid := "b14886e842ee"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei10865_2004.art49, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei10833_2003.art57
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 55 a 58"
    detail := "Cites 'lei10833_2003:art57' whose status is 'revogado'"
    quote := "Os arts. 55 a 58 da Lei nº 10.833, de 29 de dezembro de 2003, produzem efeitos a partir de 1º de fevereiro de 2004, relativamente à hipótese de que trata o seu art. 52."
  }

theorem fault_318_b14886e842ee_holds : fault_318_b14886e842ee.holds = true := by decide

def fault_319_dd65715f7861 : Fault :=
  { cid := "dd65715f7861"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei10865_2004.art49, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei10833_2003.art58
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 55 a 58"
    detail := "Cites 'lei10833_2003:art58' whose status is 'revogado'"
    quote := "Os arts. 55 a 58 da Lei nº 10.833, de 29 de dezembro de 2003, produzem efeitos a partir de 1º de fevereiro de 2004, relativamente à hipótese de que trata o seu art. 52."
  }

theorem fault_319_dd65715f7861_holds : fault_319_dd65715f7861.holds = true := by decide

def fault_320_0b34f2106467 : Fault :=
  { cid := "0b34f2106467"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei10865_2004.art50, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei10833_2003.art49
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 49 e 51"
    detail := "Cites 'lei10833_2003:art49' whose status is 'revogado'"
    quote := "Os arts. 49 e 51 da Lei nº 10.833, de 29 de dezembro de 2003, em relação às alterações introduzidas pelo art. 21 desta Lei, produzem efeitos a partir de 1º de maio de 2004."
  }

theorem fault_320_0b34f2106467_holds : fault_320_0b34f2106467.holds = true := by decide

def fault_321_410321cbba1d : Fault :=
  { cid := "410321cbba1d"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei10865_2004.art52, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei10833_2003.art52
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 52"
    detail := "Cites 'lei10833_2003:art52' whose status is 'revogado'"
    quote := "Excepcionalmente para o ano-calendário de 2004, a opção pelo regime especial de que trata o art. 52 da Lei nº 10.833, de 29 de dezembro de 2003, poderá ser exercida até o último dia útil do mês subseq"
  }

theorem fault_321_410321cbba1d_holds : fault_321_410321cbba1d.holds = true := by decide

def fault_322_6daa8c5e8c3a : Fault :=
  { cid := "6daa8c5e8c3a"
    kind := .duplicateDesignation
    citing := { art := BrLaw.Norms.Lei12973_2014.art25, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12973_2014.art25
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := some 2
    phrase := "Art. 25."
    detail := "2 provisions share exact designation path 'art25'"
    quote := "Art. 25. A contrapartida da redução dos valores de que tratam os incisos II e III do caput do art. 20 não será computada na determinação do lucro real || Art. 25. Para fins do disposto nos arts. 20 e "
  }

theorem fault_322_6daa8c5e8c3a_holds : fault_322_6daa8c5e8c3a.holds = true := by decide

def fault_323_bbd8fc5d2d7c : Fault :=
  { cid := "bbd8fc5d2d7c"
    kind := .duplicateDesignation
    citing := { art := BrLaw.Norms.Lei12973_2014.art27, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12973_2014.art27
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := some 3
    phrase := "Art. 27."
    detail := "3 provisions share exact designation path 'art27'"
    quote := "Art. 27. ..................................................................................... || Art. 27. O ganho decorrente do excesso do valor líquido dos ativos identificáveis adquiridos e dos pas"
  }

theorem fault_323_bbd8fc5d2d7c_holds : fault_323_bbd8fc5d2d7c.holds = true := by decide

def fault_324_aba6eaf0207c : Fault :=
  { cid := "aba6eaf0207c"
    kind := .duplicateDesignation
    citing := { art := BrLaw.Norms.Lei12973_2014.art27, path := "par3", idx := some 0 }
    targetArt := BrLaw.Norms.Lei12973_2014.art27
    targetSub := "par3"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "§ 3º"
    detail := "2 provisions share exact designation path 'art27/par3'"
    quote := "§ 3º Na hipótese de operações de permuta envolvendo unidades imobiliárias, a parcela do lucro bruto decorrente da avaliação a valor justo das unidades || § 3º O disposto no § 2º não se aplica aos valo"
  }

theorem fault_324_aba6eaf0207c_holds : fault_324_aba6eaf0207c.holds = true := by decide

def fault_326_3b01a7607426 : Fault :=
  { cid := "3b01a7607426"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12973_2014.art34, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei9249_1995.art33
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 33"
    detail := "Cites 'lei9249_1995:art33' whose status is 'vetado'"
    quote := "As aquisições de serviços, na forma do art. 33 e liquidadas com instrumentos patrimoniais, terão efeitos no cálculo dos juros sobre o capital próprio de que trata o art. 9º da Lei nº 9.249, de 26 de d"
  }

theorem fault_326_3b01a7607426_holds : fault_326_3b01a7607426.holds = true := by decide

def fault_328_0dc9d1e522f3 : Fault :=
  { cid := "0dc9d1e522f3"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12973_2014.art70, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei9249_1995.art31
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 31"
    detail := "Cites 'lei9249_1995:art31' whose status is 'revogado'"
    quote := "O saldo de prejuízos não operacionais de que trata o art. 31 da Lei nº 9.249, de 26 de dezembro de 1995, existente em 31 de dezembro de 2013, para os optantes conforme o art. 75, ou em 31 de dezembro "
  }

theorem fault_328_0dc9d1e522f3_holds : fault_328_0dc9d1e522f3.holds = true := by decide

def fault_329_f0fa21809924 : Fault :=
  { cid := "f0fa21809924"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12973_2014.art78, path := "incII", idx := some 1 }
    targetArt := BrLaw.Norms.Lei12973_2014.art84
    targetSub := "incIII"
    witnessIdx := some 10
    witnessSub := "incIII"
    dupCount := none
    phrase := "inciso III do caput do art. 84"
    detail := "Cites 'lei12973_2014:art84/incIII' whose status is 'revogado'"
    quote := "estejam localizadas em país ou dependência com tributação favorecida, ou sejam beneficiárias de regime fiscal privilegiado, de que tratam os arts. 24 e 24-A da Lei nº 9.430, de 27 de dezembro de 1996,"
  }

theorem fault_329_f0fa21809924_holds : fault_329_f0fa21809924.holds = true := by decide

def fault_330_fd5ff16e452f : Fault :=
  { cid := "fd5ff16e452f"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12973_2014.art99, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei9532_1997.art1
    targetSub := "par4"
    witnessIdx := some 7
    witnessSub := "par4"
    dupCount := none
    phrase := "§ 4º do art. 1º"
    detail := "Cites 'lei9532_1997:art1/par4' whose status is 'revogado'"
    quote := "O prazo de que trata o § 4º do art. 1º da Lei nº 9.532, de 10 de dezembro de 1997, não se aplica a partir da entrada em vigor do art. 74 da Medida Provisória nº 2.158-35, de 24 de agosto de 2001."
  }

theorem fault_330_fd5ff16e452f_holds : fault_330_fd5ff16e452f.holds = true := by decide

def fault_331_06a99279330c : Fault :=
  { cid := "06a99279330c"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9532_1997.art15, path := "par3", idx := some 2 }
    targetArt := BrLaw.Norms.Lei9532_1997.art13
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 13 e 14"
    detail := "Cites 'lei9532_1997:art13' whose status is 'inconstitucional'"
    quote := "Às instituições isentas aplicam-se as disposições do art. 12, § 2º, alíneas “a” a “e” e § 3º e dos arts. 13 e 14."
  }

theorem fault_331_06a99279330c_holds : fault_331_06a99279330c.holds = true := by decide

def fault_332_f9a08a7164a3 : Fault :=
  { cid := "f9a08a7164a3"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9532_1997.art15, path := "par3", idx := some 2 }
    targetArt := BrLaw.Norms.Lei9532_1997.art14
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 13 e 14"
    detail := "Cites 'lei9532_1997:art14' whose status is 'inconstitucional'"
    quote := "Às instituições isentas aplicam-se as disposições do art. 12, § 2º, alíneas “a” a “e” e § 3º e dos arts. 13 e 14."
  }

theorem fault_332_f9a08a7164a3_holds : fault_332_f9a08a7164a3.holds = true := by decide

def fault_333_2e312a69c321 : Fault :=
  { cid := "2e312a69c321"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9532_1997.art21, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei9250_1995.art11
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 3º e 11"
    detail := "Cites 'lei9250_1995:art11' whose status is 'revogado'"
    quote := "Relativamente aos fatos geradores ocorridos durante os anos-calendário de 1998 a 2003, a alíquota de 25% (vinte e cinco por cento), constante das tabelas de que tratam os arts. 3º e 11 da Lei nº 9.250"
  }

theorem fault_333_2e312a69c321_holds : fault_333_2e312a69c321.holds = true := by decide

def fault_335_7a9b3b86facd : Fault :=
  { cid := "7a9b3b86facd"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11952_2009.art2, path := "incIX", idx := some 12 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 8.666, de 21 de junho de 1993"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "alienação: doação ou venda, direta ou mediante licitação, nos termos da Lei nº 8.666, de 21 de junho de 1993, do domínio pleno das terras previstas no art. 1º."
  }

theorem fault_335_7a9b3b86facd_holds : fault_335_7a9b3b86facd.holds = true := by decide

def fault_336_4c5650c1b56e : Fault :=
  { cid := "4c5650c1b56e"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei10973_2004.art3_A, path := "", idx := none }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "inciso XIII do art. 24"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "A Financiadora de Estudos e Projetos - FINEP, como secretaria executiva do Fundo Nacional de Desenvolvimento Científico e Tecnológico - FNDCT, o Conselho Nacional de Desenvolvimento Científico e Tecno"
  }

theorem fault_336_4c5650c1b56e_holds : fault_336_4c5650c1b56e.holds = true := by decide

def fault_337_8a9ee7617148 : Fault :=
  { cid := "8a9ee7617148"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei10973_2004.art3_A, path := "", idx := none }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 8.666, de 21 de junho de 1993"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "A Financiadora de Estudos e Projetos - FINEP, como secretaria executiva do Fundo Nacional de Desenvolvimento Científico e Tecnológico - FNDCT, o Conselho Nacional de Desenvolvimento Científico e Tecno"
  }

theorem fault_337_8a9ee7617148_holds : fault_337_8a9ee7617148.holds = true := by decide

def fault_338_3ac03c33d485 : Fault :=
  { cid := "3ac03c33d485"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9514_1997.art17, path := "par2", idx := some 5 }
    targetArt := BrLaw.Norms.Lei10406_2002.art789
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 789 a 795"
    detail := "Cites 'lei10406_2002:art789' whose status is 'revogado'"
    quote := "Aplicam-se à caução dos direitos creditórios a que se refere o inciso III deste artigo as disposições dos arts. 789 a 795 do Código Civil."
  }

theorem fault_338_3ac03c33d485_holds : fault_338_3ac03c33d485.holds = true := by decide

def fault_339_98183eff063b : Fault :=
  { cid := "98183eff063b"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9514_1997.art17, path := "par2", idx := some 5 }
    targetArt := BrLaw.Norms.Lei10406_2002.art790
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 789 a 795"
    detail := "Cites 'lei10406_2002:art790' whose status is 'revogado'"
    quote := "Aplicam-se à caução dos direitos creditórios a que se refere o inciso III deste artigo as disposições dos arts. 789 a 795 do Código Civil."
  }

theorem fault_339_98183eff063b_holds : fault_339_98183eff063b.holds = true := by decide

def fault_340_56d91fa122b7 : Fault :=
  { cid := "56d91fa122b7"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9514_1997.art17, path := "par2", idx := some 5 }
    targetArt := BrLaw.Norms.Lei10406_2002.art791
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 789 a 795"
    detail := "Cites 'lei10406_2002:art791' whose status is 'revogado'"
    quote := "Aplicam-se à caução dos direitos creditórios a que se refere o inciso III deste artigo as disposições dos arts. 789 a 795 do Código Civil."
  }

theorem fault_340_56d91fa122b7_holds : fault_340_56d91fa122b7.holds = true := by decide

def fault_341_98e5484a5774 : Fault :=
  { cid := "98e5484a5774"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9514_1997.art17, path := "par2", idx := some 5 }
    targetArt := BrLaw.Norms.Lei10406_2002.art792
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 789 a 795"
    detail := "Cites 'lei10406_2002:art792' whose status is 'revogado'"
    quote := "Aplicam-se à caução dos direitos creditórios a que se refere o inciso III deste artigo as disposições dos arts. 789 a 795 do Código Civil."
  }

theorem fault_341_98e5484a5774_holds : fault_341_98e5484a5774.holds = true := by decide

def fault_342_c3e3bdd921c2 : Fault :=
  { cid := "c3e3bdd921c2"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9514_1997.art17, path := "par2", idx := some 5 }
    targetArt := BrLaw.Norms.Lei10406_2002.art793
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 789 a 795"
    detail := "Cites 'lei10406_2002:art793' whose status is 'revogado'"
    quote := "Aplicam-se à caução dos direitos creditórios a que se refere o inciso III deste artigo as disposições dos arts. 789 a 795 do Código Civil."
  }

theorem fault_342_c3e3bdd921c2_holds : fault_342_c3e3bdd921c2.holds = true := by decide

def fault_343_16ecfb3e2ca5 : Fault :=
  { cid := "16ecfb3e2ca5"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9514_1997.art17, path := "par2", idx := some 5 }
    targetArt := BrLaw.Norms.Lei10406_2002.art794
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 789 a 795"
    detail := "Cites 'lei10406_2002:art794' whose status is 'revogado'"
    quote := "Aplicam-se à caução dos direitos creditórios a que se refere o inciso III deste artigo as disposições dos arts. 789 a 795 do Código Civil."
  }

theorem fault_343_16ecfb3e2ca5_holds : fault_343_16ecfb3e2ca5.holds = true := by decide

def fault_344_35078e10e9b2 : Fault :=
  { cid := "35078e10e9b2"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9514_1997.art17, path := "par2", idx := some 5 }
    targetArt := BrLaw.Norms.Lei10406_2002.art795
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 789 a 795"
    detail := "Cites 'lei10406_2002:art795' whose status is 'revogado'"
    quote := "Aplicam-se à caução dos direitos creditórios a que se refere o inciso III deste artigo as disposições dos arts. 789 a 795 do Código Civil."
  }

theorem fault_344_35078e10e9b2_holds : fault_344_35078e10e9b2.holds = true := by decide

def fault_345_e9c90ae096ef : Fault :=
  { cid := "e9c90ae096ef"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9514_1997.art36, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei9514_1997.art7
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 6º, 7º e 8º"
    detail := "Cites 'lei9514_1997:art7' whose status is 'revogado'"
    quote := "Nos contratos de venda de imóveis a prazo, inclusive alienação fiduciária, de arrendamento mercantil de imóveis, de financiamento imobiliário em geral e nos títulos de que tratam os arts. 6º, 7º e 8º,"
  }

theorem fault_345_e9c90ae096ef_holds : fault_345_e9c90ae096ef.holds = true := by decide

def fault_346_6c320b7f1fbb : Fault :=
  { cid := "6c320b7f1fbb"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9514_1997.art36, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei9514_1997.art8
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 6º, 7º e 8º"
    detail := "Cites 'lei9514_1997:art8' whose status is 'revogado'"
    quote := "Nos contratos de venda de imóveis a prazo, inclusive alienação fiduciária, de arrendamento mercantil de imóveis, de financiamento imobiliário em geral e nos títulos de que tratam os arts. 6º, 7º e 8º,"
  }

theorem fault_346_6c320b7f1fbb_holds : fault_346_6c320b7f1fbb.holds = true := by decide

def fault_347_6a492355ac2c : Fault :=
  { cid := "6a492355ac2c"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12351_2010.art46, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12351_2010.art48
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 47 a 60"
    detail := "Cites 'lei12351_2010:art48' whose status is 'revogado'"
    quote := "A receita advinda da comercialização referida no art. 45 será destinada ao Fundo Social, conforme dispõem os arts. 47 a 60."
  }

theorem fault_347_6a492355ac2c_holds : fault_347_6a492355ac2c.holds = true := by decide

def fault_348_a3eaf6df0a8f : Fault :=
  { cid := "a3eaf6df0a8f"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12351_2010.art46, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12351_2010.art50
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 47 a 60"
    detail := "Cites 'lei12351_2010:art50' whose status is 'revogado'"
    quote := "A receita advinda da comercialização referida no art. 45 será destinada ao Fundo Social, conforme dispõem os arts. 47 a 60."
  }

theorem fault_348_a3eaf6df0a8f_holds : fault_348_a3eaf6df0a8f.holds = true := by decide

def fault_349_2736e71888b0 : Fault :=
  { cid := "2736e71888b0"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12351_2010.art46, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12351_2010.art51
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 47 a 60"
    detail := "Cites 'lei12351_2010:art51' whose status is 'revogado'"
    quote := "A receita advinda da comercialização referida no art. 45 será destinada ao Fundo Social, conforme dispõem os arts. 47 a 60."
  }

theorem fault_349_2736e71888b0_holds : fault_349_2736e71888b0.holds = true := by decide

def fault_350_9b5da13a8d95 : Fault :=
  { cid := "9b5da13a8d95"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12351_2010.art46, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12351_2010.art52
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 47 a 60"
    detail := "Cites 'lei12351_2010:art52' whose status is 'revogado'"
    quote := "A receita advinda da comercialização referida no art. 45 será destinada ao Fundo Social, conforme dispõem os arts. 47 a 60."
  }

theorem fault_350_9b5da13a8d95_holds : fault_350_9b5da13a8d95.holds = true := by decide

def fault_351_3962aa77a302 : Fault :=
  { cid := "3962aa77a302"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12351_2010.art46, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12351_2010.art53
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 47 a 60"
    detail := "Cites 'lei12351_2010:art53' whose status is 'revogado'"
    quote := "A receita advinda da comercialização referida no art. 45 será destinada ao Fundo Social, conforme dispõem os arts. 47 a 60."
  }

theorem fault_351_3962aa77a302_holds : fault_351_3962aa77a302.holds = true := by decide

def fault_352_3c729f7c8004 : Fault :=
  { cid := "3c729f7c8004"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12351_2010.art46, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12351_2010.art54
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 47 a 60"
    detail := "Cites 'lei12351_2010:art54' whose status is 'revogado'"
    quote := "A receita advinda da comercialização referida no art. 45 será destinada ao Fundo Social, conforme dispõem os arts. 47 a 60."
  }

theorem fault_352_3c729f7c8004_holds : fault_352_3c729f7c8004.holds = true := by decide

def fault_353_4257654c853a : Fault :=
  { cid := "4257654c853a"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12351_2010.art46, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12351_2010.art55
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 47 a 60"
    detail := "Cites 'lei12351_2010:art55' whose status is 'revogado'"
    quote := "A receita advinda da comercialização referida no art. 45 será destinada ao Fundo Social, conforme dispõem os arts. 47 a 60."
  }

theorem fault_353_4257654c853a_holds : fault_353_4257654c853a.holds = true := by decide

def fault_354_b042e07c4d90 : Fault :=
  { cid := "b042e07c4d90"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12351_2010.art46, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12351_2010.art56
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 47 a 60"
    detail := "Cites 'lei12351_2010:art56' whose status is 'revogado'"
    quote := "A receita advinda da comercialização referida no art. 45 será destinada ao Fundo Social, conforme dispõem os arts. 47 a 60."
  }

theorem fault_354_b042e07c4d90_holds : fault_354_b042e07c4d90.holds = true := by decide

def fault_355_4d382a5f9aa9 : Fault :=
  { cid := "4d382a5f9aa9"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12351_2010.art46, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12351_2010.art57
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 47 a 60"
    detail := "Cites 'lei12351_2010:art57' whose status is 'revogado'"
    quote := "A receita advinda da comercialização referida no art. 45 será destinada ao Fundo Social, conforme dispõem os arts. 47 a 60."
  }

theorem fault_355_4d382a5f9aa9_holds : fault_355_4d382a5f9aa9.holds = true := by decide

def fault_356_623f99298387 : Fault :=
  { cid := "623f99298387"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12351_2010.art46, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12351_2010.art59
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 47 a 60"
    detail := "Cites 'lei12351_2010:art59' whose status is 'revogado'"
    quote := "A receita advinda da comercialização referida no art. 45 será destinada ao Fundo Social, conforme dispõem os arts. 47 a 60."
  }

theorem fault_356_623f99298387_holds : fault_356_623f99298387.holds = true := by decide

def fault_357_c5be4c83faf4 : Fault :=
  { cid := "c5be4c83faf4"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12351_2010.art46, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12351_2010.art60
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 47 a 60"
    detail := "Cites 'lei12351_2010:art60' whose status is 'revogado'"
    quote := "A receita advinda da comercialização referida no art. 45 será destinada ao Fundo Social, conforme dispõem os arts. 47 a 60."
  }

theorem fault_357_c5be4c83faf4_holds : fault_357_c5be4c83faf4.holds = true := by decide

def fault_358_aa690188390b : Fault :=
  { cid := "aa690188390b"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12351_2010.art49, path := "par2", idx := some 7 }
    targetArt := BrLaw.Norms.Lei12351_2010.art49
    targetSub := "par1"
    witnessIdx := some 6
    witnessSub := "par1"
    dupCount := none
    phrase := "§ 1º deste artigo"
    detail := "Cites 'lei12351_2010:art49/par1' whose status is 'revogado'"
    quote := "O cumprimento do disposto no § 1º deste artigo obedecerá a regra de transição, a critério do Poder Executivo, estabelecida na forma do regulamento."
  }

theorem fault_358_aa690188390b_holds : fault_358_aa690188390b.holds = true := by decide

def fault_361_5f2e18d302b9 : Fault :=
  { cid := "5f2e18d302b9"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei13043_2014.art113, path := "incIV/ali_a", idx := some 4 }
    targetArt := BrLaw.Norms.Lei13043_2014.art52
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 51 a 53"
    detail := "Cites 'lei13043_2014:art52' whose status is 'vetado'"
    quote := "os incisos XII e XIII do caput do art. 7º da Lei nº 12.546, de 14 de dezembro de 2011, com redação dada pelo art. 50, e os arts. 51 a 53; e"
  }

theorem fault_361_5f2e18d302b9_holds : fault_361_5f2e18d302b9.holds = true := by decide

def fault_362_3f8d510d6181 : Fault :=
  { cid := "3f8d510d6181"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei13043_2014.art113, path := "incIV/ali_b", idx := some 5 }
    targetArt := BrLaw.Norms.Lei13043_2014.art98
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 98"
    detail := "Cites 'lei13043_2014:art98' whose status is 'vetado'"
    quote := "o art. 98 e os artigos das Seções XVI, XVII, XIX e XX do Capítulo I."
  }

theorem fault_362_3f8d510d6181_holds : fault_362_3f8d510d6181.holds = true := by decide

def fault_363_679306ea3a8d : Fault :=
  { cid := "679306ea3a8d"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei8248_1991.art3, path := "par3", idx := some 4 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei10520_2002
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "parágrafo único do art. 1º"
    detail := "Live provision cites repealed statute Lei 10.520/2002 (Lei do Pregão) (Lei nº 14.133/2021 (art. 193, II))"
    quote := "A aquisição de bens e serviços de informática e automação, considerados como bens e serviços comuns nos termos do parágrafo único do art. 1º da Lei nº 10.520, de 17 de julho de 2002, poderá ser realiz"
  }

theorem fault_363_679306ea3a8d_holds : fault_363_679306ea3a8d.holds = true := by decide

def fault_364_08633e492dff : Fault :=
  { cid := "08633e492dff"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei8248_1991.art3, path := "par3", idx := some 4 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei10520_2002
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 10.520, de 17 de julho de 2002"
    detail := "Live provision cites repealed statute Lei 10.520/2002 (Lei do Pregão) (Lei nº 14.133/2021 (art. 193, II))"
    quote := "A aquisição de bens e serviços de informática e automação, considerados como bens e serviços comuns nos termos do parágrafo único do art. 1º da Lei nº 10.520, de 17 de julho de 2002, poderá ser realiz"
  }

theorem fault_364_08633e492dff_holds : fault_364_08633e492dff.holds = true := by decide

def fault_365_0ce2b3540eed : Fault :=
  { cid := "0ce2b3540eed"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par11", idx := some 34 }
    targetArt := BrLaw.Norms.Lei8248_1991.art11
    targetSub := "par25"
    witnessIdx := some 55
    witnessSub := "par25"
    dupCount := none
    phrase := "§§ 1º e 25 deste artigo"
    detail := "Cites 'lei8248_1991:art11/par25' whose status is 'revogado'"
    quote := "O disposto nos §§ 1º e 25 deste artigo não se aplica às empresas cujo faturamento bruto anual seja inferior a R$ 30.000.000,00 (trinta milhões de reais)."
  }

theorem fault_365_0ce2b3540eed_holds : fault_365_0ce2b3540eed.holds = true := by decide

def fault_366_471d4cb69d13 : Fault :=
  { cid := "471d4cb69d13"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par14", idx := some 37 }
    targetArt := BrLaw.Norms.Lei8248_1991.art11
    targetSub := "par13"
    witnessIdx := some 36
    witnessSub := "par13"
    dupCount := none
    phrase := "§ 13 deste artigo"
    detail := "Cites 'lei8248_1991:art11/par13' whose status is 'revogado'"
    quote := "A partir de 2004, o Poder Executivo federal poderá alterar o percentual de redução mencionado no § 13 deste artigo, considerados os investimentos em pesquisa, desenvolvimento e inovação realizados e o"
  }

theorem fault_366_471d4cb69d13_holds : fault_366_471d4cb69d13.holds = true := by decide

def fault_367_f2548efda49a : Fault :=
  { cid := "f2548efda49a"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par15", idx := some 38 }
    targetArt := BrLaw.Norms.Lei8248_1991.art11
    targetSub := "par13"
    witnessIdx := some 36
    witnessSub := "par13"
    dupCount := none
    phrase := "§§ 11 e 13 deste artigo"
    detail := "Cites 'lei8248_1991:art11/par13' whose status is 'revogado'"
    quote := "O Poder Executivo poderá alterar os valores referidos nos §§ 11 e 13 deste artigo."
  }

theorem fault_367_f2548efda49a_holds : fault_367_f2548efda49a.holds = true := by decide

def fault_368_bff20671ebec : Fault :=
  { cid := "bff20671ebec"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei8248_1991.art16_A, path := "par5", idx := some 26 }
    targetArt := BrLaw.Norms.Lei8248_1991.art2
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 2º"
    detail := "Cites 'lei8248_1991:art2' whose status is 'revogado'"
    quote := "Os aparelhos de que trata o § 4º deste artigo, quando industrializados na Zona Franca de Manaus, permanecerão incluídos nos efeitos previstos no art. 7º e no art. 9º do Decreto-Lei nº 288, de 28 de fe"
  }

theorem fault_368_bff20671ebec_holds : fault_368_bff20671ebec.holds = true := by decide

def fault_369_418e1f92bc3f : Fault :=
  { cid := "418e1f92bc3f"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11051_2004.art34, path := "incII", idx := some 1 }
    targetArt := BrLaw.Norms.Lei11051_2004.art11
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 9º, 10 e 11"
    detail := "Cites 'lei11051_2004:art11' whose status is 'vetado'"
    quote := "aos arts. 9º, 10 e 11, a partir do 1º (primeiro) dia do 4º (quarto) mês subseqüente ao de sua publicação;"
  }

theorem fault_369_418e1f92bc3f_holds : fault_369_418e1f92bc3f.holds = true := by decide

def fault_370_2ad46189621a : Fault :=
  { cid := "2ad46189621a"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11196_2005.art26, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei11196_2005.art27
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 27"
    detail := "Cites 'lei11196_2005:art27' whose status is 'vetado'"
    quote := "O disposto neste Capítulo não se aplica às pessoas jurídicas que utilizarem os benefícios de que tratam as Leis nºs 8.248, de 23 de outubro de 1991, 8.387, de 30 de dezembro de 1991, e 10.176, de 11 d"
  }

theorem fault_370_2ad46189621a_holds : fault_370_2ad46189621a.holds = true := by decide

def fault_371_5bbf8f3cc3a9 : Fault :=
  { cid := "5bbf8f3cc3a9"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11196_2005.art36, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei9430_1996.art19
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "caput do art. 19"
    detail := "Cites 'lei9430_1996:art19' whose status is 'revogado'"
    quote := "Fica o Ministro da Fazenda autorizado a instituir, por prazo certo, mecanismo de ajuste para fins de determinação de preços de transferência, relativamente ao que dispõe o caput do art. 19 da Lei nº 9"
  }

theorem fault_371_5bbf8f3cc3a9_holds : fault_371_5bbf8f3cc3a9.holds = true := by decide

def fault_372_45929a5b5032 : Fault :=
  { cid := "45929a5b5032"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11196_2005.art36, path := "paru", idx := some 0 }
    targetArt := BrLaw.Norms.Lei10833_2003.art45
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 45"
    detail := "Cites 'lei10833_2003:art45' whose status is 'revogado'"
    quote := "O Secretário-Geral da Receita Federal do Brasil poderá determinar a aplicação do mecanismo de ajuste de que trata o caput deste artigo às hipóteses referidas no art. 45 da Lei nº 10.833, de 29 de deze"
  }

theorem fault_372_45929a5b5032_holds : fault_372_45929a5b5032.holds = true := by decide

def fault_373_8a90209e608c : Fault :=
  { cid := "8a90209e608c"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11196_2005.art65, path := "par4/incI", idx := some 12 }
    targetArt := BrLaw.Norms.Lei11196_2005.art65
    targetSub := "par1/incVI"
    witnessIdx := some 6
    witnessSub := "par1/incVI"
    dupCount := none
    phrase := "inciso VI do § 1º deste artigo"
    detail := "Cites 'lei11196_2005:art65/par1/incVI' whose status is 'revogado'"
    quote := "o valor-base de que trata o art. 58-L da Lei nº 10.833, de 29 de dezembro de 2003, no caso do inciso VI do § 1º deste artigo;"
  }

theorem fault_373_8a90209e608c_holds : fault_373_8a90209e608c.holds = true := by decide

def fault_374_24f6adba1ef0 : Fault :=
  { cid := "24f6adba1ef0"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11196_2005.art96, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei11196_2005.art103_A
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 103-A"
    detail := "Cites 'lei11196_2005:art103-A' whose status is 'vetado'"
    quote := "Os Municípios poderão parcelar seus débitos e os de responsabilidade de autarquias e fundações municipais relativos às contribuições sociais de que tratam as alíneas a e c do parágrafo único do art. 1"
  }

theorem fault_374_24f6adba1ef0_holds : fault_374_24f6adba1ef0.holds = true := by decide

def fault_375_4b21965ca4b1 : Fault :=
  { cid := "4b21965ca4b1"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11196_2005.art96, path := "par9", idx := some 10 }
    targetArt := BrLaw.Norms.Lei11196_2005.art103_A
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 103-A"
    detail := "Cites 'lei11196_2005:art103-A' whose status is 'vetado'"
    quote := "A emissão de certidão negativa condicionada à regularização dos débitos de que trata este artigo ocorrerá em até 2 (dois) dias úteis após a formalização da opção pelo parcelamento e terá validade por "
  }

theorem fault_375_4b21965ca4b1_holds : fault_375_4b21965ca4b1.holds = true := by decide

def fault_376_afb8e167452f : Fault :=
  { cid := "afb8e167452f"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11196_2005.art132, path := "incIII/ali_c", idx := some 11 }
    targetArt := BrLaw.Norms.Lei10833_2003.art10
    targetSub := "incXXVII"
    witnessIdx := some 34
    witnessSub := "incXXVII"
    dupCount := none
    phrase := "inciso XXVII do art. 10"
    detail := "Cites 'lei10833_2003:art10/incXXVII' whose status is 'vetado'"
    quote := "no art. 43 desta Lei, relativamente ao art. 3º e ao inciso XXVII do art. 10 da Lei nº 10.833, de 29 de dezembro de 2003;"
  }

theorem fault_376_afb8e167452f_holds : fault_376_afb8e167452f.holds = true := by decide

def fault_377_1376675ce7f6 : Fault :=
  { cid := "1376675ce7f6"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11196_2005.art132, path := "incIII/ali_d", idx := some 12 }
    targetArt := BrLaw.Norms.Lei11196_2005.art66
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 37, 45, 66 e 106"
    detail := "Cites 'lei11196_2005:art66' whose status is 'vetado'"
    quote := "nos arts. 37, 45, 66 e 106 a 108;"
  }

theorem fault_377_1376675ce7f6_holds : fault_377_1376675ce7f6.holds = true := by decide

def fault_378_74a12e2ea99e : Fault :=
  { cid := "74a12e2ea99e"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11196_2005.art132, path := "incIII/ali_d", idx := some 12 }
    targetArt := BrLaw.Norms.Lei11196_2005.art106
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 37, 45, 66 e 106"
    detail := "Cites 'lei11196_2005:art106' whose status is 'vetado'"
    quote := "nos arts. 37, 45, 66 e 106 a 108;"
  }

theorem fault_378_74a12e2ea99e_holds : fault_378_74a12e2ea99e.holds = true := by decide

def fault_379_ef16b7677afd : Fault :=
  { cid := "ef16b7677afd"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11196_2005.art132, path := "incIV/ali_b", idx := some 15 }
    targetArt := BrLaw.Norms.Lei11196_2005.art27
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 17 a 27"
    detail := "Cites 'lei11196_2005:art27' whose status is 'vetado'"
    quote := "nos arts. 17 a 27, 31 e 32, 34, 70 a 75 e 76 a 90 desta Lei;"
  }

theorem fault_379_ef16b7677afd_holds : fault_379_ef16b7677afd.holds = true := by decide

def fault_380_861280302bbb : Fault :=
  { cid := "861280302bbb"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11508_2007.art18_C, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei11508_2007.art18
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "caput do art. 18"
    detail := "Cites 'lei11508_2007:art18' whose status is 'revogado'"
    quote := "A receita auferida por empresa autorizada a operar em ZPE decorrente da comercialização de oxigênio medicinal, classificado sob o código 2804.40.00 da NCM, não será considerada no cálculo do percentua"
  }

theorem fault_380_861280302bbb_holds : fault_380_861280302bbb.holds = true := by decide

def fault_381_9a772868d2b1 : Fault :=
  { cid := "9a772868d2b1"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incI/ali_b", idx := some 2 }
    targetArt := BrLaw.Norms.Lei9718_1998.art3
    targetSub := "par2/incV"
    witnessIdx := some 6
    witnessSub := "par2/incV"
    dupCount := none
    phrase := "inciso V do § 2º do art. 3º"
    detail := "Cites 'lei9718_1998:art3/par2/incV' whose status is 'revogado'"
    quote := "no art. 15, relativamente ao inciso V do § 2º do art. 3º da Lei nº 9.718, de 27 de novembro de 1998;"
  }

theorem fault_381_9a772868d2b1_holds : fault_381_9a772868d2b1.holds = true := by decide

def fault_382_659a699b3138 : Fault :=
  { cid := "659a699b3138"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incIV/ali_a", idx := some 10 }
    targetArt := BrLaw.Norms.Lei11945_2009.art30
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 1º, 2º, 21, 22, 29, 30, 31 e 32"
    detail := "Cites 'lei11945_2009:art30' whose status is 'revogado'"
    quote := "aos arts. 1º, 2º, 21, 22, 29, 30, 31 e 32;"
  }

theorem fault_382_659a699b3138_holds : fault_382_659a699b3138.holds = true := by decide

def fault_383_75e0310c8b9a : Fault :=
  { cid := "75e0310c8b9a"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incIV/ali_a", idx := some 10 }
    targetArt := BrLaw.Norms.Lei11945_2009.art31
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 1º, 2º, 21, 22, 29, 30, 31 e 32"
    detail := "Cites 'lei11945_2009:art31' whose status is 'revogado'"
    quote := "aos arts. 1º, 2º, 21, 22, 29, 30, 31 e 32;"
  }

theorem fault_383_75e0310c8b9a_holds : fault_383_75e0310c8b9a.holds = true := by decide

def fault_384_e10aa5a3ddb3 : Fault :=
  { cid := "e10aa5a3ddb3"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incIV/ali_a", idx := some 10 }
    targetArt := BrLaw.Norms.Lei11945_2009.art32
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 1º, 2º, 21, 22, 29, 30, 31 e 32"
    detail := "Cites 'lei11945_2009:art32' whose status is 'revogado'"
    quote := "aos arts. 1º, 2º, 21, 22, 29, 30, 31 e 32;"
  }

theorem fault_384_e10aa5a3ddb3_holds : fault_384_e10aa5a3ddb3.holds = true := by decide

def fault_385_bc4ed051944e : Fault :=
  { cid := "bc4ed051944e"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12249_2010.art31, path := "par3", idx := some 10 }
    targetArt := BrLaw.Norms.Lei12249_2010.art30
    targetSub := "par4"
    witnessIdx := some 8
    witnessSub := "par4"
    dupCount := none
    phrase := "§ 4º do art. 30"
    detail := "Cites 'lei12249_2010:art30/par4' whose status is 'vetado'"
    quote := "A pessoa jurídica que não utilizar o bem na forma prevista no § 2º, ou não cumprir o compromisso previsto no § 4º do art. 30 desta Lei, é obrigada a recolher os tributos não pagos em decorrência da su"
  }

theorem fault_385_bc4ed051944e_holds : fault_385_bc4ed051944e.holds = true := by decide

def fault_386_c0ace94568ee : Fault :=
  { cid := "c0ace94568ee"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12249_2010.art65, path := "par16", idx := some 31 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 5.869, de 11 de janeiro de 1973"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "A opção pelos parcelamentos de que trata esta Lei importa confissão irrevogável e irretratável dos débitos em nome do sujeito passivo, na condição de contribuinte ou de responsável, e por ele indicado"
  }

theorem fault_386_c0ace94568ee_holds : fault_386_c0ace94568ee.holds = true := by decide

def fault_387_e0fb6abf9721 : Fault :=
  { cid := "e0fb6abf9721"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12249_2010.art85, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12249_2010.art87
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 86 a 102"
    detail := "Cites 'lei12249_2010:art87' whose status is 'vetado'"
    quote := "A inclusão em quadro em extinção da administração federal dos servidores civis e militares oriundos do ex-Território Federal de Rondônia e do Estado de Rondônia, de que trata o art. 89 do Ato das Disp"
  }

theorem fault_387_e0fb6abf9721_holds : fault_387_e0fb6abf9721.holds = true := by decide

def fault_388_4944961a1356 : Fault :=
  { cid := "4944961a1356"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12249_2010.art85, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12249_2010.art90
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 86 a 102"
    detail := "Cites 'lei12249_2010:art90' whose status is 'vetado'"
    quote := "A inclusão em quadro em extinção da administração federal dos servidores civis e militares oriundos do ex-Território Federal de Rondônia e do Estado de Rondônia, de que trata o art. 89 do Ato das Disp"
  }

theorem fault_388_4944961a1356_holds : fault_388_4944961a1356.holds = true := by decide

def fault_389_6c871dbae2d5 : Fault :=
  { cid := "6c871dbae2d5"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12249_2010.art85, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12249_2010.art91
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 86 a 102"
    detail := "Cites 'lei12249_2010:art91' whose status is 'vetado'"
    quote := "A inclusão em quadro em extinção da administração federal dos servidores civis e militares oriundos do ex-Território Federal de Rondônia e do Estado de Rondônia, de que trata o art. 89 do Ato das Disp"
  }

theorem fault_389_6c871dbae2d5_holds : fault_389_6c871dbae2d5.holds = true := by decide

def fault_390_05ed9cfc78b4 : Fault :=
  { cid := "05ed9cfc78b4"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12249_2010.art85, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12249_2010.art92
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 86 a 102"
    detail := "Cites 'lei12249_2010:art92' whose status is 'vetado'"
    quote := "A inclusão em quadro em extinção da administração federal dos servidores civis e militares oriundos do ex-Território Federal de Rondônia e do Estado de Rondônia, de que trata o art. 89 do Ato das Disp"
  }

theorem fault_390_05ed9cfc78b4_holds : fault_390_05ed9cfc78b4.holds = true := by decide

def fault_391_49436f451514 : Fault :=
  { cid := "49436f451514"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12249_2010.art85, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12249_2010.art93
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 86 a 102"
    detail := "Cites 'lei12249_2010:art93' whose status is 'vetado'"
    quote := "A inclusão em quadro em extinção da administração federal dos servidores civis e militares oriundos do ex-Território Federal de Rondônia e do Estado de Rondônia, de que trata o art. 89 do Ato das Disp"
  }

theorem fault_391_49436f451514_holds : fault_391_49436f451514.holds = true := by decide

def fault_392_7027a7140cdd : Fault :=
  { cid := "7027a7140cdd"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12249_2010.art85, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12249_2010.art94
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 86 a 102"
    detail := "Cites 'lei12249_2010:art94' whose status is 'vetado'"
    quote := "A inclusão em quadro em extinção da administração federal dos servidores civis e militares oriundos do ex-Território Federal de Rondônia e do Estado de Rondônia, de que trata o art. 89 do Ato das Disp"
  }

theorem fault_392_7027a7140cdd_holds : fault_392_7027a7140cdd.holds = true := by decide

def fault_393_545e3ca33e2c : Fault :=
  { cid := "545e3ca33e2c"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12249_2010.art85, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12249_2010.art95
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 86 a 102"
    detail := "Cites 'lei12249_2010:art95' whose status is 'vetado'"
    quote := "A inclusão em quadro em extinção da administração federal dos servidores civis e militares oriundos do ex-Território Federal de Rondônia e do Estado de Rondônia, de que trata o art. 89 do Ato das Disp"
  }

theorem fault_393_545e3ca33e2c_holds : fault_393_545e3ca33e2c.holds = true := by decide

def fault_394_72e64440e9a9 : Fault :=
  { cid := "72e64440e9a9"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12249_2010.art85, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12249_2010.art96
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 86 a 102"
    detail := "Cites 'lei12249_2010:art96' whose status is 'vetado'"
    quote := "A inclusão em quadro em extinção da administração federal dos servidores civis e militares oriundos do ex-Território Federal de Rondônia e do Estado de Rondônia, de que trata o art. 89 do Ato das Disp"
  }

theorem fault_394_72e64440e9a9_holds : fault_394_72e64440e9a9.holds = true := by decide

def fault_395_57074301446c : Fault :=
  { cid := "57074301446c"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12249_2010.art85, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12249_2010.art99
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 86 a 102"
    detail := "Cites 'lei12249_2010:art99' whose status is 'vetado'"
    quote := "A inclusão em quadro em extinção da administração federal dos servidores civis e militares oriundos do ex-Território Federal de Rondônia e do Estado de Rondônia, de que trata o art. 89 do Ato das Disp"
  }

theorem fault_395_57074301446c_holds : fault_395_57074301446c.holds = true := by decide

def fault_396_401cd859a7d6 : Fault :=
  { cid := "401cd859a7d6"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12249_2010.art85, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12249_2010.art102
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 86 a 102"
    detail := "Cites 'lei12249_2010:art102' whose status is 'vetado'"
    quote := "A inclusão em quadro em extinção da administração federal dos servidores civis e militares oriundos do ex-Território Federal de Rondônia e do Estado de Rondônia, de que trata o art. 89 do Ato das Disp"
  }

theorem fault_396_401cd859a7d6_holds : fault_396_401cd859a7d6.holds = true := by decide

def fault_397_89d327381f90 : Fault :=
  { cid := "89d327381f90"
    kind := .duplicateDesignation
    citing := { art := BrLaw.Norms.Lei12431_2011.art16_A, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12431_2011.art16_A
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := some 2
    phrase := "Art. 16-A."
    detail := "2 provisions share exact designation path 'art16-A'"
    quote := "Art. 16-A. || Art. 16-A. No caso de venda no mercado interno ou de importação de máquinas, aparelhos, instrumentos e equipamentos, novos, e de materiais de construç"
  }

theorem fault_397_89d327381f90_holds : fault_397_89d327381f90.holds = true := by decide

def fault_398_e7223aedb7f9 : Fault :=
  { cid := "e7223aedb7f9"
    kind := .duplicateDesignation
    citing := { art := BrLaw.Norms.Lei12431_2011.art16_B, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12431_2011.art16_B
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := some 2
    phrase := "Art. 16-B."
    detail := "2 provisions share exact designation path 'art16-B'"
    quote := "Art. 16-B. (Vide Lei nº 13.043, de 13/11/2014) || Art. 16-B. No caso de venda no mercado interno ou de importação de serviços destinados a obras de infraestrutura para incorporação ao ativo imobilizad"
  }

theorem fault_398_e7223aedb7f9_holds : fault_398_e7223aedb7f9.holds = true := by decide

def fault_399_d092ac3ea263 : Fault :=
  { cid := "d092ac3ea263"
    kind := .duplicateDesignation
    citing := { art := BrLaw.Norms.Lei12431_2011.art16_C, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12431_2011.art16_C
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := some 2
    phrase := "Art. 16-C."
    detail := "2 provisions share exact designation path 'art16-C'"
    quote := "Art. 16-C. (Vide Lei nº 13.043, de 13/11/2014) || Art. 16-C. No caso de locação de máquinas, aparelhos, instrumentos e equipamentos à pessoa jurídica beneficiária do Renuclear para utilização em obras"
  }

theorem fault_399_d092ac3ea263_holds : fault_399_d092ac3ea263.holds = true := by decide

def fault_400_34ee22984897 : Fault :=
  { cid := "34ee22984897"
    kind := .duplicateDesignation
    citing := { art := BrLaw.Norms.Lei12350_2010.art7, path := "par1/incI", idx := some 12 }
    targetArt := BrLaw.Norms.Lei12350_2010.art7
    targetSub := "par1/incI"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "I"
    detail := "2 provisions share exact designation path 'art7/par1/incI'"
    quote := "I - aos rendimentos pagos, creditados, entregues, empregados, ou remetidos à Fifa ou pela Fifa, em espécie ou de outra forma, inclusive mediante o for || I - Confederações Fifa;"
  }

theorem fault_400_34ee22984897_holds : fault_400_34ee22984897.holds = true := by decide

def fault_401_cf6c21d9bcff : Fault :=
  { cid := "cf6c21d9bcff"
    kind := .duplicateDesignation
    citing := { art := BrLaw.Norms.Lei12350_2010.art7, path := "par1/incII", idx := some 13 }
    targetArt := BrLaw.Norms.Lei12350_2010.art7
    targetSub := "par1/incII"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "II"
    detail := "2 provisions share exact designation path 'art7/par1/incII'"
    quote := "II - às operações de crédito, câmbio e seguro realizadas pela Fifa. pessoas jurídicas não domiciliadas no País: || II - Associações estrangeiras membros da Fifa;"
  }

theorem fault_401_cf6c21d9bcff_holds : fault_401_cf6c21d9bcff.holds = true := by decide

def fault_402_e680dd7eca20 : Fault :=
  { cid := "e680dd7eca20"
    kind := .duplicateDesignation
    citing := { art := BrLaw.Norms.Lei12350_2010.art19, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12350_2010.art19
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := some 2
    phrase := "Art. 19."
    detail := "2 provisions share exact designation path 'art19'"
    quote := "Art. 19. No caso de venda no mercado interno ou de importação de máquinas, aparelhos, instrumentos e equipamentos novos e de materiais de construção p || Art. 19. DA LEI Nº 10.973, DE 2 DE DEZEMBRO DE"
  }

theorem fault_402_e680dd7eca20_holds : fault_402_e680dd7eca20.holds = true := by decide

def fault_403_f3af09e56706 : Fault :=
  { cid := "f3af09e56706"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12598_2012.art15, path := "", idx := none }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 8.666, de 21 de junho de 1993"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "A Lei nº 8.666, de 21 de junho de 1993, será aplicada de forma subsidiária aos procedimentos licitatórios e aos contratos regidos por esta Lei."
  }

theorem fault_403_f3af09e56706_holds : fault_403_f3af09e56706.holds = true := by decide

def fault_404_4f9ebd19446b : Fault :=
  { cid := "4f9ebd19446b"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12599_2012.art7, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12599_2012.art4
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 4º a 6º"
    detail := "Cites 'lei12599_2012:art4' whose status is 'revogado'"
    quote := "O disposto nos arts. 4º a 6º será aplicado somente após estabelecidos termos e condições pela Secretaria da Receita Federal do Brasil, respeitado, no mínimo, o prazo de que trata o inciso II do caput "
  }

theorem fault_404_4f9ebd19446b_holds : fault_404_4f9ebd19446b.holds = true := by decide

def fault_405_ba06265e030b : Fault :=
  { cid := "ba06265e030b"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei13097_2015.art168, path := "incIV", idx := some 3 }
    targetArt := BrLaw.Norms.Lei13097_2015.art99
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 99 a 105"
    detail := "Cites 'lei13097_2015:art99' whose status is 'vetado'"
    quote := "180 (cento e oitenta) dias após a sua publicação, em relação aos arts. 99 a 105; e"
  }

theorem fault_405_ba06265e030b_holds : fault_405_ba06265e030b.holds = true := by decide

def fault_406_edb1fa0e86a0 : Fault :=
  { cid := "edb1fa0e86a0"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei13097_2015.art168, path := "incIV", idx := some 3 }
    targetArt := BrLaw.Norms.Lei13097_2015.art100
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 99 a 105"
    detail := "Cites 'lei13097_2015:art100' whose status is 'vetado'"
    quote := "180 (cento e oitenta) dias após a sua publicação, em relação aos arts. 99 a 105; e"
  }

theorem fault_406_edb1fa0e86a0_holds : fault_406_edb1fa0e86a0.holds = true := by decide

def fault_407_c899dc286b78 : Fault :=
  { cid := "c899dc286b78"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei13097_2015.art168, path := "incIV", idx := some 3 }
    targetArt := BrLaw.Norms.Lei13097_2015.art101
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 99 a 105"
    detail := "Cites 'lei13097_2015:art101' whose status is 'vetado'"
    quote := "180 (cento e oitenta) dias após a sua publicação, em relação aos arts. 99 a 105; e"
  }

theorem fault_407_c899dc286b78_holds : fault_407_c899dc286b78.holds = true := by decide

def fault_408_b3620239e118 : Fault :=
  { cid := "b3620239e118"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei13097_2015.art168, path := "incIV", idx := some 3 }
    targetArt := BrLaw.Norms.Lei13097_2015.art102
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 99 a 105"
    detail := "Cites 'lei13097_2015:art102' whose status is 'vetado'"
    quote := "180 (cento e oitenta) dias após a sua publicação, em relação aos arts. 99 a 105; e"
  }

theorem fault_408_b3620239e118_holds : fault_408_b3620239e118.holds = true := by decide

def fault_409_7d525d53c0ad : Fault :=
  { cid := "7d525d53c0ad"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei13097_2015.art168, path := "incIV", idx := some 3 }
    targetArt := BrLaw.Norms.Lei13097_2015.art103
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 99 a 105"
    detail := "Cites 'lei13097_2015:art103' whose status is 'vetado'"
    quote := "180 (cento e oitenta) dias após a sua publicação, em relação aos arts. 99 a 105; e"
  }

theorem fault_409_7d525d53c0ad_holds : fault_409_7d525d53c0ad.holds = true := by decide

def fault_410_54d7d678136b : Fault :=
  { cid := "54d7d678136b"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei13097_2015.art168, path := "incIV", idx := some 3 }
    targetArt := BrLaw.Norms.Lei13097_2015.art104
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 99 a 105"
    detail := "Cites 'lei13097_2015:art104' whose status is 'vetado'"
    quote := "180 (cento e oitenta) dias após a sua publicação, em relação aos arts. 99 a 105; e"
  }

theorem fault_410_54d7d678136b_holds : fault_410_54d7d678136b.holds = true := by decide

def fault_411_a708f8687941 : Fault :=
  { cid := "a708f8687941"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei13097_2015.art168, path := "incIV", idx := some 3 }
    targetArt := BrLaw.Norms.Lei13097_2015.art105
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 99 a 105"
    detail := "Cites 'lei13097_2015:art105' whose status is 'vetado'"
    quote := "180 (cento e oitenta) dias após a sua publicação, em relação aos arts. 99 a 105; e"
  }

theorem fault_411_a708f8687941_holds : fault_411_a708f8687941.holds = true := by decide

def fault_412_baba9574c997 : Fault :=
  { cid := "baba9574c997"
    kind := .duplicateDesignation
    citing := { art := BrLaw.Norms.Lei12715_2012.art30, path := "incI", idx := some 0 }
    targetArt := BrLaw.Norms.Lei12715_2012.art30
    targetSub := "incI"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "I"
    detail := "2 provisions share exact designation path 'art30/incI'"
    quote := "I - a exigência da Contribuição para o PIS/Pasep e da Contribuição para o Financiamento da Seguridade Social - COFINS incidentes sobre a receita da pe || I - às vendas de que trata o inciso I do caput"
  }

theorem fault_412_baba9574c997_holds : fault_412_baba9574c997.holds = true := by decide

def fault_413_da9f779c82e1 : Fault :=
  { cid := "da9f779c82e1"
    kind := .duplicateDesignation
    citing := { art := BrLaw.Norms.Lei12715_2012.art30, path := "incII", idx := some 1 }
    targetArt := BrLaw.Norms.Lei12715_2012.art30
    targetSub := "incII"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "II"
    detail := "2 provisions share exact designation path 'art30/incII'"
    quote := "II - o Imposto sobre Produtos Industrializados - IPI incidente na saída do estabelecimento industrial ou equiparado, quando a aquisição no mercado int || II - às saídas de que trata o inciso II do cap"
  }

theorem fault_413_da9f779c82e1_holds : fault_413_da9f779c82e1.holds = true := by decide

def fault_414_436ad84394fd : Fault :=
  { cid := "436ad84394fd"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12715_2012.art52, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12715_2012.art50
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 48 e 50"
    detail := "Cites 'lei12715_2012:art50' whose status is 'revogado'"
    quote := "A pessoa jurídica poderá optar pela aplicação das disposições contidas nos arts. 48 e 50 desta Lei para fins de aplicação das regras de preços de transferência para o ano-calendário de 2012."
  }

theorem fault_414_436ad84394fd_holds : fault_414_436ad84394fd.holds = true := by decide

def fault_415_71580f9ff623 : Fault :=
  { cid := "71580f9ff623"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12715_2012.art52, path := "par1", idx := some 0 }
    targetArt := BrLaw.Norms.Lei12715_2012.art50
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 48 e 50"
    detail := "Cites 'lei12715_2012:art50' whose status is 'revogado'"
    quote := "A opção será irretratável e acarretará a observância de todas as alterações trazidas pelos arts. 48 e 50 desta Lei."
  }

theorem fault_415_71580f9ff623_holds : fault_415_71580f9ff623.holds = true := by decide

def fault_416_62fceb7d2656 : Fault :=
  { cid := "62fceb7d2656"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12715_2012.art78, path := "par1", idx := some 2 }
    targetArt := BrLaw.Norms.Lei12715_2012.art50
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 48 e 50"
    detail := "Cites 'lei12715_2012:art50' whose status is 'revogado'"
    quote := "Os arts. 48 e 50 entram em vigor em 1º de janeiro de 2013."
  }

theorem fault_416_62fceb7d2656_holds : fault_416_62fceb7d2656.holds = true := by decide

def fault_417_29821096286d : Fault :=
  { cid := "29821096286d"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12715_2012.art78, path := "par2/incII", idx := some 5 }
    targetArt := BrLaw.Norms.Lei12546_2011.art8
    targetSub := "par3"
    witnessIdx := some 36
    witnessSub := "par3"
    dupCount := none
    phrase := "§ 3º do art. 8º"
    detail := "Cites 'lei12546_2011:art8/par3' whose status is 'revogado'"
    quote := "do disposto no inciso III do caput do art. 7º e no § 3º do art. 8º da Lei nº 12.546, de 14 de dezembro de 2011, que entra em vigor em 1º de janeiro de 2013;"
  }

theorem fault_417_29821096286d_holds : fault_417_29821096286d.holds = true := by decide

def fault_418_5e01ee118762 : Fault :=
  { cid := "5e01ee118762"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12546_2011.art7, path := "par1", idx := some 13 }
    targetArt := BrLaw.Norms.Lei12546_2011.art7
    targetSub := "par3"
    witnessIdx := some 15
    witnessSub := "par3"
    dupCount := none
    phrase := "§§ 3º e 4º deste artigo"
    detail := "Cites 'lei12546_2011:art7/par3' whose status is 'revogado'"
    quote := "Durante a vigência deste artigo, as empresas abrangidas pelo caput e pelos §§ 3º e 4º deste artigo não farão jus às reduções previstas no caput do art. 14 da Lei nº 11.774, de 2008."
  }

theorem fault_418_5e01ee118762_holds : fault_418_5e01ee118762.holds = true := by decide

def fault_419_043f8952b5dd : Fault :=
  { cid := "043f8952b5dd"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12546_2011.art7, path := "par1", idx := some 13 }
    targetArt := BrLaw.Norms.Lei12546_2011.art7
    targetSub := "par4"
    witnessIdx := some 16
    witnessSub := "par4"
    dupCount := none
    phrase := "§§ 3º e 4º deste artigo"
    detail := "Cites 'lei12546_2011:art7/par4' whose status is 'revogado'"
    quote := "Durante a vigência deste artigo, as empresas abrangidas pelo caput e pelos §§ 3º e 4º deste artigo não farão jus às reduções previstas no caput do art. 14 da Lei nº 11.774, de 2008."
  }

theorem fault_419_043f8952b5dd_holds : fault_419_043f8952b5dd.holds = true := by decide

def fault_420_81d5a1806657 : Fault :=
  { cid := "81d5a1806657"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12546_2011.art31, path := "par1", idx := some 0 }
    targetArt := BrLaw.Norms.Lei12546_2011.art37
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 28 a 45"
    detail := "Cites 'lei12546_2011:art37' whose status is 'revogado'"
    quote := "Considera-se mercadoria produzida, para fins do disposto nos arts. 28 a 45 desta Lei:"
  }

theorem fault_420_81d5a1806657_holds : fault_420_81d5a1806657.holds = true := by decide

def fault_421_be379e796ad1 : Fault :=
  { cid := "be379e796ad1"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12546_2011.art31, path := "par1", idx := some 0 }
    targetArt := BrLaw.Norms.Lei12546_2011.art38
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 28 a 45"
    detail := "Cites 'lei12546_2011:art38' whose status is 'revogado'"
    quote := "Considera-se mercadoria produzida, para fins do disposto nos arts. 28 a 45 desta Lei:"
  }

theorem fault_421_be379e796ad1_holds : fault_421_be379e796ad1.holds = true := by decide

def fault_422_71e34ef39f0a : Fault :=
  { cid := "71e34ef39f0a"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12546_2011.art31, path := "par2", idx := some 13 }
    targetArt := BrLaw.Norms.Lei12546_2011.art37
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 28 a 45"
    detail := "Cites 'lei12546_2011:art37' whose status is 'revogado'"
    quote := "Entende-se ter passado por transformação substancial, para fins do disposto nos arts. 28 a 45 desta Lei:"
  }

theorem fault_422_71e34ef39f0a_holds : fault_422_71e34ef39f0a.holds = true := by decide

def fault_423_c037c695f8ce : Fault :=
  { cid := "c037c695f8ce"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12546_2011.art31, path := "par2", idx := some 13 }
    targetArt := BrLaw.Norms.Lei12546_2011.art38
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 28 a 45"
    detail := "Cites 'lei12546_2011:art38' whose status is 'revogado'"
    quote := "Entende-se ter passado por transformação substancial, para fins do disposto nos arts. 28 a 45 desta Lei:"
  }

theorem fault_423_c037c695f8ce_holds : fault_423_c037c695f8ce.holds = true := by decide

def fault_424_1c167bc385d2 : Fault :=
  { cid := "1c167bc385d2"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12546_2011.art33, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12546_2011.art37
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 28 a 45"
    detail := "Cites 'lei12546_2011:art37' whose status is 'revogado'"
    quote := "A Secretaria da Receita Federal do Brasil e a Secex, no âmbito de suas competências, promoverão a verificação de origem não preferencial sob os aspectos da autenticidade, veracidade e observância das "
  }

theorem fault_424_1c167bc385d2_holds : fault_424_1c167bc385d2.holds = true := by decide

def fault_425_9abe3297eb85 : Fault :=
  { cid := "9abe3297eb85"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12546_2011.art33, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12546_2011.art38
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 28 a 45"
    detail := "Cites 'lei12546_2011:art38' whose status is 'revogado'"
    quote := "A Secretaria da Receita Federal do Brasil e a Secex, no âmbito de suas competências, promoverão a verificação de origem não preferencial sob os aspectos da autenticidade, veracidade e observância das "
  }

theorem fault_425_9abe3297eb85_holds : fault_425_9abe3297eb85.holds = true := by decide

def fault_426_d7cf4214843d : Fault :=
  { cid := "d7cf4214843d"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12546_2011.art45, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12546_2011.art37
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 28 a 44"
    detail := "Cites 'lei12546_2011:art37' whose status is 'revogado'"
    quote := "A Secex e a Secretaria da Receita Federal do Brasil expedirão, no âmbito de suas competências, as normas complementares necessárias à execução dos arts. 28 a 44 desta Lei."
  }

theorem fault_426_d7cf4214843d_holds : fault_426_d7cf4214843d.holds = true := by decide

def fault_427_c96cb5deae01 : Fault :=
  { cid := "c96cb5deae01"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12546_2011.art45, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12546_2011.art38
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 28 a 44"
    detail := "Cites 'lei12546_2011:art38' whose status is 'revogado'"
    quote := "A Secex e a Secretaria da Receita Federal do Brasil expedirão, no âmbito de suas competências, as normas complementares necessárias à execução dos arts. 28 a 44 desta Lei."
  }

theorem fault_427_c96cb5deae01_holds : fault_427_c96cb5deae01.holds = true := by decide

def fault_428_c0595f7dfe82 : Fault :=
  { cid := "c0595f7dfe82"
    kind := .danglingRef
    citing := { art := BrLaw.Norms.Lei12546_2011.art47_A, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12546_2011.art47
    targetSub := "par1"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "§ 1º do art. 47"
    detail := "Cites 'lei12546_2011:art47/par1' which does not exist (nearest existing: 'art47')"
    quote := "Fica suspensa a incidência da Contribuição para o PIS/Pasep e da Cofins sobre as receitas decorrentes da venda de matéria-prima in natura de origem vegetal, destinada à produção de biodiesel, quando e"
  }

theorem fault_428_c0595f7dfe82_holds : fault_428_c0595f7dfe82.holds = true := by decide

def fault_429_7fac4cb25db9 : Fault :=
  { cid := "7fac4cb25db9"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12546_2011.art47_B, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12546_2011.art47
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 47"
    detail := "Cites 'lei12546_2011:art47' whose status is 'revogado'"
    quote := "É autorizada a apuração do crédito presumido instituído pelo art. 47 em relação a operações ocorridas durante o período de sua vigência."
  }

theorem fault_429_7fac4cb25db9_holds : fault_429_7fac4cb25db9.holds = true := by decide

def fault_430_bba72c890e9b : Fault :=
  { cid := "bba72c890e9b"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12546_2011.art52, path := "par5", idx := some 4 }
    targetArt := BrLaw.Norms.Lei12546_2011.art37
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 28 a 45"
    detail := "Cites 'lei12546_2011:art37' whose status is 'revogado'"
    quote := "Os arts. 28 a 45 entram em vigor 70 (setenta) dias após a data de publicação desta Lei."
  }

theorem fault_430_bba72c890e9b_holds : fault_430_bba72c890e9b.holds = true := by decide

def fault_431_942413cfdf23 : Fault :=
  { cid := "942413cfdf23"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei12546_2011.art52, path := "par5", idx := some 4 }
    targetArt := BrLaw.Norms.Lei12546_2011.art38
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 28 a 45"
    detail := "Cites 'lei12546_2011:art38' whose status is 'revogado'"
    quote := "Os arts. 28 a 45 entram em vigor 70 (setenta) dias após a data de publicação desta Lei."
  }

theorem fault_431_942413cfdf23_holds : fault_431_942413cfdf23.holds = true := by decide

def fault_432_6269e979f5ae : Fault :=
  { cid := "6269e979f5ae"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9250_1995.art4, path := "incII", idx := some 1 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 1.124-A"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "as importâncias pagas a título de pensão alimentícia em face das normas do Direito de Família, quando em cumprimento de decisão judicial, inclusive a prestação de alimentos provisionais, de acordo hom"
  }

theorem fault_432_6269e979f5ae_holds : fault_432_6269e979f5ae.holds = true := by decide

def fault_433_606bc8554bcf : Fault :=
  { cid := "606bc8554bcf"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9250_1995.art4, path := "incII", idx := some 1 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 5.869, de 11 de janeiro de 1973"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "as importâncias pagas a título de pensão alimentícia em face das normas do Direito de Família, quando em cumprimento de decisão judicial, inclusive a prestação de alimentos provisionais, de acordo hom"
  }

theorem fault_433_606bc8554bcf_holds : fault_433_606bc8554bcf.holds = true := by decide

def fault_434_c669daffb2de : Fault :=
  { cid := "c669daffb2de"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9250_1995.art8, path := "incII/ali_f", idx := some 26 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 1.124-A"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "às importâncias pagas a título de pensão alimentícia em face das normas do Direito de Família, quando em cumprimento de decisão judicial, inclusive a prestação de alimentos provisionais, de acordo hom"
  }

theorem fault_434_c669daffb2de_holds : fault_434_c669daffb2de.holds = true := by decide

def fault_435_5a2508369fb1 : Fault :=
  { cid := "5a2508369fb1"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9250_1995.art8, path := "incII/ali_f", idx := some 26 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 5.869, de 11 de janeiro de 1973"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "às importâncias pagas a título de pensão alimentícia em face das normas do Direito de Família, quando em cumprimento de decisão judicial, inclusive a prestação de alimentos provisionais, de acordo hom"
  }

theorem fault_435_5a2508369fb1_holds : fault_435_5a2508369fb1.holds = true := by decide

def fault_436_4be38474d5e2 : Fault :=
  { cid := "4be38474d5e2"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9250_1995.art8, path := "par3", idx := some 38 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 1.124-A"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "As despesas médicas e de educação dos alimentandos, quando realizadas pelo alimentante em virtude de cumprimento de decisão judicial, de acordo homologado judicialmente ou de escritura pública a que s"
  }

theorem fault_436_4be38474d5e2_holds : fault_436_4be38474d5e2.holds = true := by decide

def fault_437_3e3ef2da1336 : Fault :=
  { cid := "3e3ef2da1336"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9250_1995.art8, path := "par3", idx := some 38 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei5869_1973
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 5.869, de 11 de janeiro de 1973"
    detail := "Live provision cites repealed statute CPC/1973 (Lei 5.869/1973) (Lei nº 13.105/2015 (CPC/2015, art. 1.072))"
    quote := "As despesas médicas e de educação dos alimentandos, quando realizadas pelo alimentante em virtude de cumprimento de decisão judicial, de acordo homologado judicialmente ou de escritura pública a que s"
  }

theorem fault_437_3e3ef2da1336_holds : fault_437_3e3ef2da1336.holds = true := by decide

def fault_438_a0de6d54980d : Fault :=
  { cid := "a0de6d54980d"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei9250_1995.art12, path := "par3/incIII/ali_b", idx := some 19 }
    targetArt := BrLaw.Norms.Lei9250_1995.art11
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 11"
    detail := "Cites 'lei9250_1995:art11' whose status is 'revogado'"
    quote := "ao valor do imposto apurado na forma do art. 11 desta Lei, deduzidos os valores de que tratam os incisos I a III do caput deste artigo;"
  }

theorem fault_438_a0de6d54980d_holds : fault_438_a0de6d54980d.holds = true := by decide

def fault_439_455094c499de : Fault :=
  { cid := "455094c499de"
    kind := .parUnicoVsPar1
    citing := { art := BrLaw.Norms.Lei9250_1995.art35, path := "par5", idx := some 11 }
    targetArt := BrLaw.Norms.Lei10741_2003.art3
    targetSub := "paru/incIX"
    witnessIdx := some 9
    witnessSub := "par1/incIX"
    dupCount := none
    phrase := "inciso IX do parágrafo único do art. 3º"
    detail := "Cites 'parágrafo único' (art3/paru/incIX), but article now has numbered '§ 1º' (art3/par1/incIX)"
    quote := "Sem prejuízo do disposto no inciso IX do parágrafo único do art. 3º da Lei nº 10.741, de 1º de outubro de 2003, a pessoa com deficiência, ou o contribuinte que tenha dependente nessa condição, tem pre"
  }

theorem fault_439_455094c499de_holds : fault_439_455094c499de.holds = true := by decide

def fault_440_a4fc8086eeb9 : Fault :=
  { cid := "a4fc8086eeb9"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei4117_1962.art42, path := "par5/ali_b", idx := some 9 }
    targetArt := BrLaw.Norms.Lei4117_1962.art51
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 51"
    detail := "Cites 'lei4117_1962:art51' whose status is 'revogado'"
    quote := "dos recursos do Fundo Nacional de Telecomunicações criado no art. 51 desta lei, cuja aplicação obedecerá ao Plano Nacional de Telecomunicações elaborado pelo Conselho Nacional de Telecomunicações e ap"
  }

theorem fault_440_a4fc8086eeb9_holds : fault_440_a4fc8086eeb9.holds = true := by decide

def fault_441_db96bee08e50 : Fault :=
  { cid := "db96bee08e50"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei4728_1965.art3, path := "incII", idx := some 1 }
    targetArt := BrLaw.Norms.Lei4728_1965.art9
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 8º e 9º"
    detail := "Cites 'lei4728_1965:art9' whose status is 'revogado'"
    quote := "autorizar o funcionamento e fiscalizar as operações das sociedades corretoras membros das Bolsas de Valores (arts. 8º e 9º) e das sociedades de investimento;"
  }

theorem fault_441_db96bee08e50_holds : fault_441_db96bee08e50.holds = true := by decide

def fault_442_5fd663be04b5 : Fault :=
  { cid := "5fd663be04b5"
    kind := .danglingRef
    citing := { art := BrLaw.Norms.Lei4728_1965.art13, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei4595_1964.art1
    targetSub := "par1"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "§ 1º do art. 1º"
    detail := "Cites 'lei4595_1964:art1/par1' which does not exist (nearest existing: 'art1')"
    quote := "A autorização para funcionar e o registro referidos nos artigos 11 e 12 observarão o disposto no § 1º do art. 1º da Lei n. 4.595, de 31 de dezembro de 1964, e somente poderão ser cassados nos casos pr"
  }

theorem fault_442_5fd663be04b5_holds : fault_442_5fd663be04b5.holds = true := by decide

def fault_443_d3d27ae3627b : Fault :=
  { cid := "d3d27ae3627b"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Lei4728_1965.art29, path := "incV", idx := some 4 }
    targetArt := BrLaw.Norms.Lei4728_1965.art50
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 50"
    detail := "Cites 'lei4728_1965:art50' whose status is 'revogado'"
    quote := "a permissão para administração dos fundos em condomínio de que trata o art. 50;"
  }

theorem fault_443_d3d27ae3627b_holds : fault_443_d3d27ae3627b.holds = true := by decide

def fault_445_ebe8c7250371 : Fault :=
  { cid := "ebe8c7250371"
    kind := .danglingRef
    citing := { art := BrLaw.Norms.Dec9580_2018.art35, path := "incVI/ali_b", idx := some 69 }
    targetArt := BrLaw.Norms.Dec9580_2018.art13
    targetSub := "par4"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "§ 4º do art. 13"
    detail := "Cites 'dec9580_2018:art13/par4' which does not exist (nearest existing: 'art13')"
    quote := "o ganho de capital auferido na alienação do único imóvel que o titular possua, cujo valor de alienação seja de até R$ 440.000,00 (quatrocentos e quarenta mil reais), desde que não tenha sido realizada"
  }

theorem fault_445_ebe8c7250371_holds : fault_445_ebe8c7250371.holds = true := by decide

def fault_446_70475c150c46 : Fault :=
  { cid := "70475c150c46"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec9580_2018.art47, path := "incXIX", idx := some 18 }
    targetArt := BrLaw.Norms.Lei9430_1996.art22
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 22"
    detail := "Cites 'lei9430_1996:art22' whose status is 'revogado'"
    quote := "os juros determinados de acordo com o disposto no art. 22 da Lei nº 9.430, de 1996, na forma estabelecida no art. 249;"
  }

theorem fault_446_70475c150c46_holds : fault_446_70475c150c46.holds = true := by decide

def fault_447_127972dbd4b1 : Fault :=
  { cid := "127972dbd4b1"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec9580_2018.art118, path := "incV", idx := some 4 }
    targetArt := BrLaw.Norms.Lei9430_1996.art22
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 22"
    detail := "Cites 'lei9430_1996:art22' whose status is 'revogado'"
    quote := "os juros determinados de acordo com o disposto no art. 22 da Lei nº 9.430, de 1996, na forma estabelecida no art. 249;"
  }

theorem fault_447_127972dbd4b1_holds : fault_447_127972dbd4b1.holds = true := by decide

def fault_448_b4bdca448334 : Fault :=
  { cid := "b4bdca448334"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec9580_2018.art189, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei4728_1965.art49
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 49"
    detail := "Cites 'lei4728_1965:art49' whose status is 'revogado'"
    quote := "As sociedades de investimento a que se refere o art. 49 da Lei nº 4.728, de 14 de julho de 1965, de cujo capital social participem pessoas físicas ou jurídicas, residentes ou domiciliadas no exterior,"
  }

theorem fault_448_b4bdca448334_holds : fault_448_b4bdca448334.holds = true := by decide

def fault_450_91c6a31d0a0c : Fault :=
  { cid := "91c6a31d0a0c"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec9580_2018.art582, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei9249_1995.art31
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 31"
    detail := "Cites 'lei9249_1995:art31' whose status is 'revogado'"
    quote := "O saldo de prejuízos não operacionais formado durante a vigência do art. 31 da Lei nº 9.249, de 1995, e não utilizado até a data a que se refere o caput ou o § 1º do art. 211 somente poderá ser compen"
  }

theorem fault_450_91c6a31d0a0c_holds : fault_450_91c6a31d0a0c.holds = true := by decide

def fault_452_d5079633df4f : Fault :=
  { cid := "d5079633df4f"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec9580_2018.art876, path := "incII", idx := some 1 }
    targetArt := BrLaw.Norms.Lei4728_1965.art49
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 49"
    detail := "Cites 'lei4728_1965:art49' whose status is 'revogado'"
    quote := "pelas sociedades de investimento a que se refere o art. 49 da Lei nº 4.728, de 1965, de que participem, exclusivamente, investidores estrangeiros; e"
  }

theorem fault_452_d5079633df4f_holds : fault_452_d5079633df4f.holds = true := by decide

def fault_453_c4f15ac481ec : Fault :=
  { cid := "c4f15ac481ec"
    kind := .parUnicoVsPar1
    citing := { art := BrLaw.Norms.Dec9580_2018.art988, path := "", idx := none }
    targetArt := BrLaw.Norms.Dec9580_2018.art7
    targetSub := "paru"
    witnessIdx := some 0
    witnessSub := "par1"
    dupCount := none
    phrase := "parágrafo único do art. 7º"
    detail := "Cites 'parágrafo único' (art7/paru), but article now has numbered '§ 1º' (art7/par1)"
    quote := "O imposto sobre a renda retido na fonte sobre quaisquer rendimentos ou ganhos de capital somente poderá ser compensado na declaração de pessoa física ou jurídica, quando for o caso, se o contribuinte "
  }

theorem fault_453_c4f15ac481ec_holds : fault_453_c4f15ac481ec.holds = true := by decide

def fault_454_336b1c099582 : Fault :=
  { cid := "336b1c099582"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec7724_2012.art46, path := "", idx := none }
    targetArt := BrLaw.Norms.Lei12527_2011.art35
    targetSub := "par1"
    witnessIdx := some 0
    witnessSub := "par1"
    dupCount := none
    phrase := "§ 1º do art. 35"
    detail := "Cites 'lei12527_2011:art35/par1' whose status is 'vetado'"
    quote := "A Comissão Mista de Reavaliação de Informações, instituída nos termos do § 1º do art. 35 da Lei nº 12.527, de 2011, será integrada pelos titulares dos seguintes órgãos:"
  }

theorem fault_454_336b1c099582_holds : fault_454_336b1c099582.holds = true := by decide

def fault_455_a748c5ebb9e6 : Fault :=
  { cid := "a748c5ebb9e6"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec6759_2009.art774, path := "par3", idx := some 2 }
    targetArt := BrLaw.Norms.Dec6759_2009.art804
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 803 a 806"
    detail := "Cites 'dec6759_2009:art804' whose status is 'revogado'"
    quote := "A revelia do autuado, declarada pela autoridade preparadora, implica o envio do processo à autoridade competente, para imediata aplicação da pena de perdimento, ficando a mercadoria correspondente dis"
  }

theorem fault_455_a748c5ebb9e6_holds : fault_455_a748c5ebb9e6.holds = true := by decide

def fault_456_ee6b8410e19c : Fault :=
  { cid := "ee6b8410e19c"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec6759_2009.art774, path := "par3", idx := some 2 }
    targetArt := BrLaw.Norms.Dec6759_2009.art805
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 803 a 806"
    detail := "Cites 'dec6759_2009:art805' whose status is 'revogado'"
    quote := "A revelia do autuado, declarada pela autoridade preparadora, implica o envio do processo à autoridade competente, para imediata aplicação da pena de perdimento, ficando a mercadoria correspondente dis"
  }

theorem fault_456_ee6b8410e19c_holds : fault_456_ee6b8410e19c.holds = true := by decide

def fault_457_bcc51bf01b4f : Fault :=
  { cid := "bcc51bf01b4f"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec6759_2009.art774, path := "par8/incII/ali_a", idx := some 10 }
    targetArt := BrLaw.Norms.Dec6759_2009.art804
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 803 a 806"
    detail := "Cites 'dec6759_2009:art804' whose status is 'revogado'"
    quote := "sem manifestação por parte de qualquer interessado, serão declaradas abandonadas e estarão disponíveis para destinação, dispensada a formalidade a que se refere o caput, observado o disposto nos arts."
  }

theorem fault_457_bcc51bf01b4f_holds : fault_457_bcc51bf01b4f.holds = true := by decide

def fault_458_5bb31c0dc02a : Fault :=
  { cid := "5bb31c0dc02a"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec6759_2009.art774, path := "par8/incII/ali_a", idx := some 10 }
    targetArt := BrLaw.Norms.Dec6759_2009.art805
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 803 a 806"
    detail := "Cites 'dec6759_2009:art805' whose status is 'revogado'"
    quote := "sem manifestação por parte de qualquer interessado, serão declaradas abandonadas e estarão disponíveis para destinação, dispensada a formalidade a que se refere o caput, observado o disposto nos arts."
  }

theorem fault_458_5bb31c0dc02a_holds : fault_458_5bb31c0dc02a.holds = true := by decide

def fault_459_d004e2161a79 : Fault :=
  { cid := "d004e2161a79"
    kind := .danglingRef
    citing := { art := BrLaw.Norms.Dec8726_2016.art34, path := "par1/incII", idx := some 2 }
    targetArt := BrLaw.Norms.Dec8726_2016.art61
    targetSub := "par4/incI/ali_b"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "alínea \"b\" do inciso I do § 4º do art. 61"
    detail := "Cites 'dec8726_2016:art61/par4/incI/ali_b' which does not exist (nearest existing: 'art61')"
    quote := "a análise das prestações de contas anuais, nos termos da alínea \"b\" do inciso I do § 4º do art. 61;"
  }

theorem fault_459_d004e2161a79_holds : fault_459_d004e2161a79.holds = true := by decide

def fault_460_a73f94c3c660 : Fault :=
  { cid := "a73f94c3c660"
    kind := .danglingRef
    citing := { art := BrLaw.Norms.Dec8726_2016.art34, path := "par3", idx := some 6 }
    targetArt := BrLaw.Norms.Dec8726_2016.art61
    targetSub := "par4/incII"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "inciso II do § 4º do art. 61"
    detail := "Cites 'dec8726_2016:art61/par4/incII' which does not exist (nearest existing: 'art61')"
    quote := "As parcerias com recursos depositados em conta corrente específica e não utilizados no prazo de trezentos e sessenta e cinco dias deverão ser rescindidas conforme previsto no inciso II do § 4º do art."
  }

theorem fault_460_a73f94c3c660_holds : fault_460_a73f94c3c660.holds = true := by decide

def fault_461_5cda011021a3 : Fault :=
  { cid := "5cda011021a3"
    kind := .parUnicoVsPar1
    citing := { art := BrLaw.Norms.Dec7212_2010.art10, path := "par1", idx := some 0 }
    targetArt := BrLaw.Norms.Dec7212_2010.art46
    targetSub := "paru"
    witnessIdx := some 4
    witnessSub := "par1"
    dupCount := none
    phrase := "art. 46, parágrafo único"
    detail := "Cites 'parágrafo único' (art46/paru), but article now has numbered '§ 1º' (art46/par1)"
    quote := "O disposto neste artigo aplica-se nas hipóteses em que o adquirente e o remetente dos produtos sejam empresas controladoras ou controladas - Lei nº 6.404, de 15 de dezembro de 1976, art. 243, coligada"
  }

theorem fault_461_5cda011021a3_holds : fault_461_5cda011021a3.holds = true := by decide

def fault_462_b91aeff6f966 : Fault :=
  { cid := "b91aeff6f966"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec7212_2010.art134, path := "par3", idx := some 7 }
    targetArt := BrLaw.Norms.Dec7212_2010.art135
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 135"
    detail := "Cites 'dec7212_2010:art135' whose status is 'revogado'"
    quote := "O regime especial de que trata este artigo não se configura como benefício ou incentivo fiscal e poderá ser utilizado concomitantemente com benefícios ou incentivos fiscais, inclusive com aqueles de q"
  }

theorem fault_462_b91aeff6f966_holds : fault_462_b91aeff6f966.holds = true := by decide

def fault_463_28da4eaab163 : Fault :=
  { cid := "28da4eaab163"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec7212_2010.art150, path := "", idx := none }
    targetArt := BrLaw.Norms.Dec7212_2010.art152
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 152"
    detail := "Cites 'dec7212_2010:art152' whose status is 'revogado'"
    quote := "A pessoa jurídica habilitada pela Secretaria Especial da Receita Federal do Brasil do Ministério da Economia como beneficiária do Programa de Apoio ao Desenvolvimento Tecnológico da Indústria de Semic"
  }

theorem fault_463_28da4eaab163_holds : fault_463_28da4eaab163.holds = true := by decide

def fault_464_d54d58d76f12 : Fault :=
  { cid := "d54d58d76f12"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec7212_2010.art156, path := "", idx := none }
    targetArt := BrLaw.Norms.Dec7212_2010.art152
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 151 e 152"
    detail := "Cites 'dec7212_2010:art152' whose status is 'revogado'"
    quote := "A pessoa jurídica beneficiária do PADIS será punida, a qualquer tempo, com a suspensão da aplicação dos arts. 151 e 152, sem prejuízo da aplicação de penalidades específicas, no caso das seguintes inf"
  }

theorem fault_464_d54d58d76f12_holds : fault_464_d54d58d76f12.holds = true := by decide

def fault_465_77c463e03786 : Fault :=
  { cid := "77c463e03786"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec7212_2010.art156, path := "par1", idx := some 4 }
    targetArt := BrLaw.Norms.Dec7212_2010.art152
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 151 e 152"
    detail := "Cites 'dec7212_2010:art152' whose status is 'revogado'"
    quote := "A suspensão de que trata o caput converter-se-á em cancelamento da aplicação dos arts. 151 e 152, no caso de a pessoa jurídica beneficiária do PADIS não sanar a infração no prazo de noventa dias conta"
  }

theorem fault_465_77c463e03786_holds : fault_465_77c463e03786.holds = true := by decide

def fault_466_2b0bbcdcff70 : Fault :=
  { cid := "2b0bbcdcff70"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec7212_2010.art156, path := "par2", idx := some 5 }
    targetArt := BrLaw.Norms.Dec7212_2010.art152
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 151 e 152"
    detail := "Cites 'dec7212_2010:art152' whose status is 'revogado'"
    quote := "A pessoa jurídica que der causa a duas suspensões em prazo inferior a dois anos será punida com o cancelamento da aplicação dos arts. 151 e 152"
  }

theorem fault_466_2b0bbcdcff70_holds : fault_466_2b0bbcdcff70.holds = true := by decide

def fault_467_a077a5dfc99e : Fault :=
  { cid := "a077a5dfc99e"
    kind := .parUnicoVsPar1
    citing := { art := BrLaw.Norms.Dec7212_2010.art190, path := "par2", idx := some 5 }
    targetArt := BrLaw.Norms.Dec7212_2010.art46
    targetSub := "paru"
    witnessIdx := some 4
    witnessSub := "par1"
    dupCount := none
    phrase := "art. 46, parágrafo único"
    detail := "Cites 'parágrafo único' (art46/paru), but article now has numbered '§ 1º' (art46/par1)"
    quote := "Será também considerado como cobrado ou debitado pelo contribuinte, ao comprador ou destinatário, para efeitos do disposto no § 1º, o valor do frete, quando o transporte for realizado ou cobrado por f"
  }

theorem fault_467_a077a5dfc99e_holds : fault_467_a077a5dfc99e.holds = true := by decide

def fault_468_c3fc01cfffd7 : Fault :=
  { cid := "c3fc01cfffd7"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec7212_2010.art344, path := "par3", idx := some 2 }
    targetArt := BrLaw.Norms.Dec7212_2010.art357
    targetSub := "paru"
    witnessIdx := some 2
    witnessSub := "paru"
    dupCount := none
    phrase := "parágrafo único do art. 357"
    detail := "Cites 'dec7212_2010:art357/paru' whose status is 'revogado'"
    quote := "As disposições relativas à rotulagem ou marcação de produtos de que tratam os arts. 273, 275, 276, 278 e o parágrafo único do art. 357, não se aplicam aos cigarros destinados à exportação"
  }

theorem fault_468_c3fc01cfffd7_holds : fault_468_c3fc01cfffd7.holds = true := by decide

def fault_469_2772c281be37 : Fault :=
  { cid := "2772c281be37"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec7212_2010.art344, path := "par5/incII", idx := some 6 }
    targetArt := BrLaw.Norms.Lei9430_1996.art23
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 23"
    detail := "Cites 'lei9430_1996:art23' whose status is 'revogado'"
    quote := "o importador no exterior seja pessoa jurídica vinculada ao estabelecimento industrial, conforme o disposto no art. 23 da Lei nº 9.430, de 27 de dezembro de 1996; e"
  }

theorem fault_469_2772c281be37_holds : fault_469_2772c281be37.holds = true := by decide

def fault_470_84cb3513ffb6 : Fault :=
  { cid := "84cb3513ffb6"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec7212_2010.art374, path := "", idx := none }
    targetArt := BrLaw.Norms.Dec7212_2010.art200
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 200"
    detail := "Cites 'dec7212_2010:art200' whose status is 'revogado'"
    quote := "O estabelecimento industrial das bebidas sujeitas ao regime de tributação pelo imposto de que trata o art. 200, deverá apresentar, em meio magnético, nos prazos, modelos e condições estabelecidos pela"
  }

theorem fault_470_84cb3513ffb6_holds : fault_470_84cb3513ffb6.holds = true := by decide

def fault_471_98a4ea012cd4 : Fault :=
  { cid := "98a4ea012cd4"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec7212_2010.art603, path := "par6", idx := some 9 }
    targetArt := BrLaw.Norms.Dec7212_2010.art581
    targetSub := "incIII"
    witnessIdx := some 2
    witnessSub := "incIII"
    dupCount := none
    phrase := "inciso III do art. 581"
    detail := "Cites 'dec7212_2010:art581/incIII' whose status is 'revogado'"
    quote := "Às infrações e penalidades mencionadas no art. 346, combinado com o inciso I do caput deste artigo, e no inciso III do art. 581, aplicar-se-á o disposto no Decreto-Lei nº 1.455, de 1976."
  }

theorem fault_471_98a4ea012cd4_holds : fault_471_98a4ea012cd4.holds = true := by decide

def fault_472_5de8bfc43e5f : Fault :=
  { cid := "5de8bfc43e5f"
    kind := .danglingRef
    citing := { art := BrLaw.Norms.Dec6514_2008.art11, path := "par5", idx := some 9 }
    targetArt := BrLaw.Norms.Dec6514_2008.art98_A
    targetSub := "par1/incII/ali_b"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "alínea \"b\" do inciso II do § 1º do art. 98-A"
    detail := "Cites 'dec6514_2008:art98-A/par1/incII/ali_b' which does not exist (nearest existing: 'art98-A')"
    quote := "A adesão a uma das soluções legais previstas na alínea \"b\" do inciso II do § 1º do art. 98-A não eximirá a contabilização da infração cometida para fins de aplicação do disposto neste artigo."
  }

theorem fault_472_5de8bfc43e5f_holds : fault_472_5de8bfc43e5f.holds = true := by decide

def fault_473_197938eafb3a : Fault :=
  { cid := "197938eafb3a"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec6514_2008.art24, path := "par4", idx := some 8 }
    targetArt := BrLaw.Norms.Lei9605_1998.art29
    targetSub := "par2"
    witnessIdx := some 4
    witnessSub := "par2"
    dupCount := none
    phrase := "§ 2º do art. 29"
    detail := "Cites 'lei9605_1998:art29/par2' whose status is 'revogado'"
    quote := "No caso de guarda doméstica de espécime silvestre não considerada ameaçada de extinção, pode a autoridade competente, considerando as circunstâncias, deixar de aplicar a multa, em analogia ao disposto"
  }

theorem fault_473_197938eafb3a_holds : fault_473_197938eafb3a.holds = true := by decide

def fault_474_2528100be8b5 : Fault :=
  { cid := "2528100be8b5"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec6514_2008.art55, path := "par1", idx := some 0 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei4771_1965
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 4.771, de 15 de setembro de 1965"
    detail := "Live provision cites repealed statute Código Florestal de 1965 (Lei 4.771/1965) (Lei nº 12.651/2012 (art. 83))"
    quote := "O autuado será advertido para que, no prazo de cento e oitenta dias, apresente termo de compromisso de regularização da reserva legal na forma das alternativas previstas na Lei nº 4.771, de 15 de sete"
  }

theorem fault_474_2528100be8b5_holds : fault_474_2528100be8b5.holds = true := by decide

def fault_475_f729b061b817 : Fault :=
  { cid := "f729b061b817"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec6514_2008.art138, path := "", idx := none }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "§ 5º do art. 22"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "Os bens sujeitos à venda serão submetidos a leilão, nos termos do § 5º do art. 22 da Lei nº 8.666, de 21 de junho de 1993."
  }

theorem fault_475_f729b061b817_holds : fault_475_f729b061b817.holds = true := by decide

def fault_476_6b70607c234b : Fault :=
  { cid := "6b70607c234b"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec6514_2008.art138, path := "", idx := none }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 8.666, de 21 de junho de 1993"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "Os bens sujeitos à venda serão submetidos a leilão, nos termos do § 5º do art. 22 da Lei nº 8.666, de 21 de junho de 1993."
  }

theorem fault_476_6b70607c234b_holds : fault_476_6b70607c234b.holds = true := by decide

def fault_477_3b066c4c3812 : Fault :=
  { cid := "3b066c4c3812"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec6514_2008.art143, path := "par2/incIII", idx := some 4 }
    targetArt := BrLaw.Norms.Dec6514_2008.art142
    targetSub := "incII"
    witnessIdx := some 1
    witnessSub := "incII"
    dupCount := none
    phrase := "inciso II do caput do art. 142"
    detail := "Cites 'dec6514_2008:art142/incII' whose status is 'revogado'"
    quote := "sessenta por cento, na hipótese prevista no inciso II do caput do art. 142- A, se a conversão for requerida juntamente com a defesa; ou"
  }

theorem fault_477_3b066c4c3812_holds : fault_477_3b066c4c3812.holds = true := by decide

def fault_478_9e33b1dc9e5f : Fault :=
  { cid := "9e33b1dc9e5f"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec6514_2008.art143, path := "par2/incIV", idx := some 5 }
    targetArt := BrLaw.Norms.Dec6514_2008.art142
    targetSub := "incII"
    witnessIdx := some 1
    witnessSub := "incII"
    dupCount := none
    phrase := "inciso II do caput do art. 142"
    detail := "Cites 'dec6514_2008:art142/incII' whose status is 'revogado'"
    quote := "cinquenta por cento, na hipótese prevista no inciso II do caput do art. 142- A, se a conversão for requerida até o prazo das alegações finais."
  }

theorem fault_478_9e33b1dc9e5f_holds : fault_478_9e33b1dc9e5f.holds = true := by decide

def fault_479_c992e7bdbe2b : Fault :=
  { cid := "c992e7bdbe2b"
    kind := .duplicateDesignation
    citing := { art := BrLaw.Norms.Dec3048_1999.art214, path := "par9/incVI", idx := some 36 }
    targetArt := BrLaw.Norms.Dec3048_1999.art214
    targetSub := "par9/incVI"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "VI"
    detail := "2 provisions share exact designation path 'art214/par9/incVI'"
    quote := "VI - a parcela recebida a título de vale-transporte, ainda que paga em dinheiro, na forma da legislação própria; (Inciso com redação dada pelo Decreto || VI - a parcela recebida a título de vale-trans"
  }

theorem fault_479_c992e7bdbe2b_holds : fault_479_c992e7bdbe2b.holds = true := by decide

def fault_480_252350327cb7 : Fault :=
  { cid := "252350327cb7"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec3048_1999.art9, path := "incV/ali_m", idx := some 38 }
    targetArt := BrLaw.Norms.CF88.art111
    targetSub := "par1"
    witnessIdx := some 3
    witnessSub := "par1"
    dupCount := none
    phrase := "§ 1º do art. 111"
    detail := "Cites 'cf88:art111/par1' whose status is 'revogado'"
    quote := "o aposentado de qualquer regime previdenciário nomeado magistrado classista temporário da Justiça do Trabalho, na forma dos incisos II do § 1º do art. 111 ou III do art. 115 ou do parágrafo único do a"
  }

theorem fault_480_252350327cb7_holds : fault_480_252350327cb7.holds = true := by decide

def fault_481_62f92cf6ec2a : Fault :=
  { cid := "62f92cf6ec2a"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec3048_1999.art9, path := "incV/ali_m", idx := some 38 }
    targetArt := BrLaw.Norms.CF88.art116
    targetSub := "paru"
    witnessIdx := some 0
    witnessSub := "paru"
    dupCount := none
    phrase := "parágrafo único do art. 116"
    detail := "Cites 'cf88:art116/paru' whose status is 'revogado'"
    quote := "o aposentado de qualquer regime previdenciário nomeado magistrado classista temporário da Justiça do Trabalho, na forma dos incisos II do § 1º do art. 111 ou III do art. 115 ou do parágrafo único do a"
  }

theorem fault_481_62f92cf6ec2a_holds : fault_481_62f92cf6ec2a.holds = true := by decide

def fault_482_1b5bc700d545 : Fault :=
  { cid := "1b5bc700d545"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec3048_1999.art28, path := "par1", idx := some 2 }
    targetArt := BrLaw.Norms.Dec3048_1999.art62
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 62"
    detail := "Cites 'dec3048_1999:art62' whose status is 'revogado'"
    quote := "Para o segurado especial que não contribui na forma do § 2º do art. 200, o período de carência de que trata o § 1º do art. 26 é contado a partir do efetivo exercício da atividade rural, mediante compr"
  }

theorem fault_482_1b5bc700d545_holds : fault_482_1b5bc700d545.holds = true := by decide

def fault_483_59a1c712fc2f : Fault :=
  { cid := "59a1c712fc2f"
    kind := .danglingRef
    citing := { art := BrLaw.Norms.Dec3048_1999.art28, path := "par2", idx := some 3 }
    targetArt := BrLaw.Norms.Dec3048_1999.art60
    targetSub := "incXVIII"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "inciso XVIII do art. 60"
    detail := "Cites 'dec3048_1999:art60/incXVIII' which does not exist (nearest existing: 'art60')"
    quote := "O período a que se refere o inciso XVIII do art. 60 será computado para fins de carência."
  }

theorem fault_483_59a1c712fc2f_holds : fault_483_59a1c712fc2f.holds = true := by decide

def fault_484_df9d6700553d : Fault :=
  { cid := "df9d6700553d"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec3048_1999.art66, path := "par1", idx := some 0 }
    targetArt := BrLaw.Norms.Dec3048_1999.art70
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 70"
    detail := "Cites 'dec3048_1999:art70' whose status is 'revogado'"
    quote := "Para fins do disposto no caput, não serão considerados os períodos em que a atividade exercida não estava sujeita a condições especiais, observado, nesse caso, o disposto no art. 70."
  }

theorem fault_484_df9d6700553d_holds : fault_484_df9d6700553d.holds = true := by decide

def fault_485_7ab82d9b775c : Fault :=
  { cid := "7ab82d9b775c"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec3048_1999.art154, path := "par2", idx := some 20 }
    targetArt := BrLaw.Norms.Dec3048_1999.art244
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 244"
    detail := "Cites 'dec3048_1999:art244' whose status is 'revogado'"
    quote := "A restituição de importância recebida indevidamente por beneficiário da previdência social, nos casos comprovados de dolo, fraude ou má-fé, deverá ser atualizada nos moldes do art. 175, e feita de uma"
  }

theorem fault_485_7ab82d9b775c_holds : fault_485_7ab82d9b775c.holds = true := by decide

def fault_486_45b44913c568 : Fault :=
  { cid := "45b44913c568"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec3048_1999.art154, path := "par13", idx := some 52 }
    targetArt := BrLaw.Norms.Dec3048_1999.art27
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 27"
    detail := "Cites 'dec3048_1999:art27' whose status is 'revogado'"
    quote := "O procedimento administrativo de responsabilização de que trata o § 12 ocorrerá na forma prevista no art. 179 deste Regulamento e no art. 27 do DecretoLei nº 4.657, de 4 de setembro de 1942."
  }

theorem fault_486_45b44913c568_holds : fault_486_45b44913c568.holds = true := by decide

def fault_487_aac530eb295a : Fault :=
  { cid := "aac530eb295a"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec3048_1999.art180, path := "par2", idx := some 1 }
    targetArt := BrLaw.Norms.Dec3048_1999.art15
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 13 a 15"
    detail := "Cites 'dec3048_1999:art15' whose status is 'revogado'"
    quote := "Não será concedida pensão por morte aos dependentes do segurado que falecer após a perda desta qualidade, nos termos dos arts. 13 a 15, salvo se preenchidos os requisitos para obtenção de aposentadori"
  }

theorem fault_487_aac530eb295a_holds : fault_487_aac530eb295a.holds = true := by decide

def fault_488_dff85c42aae3 : Fault :=
  { cid := "dff85c42aae3"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec3048_1999.art181, path := "paru", idx := some 0 }
    targetArt := BrLaw.Norms.Lei8213_1991.art150
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 150"
    detail := "Cites 'lei8213_1991:art150' whose status is 'revogado'"
    quote := "Aos beneficiários de que trata o art. 150 da Lei nº 8.213, de 1991, aplicam-se as disposições previstas neste Regulamento, vedada a adoção de critérios diferenciados para a concessão de benefícios."
  }

theorem fault_488_dff85c42aae3_holds : fault_488_dff85c42aae3.holds = true := by decide

def fault_489_8624fe48ab95 : Fault :=
  { cid := "8624fe48ab95"
    kind := .danglingRef
    citing := { art := BrLaw.Norms.Dec3048_1999.art183_A, path := "incI", idx := some 0 }
    targetArt := BrLaw.Norms.Dec3048_1999.art62
    targetSub := "par2"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "§ 2º do art. 62"
    detail := "Cites 'dec3048_1999:art62/par2' which does not exist (nearest existing: 'art62')"
    quote := "até 31 de dezembro de 2010, o período de atividade comprovado na forma do inciso II, letra a, do § 2º do art. 62, observado o disposto no art. 183;"
  }

theorem fault_489_8624fe48ab95_holds : fault_489_8624fe48ab95.holds = true := by decide

def fault_490_f16a5f0c0701 : Fault :=
  { cid := "f16a5f0c0701"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec3048_1999.art201_A, path := "incII", idx := some 1 }
    targetArt := BrLaw.Norms.Dec3048_1999.art70
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 64 a 70"
    detail := "Cites 'dec3048_1999:art70' whose status is 'revogado'"
    quote := "zero vírgula um por cento para o financiamento do benefício previsto nos arts. 64 a 70, e daqueles concedidos em razão do grau de incidência de incapacidade para o trabalho decorrente dos riscos ambie"
  }

theorem fault_490_f16a5f0c0701_holds : fault_490_f16a5f0c0701.holds = true := by decide

def fault_491_f67c3b04f9ba : Fault :=
  { cid := "f67c3b04f9ba"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec3048_1999.art202, path := "", idx := none }
    targetArt := BrLaw.Norms.Dec3048_1999.art70
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 64 a 70"
    detail := "Cites 'dec3048_1999:art70' whose status is 'revogado'"
    quote := "A contribuição da empresa, destinada ao financiamento da aposentadoria especial, nos termos dos arts. 64 a 70, e dos benefícios concedidos em razão do grau de incidência de incapacidade laborativa dec"
  }

theorem fault_491_f67c3b04f9ba_holds : fault_491_f67c3b04f9ba.holds = true := by decide

def fault_492_3a38d2f9d055 : Fault :=
  { cid := "3a38d2f9d055"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec3048_1999.art219, path := "par9", idx := some 33 }
    targetArt := BrLaw.Norms.Dec3048_1999.art247
    targetSub := "par3"
    witnessIdx := some 2
    witnessSub := "par3"
    dupCount := none
    phrase := "§ 3º do art. 247"
    detail := "Cites 'dec3048_1999:art247/par3' whose status is 'revogado'"
    quote := "Na impossibilidade de haver compensação integral na própria competência, o saldo remanescente poderá ser compensado nas competências subseqüentes, inclusive na relativa à gratificação natalina, ou ser"
  }

theorem fault_492_3a38d2f9d055_holds : fault_492_3a38d2f9d055.holds = true := by decide

def fault_493_2b1c8c989901 : Fault :=
  { cid := "2b1c8c989901"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec3048_1999.art266, path := "incI", idx := some 0 }
    targetArt := BrLaw.Norms.Dec3048_1999.art225
    targetSub := "incV"
    witnessIdx := some 4
    witnessSub := "incV"
    dupCount := none
    phrase := "inciso V do caput do art. 225"
    detail := "Cites 'dec3048_1999:art225/incV' whose status is 'revogado'"
    quote := "falta de envio da Guia da Previdência Social para o sindicato, na forma do inciso V do caput do art. 225;"
  }

theorem fault_493_2b1c8c989901_holds : fault_493_2b1c8c989901.holds = true := by decide

def fault_494_71dc00fdc962 : Fault :=
  { cid := "71dc00fdc962"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec3048_1999.art283, path := "", idx := none }
    targetArt := BrLaw.Norms.Dec3048_1999.art291
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 290 a 292"
    detail := "Cites 'dec3048_1999:art291' whose status is 'revogado'"
    quote := "Por infração a qualquer dispositivo das Leis nºs 8.212 e 8.213, ambas de 1991, e 10.666, de 8 de maio de 2003, para a qual não haja penalidade expressamente cominada neste Regulamento, fica o responsá"
  }

theorem fault_494_71dc00fdc962_holds : fault_494_71dc00fdc962.holds = true := by decide

def fault_495_b0943292f29d : Fault :=
  { cid := "b0943292f29d"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec3048_1999.art286, path := "par3", idx := some 2 }
    targetArt := BrLaw.Norms.Dec3048_1999.art291
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 290 a 292"
    detail := "Cites 'dec3048_1999:art291' whose status is 'revogado'"
    quote := "A multa será aplicada no seu grau mínimo na ocorrência da primeira comunicação feita fora do prazo estabelecido neste artigo, ou não comunicada, observado o disposto nos arts. 290 a 292."
  }

theorem fault_495_b0943292f29d_holds : fault_495_b0943292f29d.holds = true := by decide

def fault_496_b68a10844d8d : Fault :=
  { cid := "b68a10844d8d"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec3048_1999.art287, path := "paru", idx := some 0 }
    targetArt := BrLaw.Norms.Dec3048_1999.art227
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 227"
    detail := "Cites 'dec3048_1999:art227' whose status is 'revogado'"
    quote := "O descumprimento das disposições constantes do art. 227 e dos incisos V e VI do caput do art. 257, sujeitará a instituição financeira à multa de:"
  }

theorem fault_496_b68a10844d8d_holds : fault_496_b68a10844d8d.holds = true := by decide

def fault_497_05d2bb2fedb4 : Fault :=
  { cid := "05d2bb2fedb4"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec3048_1999.art287, path := "paru", idx := some 0 }
    targetArt := BrLaw.Norms.Dec3048_1999.art257
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "caput do art. 257"
    detail := "Cites 'dec3048_1999:art257' whose status is 'revogado'"
    quote := "O descumprimento das disposições constantes do art. 227 e dos incisos V e VI do caput do art. 257, sujeitará a instituição financeira à multa de:"
  }

theorem fault_497_05d2bb2fedb4_holds : fault_497_05d2bb2fedb4.holds = true := by decide

def fault_498_414ca07275a4 : Fault :=
  { cid := "414ca07275a4"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec3048_1999.art287, path := "paru/incI", idx := some 1 }
    targetArt := BrLaw.Norms.Dec3048_1999.art227
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 227"
    detail := "Cites 'dec3048_1999:art227' whose status is 'revogado'"
    quote := "R$ 22.165,20 (vinte e dois mil, cento e sessenta e cinco reais e vinte centavos), no caso do art. 227; e"
  }

theorem fault_498_414ca07275a4_holds : fault_498_414ca07275a4.holds = true := by decide

def fault_499_de31b6fc7bd4 : Fault :=
  { cid := "de31b6fc7bd4"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec3048_1999.art287, path := "paru/incII", idx := some 2 }
    targetArt := BrLaw.Norms.Dec3048_1999.art257
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "caput do art. 257"
    detail := "Cites 'dec3048_1999:art257' whose status is 'revogado'"
    quote := "R$ 110.826,01 (cento e dez mil, oitocentos e vinte e seis reais e um centavo), no caso dos incisos V e VI do caput do art. 257."
  }

theorem fault_499_de31b6fc7bd4_holds : fault_499_de31b6fc7bd4.holds = true := by decide

def fault_500_3fe1ea77c78f : Fault :=
  { cid := "3fe1ea77c78f"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec3048_1999.art337, path := "par13", idx := some 15 }
    targetArt := BrLaw.Norms.Dec3048_1999.art306
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 305 a 310"
    detail := "Cites 'dec3048_1999:art306' whose status is 'revogado'"
    quote := "Da decisão do requerimento de que trata o § 7º cabe recurso, com efeito suspensivo, por parte da empresa ou, conforme o caso, do segurado ao Conselho de Recursos da Previdência Social, nos termos dos "
  }

theorem fault_500_3fe1ea77c78f_holds : fault_500_3fe1ea77c78f.holds = true := by decide

def fault_501_3f8584d30039 : Fault :=
  { cid := "3f8584d30039"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec3048_1999.art337, path := "par13", idx := some 15 }
    targetArt := BrLaw.Norms.Dec3048_1999.art310
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "arts. 305 a 310"
    detail := "Cites 'dec3048_1999:art310' whose status is 'revogado'"
    quote := "Da decisão do requerimento de que trata o § 7º cabe recurso, com efeito suspensivo, por parte da empresa ou, conforme o caso, do segurado ao Conselho de Recursos da Previdência Social, nos termos dos "
  }

theorem fault_501_3f8584d30039_holds : fault_501_3f8584d30039.holds = true := by decide

def fault_502_464f15ce1332 : Fault :=
  { cid := "464f15ce1332"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec3048_1999.art379, path := "", idx := none }
    targetArt := BrLaw.Norms.Dec3048_1999.art208
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 208"
    detail := "Cites 'dec3048_1999:art208' whose status is 'revogado'"
    quote := "A pessoa jurídica de direito privado já beneficiária da isenção ou que já a tenha requerido e que atenda ao disposto nos arts. 206 ou 207 está dispensada do requerimento previsto no art. 208, devendo,"
  }

theorem fault_502_464f15ce1332_holds : fault_502_464f15ce1332.holds = true := by decide

def fault_503_25c3ee7a930a : Fault :=
  { cid := "25c3ee7a930a"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec3048_1999.art379, path := "paru", idx := some 2 }
    targetArt := BrLaw.Norms.Dec3048_1999.art206
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 206"
    detail := "Cites 'dec3048_1999:art206' whose status is 'revogado'"
    quote := "O Conselho Nacional de Assistência Social, mediante resolução que observe a natureza dos serviços assistenciais, poderá, por proposição da Secretaria de Estado de Assistência Social, considerar atendi"
  }

theorem fault_503_25c3ee7a930a_holds : fault_503_25c3ee7a930a.holds = true := by decide

def fault_504_4d0dc17f5bfe : Fault :=
  { cid := "4d0dc17f5bfe"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec7983_2013.art13, path := "incII", idx := some 1 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "§ 1º do art. 65"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "deverá constar do edital e do contrato cláusula expressa de concordância do contratado com a adequação do projeto que integrar o edital de licitação e as alterações contratuais sob alegação de falhas "
  }

theorem fault_504_4d0dc17f5bfe_holds : fault_504_4d0dc17f5bfe.holds = true := by decide

def fault_505_1594153398f0 : Fault :=
  { cid := "1594153398f0"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec7983_2013.art15, path := "", idx := none }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 14"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "A formação do preço dos aditivos contratuais contará com orçamento específico detalhado em planilhas elaboradas pelo órgão ou entidade responsável pela licitação, na forma prevista no Capítulo II, obs"
  }

theorem fault_505_1594153398f0_holds : fault_505_1594153398f0.holds = true := by decide

def fault_506_4a7188ac3f08 : Fault :=
  { cid := "4a7188ac3f08"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec7983_2013.art15, path := "", idx := none }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "§ 1º do art. 65"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "A formação do preço dos aditivos contratuais contará com orçamento específico detalhado em planilhas elaboradas pelo órgão ou entidade responsável pela licitação, na forma prevista no Capítulo II, obs"
  }

theorem fault_506_4a7188ac3f08_holds : fault_506_4a7188ac3f08.holds = true := by decide

def fault_507_f7eb643fccf8 : Fault :=
  { cid := "f7eb643fccf8"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec7983_2013.art17, path := "par1", idx := some 2 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "parágrafo único do art. 14"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "Em caso de celebração de termo aditivo, o serviço adicionado ao contrato ou que sofra alteração em seu quantitativo ou preço deverá apresentar preço unitário inferior ao preço de referência da adminis"
  }

theorem fault_507_f7eb643fccf8_holds : fault_507_f7eb643fccf8.holds = true := by decide

def fault_508_43d758389517 : Fault :=
  { cid := "43d758389517"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec7983_2013.art17, path := "par1", idx := some 2 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "§ 1º do art. 65"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "Em caso de celebração de termo aditivo, o serviço adicionado ao contrato ou que sofra alteração em seu quantitativo ou preço deverá apresentar preço unitário inferior ao preço de referência da adminis"
  }

theorem fault_508_43d758389517_holds : fault_508_43d758389517.holds = true := by decide

def fault_509_4942486a92d2 : Fault :=
  { cid := "4942486a92d2"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec7983_2013.art18, path := "", idx := none }
    targetArt := BrLaw.Norms.Inactive.inactive_lei12462_2011
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 12.462, de 04 de agosto de 2011"
    detail := "Live provision cites repealed statute Lei 12.462/2011 (RDC - arts. 1º a 47-A revogados) (Lei nº 14.133/2021 (art. 193, II))"
    quote := "A elaboração do orçamento de referência e o custo global das obras e serviços de engenharia nas contratações regidas pela Lei nº 12.462, de 04 de agosto de 2011, obedecerão às normas específicas estab"
  }

theorem fault_509_4942486a92d2_holds : fault_509_4942486a92d2.holds = true := by decide

def fault_510_a92ae3646211 : Fault :=
  { cid := "a92ae3646211"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec7892_2013.art6, path := "", idx := none }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 8.666, de 21 de junho de 1993"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "O órgão participante será responsável pela manifestação de interesse em participar do registro de preços, providenciando o encaminhamento ao órgão gerenciador de sua estimativa de consumo, local de en"
  }

theorem fault_510_a92ae3646211_holds : fault_510_a92ae3646211.holds = true := by decide

def fault_511_272a856de768 : Fault :=
  { cid := "272a856de768"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec7892_2013.art6, path := "", idx := none }
    targetArt := BrLaw.Norms.Inactive.inactive_lei10520_2002
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 10.520, de 17 de julho de 2002"
    detail := "Live provision cites repealed statute Lei 10.520/2002 (Lei do Pregão) (Lei nº 14.133/2021 (art. 193, II))"
    quote := "O órgão participante será responsável pela manifestação de interesse em participar do registro de preços, providenciando o encaminhamento ao órgão gerenciador de sua estimativa de consumo, local de en"
  }

theorem fault_511_272a856de768_holds : fault_511_272a856de768.holds = true := by decide

def fault_512_625ff2f6d3b9 : Fault :=
  { cid := "625ff2f6d3b9"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec7892_2013.art11, path := "incII", idx := some 1 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 3º"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "será incluído, na respectiva ata na forma de anexo, o registro dos licitantes que aceitarem cotar os bens ou serviços com preços iguais aos do licitante vencedor na sequência da classificação do certa"
  }

theorem fault_512_625ff2f6d3b9_holds : fault_512_625ff2f6d3b9.holds = true := by decide

def fault_513_3bf6ba48cef3 : Fault :=
  { cid := "3bf6ba48cef3"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec7892_2013.art12, path := "", idx := none }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "inciso III do § 3º do art. 15"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "O prazo de validade da ata de registro de preços não será superior a doze meses, incluídas eventuais prorrogações, conforme o inciso III do § 3º do art. 15 da Lei nº 8.666, de 1993."
  }

theorem fault_513_3bf6ba48cef3_holds : fault_513_3bf6ba48cef3.holds = true := by decide

def fault_514_a01b877c0703 : Fault :=
  { cid := "a01b877c0703"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec7892_2013.art12, path := "par1", idx := some 0 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "§ 1º do art. 65"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "É vedado efetuar acréscimos nos quantitativos fixados pela ata de registro de preços, inclusive o acréscimo de que trata o § 1º do art. 65 da Lei nº 8.666, de 1993."
  }

theorem fault_514_a01b877c0703_holds : fault_514_a01b877c0703.holds = true := by decide

def fault_515_372e5d3c3787 : Fault :=
  { cid := "372e5d3c3787"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec7892_2013.art12, path := "par2", idx := some 1 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 57"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "A vigência dos contratos decorrentes do Sistema de Registro de Preços será definida nos instrumentos convocatórios, observado o disposto no art. 57 da Lei nº 8.666, de 1993."
  }

theorem fault_515_372e5d3c3787_holds : fault_515_372e5d3c3787.holds = true := by decide

def fault_516_8320c8226059 : Fault :=
  { cid := "8320c8226059"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec7892_2013.art12, path := "par3", idx := some 2 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 65"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "Os contratos decorrentes do Sistema de Registro de Preços poderão ser alterados, observado o disposto no art. 65 da Lei nº 8.666, de 1993."
  }

theorem fault_516_8320c8226059_holds : fault_516_8320c8226059.holds = true := by decide

def fault_517_23be2a50e0eb : Fault :=
  { cid := "23be2a50e0eb"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec7892_2013.art15, path := "", idx := none }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 62"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "A contratação com os fornecedores registrados será formalizada pelo órgão interessado por intermédio de instrumento contratual, emissão de nota de empenho de despesa, autorização de compra ou outro in"
  }

theorem fault_517_23be2a50e0eb_holds : fault_517_23be2a50e0eb.holds = true := by decide

def fault_518_43bf56b2ef42 : Fault :=
  { cid := "43bf56b2ef42"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec7892_2013.art17, path := "", idx := none }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "alínea \"d\" do inciso II do caput do art. 65"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "Os preços registrados poderão ser revistos em decorrência de eventual redução dos preços praticados no mercado ou de fato que eleve o custo dos serviços ou bens registrados, cabendo ao órgão gerenciad"
  }

theorem fault_518_43bf56b2ef42_holds : fault_518_43bf56b2ef42.holds = true := by decide

def fault_519_369385a911a5 : Fault :=
  { cid := "369385a911a5"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec7892_2013.art20, path := "incIV", idx := some 3 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "caput do art. 87"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "sofrer sanção prevista nos incisos III ou IV do caput do art. 87 da Lei nº 8.666, de 1993, ou no art. 7º da Lei nº 10.520, de 2002."
  }

theorem fault_519_369385a911a5_holds : fault_519_369385a911a5.holds = true := by decide

def fault_520_01fda5adbd29 : Fault :=
  { cid := "01fda5adbd29"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec7892_2013.art20, path := "incIV", idx := some 3 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei10520_2002
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 7º"
    detail := "Live provision cites repealed statute Lei 10.520/2002 (Lei do Pregão) (Lei nº 14.133/2021 (art. 193, II))"
    quote := "sofrer sanção prevista nos incisos III ou IV do caput do art. 87 da Lei nº 8.666, de 1993, ou no art. 7º da Lei nº 10.520, de 2002."
  }

theorem fault_520_01fda5adbd29_holds : fault_520_01fda5adbd29.holds = true := by decide

def fault_521_f5161835a6d7 : Fault :=
  { cid := "f5161835a6d7"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec8538_2015.art4, path := "par2/incII", idx := some 3 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 8.666, de 21 de junho de 1993"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "da divulgação do resultado do julgamento das propostas, nas modalidades de licitação previstas na Lei nº 8.666, de 21 de junho de 1993, e nas regidas pelo Regime Diferenciado de Contratações Públicas "
  }

theorem fault_521_f5161835a6d7_holds : fault_521_f5161835a6d7.holds = true := by decide

def fault_522_b7a28d58bff9 : Fault :=
  { cid := "b7a28d58bff9"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec8538_2015.art4, path := "par5", idx := some 6 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 87"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "A não regularização da documentação no prazo previsto nos §§ 1º e 3º implicará decadência do direito à contratação, sem prejuízo das sanções previstas no art. 87 da Lei nº 8.666, de 1993, sendo facult"
  }

theorem fault_522_b7a28d58bff9_holds : fault_522_b7a28d58bff9.holds = true := by decide

def fault_523_c585564fc999 : Fault :=
  { cid := "c585564fc999"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec8538_2015.art5, path := "par9", idx := some 11 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 3º"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "Conforme disposto nos §§ 14 e 15 do art. 3º da Lei nº 8.666, de 1993, o critério de desempate previsto neste artigo observará as seguintes regras:"
  }

theorem fault_523_c585564fc999_holds : fault_523_c585564fc999.holds = true := by decide

def fault_524_c1b2b391daae : Fault :=
  { cid := "c1b2b391daae"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec8538_2015.art7, path := "par1/incII", idx := some 7 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 33"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "consórcio composto em sua totalidade por microempresas e empresas de pequeno porte, respeitado o disposto no art. 33 da Lei nº 8.666, de 1993; e"
  }

theorem fault_524_c1b2b391daae_holds : fault_524_c1b2b391daae.holds = true := by decide

def fault_525_559d9afb19ca : Fault :=
  { cid := "559d9afb19ca"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec8538_2015.art9, path := "incII/ali_g", idx := some 8 }
    targetArt := BrLaw.Norms.Inactive.inactive_lei8666_1993
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 3º"
    detail := "Live provision cites repealed statute Lei 8.666/1993 (Lei nº 14.133/2021 (art. 193, II))"
    quote := "quando houver propostas beneficiadas com as margens de preferência para produto nacional em relação ao produto estrangeiro previstas no art. 3º da Lei nº 8.666, de 1993, a prioridade de contratação pr"
  }

theorem fault_525_559d9afb19ca_holds : fault_525_559d9afb19ca.holds = true := by decide

def fault_527_a52f9bea5252 : Fault :=
  { cid := "a52f9bea5252"
    kind := .refToInactive
    citing := { art := BrLaw.Norms.Dec8538_2015.art12, path := "", idx := none }
    targetArt := BrLaw.Norms.Inactive.inactive_lei12462_2011
    targetSub := ""
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "Lei nº 12.462, de 4 de agosto de 2011"
    detail := "Live provision cites repealed statute Lei 12.462/2011 (RDC - arts. 1º a 47-A revogados) (Lei nº 14.133/2021 (art. 193, II))"
    quote := "Aplica-se o disposto neste Decreto às contratações de bens, serviços e obras realizadas por órgãos e entidades públicas com recursos federais por meio de transferências voluntárias, nas hipóteses prev"
  }

theorem fault_527_a52f9bea5252_holds : fault_527_a52f9bea5252.holds = true := by decide

def fault_529_b1f37817a3c1 : Fault :=
  { cid := "b1f37817a3c1"
    kind := .danglingRef
    citing := { art := BrLaw.Norms.Lei15588_2026.art19, path := "par2/incI", idx := some 5 }
    targetArt := BrLaw.Norms.Lei15588_2026.art3
    targetSub := "paru"
    witnessIdx := none
    witnessSub := ""
    dupCount := none
    phrase := "art. 3º, parágrafo único"
    detail := "Cites 'lei15588_2026:art3/paru' which does not exist (nearest existing: 'art3')"
    quote := "aplicam-se as disposições previstas nos art. 3º, parágrafo único, e art. 6º do Decreto nº 12.549, de 10 de julho de 2025; e"
  }

theorem fault_529_b1f37817a3c1_holds : fault_529_b1f37817a3c1.holds = true := by decide

def faultBatch_0 : List Fault := [
  fault_000_7a2486cabfa5,
  fault_001_868cf22e5262,
  fault_002_3cffdc1f9dfc,
  fault_003_c94361db06f7,
  fault_004_7a9f2e0d77ee,
  fault_005_717a99846212,
  fault_006_89ff53e45552,
  fault_007_afba365f4263,
  fault_008_e44dbec3fd1e,
  fault_009_bbd25a16b310,
  fault_010_d64efd91cd3f,
  fault_011_f3e2bebcd136,
  fault_012_4429f8601fce,
  fault_013_b61e78ceda9a,
  fault_014_ca6a47085188,
  fault_015_153c205b9568,
  fault_016_8584333bb1ff,
  fault_017_4547980cc9ed,
  fault_018_7e53f0f0c41b,
  fault_019_9b9adffc7ec4,
  fault_020_7ed9a579488f,
  fault_021_576194f392d3,
  fault_022_0f691d9453ee,
  fault_023_a3dc76aec992,
  fault_024_a748b14b884b,
  fault_025_af902e00ed79,
  fault_026_ca305d2e59c0,
  fault_027_85fe3968fbdf,
  fault_028_34463e4d9dab,
  fault_029_73a66f2204dc,
  fault_030_5bb1bc565f86,
  fault_031_eef913bb845b,
  fault_032_1f61c2ff1331,
  fault_033_fd0b351342ee,
  fault_034_abae1a971047,
  fault_035_8148a82bb880,
  fault_036_c4c3b3090edf,
  fault_037_9057d646bd4e,
  fault_038_b6d861a9ec49,
  fault_039_ebe9b1d6b20b,
  fault_040_3c92d5e1da27,
  fault_041_e0af27663270,
  fault_042_0e08217084fe,
  fault_043_f706615509ef,
  fault_044_3a60e5d2d45b,
  fault_045_c5c361ed21e0,
  fault_046_169f09528b52,
  fault_047_8d26c6889fa4,
  fault_048_5541d26de8c2,
  fault_049_f48ac99c65fc,
  fault_050_6d662e3d5c81,
  fault_051_d4636602f5ea,
  fault_052_3dc88852b570,
  fault_053_af504a329cf4,
  fault_055_3589acc2e50a,
  fault_056_1642b48f3bf2,
  fault_057_f6de27a8303d,
  fault_058_e0fd2bce1f35,
  fault_059_6ee1b686011b,
  fault_060_c618edf17331
]
theorem faultBatch_0_hold : faultBatch_0.all Fault.holds = true := by decide

def faultBatch_1 : List Fault := [
  fault_061_8f1fa4362005,
  fault_062_014f7993b40e,
  fault_063_912051319f27,
  fault_064_2eafe3a2debe,
  fault_065_c0638cadced2,
  fault_066_d89633363dd5,
  fault_067_6787e90ab710,
  fault_068_57d6b5b30d56,
  fault_069_6ebf4d07ce24,
  fault_070_cee24a5a1d82,
  fault_071_b428e179ba28,
  fault_072_61c8807e3d49,
  fault_073_70a7bff0d0ec,
  fault_074_45d66d6240fc,
  fault_075_e997a70f235f,
  fault_076_cf76dcd7eec1,
  fault_077_1ae5071391ea,
  fault_078_af2b753f9cd0,
  fault_079_d64a3fbba42f,
  fault_080_fb96603acdba,
  fault_081_4a8608725156,
  fault_082_928c948d4190,
  fault_083_cd27f2670991,
  fault_084_b852943e6ec7,
  fault_085_ee75d5bc9f13,
  fault_086_35ea20e25bda,
  fault_087_1339aa68eac1,
  fault_088_6dbfdae0ff80,
  fault_089_b9b93e2521dc,
  fault_090_37e3d35221dd,
  fault_091_4ef27b22bc02,
  fault_092_3f65437e5227,
  fault_093_1c7d62adc145,
  fault_094_f9d1285d1652,
  fault_095_e587e76d038d,
  fault_096_e22971bf5b5d,
  fault_097_25d965bd1930,
  fault_098_5f225cb20ca7,
  fault_099_e1ed44dcd43a,
  fault_100_f9b9f374f87a,
  fault_101_ea525ed0ba38,
  fault_102_a93b5fb6db13,
  fault_103_9f40fae3b2f5,
  fault_104_cce2e13510da,
  fault_105_5d3b38521d90,
  fault_106_f9a22f6821ac,
  fault_107_53036bb89730,
  fault_108_360cb3b47c9b,
  fault_109_cf0199d4f994,
  fault_110_468c853b7371,
  fault_111_2c11bba3b74a,
  fault_112_dcdc08c2208c,
  fault_113_e96fb1d9949c,
  fault_114_88db23ace1e2,
  fault_115_b60eb0fbfe93,
  fault_116_beb24b674ffc,
  fault_117_e84f981a9bb3,
  fault_118_cfe5cfe12dc5,
  fault_119_1b658b24e5d8,
  fault_120_8e7aad97470d
]
theorem faultBatch_1_hold : faultBatch_1.all Fault.holds = true := by decide

def faultBatch_2 : List Fault := [
  fault_121_05db640cfac2,
  fault_122_d0b07807f625,
  fault_123_52989637f9a8,
  fault_124_b4017c601750,
  fault_125_8b38374e1812,
  fault_126_97eb1dcf979a,
  fault_127_f554850ceaad,
  fault_128_345ad74782f4,
  fault_129_af970fb40ae8,
  fault_130_492d61ddb334,
  fault_131_f83a0e754614,
  fault_132_c39f5fc84204,
  fault_133_48162a105ba0,
  fault_134_d1bc7e0692aa,
  fault_135_a872f879d398,
  fault_136_b32801ca80cd,
  fault_137_be2c94437ec1,
  fault_138_5d3f394cdb01,
  fault_139_cbefb31392b5,
  fault_140_aa6e9989acb0,
  fault_141_a97d796e4212,
  fault_142_b2b20be2edd9,
  fault_143_ed5e68ff157a,
  fault_144_5937ba7526f8,
  fault_145_9697dd610082,
  fault_146_85e70db8cfee,
  fault_147_8dadad41efc6,
  fault_148_905c3c6737a3,
  fault_149_d018125d14f4,
  fault_150_00f8cbdf6dd6,
  fault_151_b63c9a180f5d,
  fault_152_c379a5f3038b,
  fault_153_7f61434cdceb,
  fault_154_6c3d2b1724aa,
  fault_155_5833279cf591,
  fault_156_9363ebc836d1,
  fault_157_f66b78e42cd4,
  fault_158_45affe02af82,
  fault_159_ee68aa0eb924,
  fault_160_fdd874f2ef6d,
  fault_161_69371314f524,
  fault_162_c92df02c8eac,
  fault_163_bed3b4ec192f,
  fault_164_41bec824a952,
  fault_165_7656c9399d91,
  fault_166_d4ebde488efe,
  fault_167_91433d35e443,
  fault_168_18c290d9f5af,
  fault_169_b29fb8c24dde,
  fault_170_4d39c37c638a,
  fault_171_2c038b74a39b,
  fault_172_530a00d7be7e,
  fault_173_4cb51298ba6c,
  fault_174_0d235aa3ae0d,
  fault_175_3b33a08420f7,
  fault_176_81db3b01018f,
  fault_177_9fda4d3156aa,
  fault_178_5cc46ab7d0e9,
  fault_179_0905fb199a91,
  fault_180_866fe5361c09
]
theorem faultBatch_2_hold : faultBatch_2.all Fault.holds = true := by decide

def faultBatch_3 : List Fault := [
  fault_181_73db9e68335b,
  fault_182_a99cf787fa8a,
  fault_183_739095db7509,
  fault_184_a429d6ba4614,
  fault_185_7b94e0d7fdcb,
  fault_186_232515aee7b7,
  fault_187_e26c73095162,
  fault_188_3547df628739,
  fault_189_f752c29b70cc,
  fault_190_331d6782e3b5,
  fault_191_3b4f67211416,
  fault_192_e9bce63a1640,
  fault_193_55f8f1eaf0b5,
  fault_194_2afa8e516db9,
  fault_195_db4591534960,
  fault_196_f65b6c74260c,
  fault_197_de5d5165c444,
  fault_198_8d011c4c6220,
  fault_199_cb05b0e0d4e9,
  fault_200_adc14776bab8,
  fault_201_6d566a31510f,
  fault_202_9694db0c2c49,
  fault_203_decd418b06cf,
  fault_204_1ff34c23e46b,
  fault_205_2e923ddae1f9,
  fault_206_bb1e129ac283,
  fault_207_82acae301727,
  fault_208_d0c524ad78fb,
  fault_209_02c8c7426b39,
  fault_212_05befea6f2ab,
  fault_213_d51477fc63b6,
  fault_214_d58a4f721fe7,
  fault_215_9684f7bd085e,
  fault_216_b9ce5fa09e50,
  fault_217_66838fe3d85a,
  fault_218_c52702c6c10b,
  fault_219_aef7e189e391,
  fault_220_3ef14ed905ab,
  fault_221_52f2a9ed9682,
  fault_222_c671fcf17ec8,
  fault_223_77ad8f11bc90,
  fault_224_15b63f147904,
  fault_225_47ee4a82f67b,
  fault_226_b45121a4e624,
  fault_227_fbd84a18c4c7,
  fault_228_5386443c72bd,
  fault_229_bd2948794c27,
  fault_230_abb410f2c4a6,
  fault_231_3d9fa62d2ff2,
  fault_232_1bd315b97505,
  fault_233_8a1c32185bff,
  fault_234_19574394fa25,
  fault_235_c5c77b39bd2e,
  fault_236_ca2114b6fd76,
  fault_237_bba974a547dd,
  fault_238_3408cc942ab5,
  fault_239_14e2b905940c,
  fault_240_5160868b1c29,
  fault_241_e061e42cb453,
  fault_242_f3a655039804
]
theorem faultBatch_3_hold : faultBatch_3.all Fault.holds = true := by decide

def faultBatch_4 : List Fault := [
  fault_243_84e2083d32be,
  fault_244_098632496051,
  fault_245_b23d60d15660,
  fault_246_149b714cb35f,
  fault_247_4d6c80ed4372,
  fault_248_7dd4b739f249,
  fault_249_275d5a44e65c,
  fault_250_8ca40d6de66a,
  fault_251_4879227d07bf,
  fault_252_454b3c257bd6,
  fault_253_0fc82368876c,
  fault_254_3d3c48225ec2,
  fault_255_b9f9fd82fef8,
  fault_256_05e7f043bc1f,
  fault_257_c60bb31f32f1,
  fault_258_01726e850479,
  fault_259_a42f6d32ad40,
  fault_260_139950ae1079,
  fault_261_f3e0f6a0e6b4,
  fault_262_a48ddd2f781e,
  fault_263_48824411f0bd,
  fault_264_f28997be1431,
  fault_265_d189f7d6bf81,
  fault_266_a254723df955,
  fault_267_fc5a0451c0ad,
  fault_268_c4527a0ef063,
  fault_269_e33148404fd5,
  fault_270_33bea9c3cdd8,
  fault_271_b5f4cd3b90eb,
  fault_272_f69a50b5269a,
  fault_273_88256666d5a4,
  fault_274_8d0759bc1291,
  fault_275_ddfd9872d35c,
  fault_276_4405bd5428b2,
  fault_277_10af317ba600,
  fault_278_45d8a7ac0018,
  fault_279_65a8a9083283,
  fault_281_a419fa977713,
  fault_282_d57113cec501,
  fault_283_55a98a96b797,
  fault_284_651cc13da44d,
  fault_285_cc21b0b541af,
  fault_286_bb99fef455a4,
  fault_287_092b96903a86,
  fault_288_6e9bfbe7640f,
  fault_289_403ff01da3ad,
  fault_290_c9d5b06e3cc8,
  fault_291_a61a792fee50,
  fault_292_ab4bc0d98beb,
  fault_293_b8a53347bdf3,
  fault_294_0d405f79bfb1,
  fault_295_658fe466820d,
  fault_296_11bab8a33176,
  fault_297_2bf6ed9ea4b8,
  fault_298_64eb0eac8a4a,
  fault_299_26557761dfb4,
  fault_300_bbaccd9138b6,
  fault_301_4aa7259b95cb,
  fault_302_48f2c3a05712,
  fault_303_96898770307f
]
theorem faultBatch_4_hold : faultBatch_4.all Fault.holds = true := by decide

def faultBatch_5 : List Fault := [
  fault_304_90b5248df620,
  fault_305_df203ff49d3e,
  fault_306_396295da2621,
  fault_307_d6a3d2833e04,
  fault_308_9c52ffe19feb,
  fault_309_158b960acfe2,
  fault_310_d7161a530350,
  fault_311_0df7cd25e7be,
  fault_313_bae1291854b7,
  fault_314_de2f6019a227,
  fault_315_40224363250d,
  fault_316_a55bc909f11c,
  fault_317_af41821c6a08,
  fault_318_b14886e842ee,
  fault_319_dd65715f7861,
  fault_320_0b34f2106467,
  fault_321_410321cbba1d,
  fault_322_6daa8c5e8c3a,
  fault_323_bbd8fc5d2d7c,
  fault_324_aba6eaf0207c,
  fault_326_3b01a7607426,
  fault_328_0dc9d1e522f3,
  fault_329_f0fa21809924,
  fault_330_fd5ff16e452f,
  fault_331_06a99279330c,
  fault_332_f9a08a7164a3,
  fault_333_2e312a69c321,
  fault_335_7a9b3b86facd,
  fault_336_4c5650c1b56e,
  fault_337_8a9ee7617148,
  fault_338_3ac03c33d485,
  fault_339_98183eff063b,
  fault_340_56d91fa122b7,
  fault_341_98e5484a5774,
  fault_342_c3e3bdd921c2,
  fault_343_16ecfb3e2ca5,
  fault_344_35078e10e9b2,
  fault_345_e9c90ae096ef,
  fault_346_6c320b7f1fbb,
  fault_347_6a492355ac2c,
  fault_348_a3eaf6df0a8f,
  fault_349_2736e71888b0,
  fault_350_9b5da13a8d95,
  fault_351_3962aa77a302,
  fault_352_3c729f7c8004,
  fault_353_4257654c853a,
  fault_354_b042e07c4d90,
  fault_355_4d382a5f9aa9,
  fault_356_623f99298387,
  fault_357_c5be4c83faf4,
  fault_358_aa690188390b,
  fault_361_5f2e18d302b9,
  fault_362_3f8d510d6181,
  fault_363_679306ea3a8d,
  fault_364_08633e492dff,
  fault_365_0ce2b3540eed,
  fault_366_471d4cb69d13,
  fault_367_f2548efda49a,
  fault_368_bff20671ebec,
  fault_369_418e1f92bc3f
]
theorem faultBatch_5_hold : faultBatch_5.all Fault.holds = true := by decide

def faultBatch_6 : List Fault := [
  fault_370_2ad46189621a,
  fault_371_5bbf8f3cc3a9,
  fault_372_45929a5b5032,
  fault_373_8a90209e608c,
  fault_374_24f6adba1ef0,
  fault_375_4b21965ca4b1,
  fault_376_afb8e167452f,
  fault_377_1376675ce7f6,
  fault_378_74a12e2ea99e,
  fault_379_ef16b7677afd,
  fault_380_861280302bbb,
  fault_381_9a772868d2b1,
  fault_382_659a699b3138,
  fault_383_75e0310c8b9a,
  fault_384_e10aa5a3ddb3,
  fault_385_bc4ed051944e,
  fault_386_c0ace94568ee,
  fault_387_e0fb6abf9721,
  fault_388_4944961a1356,
  fault_389_6c871dbae2d5,
  fault_390_05ed9cfc78b4,
  fault_391_49436f451514,
  fault_392_7027a7140cdd,
  fault_393_545e3ca33e2c,
  fault_394_72e64440e9a9,
  fault_395_57074301446c,
  fault_396_401cd859a7d6,
  fault_397_89d327381f90,
  fault_398_e7223aedb7f9,
  fault_399_d092ac3ea263,
  fault_400_34ee22984897,
  fault_401_cf6c21d9bcff,
  fault_402_e680dd7eca20,
  fault_403_f3af09e56706,
  fault_404_4f9ebd19446b,
  fault_405_ba06265e030b,
  fault_406_edb1fa0e86a0,
  fault_407_c899dc286b78,
  fault_408_b3620239e118,
  fault_409_7d525d53c0ad,
  fault_410_54d7d678136b,
  fault_411_a708f8687941,
  fault_412_baba9574c997,
  fault_413_da9f779c82e1,
  fault_414_436ad84394fd,
  fault_415_71580f9ff623,
  fault_416_62fceb7d2656,
  fault_417_29821096286d,
  fault_418_5e01ee118762,
  fault_419_043f8952b5dd,
  fault_420_81d5a1806657,
  fault_421_be379e796ad1,
  fault_422_71e34ef39f0a,
  fault_423_c037c695f8ce,
  fault_424_1c167bc385d2,
  fault_425_9abe3297eb85,
  fault_426_d7cf4214843d,
  fault_427_c96cb5deae01,
  fault_428_c0595f7dfe82,
  fault_429_7fac4cb25db9
]
theorem faultBatch_6_hold : faultBatch_6.all Fault.holds = true := by decide

def faultBatch_7 : List Fault := [
  fault_430_bba72c890e9b,
  fault_431_942413cfdf23,
  fault_432_6269e979f5ae,
  fault_433_606bc8554bcf,
  fault_434_c669daffb2de,
  fault_435_5a2508369fb1,
  fault_436_4be38474d5e2,
  fault_437_3e3ef2da1336,
  fault_438_a0de6d54980d,
  fault_439_455094c499de,
  fault_440_a4fc8086eeb9,
  fault_441_db96bee08e50,
  fault_442_5fd663be04b5,
  fault_443_d3d27ae3627b,
  fault_445_ebe8c7250371,
  fault_446_70475c150c46,
  fault_447_127972dbd4b1,
  fault_448_b4bdca448334,
  fault_450_91c6a31d0a0c,
  fault_452_d5079633df4f,
  fault_453_c4f15ac481ec,
  fault_454_336b1c099582,
  fault_455_a748c5ebb9e6,
  fault_456_ee6b8410e19c,
  fault_457_bcc51bf01b4f,
  fault_458_5bb31c0dc02a,
  fault_459_d004e2161a79,
  fault_460_a73f94c3c660,
  fault_461_5cda011021a3,
  fault_462_b91aeff6f966,
  fault_463_28da4eaab163,
  fault_464_d54d58d76f12,
  fault_465_77c463e03786,
  fault_466_2b0bbcdcff70,
  fault_467_a077a5dfc99e,
  fault_468_c3fc01cfffd7,
  fault_469_2772c281be37,
  fault_470_84cb3513ffb6,
  fault_471_98a4ea012cd4,
  fault_472_5de8bfc43e5f,
  fault_473_197938eafb3a,
  fault_474_2528100be8b5,
  fault_475_f729b061b817,
  fault_476_6b70607c234b,
  fault_477_3b066c4c3812,
  fault_478_9e33b1dc9e5f,
  fault_479_c992e7bdbe2b,
  fault_480_252350327cb7,
  fault_481_62f92cf6ec2a,
  fault_482_1b5bc700d545,
  fault_483_59a1c712fc2f,
  fault_484_df9d6700553d,
  fault_485_7ab82d9b775c,
  fault_486_45b44913c568,
  fault_487_aac530eb295a,
  fault_488_dff85c42aae3,
  fault_489_8624fe48ab95,
  fault_490_f16a5f0c0701,
  fault_491_f67c3b04f9ba,
  fault_492_3a38d2f9d055
]
theorem faultBatch_7_hold : faultBatch_7.all Fault.holds = true := by decide

def faultBatch_8 : List Fault := [
  fault_493_2b1c8c989901,
  fault_494_71dc00fdc962,
  fault_495_b0943292f29d,
  fault_496_b68a10844d8d,
  fault_497_05d2bb2fedb4,
  fault_498_414ca07275a4,
  fault_499_de31b6fc7bd4,
  fault_500_3fe1ea77c78f,
  fault_501_3f8584d30039,
  fault_502_464f15ce1332,
  fault_503_25c3ee7a930a,
  fault_504_4d0dc17f5bfe,
  fault_505_1594153398f0,
  fault_506_4a7188ac3f08,
  fault_507_f7eb643fccf8,
  fault_508_43d758389517,
  fault_509_4942486a92d2,
  fault_510_a92ae3646211,
  fault_511_272a856de768,
  fault_512_625ff2f6d3b9,
  fault_513_3bf6ba48cef3,
  fault_514_a01b877c0703,
  fault_515_372e5d3c3787,
  fault_516_8320c8226059,
  fault_517_23be2a50e0eb,
  fault_518_43bf56b2ef42,
  fault_519_369385a911a5,
  fault_520_01fda5adbd29,
  fault_521_f5161835a6d7,
  fault_522_b7a28d58bff9,
  fault_523_c585564fc999,
  fault_524_c1b2b391daae,
  fault_525_559d9afb19ca,
  fault_527_a52f9bea5252,
  fault_529_b1f37817a3c1
]
theorem faultBatch_8_hold : faultBatch_8.all Fault.holds = true := by decide

def allFaults : List Fault := faultBatch_0 ++ faultBatch_1 ++ faultBatch_2 ++ faultBatch_3 ++ faultBatch_4 ++ faultBatch_5 ++ faultBatch_6 ++ faultBatch_7 ++ faultBatch_8

theorem allFaults_hold : allFaults.all Fault.holds = true := by
  simp [allFaults, List.all_append, faultBatch_0_hold, faultBatch_1_hold, faultBatch_2_hold, faultBatch_3_hold, faultBatch_4_hold, faultBatch_5_hold, faultBatch_6_hold, faultBatch_7_hold, faultBatch_8_hold]

end BrLaw.Faults.Proved
