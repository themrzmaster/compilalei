import BrLaw.Kernel.Basic
import BrLaw.Norms.Lei6830_1980

/-! Cross-references from Execução Fiscal (6.830/1980), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei6830_1980Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei6830_1980.art2, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei6830_1980.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei6830_1980.art4, path := "par1", idx := some 6 }, target := { art := BrLaw.Norms.Lei6830_1980.art31, path := "", idx := none }, phrase := "art. 31" },
  { citing := { art := BrLaw.Norms.Lei6830_1980.art4, path := "par3", idx := some 8 }, target := { art := BrLaw.Norms.Lei6830_1980.art4, path := "par1", idx := some 6 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei6830_1980.art7, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei6830_1980.art8, path := "", idx := none }, phrase := "art. 8º" },
  { citing := { art := BrLaw.Norms.Lei6830_1980.art7, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei6830_1980.art14, path := "", idx := none }, phrase := "art. 14" },
  { citing := { art := BrLaw.Norms.Lei6830_1980.art9, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei6830_1980.art11, path := "", idx := none }, phrase := "art. 11" },
  { citing := { art := BrLaw.Norms.Lei6830_1980.art9, path := "par7", idx := some 12 }, target := { art := BrLaw.Norms.Lei6830_1980.art9, path := "incII", idx := some 1 }, phrase := "inciso II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei6830_1980.art10, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6830_1980.art9, path := "", idx := none }, phrase := "art. 9º" },
  { citing := { art := BrLaw.Norms.Lei6830_1980.art11, path := "par2", idx := some 9 }, target := { art := BrLaw.Norms.Lei6830_1980.art9, path := "incI", idx := some 0 }, phrase := "inciso I do art. 9º" },
  { citing := { art := BrLaw.Norms.Lei6830_1980.art14, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6830_1980.art7, path := "incIV", idx := some 3 }, phrase := "art. 7º, inciso IV" },
  { citing := { art := BrLaw.Norms.Lei6830_1980.art15, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei6830_1980.art11, path := "", idx := none }, phrase := "art. 11" },
  { citing := { art := BrLaw.Norms.Lei6830_1980.art21, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6830_1980.art9, path := "incI", idx := some 0 }, phrase := "art. 9º, inciso I" },
  { citing := { art := BrLaw.Norms.Lei6830_1980.art40, path := "par5", idx := some 4 }, target := { art := BrLaw.Norms.Lei6830_1980.art40, path := "par4", idx := some 3 }, phrase := "§ 4º deste artigo" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei6830_1980Refs
