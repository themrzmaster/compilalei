import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.LC64_1990
import BrLaw.Norms.Lei4117_1962

/-! Cross-references from Lei 4.117/1962, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei4117_1962Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei4117_1962.art3, path := "", idx := none }, target := { art := BrLaw.Norms.Lei4117_1962.art29, path := "", idx := none }, phrase := "art. 29" },
  { citing := { art := BrLaw.Norms.Lei4117_1962.art29, path := "ali_f", idx := some 5 }, target := { art := BrLaw.Norms.Lei4117_1962.art9, path := "par2", idx := some 1 }, phrase := "art. 9º, § 2º" },
  { citing := { art := BrLaw.Norms.Lei4117_1962.art29, path := "ali_x", idx := some 21 }, target := { art := BrLaw.Norms.Lei4117_1962.art33, path := "", idx := none }, phrase := "art. 33" },
  { citing := { art := BrLaw.Norms.Lei4117_1962.art29, path := "ali_x", idx := some 21 }, target := { art := BrLaw.Norms.Lei4117_1962.art34, path := "", idx := none }, phrase := "art. 34" },
  { citing := { art := BrLaw.Norms.Lei4117_1962.art38, path := "ali_j", idx := some 9 }, target := { art := BrLaw.Norms.LC64_1990.art1, path := "incI", idx := some 0 }, phrase := "inciso I do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei4117_1962.art44, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art129, path := "", idx := none }, phrase := "art. 129" },
  { citing := { art := BrLaw.Norms.Lei4117_1962.art64, path := "ali_g", idx := some 6 }, target := { art := BrLaw.Norms.CF88.art222, path := "", idx := none }, phrase := "art. 222, caput" },
  { citing := { art := BrLaw.Norms.Lei4117_1962.art102, path := "", idx := none }, target := { art := BrLaw.Norms.Lei4117_1962.art101, path := "", idx := none }, phrase := "art. 101" },
  { citing := { art := BrLaw.Norms.Lei4117_1962.art117, path := "", idx := none }, target := { art := BrLaw.Norms.Lei4117_1962.art33, path := "par3", idx := some 4 }, phrase := "art. 33, § 3º" },
  { citing := { art := BrLaw.Norms.Lei4117_1962.art124, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei4117_1962.art38, path := "", idx := none }, phrase := "art. 38" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei4117_1962Refs
