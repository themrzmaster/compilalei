import BrLaw.Kernel.Basic
import BrLaw.Norms.Lei10637_2002
import BrLaw.Norms.Lei10973_2004
import BrLaw.Norms.Lei8248_1991

/-! Cross-references from Lei 8.248/1991, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei8248_1991Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei8248_1991.art4, path := "par1-H", idx := some 8 }, target := { art := BrLaw.Norms.Lei8248_1991.art4, path := "par1-G", idx := some 7 }, phrase := "§ 1º-G deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8248_1991.art9, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par9/incI", idx := some 24 }, phrase := "inciso I do § 9º do art. 11" },
  { citing := { art := BrLaw.Norms.Lei8248_1991.art9, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei8248_1991.art11, path := "", idx := none }, phrase := "art. 11" },
  { citing := { art := BrLaw.Norms.Lei8248_1991.art9, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par18", idx := some 43 }, phrase := "§ 18 do art. 11" },
  { citing := { art := BrLaw.Norms.Lei8248_1991.art11, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8248_1991.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Lei8248_1991.art11, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8248_1991.art16_A, path := "", idx := none }, phrase := "art. 16-A" },
  { citing := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par1/incI", idx := some 1 }, target := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par19", idx := some 49 }, phrase := "§ 19 deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par1/incII", idx := some 2 }, target := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par19", idx := some 49 }, phrase := "§ 19 deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par1/incIV", idx := some 4 }, target := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par1/incI", idx := some 1 }, phrase := "incisos I, II e III deste parágrafo" },
  { citing := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par1/incIV", idx := some 4 }, target := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par1/incII", idx := some 2 }, phrase := "incisos I, II e III deste parágrafo" },
  { citing := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par1/incIV", idx := some 4 }, target := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par1/incIII", idx := some 3 }, phrase := "incisos I, II e III deste parágrafo" },
  { citing := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par1/incIV", idx := some 4 }, target := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par19", idx := some 49 }, phrase := "§ 19 deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par2", idx := some 5 }, target := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par1/incIII", idx := some 3 }, phrase := "inciso III do § 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par3", idx := some 6 }, target := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par1/incII", idx := some 2 }, phrase := "inciso II do § 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par7", idx := some 16 }, target := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par6", idx := some 9 }, phrase := "§ 6º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par9/incII/ali_e", idx := some 30 }, target := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par9/incI", idx := some 24 }, phrase := "inciso I deste parágrafo" },
  { citing := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par11", idx := some 34 }, target := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par1", idx := some 0 }, phrase := "§§ 1º e 25 deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par12", idx := some 35 }, target := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par15", idx := some 38 }, target := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par11", idx := some 34 }, phrase := "§§ 11 e 13 deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par18", idx := some 43 }, target := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par1", idx := some 0 }, phrase := "§§ 1º e 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par18", idx := some 43 }, target := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par3", idx := some 6 }, phrase := "§§ 1º e 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par18/incIII", idx := some 46 }, target := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par19", idx := some 49 }, phrase := "§ 19 deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par19", idx := some 49 }, target := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par20", idx := some 50 }, target := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par20", idx := some 50 }, target := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par19", idx := some 49 }, phrase := "§ 19 deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par21", idx := some 51 }, target := { art := BrLaw.Norms.Lei8248_1991.art9, path := "", idx := none }, phrase := "arts. 9º e 11" },
  { citing := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par21", idx := some 51 }, target := { art := BrLaw.Norms.Lei8248_1991.art11, path := "", idx := none }, phrase := "arts. 9º e 11" },
  { citing := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par22", idx := some 52 }, target := { art := BrLaw.Norms.Lei10973_2004.art2, path := "incV", idx := some 5 }, phrase := "inciso V do caput do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par24", idx := some 54 }, target := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par18", idx := some 43 }, phrase := "§ 18 deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par27", idx := some 57 }, target := { art := BrLaw.Norms.Lei10973_2004.art9, path := "", idx := none }, phrase := "art. 9º" },
  { citing := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par27", idx := some 57 }, target := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8248_1991.art11, path := "par29/incI", idx := some 60 }, target := { art := BrLaw.Norms.Lei10637_2002.art29, path := "par1/incIII", idx := some 6 }, phrase := "inciso III do § 1º do art. 29" },
  { citing := { art := BrLaw.Norms.Lei8248_1991.art16_A, path := "par2/incII", idx := some 23 }, target := { art := BrLaw.Norms.Lei8248_1991.art16_A, path := "incII", idx := some 1 }, phrase := "inciso II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8248_1991.art16_A, path := "par5", idx := some 26 }, target := { art := BrLaw.Norms.Lei8248_1991.art16_A, path := "par4", idx := some 25 }, phrase := "§ 4º deste artigo" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei8248_1991Refs
