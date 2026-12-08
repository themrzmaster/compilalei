import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.DL2848_1940
import BrLaw.Norms.Lei8137_1990

/-! Cross-references from Crimes contra Ordem Tributária (8.137/1990), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei8137_1990Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei8137_1990.art8, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8137_1990.art1, path := "", idx := none }, phrase := "arts. 1º a 3º" },
  { citing := { art := BrLaw.Norms.Lei8137_1990.art8, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8137_1990.art2, path := "", idx := none }, phrase := "arts. 1º a 3º" },
  { citing := { art := BrLaw.Norms.Lei8137_1990.art8, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8137_1990.art3, path := "", idx := none }, phrase := "arts. 1º a 3º" },
  { citing := { art := BrLaw.Norms.Lei8137_1990.art9, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei8137_1990.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Lei8137_1990.art9, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei8137_1990.art7, path := "", idx := none }, phrase := "art. 7º" },
  { citing := { art := BrLaw.Norms.Lei8137_1990.art12, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8137_1990.art1, path := "", idx := none }, phrase := "arts. 1º, 2º e 4º" },
  { citing := { art := BrLaw.Norms.Lei8137_1990.art12, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8137_1990.art2, path := "", idx := none }, phrase := "arts. 1º, 2º e 4º" },
  { citing := { art := BrLaw.Norms.Lei8137_1990.art12, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8137_1990.art4, path := "", idx := none }, phrase := "arts. 1º, 2º e 4º" },
  { citing := { art := BrLaw.Norms.Lei8137_1990.art12, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.CF88.art150, path := "incVI", idx := some 8 }, phrase := "inciso VI do caput do art. 150" },
  { citing := { art := BrLaw.Norms.Lei8137_1990.art15, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art100, path := "", idx := none }, phrase := "art. 100" },
  { citing := { art := BrLaw.Norms.Lei8137_1990.art19, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art172, path := "", idx := none }, phrase := "caput do art. 172" },
  { citing := { art := BrLaw.Norms.Lei8137_1990.art20, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art316, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 316" },
  { citing := { art := BrLaw.Norms.Lei8137_1990.art21, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art318, path := "", idx := none }, phrase := "art. 318" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei8137_1990Refs
