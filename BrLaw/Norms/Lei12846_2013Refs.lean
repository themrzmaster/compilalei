import BrLaw.Kernel.Basic
import BrLaw.Norms.Lei12846_2013

/-! Cross-references from Lei Anticorrupção (12.846/2013), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei12846_2013Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei12846_2013.art5, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12846_2013.art1, path := "paru", idx := some 0 }, phrase := "parágrafo único do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei12846_2013.art12, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12846_2013.art10, path := "", idx := none }, phrase := "art. 10" },
  { citing := { art := BrLaw.Norms.Lei12846_2013.art16, path := "par2", idx := some 6 }, target := { art := BrLaw.Norms.Lei12846_2013.art6, path := "incII", idx := some 1 }, phrase := "inciso II do art. 6º" },
  { citing := { art := BrLaw.Norms.Lei12846_2013.art16, path := "par2", idx := some 6 }, target := { art := BrLaw.Norms.Lei12846_2013.art19, path := "incIV", idx := some 3 }, phrase := "inciso IV do art. 19" },
  { citing := { art := BrLaw.Norms.Lei12846_2013.art19, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12846_2013.art5, path := "", idx := none }, phrase := "art. 5º" },
  { citing := { art := BrLaw.Norms.Lei12846_2013.art19, path := "par4", idx := some 9 }, target := { art := BrLaw.Norms.Lei12846_2013.art7, path := "", idx := none }, phrase := "art. 7º" },
  { citing := { art := BrLaw.Norms.Lei12846_2013.art20, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12846_2013.art6, path := "", idx := none }, phrase := "art. 6" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei12846_2013Refs
