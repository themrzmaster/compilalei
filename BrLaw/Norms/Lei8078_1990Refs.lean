import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.DL2848_1940
import BrLaw.Norms.Lei13105_2015
import BrLaw.Norms.Lei7347_1985
import BrLaw.Norms.Lei8078_1990

/-! Cross-references from CDC/1990, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei8078_1990Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei8078_1990.art1, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8078_1990.art48, path := "", idx := none }, phrase := "art. 48" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art4, path := "incIII", idx := some 6 }, target := { art := BrLaw.Norms.CF88.art170, path := "", idx := none }, phrase := "art. 170" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art6, path := "paru", idx := some 13 }, target := { art := BrLaw.Norms.Lei8078_1990.art6, path := "incIII", idx := some 2 }, phrase := "inciso III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art18, path := "par3", idx := some 5 }, target := { art := BrLaw.Norms.Lei8078_1990.art18, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art18, path := "par4", idx := some 6 }, target := { art := BrLaw.Norms.Lei8078_1990.art18, path := "par1/incI", idx := some 1 }, phrase := "inciso I do § 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art18, path := "par4", idx := some 6 }, target := { art := BrLaw.Norms.Lei8078_1990.art18, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art44, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei8078_1990.art22, path := "paru", idx := some 0 }, phrase := "parágrafo único do art. 22" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art48, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8078_1990.art84, path := "", idx := none }, phrase := "art. 84" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art54_A, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei8078_1990.art54_A, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art54_B, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8078_1990.art52, path := "", idx := none }, phrase := "art. 52" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art54_B, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei8078_1990.art52, path := "par2", idx := some 6 }, phrase := "§ 2º do art. 52" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art54_B, path := "par1", idx := some 5 }, target := { art := BrLaw.Norms.Lei8078_1990.art52, path := "", idx := none }, phrase := "art. 52" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art54_B, path := "par3", idx := some 7 }, target := { art := BrLaw.Norms.Lei8078_1990.art37, path := "", idx := none }, phrase := "art. 37" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art54_D, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei8078_1990.art52, path := "", idx := none }, phrase := "arts. 52 e 54-B" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art54_D, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei8078_1990.art54_B, path := "", idx := none }, phrase := "arts. 52 e 54-B" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art54_D, path := "paru", idx := some 3 }, target := { art := BrLaw.Norms.Lei8078_1990.art52, path := "", idx := none }, phrase := "arts. 52 e 54-C" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art54_D, path := "paru", idx := some 3 }, target := { art := BrLaw.Norms.Lei8078_1990.art54_C, path := "", idx := none }, phrase := "arts. 52 e 54-C" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art54_F, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Lei8078_1990.art54_F, path := "incI", idx := some 0 }, phrase := "incisos I e II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art54_F, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Lei8078_1990.art54_F, path := "incII", idx := some 1 }, phrase := "incisos I e II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art54_F, path := "par3", idx := some 4 }, target := { art := BrLaw.Norms.Lei8078_1990.art54_F, path := "par2", idx := some 3 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art54_G, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8078_1990.art39, path := "", idx := none }, phrase := "art. 39" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art54_G, path := "par2", idx := some 4 }, target := { art := BrLaw.Norms.Lei8078_1990.art52, path := "", idx := none }, phrase := "art. 52" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art54_G, path := "par2", idx := some 4 }, target := { art := BrLaw.Norms.Lei8078_1990.art54_B, path := "", idx := none }, phrase := "caput do art. 54-B" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art57, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei8078_1990.art39, path := "", idx := none }, phrase := "art. 39, caput" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art60, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8078_1990.art36, path := "", idx := none }, phrase := "art. 36" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art65, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei8078_1990.art39, path := "incXIV", idx := some 13 }, phrase := "inciso XIV do art. 39" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art77, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art60, path := "par1", idx := some 0 }, phrase := "art. 60, §1º" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art78, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art44, path := "", idx := none }, phrase := "arts. 44 a 47" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art78, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art45, path := "", idx := none }, phrase := "arts. 44 a 47" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art78, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art46, path := "", idx := none }, phrase := "arts. 44 a 47" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art78, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art47, path := "", idx := none }, phrase := "arts. 44 a 47" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art80, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8078_1990.art82, path := "incIII", idx := some 2 }, phrase := "art. 82, inciso III" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art82, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8078_1990.art81, path := "paru", idx := some 0 }, phrase := "art. 81, parágrafo único" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art84, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei13105_2015.art287, path := "", idx := none }, phrase := "art. 287" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art88, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8078_1990.art13, path := "paru", idx := some 3 }, phrase := "art. 13, parágrafo único" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art91, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8078_1990.art82, path := "", idx := none }, phrase := "art. 82" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art97, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8078_1990.art82, path := "", idx := none }, phrase := "art. 82" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art98, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8078_1990.art82, path := "", idx := none }, phrase := "art. 82" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art100, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8078_1990.art82, path := "", idx := none }, phrase := "art. 82" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art101, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei13105_2015.art80, path := "", idx := none }, phrase := "art. 80" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art103, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei8078_1990.art81, path := "paru/incI", idx := some 1 }, phrase := "inciso I do parágrafo único do art. 81" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art103, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei8078_1990.art81, path := "paru/incII", idx := some 2 }, phrase := "inciso II do parágrafo único do art. 81" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art103, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei8078_1990.art81, path := "paru/incIII", idx := some 3 }, phrase := "inciso III do parágrafo único do art. 81" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art103, path := "par3", idx := some 5 }, target := { art := BrLaw.Norms.Lei7347_1985.art16, path := "", idx := none }, phrase := "art. 16" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art103, path := "par3", idx := some 5 }, target := { art := BrLaw.Norms.Lei7347_1985.art13, path := "", idx := none }, phrase := "art. 13" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art103, path := "par3", idx := some 5 }, target := { art := BrLaw.Norms.Lei8078_1990.art97, path := "", idx := none }, phrase := "arts. 96 a 99" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art103, path := "par3", idx := some 5 }, target := { art := BrLaw.Norms.Lei8078_1990.art98, path := "", idx := none }, phrase := "arts. 96 a 99" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art103, path := "par3", idx := some 5 }, target := { art := BrLaw.Norms.Lei8078_1990.art99, path := "", idx := none }, phrase := "arts. 96 a 99" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art104, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8078_1990.art81, path := "paru", idx := some 0 }, phrase := "parágrafo único do art. 81" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art104_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8078_1990.art54_A, path := "", idx := none }, phrase := "art. 54-A" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art104_A, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei8078_1990.art104_A, path := "par3", idx := some 2 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art104_B, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei8078_1990.art104_A, path := "", idx := none }, phrase := "art. 104-A" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art104_C, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8078_1990.art104_A, path := "", idx := none }, phrase := "art. 104-A" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art110, path := "", idx := none }, target := { art := BrLaw.Norms.Lei7347_1985.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art111, path := "", idx := none }, target := { art := BrLaw.Norms.Lei7347_1985.art5, path := "incII", idx := some 1 }, phrase := "inciso II do art. 5º" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art112, path := "", idx := none }, target := { art := BrLaw.Norms.Lei7347_1985.art5, path := "par3", idx := some 9 }, phrase := "§ 3º do art. 5º" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art113, path := "", idx := none }, target := { art := BrLaw.Norms.Lei7347_1985.art5, path := "", idx := none }, phrase := "art. 5º" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art114, path := "", idx := none }, target := { art := BrLaw.Norms.Lei7347_1985.art15, path := "", idx := none }, phrase := "art. 15" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art115, path := "", idx := none }, target := { art := BrLaw.Norms.Lei7347_1985.art17, path := "", idx := none }, phrase := "caput do art. 17" },
  { citing := { art := BrLaw.Norms.Lei8078_1990.art116, path := "", idx := none }, target := { art := BrLaw.Norms.Lei7347_1985.art18, path := "", idx := none }, phrase := "art. 18" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei8078_1990Refs
