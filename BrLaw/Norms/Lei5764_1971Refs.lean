import BrLaw.Kernel.Basic
import BrLaw.Norms.Lei5764_1971

/-! Cross-references from Lei 5.764/1971, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei5764_1971Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei5764_1971.art21, path := "incXI", idx := some 10 }, target := { art := BrLaw.Norms.Lei5764_1971.art88_A, path := "", idx := none }, phrase := "art. 88-A" },
  { citing := { art := BrLaw.Norms.Lei5764_1971.art95, path := "paru", idx := some 5 }, target := { art := BrLaw.Norms.Lei5764_1971.art95, path := "incV", idx := some 4 }, phrase := "inciso V deste artigo" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei5764_1971Refs
