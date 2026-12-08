import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.Lei13431_2017
import BrLaw.Norms.Lei8069_1990

/-! Cross-references from Lei 13.431/2017, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei13431_2017Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei13431_2017.art1, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art227, path := "", idx := none }, phrase := "art. 227" },
  { citing := { art := BrLaw.Norms.Lei13431_2017.art3, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei8069_1990.art2, path := "paru", idx := some 0 }, phrase := "parágrafo único do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei13431_2017.art4, path := "par3", idx := some 12 }, target := { art := BrLaw.Norms.Lei13431_2017.art4, path := "par1", idx := some 10 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13431_2017.art12, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei13431_2017.art12, path := "incII", idx := some 1 }, phrase := "inciso II deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13431_2017.art12, path := "par4", idx := some 9 }, target := { art := BrLaw.Norms.Lei13431_2017.art12, path := "incIII", idx := some 2 }, phrase := "incisos III e VI deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13431_2017.art12, path := "par4", idx := some 9 }, target := { art := BrLaw.Norms.Lei13431_2017.art12, path := "incVI", idx := some 5 }, phrase := "incisos III e VI deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13431_2017.art18, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13431_2017.art5, path := "", idx := none }, phrase := "art. 5º" },
  { citing := { art := BrLaw.Norms.Lei13431_2017.art20, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei13431_2017.art14, path := "", idx := none }, phrase := "art. 14" },
  { citing := { art := BrLaw.Norms.Lei13431_2017.art21, path := "incVI", idx := some 5 }, target := { art := BrLaw.Norms.Lei13431_2017.art5, path := "", idx := none }, phrase := "art. 5º" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei13431_2017Refs
