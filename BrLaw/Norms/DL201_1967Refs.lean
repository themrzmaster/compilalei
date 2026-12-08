import BrLaw.Kernel.Basic
import BrLaw.Norms.DL201_1967

/-! Cross-references from DL 201/1967, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.DL201_1967Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.DL201_1967.art7, path := "par1", idx := some 3 }, target := { art := BrLaw.Norms.DL201_1967.art5, path := "", idx := none }, phrase := "art. 5º" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.DL201_1967Refs
