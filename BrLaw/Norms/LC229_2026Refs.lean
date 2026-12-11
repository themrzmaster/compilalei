import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.LC101_2000
import BrLaw.Norms.LC200_2023
import BrLaw.Norms.LC229_2026
import BrLaw.Norms.Lei10637_2002
import BrLaw.Norms.Lei10833_2003

/-! Cross-references from LC 229/2026, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.LC229_2026Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.LC229_2026.art1, path := "", idx := none }, target := { art := BrLaw.Norms.LC101_2000.art14, path := "", idx := none }, phrase := "arts. 14 e 14-A" },
  { citing := { art := BrLaw.Norms.LC229_2026.art1, path := "", idx := none }, target := { art := BrLaw.Norms.LC101_2000.art14_A, path := "", idx := none }, phrase := "arts. 14 e 14-A" },
  { citing := { art := BrLaw.Norms.LC229_2026.art2, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10637_2002.art3, path := "incII", idx := some 3 }, phrase := "inciso II do caput do art. 3º" },
  { citing := { art := BrLaw.Norms.LC229_2026.art2, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10833_2003.art3, path := "incII", idx := some 3 }, phrase := "inciso II do caput do art. 3º" },
  { citing := { art := BrLaw.Norms.LC229_2026.art2, path := "", idx := none }, target := { art := BrLaw.Norms.LC101_2000.art14, path := "", idx := none }, phrase := "arts. 14 e 14-A" },
  { citing := { art := BrLaw.Norms.LC229_2026.art2, path := "", idx := none }, target := { art := BrLaw.Norms.LC101_2000.art14_A, path := "", idx := none }, phrase := "arts. 14 e 14-A" },
  { citing := { art := BrLaw.Norms.LC229_2026.art3, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art195, path := "par5", idx := some 12 }, phrase := "§ 5º do art. 195" },
  { citing := { art := BrLaw.Norms.LC229_2026.art3, path := "", idx := none }, target := { art := BrLaw.Norms.LC200_2023.art5_A, path := "", idx := none }, phrase := "art. 5º-A" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.LC229_2026Refs
