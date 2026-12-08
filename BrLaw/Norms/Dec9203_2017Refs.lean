import BrLaw.Kernel.Basic
import BrLaw.Norms.Dec9203_2017

/-! Cross-references from Decreto 9.203/2017 (Governança Pública Federal), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Dec9203_2017Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Dec9203_2017.art9_A, path := "par1/incII", idx := some 7 }, target := { art := BrLaw.Norms.Dec9203_2017.art15_A, path := "", idx := none }, phrase := "art. 15-A" },
  { citing := { art := BrLaw.Norms.Dec9203_2017.art11_A, path := "paru/incI", idx := some 1 }, target := { art := BrLaw.Norms.Dec9203_2017.art10_A, path := "", idx := none }, phrase := "caput do art. 10-A" },
  { citing := { art := BrLaw.Norms.Dec9203_2017.art11_A, path := "paru/incI", idx := some 1 }, target := { art := BrLaw.Norms.Dec9203_2017.art13_A, path := "incII", idx := some 1 }, phrase := "inciso II do caput do art. 13-A" },
  { citing := { art := BrLaw.Norms.Dec9203_2017.art13_A, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Dec9203_2017.art9_A, path := "", idx := none }, phrase := "art. 9º-A" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Dec9203_2017Refs
