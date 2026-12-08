import BrLaw.Kernel.Basic
import BrLaw.Norms.Lei9610_1998

/-! Cross-references from Direitos Autorais (9.610/1998), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei9610_1998Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei9610_1998.art43, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei9610_1998.art41, path := "", idx := none }, phrase := "art. 41" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art50, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei9610_1998.art19, path := "", idx := none }, phrase := "art. 19" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art68, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei9610_1998.art99, path := "", idx := none }, phrase := "art. 99" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art86, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9610_1998.art68, path := "par3", idx := some 2 }, phrase := "§ 3º do art. 68" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art87, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei9610_1998.art87, path := "incII", idx := some 1 }, phrase := "inciso II deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art88, path := "paru", idx := some 4 }, target := { art := BrLaw.Norms.Lei9610_1998.art17, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 17" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art98, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9610_1998.art97, path := "", idx := none }, phrase := "art. 97" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art98, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei9610_1998.art98_A, path := "", idx := none }, phrase := "art. 98-A" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art98, path := "par8", idx := some 7 }, target := { art := BrLaw.Norms.Lei9610_1998.art98, path := "par6", idx := some 5 }, phrase := "§ 6º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art98, path := "par15", idx := some 14 }, target := { art := BrLaw.Norms.Lei9610_1998.art98, path := "par3", idx := some 2 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art98_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9610_1998.art98, path := "", idx := none }, phrase := "art. 98" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art98_A, path := "incII/ali_i", idx := some 10 }, target := { art := BrLaw.Norms.Lei9610_1998.art100, path := "", idx := none }, phrase := "art. 100" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art98_A, path := "par1", idx := some 14 }, target := { art := BrLaw.Norms.Lei9610_1998.art98_A, path := "incII", idx := some 1 }, phrase := "incisos II e III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art98_A, path := "par1", idx := some 14 }, target := { art := BrLaw.Norms.Lei9610_1998.art98_A, path := "incIII", idx := some 13 }, phrase := "incisos II e III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art98_A, path := "par2", idx := some 15 }, target := { art := BrLaw.Norms.Lei9610_1998.art98, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 98" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art98_A, path := "par3", idx := some 16 }, target := { art := BrLaw.Norms.Lei9610_1998.art98, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 98" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art98_A, path := "par4", idx := some 17 }, target := { art := BrLaw.Norms.Lei9610_1998.art68, path := "", idx := none }, phrase := "art. 68" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art98_A, path := "par4", idx := some 17 }, target := { art := BrLaw.Norms.Lei9610_1998.art98_A, path := "par2", idx := some 15 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art98_A, path := "par5", idx := some 18 }, target := { art := BrLaw.Norms.Lei9610_1998.art100_A, path := "", idx := none }, phrase := "art. 100-A" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art98_A, path := "par6", idx := some 19 }, target := { art := BrLaw.Norms.Lei9610_1998.art98_A, path := "incII", idx := some 1 }, phrase := "incisos II e III deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art98_A, path := "par6", idx := some 19 }, target := { art := BrLaw.Norms.Lei9610_1998.art98_A, path := "incIII", idx := some 13 }, phrase := "incisos II e III deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art99, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9610_1998.art98, path := "", idx := none }, phrase := "art. 98" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art99, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9610_1998.art98_A, path := "", idx := none }, phrase := "arts. 98-A, 98-B, 98-C, 99-B, 100, 100-A e 100-B" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art99, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9610_1998.art98_B, path := "", idx := none }, phrase := "arts. 98-A, 98-B, 98-C, 99-B, 100, 100-A e 100-B" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art99, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9610_1998.art98_C, path := "", idx := none }, phrase := "arts. 98-A, 98-B, 98-C, 99-B, 100, 100-A e 100-B" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art99, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9610_1998.art99_B, path := "", idx := none }, phrase := "arts. 98-A, 98-B, 98-C, 99-B, 100, 100-A e 100-B" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art99, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9610_1998.art100, path := "", idx := none }, phrase := "arts. 98-A, 98-B, 98-C, 99-B, 100, 100-A e 100-B" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art99, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9610_1998.art100_A, path := "", idx := none }, phrase := "arts. 98-A, 98-B, 98-C, 99-B, 100, 100-A e 100-B" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art99, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9610_1998.art100_B, path := "", idx := none }, phrase := "arts. 98-A, 98-B, 98-C, 99-B, 100, 100-A e 100-B" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art99, path := "par8", idx := some 7 }, target := { art := BrLaw.Norms.Lei9610_1998.art98, path := "par3", idx := some 2 }, phrase := "§ 3º do art. 98" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art99, path := "par9", idx := some 8 }, target := { art := BrLaw.Norms.Lei9610_1998.art98, path := "", idx := none }, phrase := "art. 98" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art99_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9610_1998.art99, path := "", idx := none }, phrase := "caput do art. 99" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art99_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9610_1998.art98_A, path := "", idx := none }, phrase := "art. 98-A" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art107, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9610_1998.art103, path := "", idx := none }, phrase := "art. 103" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art109, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9610_1998.art68, path := "", idx := none }, phrase := "arts. 68, 97, 98 e 99" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art109, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9610_1998.art97, path := "", idx := none }, phrase := "arts. 68, 97, 98 e 99" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art109, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9610_1998.art98, path := "", idx := none }, phrase := "arts. 68, 97, 98 e 99" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art109, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9610_1998.art99, path := "", idx := none }, phrase := "arts. 68, 97, 98 e 99" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art109_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9610_1998.art68, path := "par6", idx := some 5 }, phrase := "§ 6º do art. 68" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art109_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9610_1998.art98, path := "par9", idx := some 8 }, phrase := "§ 9º do art. 98" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art110, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9610_1998.art68, path := "", idx := none }, phrase := "art. 68" },
  { citing := { art := BrLaw.Norms.Lei9610_1998.art112, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9610_1998.art41, path := "", idx := none }, phrase := "art. 41" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei9610_1998Refs
