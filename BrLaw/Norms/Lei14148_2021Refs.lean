import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.Lei11033_2004
import BrLaw.Norms.Lei14148_2021
import BrLaw.Norms.Lei8212_1991

/-! Cross-references from Lei 14.148/2021, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei14148_2021Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei14148_2021.art2, path := "par2", idx := some 5 }, target := { art := BrLaw.Norms.Lei14148_2021.art2, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei14148_2021.art3, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.CF88.art195, path := "par11", idx := some 18 }, phrase := "§ 11 do art. 195" },
  { citing := { art := BrLaw.Norms.Lei14148_2021.art3, path := "par2/incI", idx := some 2 }, target := { art := BrLaw.Norms.Lei14148_2021.art3, path := "par9", idx := some 13 }, phrase := "§ 9º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei14148_2021.art3, path := "par4", idx := some 6 }, target := { art := BrLaw.Norms.Lei14148_2021.art3, path := "par3", idx := some 5 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei14148_2021.art3, path := "par6", idx := some 8 }, target := { art := BrLaw.Norms.Lei14148_2021.art3, path := "par9", idx := some 13 }, phrase := "§ 9º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei14148_2021.art4, path := "par2", idx := some 5 }, target := { art := BrLaw.Norms.Lei11033_2004.art17, path := "", idx := none }, phrase := "art. 17" },
  { citing := { art := BrLaw.Norms.Lei14148_2021.art4, path := "par7", idx := some 10 }, target := { art := BrLaw.Norms.Lei14148_2021.art4, path := "par5", idx := some 8 }, phrase := "§ 5º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei14148_2021.art4, path := "par8", idx := some 11 }, target := { art := BrLaw.Norms.Lei14148_2021.art4, path := "par7", idx := some 10 }, phrase := "§ 7º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei14148_2021.art4_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei14148_2021.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Lei14148_2021.art4_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei14148_2021.art4_B, path := "", idx := none }, phrase := "art. 4º-B" },
  { citing := { art := BrLaw.Norms.Lei14148_2021.art4_B, path := "", idx := none }, target := { art := BrLaw.Norms.Lei14148_2021.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Lei14148_2021.art4_B, path := "par1/incII", idx := some 2 }, target := { art := BrLaw.Norms.Lei14148_2021.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Lei14148_2021.art4_B, path := "par4/incI", idx := some 6 }, target := { art := BrLaw.Norms.Lei14148_2021.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Lei14148_2021.art7, path := "par1/incII", idx := some 2 }, target := { art := BrLaw.Norms.Lei14148_2021.art7, path := "par1/incI", idx := some 1 }, phrase := "inciso I deste parágrafo" },
  { citing := { art := BrLaw.Norms.Lei14148_2021.art9, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei14148_2021.art8, path := "par2", idx := some 1 }, phrase := "§ 2º do art. 8º" },
  { citing := { art := BrLaw.Norms.Lei14148_2021.art10, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei14148_2021.art9, path := "par2", idx := some 1 }, phrase := "§ 2º do art. 9º" },
  { citing := { art := BrLaw.Norms.Lei14148_2021.art10, path := "par5", idx := some 8 }, target := { art := BrLaw.Norms.Lei14148_2021.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei14148_2021.art11, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei14148_2021.art8, path := "par2", idx := some 1 }, phrase := "§ 2º do art. 8º" },
  { citing := { art := BrLaw.Norms.Lei14148_2021.art13, path := "par6", idx := some 5 }, target := { art := BrLaw.Norms.Lei14148_2021.art13, path := "par5", idx := some 4 }, phrase := "§ 5º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei14148_2021.art13, path := "par7", idx := some 6 }, target := { art := BrLaw.Norms.Lei14148_2021.art13, path := "par6", idx := some 5 }, phrase := "§ 6º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei14148_2021.art13, path := "par7", idx := some 6 }, target := { art := BrLaw.Norms.Lei14148_2021.art13, path := "par8", idx := some 7 }, phrase := "§ 8º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei14148_2021.art13, path := "par8", idx := some 7 }, target := { art := BrLaw.Norms.Lei14148_2021.art13, path := "par5", idx := some 4 }, phrase := "§§ 5º e 6º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei14148_2021.art13, path := "par8", idx := some 7 }, target := { art := BrLaw.Norms.Lei14148_2021.art13, path := "par6", idx := some 5 }, phrase := "§§ 5º e 6º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei14148_2021.art13, path := "par9", idx := some 8 }, target := { art := BrLaw.Norms.Lei14148_2021.art13, path := "par5", idx := some 4 }, phrase := "§ 5º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei14148_2021.art18, path := "", idx := none }, target := { art := BrLaw.Norms.Lei14148_2021.art2, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei14148_2021.art21, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8212_1991.art47, path := "", idx := none }, phrase := "art. 47" },
  { citing := { art := BrLaw.Norms.Lei14148_2021.art21, path := "", idx := none }, target := { art := BrLaw.Norms.Lei14148_2021.art20, path := "", idx := none }, phrase := "art. 20" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei14148_2021Refs
