import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.Lei11107_2005

/-! Cross-references from Lei 11.107/2005, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei11107_2005Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei11107_2005.art4, path := "par1", idx := some 17 }, target := { art := BrLaw.Norms.Lei11107_2005.art4, path := "incIII", idx := some 2 }, phrase := "inciso III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11107_2005.art13, path := "par8", idx := some 15 }, target := { art := BrLaw.Norms.CF88.art175, path := "", idx := none }, phrase := "art. 175" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei11107_2005Refs
