import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.LC95_1998

/-! Cross-references from LC 95/1998, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.LC95_1998Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.LC95_1998.art1, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.CF88.art59, path := "", idx := none }, phrase := "art. 59" },
  { citing := { art := BrLaw.Norms.LC95_1998.art12, path := "incIII/ali_b", idx := some 4 }, target := { art := BrLaw.Norms.LC95_1998.art10, path := "incV", idx := some 4 }, phrase := "inciso V do art. 10" },
  { citing := { art := BrLaw.Norms.LC95_1998.art12, path := "incIII/ali_c", idx := some 5 }, target := { art := BrLaw.Norms.CF88.art52, path := "incX", idx := some 15 }, phrase := "art. 52, X" },
  { citing := { art := BrLaw.Norms.LC95_1998.art13, path := "par2/incIX", idx := some 10 }, target := { art := BrLaw.Norms.CF88.art52, path := "incX", idx := some 15 }, phrase := "art. 52, X" },
  { citing := { art := BrLaw.Norms.LC95_1998.art14, path := "", idx := none }, target := { art := BrLaw.Norms.LC95_1998.art13, path := "", idx := none }, phrase := "art. 13" },
  { citing := { art := BrLaw.Norms.LC95_1998.art14, path := "par3/incII", idx := some 7 }, target := { art := BrLaw.Norms.LC95_1998.art13, path := "", idx := none }, phrase := "art. 13" },
  { citing := { art := BrLaw.Norms.LC95_1998.art16, path := "", idx := none }, target := { art := BrLaw.Norms.LC95_1998.art14, path := "", idx := none }, phrase := "art. 14" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.LC95_1998Refs
