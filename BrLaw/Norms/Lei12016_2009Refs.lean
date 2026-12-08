import BrLaw.Kernel.Basic
import BrLaw.Norms.DL2848_1940
import BrLaw.Norms.Lei12016_2009

/-! Cross-references from MS (12.016/2009), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei12016_2009Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei12016_2009.art3, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei12016_2009.art23, path := "", idx := none }, phrase := "art. 23" },
  { citing := { art := BrLaw.Norms.Lei12016_2009.art11, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12016_2009.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Lei12016_2009.art12, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12016_2009.art7, path := "incI", idx := some 0 }, phrase := "inciso I do caput do art. 7º" },
  { citing := { art := BrLaw.Norms.Lei12016_2009.art13, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei12016_2009.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Lei12016_2009.art15, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei12016_2009.art15, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12016_2009.art26, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art330, path := "", idx := none }, phrase := "art. 330" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei12016_2009Refs
