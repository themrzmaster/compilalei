import BrLaw.Kernel.Basic
import BrLaw.Norms.Lei7347_1985

/-! Cross-references from ACP (7.347/1985), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei7347_1985Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei7347_1985.art13, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei7347_1985.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei7347_1985.art20, path := "", idx := none }, target := { art := BrLaw.Norms.Lei7347_1985.art13, path := "", idx := none }, phrase := "art. 13" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei7347_1985Refs
