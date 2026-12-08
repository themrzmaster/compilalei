import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.LC101_2000
import BrLaw.Norms.Lei13019_2014
import BrLaw.Norms.Lei4320_1964
import BrLaw.Norms.Lei8429_1992

/-! Cross-references from Marco Regulatório das OSCs (13.019/2014), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei13019_2014Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei13019_2014.art2, path := "incII", idx := some 4 }, target := { art := BrLaw.Norms.CF88.art37, path := "par9", idx := some 39 }, phrase := "§ 9º do art. 37" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art3, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.CF88.art199, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 199" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art11, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei13019_2014.art10, path := "", idx := none }, phrase := "art. 10" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art20, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13019_2014.art19, path := "", idx := none }, phrase := "art. 19" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art27, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei13019_2014.art26, path := "", idx := none }, phrase := "art. 26" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art28, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13019_2014.art33, path := "", idx := none }, phrase := "arts. 33 e 34" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art28, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13019_2014.art34, path := "", idx := none }, phrase := "arts. 33 e 34" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art28, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei13019_2014.art33, path := "", idx := none }, phrase := "arts. 33 e 34" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art28, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei13019_2014.art34, path := "", idx := none }, phrase := "arts. 33 e 34" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art28, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei13019_2014.art33, path := "", idx := none }, phrase := "arts. 33 e 34" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art28, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei13019_2014.art34, path := "", idx := none }, phrase := "arts. 33 e 34" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art31, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei4320_1964.art12, path := "par3/incI", idx := some 3 }, phrase := "inciso I do § 3º do art. 12" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art31, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.LC101_2000.art26, path := "", idx := none }, phrase := "art. 26" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art32, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13019_2014.art30, path := "", idx := none }, phrase := "arts. 30 e 31" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art32, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13019_2014.art31, path := "", idx := none }, phrase := "arts. 30 e 31" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art32, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei13019_2014.art29, path := "", idx := none }, phrase := "art. 29" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art39, path := "incV/ali_c", idx := some 10 }, target := { art := BrLaw.Norms.Lei13019_2014.art73, path := "incII", idx := some 1 }, phrase := "inciso II do art. 73" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art39, path := "incV/ali_d", idx := some 11 }, target := { art := BrLaw.Norms.Lei13019_2014.art73, path := "incIII", idx := some 2 }, phrase := "inciso III do art. 73" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art39, path := "incVII/ali_c", idx := some 16 }, target := { art := BrLaw.Norms.Lei8429_1992.art12, path := "", idx := none }, phrase := "art. 12" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art41, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13019_2014.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art41, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13019_2014.art84, path := "paru", idx := some 0 }, phrase := "parágrafo único do art. 84" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art41, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13019_2014.art2, path := "incI", idx := some 0 }, phrase := "inciso I do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art42, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei13019_2014.art35, path := "par1", idx := some 15 }, phrase := "§ 1º do art. 35" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art42, path := "incVIII", idx := some 7 }, target := { art := BrLaw.Norms.Lei13019_2014.art58, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 58" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art42, path := "incXIV", idx := some 13 }, target := { art := BrLaw.Norms.Lei13019_2014.art51, path := "", idx := none }, phrase := "art. 51" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art45, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13019_2014.art42, path := "", idx := none }, phrase := "art. 42" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art61, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei13019_2014.art59, path := "", idx := none }, phrase := "art. 59" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art63, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei13019_2014.art63, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art68, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13019_2014.art65, path := "", idx := none }, phrase := "art. 65" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art81_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13019_2014.art81, path := "", idx := none }, phrase := "art. 81" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art81_A, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei13019_2014.art65, path := "", idx := none }, phrase := "art. 65" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art81_B, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13019_2014.art81, path := "", idx := none }, phrase := "art. 81" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art84, path := "paru/incII", idx := some 2 }, target := { art := BrLaw.Norms.Lei13019_2014.art3, path := "incIV", idx := some 3 }, phrase := "inciso IV do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art84_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13019_2014.art84, path := "paru", idx := some 0 }, phrase := "parágrafo único do art. 84" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art84_C, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13019_2014.art84_B, path := "", idx := none }, phrase := "art. 84-B" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art84_C, path := "paru", idx := some 13 }, target := { art := BrLaw.Norms.Lei13019_2014.art84_B, path := "", idx := none }, phrase := "art. 84-B" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art88, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13019_2014.art88, path := "par1", idx := some 0 }, phrase := "§§ 1º e 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13019_2014.art88, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13019_2014.art88, path := "par2", idx := some 1 }, phrase := "§§ 1º e 2º deste artigo" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei13019_2014Refs
