import BrLaw.Kernel.Basic
import BrLaw.Norms.Lei12813_2013
import BrLaw.Norms.Lei8112_1990
import BrLaw.Norms.Lei8429_1992

/-! Cross-references from Lei 12.813/2013, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei12813_2013Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei12813_2013.art4, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei12813_2013.art8, path := "paru", idx := some 8 }, phrase := "parágrafo único do art. 8º" },
  { citing := { art := BrLaw.Norms.Lei12813_2013.art5, path := "paru", idx := some 7 }, target := { art := BrLaw.Norms.Lei12813_2013.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei12813_2013.art8, path := "incVI", idx := some 5 }, target := { art := BrLaw.Norms.Lei12813_2013.art6, path := "incII", idx := some 1 }, phrase := "inciso II do art. 6º" },
  { citing := { art := BrLaw.Norms.Lei12813_2013.art8, path := "incVIII", idx := some 7 }, target := { art := BrLaw.Norms.Lei12813_2013.art11, path := "", idx := none }, phrase := "art. 11" },
  { citing := { art := BrLaw.Norms.Lei12813_2013.art8, path := "paru", idx := some 8 }, target := { art := BrLaw.Norms.Lei12813_2013.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei12813_2013.art9, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12813_2013.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei12813_2013.art9, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei12813_2013.art6, path := "incII", idx := some 1 }, phrase := "inciso II do art. 6º" },
  { citing := { art := BrLaw.Norms.Lei12813_2013.art10, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12813_2013.art6, path := "incI", idx := some 0 }, phrase := "inciso I do art. 6º" },
  { citing := { art := BrLaw.Norms.Lei12813_2013.art10, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12813_2013.art4, path := "", idx := none }, phrase := "arts. 4º e 5º" },
  { citing := { art := BrLaw.Norms.Lei12813_2013.art10, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12813_2013.art5, path := "", idx := none }, phrase := "arts. 4º e 5º" },
  { citing := { art := BrLaw.Norms.Lei12813_2013.art11, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12813_2013.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei12813_2013.art12, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8429_1992.art11, path := "", idx := none }, phrase := "art. 11" },
  { citing := { art := BrLaw.Norms.Lei12813_2013.art12, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12813_2013.art5, path := "", idx := none }, phrase := "arts. 5º e 6º" },
  { citing := { art := BrLaw.Norms.Lei12813_2013.art12, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12813_2013.art6, path := "", idx := none }, phrase := "arts. 5º e 6º" },
  { citing := { art := BrLaw.Norms.Lei12813_2013.art12, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12813_2013.art9, path := "", idx := none }, phrase := "arts. 9º e 10" },
  { citing := { art := BrLaw.Norms.Lei12813_2013.art12, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12813_2013.art10, path := "", idx := none }, phrase := "arts. 9º e 10" },
  { citing := { art := BrLaw.Norms.Lei12813_2013.art12, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei8112_1990.art127, path := "incIII", idx := some 2 }, phrase := "inciso III do art. 127" },
  { citing := { art := BrLaw.Norms.Lei12813_2013.art12, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei8112_1990.art132, path := "", idx := none }, phrase := "art. 132" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei12813_2013Refs
