import BrLaw.Kernel.Basic
import BrLaw.Norms.Lei1079_1950

/-! Cross-references from Lei 1.079/1950, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei1079_1950Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei1079_1950.art22, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei1079_1950.art20, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 20" },
  { citing := { art := BrLaw.Norms.Lei1079_1950.art22, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei1079_1950.art20, path := "par2", idx := some 1 }, phrase := "§ 2º do art. 20" },
  { citing := { art := BrLaw.Norms.Lei1079_1950.art24, path := "", idx := none }, target := { art := BrLaw.Norms.Lei1079_1950.art23, path := "", idx := none }, phrase := "art. 23" },
  { citing := { art := BrLaw.Norms.Lei1079_1950.art39_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei1079_1950.art10, path := "", idx := none }, phrase := "art. 10" },
  { citing := { art := BrLaw.Norms.Lei1079_1950.art40_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei1079_1950.art10, path := "", idx := none }, phrase := "art. 10" },
  { citing := { art := BrLaw.Norms.Lei1079_1950.art41_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei1079_1950.art39_A, path := "paru", idx := some 0 }, phrase := "parágrafo único do art. 39-A" },
  { citing := { art := BrLaw.Norms.Lei1079_1950.art41_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei1079_1950.art40_A, path := "paru/incII", idx := some 2 }, phrase := "inciso II do parágrafo único do art. 40-A" },
  { citing := { art := BrLaw.Norms.Lei1079_1950.art41_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei1079_1950.art10, path := "", idx := none }, phrase := "art. 10" },
  { citing := { art := BrLaw.Norms.Lei1079_1950.art50, path := "", idx := none }, target := { art := BrLaw.Norms.Lei1079_1950.art49, path := "", idx := none }, phrase := "art. 49" },
  { citing := { art := BrLaw.Norms.Lei1079_1950.art60, path := "", idx := none }, target := { art := BrLaw.Norms.Lei1079_1950.art56, path := "", idx := none }, phrase := "art. 56" },
  { citing := { art := BrLaw.Norms.Lei1079_1950.art63, path := "", idx := none }, target := { art := BrLaw.Norms.Lei1079_1950.art36, path := "", idx := none }, phrase := "art. 36" },
  { citing := { art := BrLaw.Norms.Lei1079_1950.art79_A, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei1079_1950.art9, path := "", idx := none }, phrase := "art. 9º" },
  { citing := { art := BrLaw.Norms.Lei1079_1950.art79_A, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei1079_1950.art10, path := "", idx := none }, phrase := "art. 10" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei1079_1950Refs
