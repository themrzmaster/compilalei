import BrLaw.Kernel.Basic
import BrLaw.Norms.Lei8212_1991
import BrLaw.Norms.Lei8894_1994

/-! Cross-references from Lei 8.894/1994, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei8894_1994Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei8894_1994.art2, path := "par5", idx := some 9 }, target := { art := BrLaw.Norms.Lei8212_1991.art11, path := "paru", idx := some 3 }, phrase := "parágrafo único do art. 11" },
  { citing := { art := BrLaw.Norms.Lei8894_1994.art2, path := "par7", idx := some 11 }, target := { art := BrLaw.Norms.Lei8894_1994.art2, path := "par4", idx := some 8 }, phrase := "§§ 4º e 5º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8894_1994.art2, path := "par7", idx := some 11 }, target := { art := BrLaw.Norms.Lei8894_1994.art2, path := "par5", idx := some 9 }, phrase := "§§ 4º e 5º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8894_1994.art3, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei8894_1994.art2, path := "incI", idx := some 0 }, phrase := "art. 2º, inciso I" },
  { citing := { art := BrLaw.Norms.Lei8894_1994.art3, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei8894_1994.art2, path := "incII", idx := some 1 }, phrase := "art. 2º, inciso II" },
  { citing := { art := BrLaw.Norms.Lei8894_1994.art3, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei8894_1994.art2, path := "incII", idx := some 1 }, phrase := "art. 2º, inciso II" },
  { citing := { art := BrLaw.Norms.Lei8894_1994.art3, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei8894_1994.art2, path := "incII/ali_c", idx := some 4 }, phrase := "alínea \"c\" do inciso II do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei8894_1994.art4, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8894_1994.art2, path := "incII", idx := some 1 }, phrase := "art. 2º, inciso II" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei8894_1994Refs
