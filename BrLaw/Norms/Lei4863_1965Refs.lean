import BrLaw.Kernel.Basic
import BrLaw.Norms.Lei4863_1965

/-! Cross-references from Lei 4.863/1965, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei4863_1965Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei4863_1965.art2, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei4863_1965.art19, path := "", idx := none }, phrase := "Art. 19" },
  { citing := { art := BrLaw.Norms.Lei4863_1965.art11, path := "", idx := none }, target := { art := BrLaw.Norms.Lei4863_1965.art7, path := "", idx := none }, phrase := "art. 7º" },
  { citing := { art := BrLaw.Norms.Lei4863_1965.art25, path := "", idx := none }, target := { art := BrLaw.Norms.Lei4863_1965.art24, path := "", idx := none }, phrase := "art. 24" },
  { citing := { art := BrLaw.Norms.Lei4863_1965.art30, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei4863_1965.art7, path := "", idx := none }, phrase := "art. 7º" },
  { citing := { art := BrLaw.Norms.Lei4863_1965.art33, path := "", idx := none }, target := { art := BrLaw.Norms.Lei4863_1965.art31, path := "", idx := none }, phrase := "art. 31" },
  { citing := { art := BrLaw.Norms.Lei4863_1965.art33, path := "par7", idx := some 6 }, target := { art := BrLaw.Norms.Lei4863_1965.art30, path := "", idx := none }, phrase := "art. 30" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei4863_1965Refs
