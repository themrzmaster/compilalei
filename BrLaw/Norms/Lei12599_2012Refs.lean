import BrLaw.Kernel.Basic
import BrLaw.Norms.Lei10637_2002
import BrLaw.Norms.Lei10833_2003
import BrLaw.Norms.Lei12599_2012

/-! Cross-references from Lei 12.599/2012, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei12599_2012Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei12599_2012.art5, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei10637_2002.art2, path := "", idx := none }, phrase := "caput do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei12599_2012.art5, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei10833_2003.art2, path := "", idx := none }, phrase := "caput do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei12599_2012.art6, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei10637_2002.art2, path := "", idx := none }, phrase := "caput do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei12599_2012.art6, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei10833_2003.art2, path := "", idx := none }, phrase := "caput do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei12599_2012.art7, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12599_2012.art25, path := "incII", idx := some 1 }, phrase := "inciso II do caput do art. 25" },
  { citing := { art := BrLaw.Norms.Lei12599_2012.art7, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12599_2012.art5, path := "", idx := none }, phrase := "arts. 4º a 6º" },
  { citing := { art := BrLaw.Norms.Lei12599_2012.art7, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12599_2012.art6, path := "", idx := none }, phrase := "arts. 4º a 6º" },
  { citing := { art := BrLaw.Norms.Lei12599_2012.art15, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei12599_2012.art14, path := "par4", idx := some 10 }, phrase := "§ 4º do art. 14" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei12599_2012Refs
