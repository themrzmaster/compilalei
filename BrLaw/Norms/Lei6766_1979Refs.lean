import BrLaw.Kernel.Basic
import BrLaw.Norms.Lei10406_2002
import BrLaw.Norms.Lei13105_2015
import BrLaw.Norms.Lei6766_1979
import BrLaw.Norms.Lei8078_1990

/-! Cross-references from Lei 6.766/1979, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei6766_1979Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei6766_1979.art2, path := "par8", idx := some 11 }, target := { art := BrLaw.Norms.Lei6766_1979.art2, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art4, path := "par5", idx := some 10 }, target := { art := BrLaw.Norms.Lei6766_1979.art4, path := "incIII", idx := some 2 }, phrase := "inciso III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art8, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6766_1979.art6, path := "", idx := none }, phrase := "arts. 6º e 7º" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art8, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6766_1979.art7, path := "", idx := none }, phrase := "arts. 6º e 7º" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art9, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6766_1979.art18, path := "par4", idx := some 17 }, phrase := "§ 4º do art. 18" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art10, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6766_1979.art18, path := "par4", idx := some 17 }, phrase := "§ 4º do art. 18" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art11, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei6766_1979.art4, path := "par1", idx := some 6 }, phrase := "§ 1º do art. 4º" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art12, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6766_1979.art6, path := "", idx := none }, phrase := "arts. 6º e 7º" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art12, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6766_1979.art7, path := "", idx := none }, phrase := "arts. 6º e 7º" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art15, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6766_1979.art13, path := "", idx := none }, phrase := "art. 13" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art17, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6766_1979.art23, path := "", idx := none }, phrase := "art. 23" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art18, path := "incVI", idx := some 12 }, target := { art := BrLaw.Norms.Lei6766_1979.art26, path := "", idx := none }, phrase := "art. 26" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art18, path := "par3", idx := some 16 }, target := { art := BrLaw.Norms.Lei6766_1979.art18, path := "incVII", idx := some 13 }, phrase := "inciso VII deste artigo" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art18, path := "par5", idx := some 18 }, target := { art := BrLaw.Norms.Lei6766_1979.art18, path := "incV", idx := some 11 }, phrase := "incisos V e VI deste artigo" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art18, path := "par5", idx := some 18 }, target := { art := BrLaw.Norms.Lei6766_1979.art18, path := "incVI", idx := some 12 }, phrase := "incisos V e VI deste artigo" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art18, path := "par6", idx := some 19 }, target := { art := BrLaw.Norms.Lei6766_1979.art18, path := "incIV", idx := some 6 }, phrase := "inciso IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art18_C, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei6766_1979.art18_C, path := "par2", idx := some 1 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art18_D, path := "incVII", idx := some 6 }, target := { art := BrLaw.Norms.Lei6766_1979.art18_C, path := "", idx := none }, phrase := "art. 18-C" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art18_D, path := "incVII", idx := some 6 }, target := { art := BrLaw.Norms.Lei6766_1979.art18_D, path := "incV", idx := some 4 }, phrase := "inciso V deste artigo" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art21, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6766_1979.art21, path := "par4", idx := some 3 }, phrase := "§ 4º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art26, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6766_1979.art18, path := "incVI", idx := some 12 }, phrase := "inciso VI do art. 18" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art26, path := "par3", idx := some 9 }, target := { art := BrLaw.Norms.Lei10406_2002.art108, path := "", idx := none }, phrase := "art. 108" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art26_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6766_1979.art26, path := "", idx := none }, phrase := "art. 26" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art26_A, path := "incVII", idx := some 6 }, target := { art := BrLaw.Norms.Lei8078_1990.art49, path := "", idx := none }, phrase := "art. 49" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art26_A, path := "incXI", idx := some 10 }, target := { art := BrLaw.Norms.Lei6766_1979.art12, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 12" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art26_A, path := "par2", idx := some 12 }, target := { art := BrLaw.Norms.Lei8078_1990.art54, path := "par4", idx := some 3 }, phrase := "§ 4º do art. 54" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art26_A, path := "par2", idx := some 12 }, target := { art := BrLaw.Norms.Lei6766_1979.art26_A, path := "incV", idx := some 4 }, phrase := "inciso V do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art27, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei13105_2015.art639, path := "", idx := none }, phrase := "arts. 639 e 640" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art27, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei13105_2015.art640, path := "", idx := none }, phrase := "arts. 639 e 640" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art32_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6766_1979.art32_A, path := "par2", idx := some 8 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art32_A, path := "par2", idx := some 8 }, target := { art := BrLaw.Norms.Lei6766_1979.art32, path := "", idx := none }, phrase := "art. 32" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art33, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6766_1979.art32, path := "", idx := none }, phrase := "art. 32" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art35, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6766_1979.art32_A, path := "", idx := none }, phrase := "art. 32-A" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art38, path := "par5", idx := some 4 }, target := { art := BrLaw.Norms.Lei6766_1979.art40, path := "", idx := none }, phrase := "art. 40" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art40, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei6766_1979.art38, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 38" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art40, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei6766_1979.art47, path := "", idx := none }, phrase := "art. 47" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art40, path := "par5", idx := some 4 }, target := { art := BrLaw.Norms.Lei6766_1979.art3, path := "", idx := none }, phrase := "arts. 3º e 4º" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art40, path := "par5", idx := some 4 }, target := { art := BrLaw.Norms.Lei6766_1979.art4, path := "", idx := none }, phrase := "arts. 3º e 4º" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art43, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6766_1979.art4, path := "incI", idx := some 0 }, phrase := "inciso I do art. 4º" },
  { citing := { art := BrLaw.Norms.Lei6766_1979.art50, path := "paru/incII", idx := some 5 }, target := { art := BrLaw.Norms.Lei6766_1979.art18, path := "", idx := none }, phrase := "art. 18" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei6766_1979Refs
