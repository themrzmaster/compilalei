import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.DL406_1968
import BrLaw.Norms.LC24_1975

/-! Cross-references from LC 24/1975, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.LC24_1975Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.LC24_1975.art2, path := "", idx := none }, target := { art := BrLaw.Norms.LC24_1975.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.LC24_1975.art4, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.LC24_1975.art2, path := "par2", idx := some 1 }, phrase := "art. 2º, § 2º" },
  { citing := { art := BrLaw.Norms.LC24_1975.art6, path := "", idx := none }, target := { art := BrLaw.Norms.LC24_1975.art5, path := "", idx := none }, phrase := "art. 5º" },
  { citing := { art := BrLaw.Norms.LC24_1975.art8, path := "paru", idx := some 2 }, target := { art := BrLaw.Norms.CF88.art21, path := "", idx := none }, phrase := "art. 21" },
  { citing := { art := BrLaw.Norms.LC24_1975.art9, path := "", idx := none }, target := { art := BrLaw.Norms.LC24_1975.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.LC24_1975.art12, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.DL406_1968.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.LC24_1975.art12, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.LC24_1975.art4, path := "", idx := none }, phrase := "art. 4º" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.LC24_1975Refs
