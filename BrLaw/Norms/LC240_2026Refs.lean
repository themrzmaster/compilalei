import BrLaw.Kernel.Basic
import BrLaw.Norms.LC101_2000
import BrLaw.Norms.LC200_2023
import BrLaw.Norms.LC240_2026

/-! Cross-references from LC 240/2026, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.LC240_2026Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.LC240_2026.art3, path := "", idx := none }, target := { art := BrLaw.Norms.LC200_2023.art6_A, path := "incI", idx := some 0 }, phrase := "inciso I do caput do art. 6º-A" },
  { citing := { art := BrLaw.Norms.LC240_2026.art3, path := "", idx := none }, target := { art := BrLaw.Norms.LC200_2023.art6_B, path := "incI", idx := some 0 }, phrase := "inciso I do caput do art. 6º-B" },
  { citing := { art := BrLaw.Norms.LC240_2026.art3, path := "", idx := none }, target := { art := BrLaw.Norms.LC101_2000.art14, path := "", idx := none }, phrase := "art. 14" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.LC240_2026Refs
