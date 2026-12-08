import BrLaw.Kernel.Basic
import BrLaw.Norms.LC7_1970

/-! Cross-references from LC 7/1970, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.LC7_1970Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.LC7_1970.art1, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.LC7_1970.art11, path := "", idx := none }, phrase := "art. 11" },
  { citing := { art := BrLaw.Norms.LC7_1970.art3, path := "ali_a", idx := some 0 }, target := { art := BrLaw.Norms.LC7_1970.art3, path := "par1", idx := some 2 }, phrase := "§ 1º deste artigo" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.LC7_1970Refs
