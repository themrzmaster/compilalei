import BrLaw.Kernel.Basic
import BrLaw.Norms.Lei10214_2001

/-! Cross-references from Lei 10.214/2001, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei10214_2001Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei10214_2001.art6, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10214_2001.art4, path := "", idx := none }, phrase := "caput do art. 4º" },
  { citing := { art := BrLaw.Norms.Lei10214_2001.art8, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei10214_2001.art4, path := "", idx := none }, phrase := "art. 4º" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei10214_2001Refs
