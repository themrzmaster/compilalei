import BrLaw.Kernel.Basic
import BrLaw.Norms.Lei9826_1999

/-! Cross-references from Lei 9.826/1999, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei9826_1999Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei9826_1999.art3, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9826_1999.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei9826_1999.art5, path := "par5", idx := some 6 }, target := { art := BrLaw.Norms.Lei9826_1999.art5, path := "par2", idx := some 1 }, phrase := "§ 2º deste artigo" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei9826_1999Refs
