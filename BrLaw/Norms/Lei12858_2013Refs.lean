import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.Lei12351_2010
import BrLaw.Norms.Lei12858_2013

/-! Cross-references from Lei 12.858/2013, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei12858_2013Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei12858_2013.art1, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art20, path := "par1", idx := some 11 }, phrase := "§ 1º do art. 20" },
  { citing := { art := BrLaw.Norms.Lei12858_2013.art2, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art214, path := "incVI", idx := some 5 }, phrase := "inciso VI do caput do art. 214" },
  { citing := { art := BrLaw.Norms.Lei12858_2013.art2, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art196, path := "", idx := none }, phrase := "art. 196" },
  { citing := { art := BrLaw.Norms.Lei12858_2013.art2, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei12351_2010.art47, path := "", idx := none }, phrase := "art. 47" },
  { citing := { art := BrLaw.Norms.Lei12858_2013.art2, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei12351_2010.art36, path := "", idx := none }, phrase := "art. 36" },
  { citing := { art := BrLaw.Norms.Lei12858_2013.art2, path := "par3", idx := some 6 }, target := { art := BrLaw.Norms.Lei12858_2013.art2, path := "incI", idx := some 0 }, phrase := "incisos I e II deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12858_2013.art2, path := "par3", idx := some 6 }, target := { art := BrLaw.Norms.Lei12858_2013.art2, path := "incII", idx := some 1 }, phrase := "incisos I e II deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12858_2013.art3, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12351_2010.art2, path := "incIV", idx := some 3 }, phrase := "inciso IV do caput do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei12858_2013.art3, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12351_2010.art47, path := "", idx := none }, phrase := "art. 47" },
  { citing := { art := BrLaw.Norms.Lei12858_2013.art4, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12858_2013.art2, path := "", idx := none }, phrase := "art. 2º" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei12858_2013Refs
