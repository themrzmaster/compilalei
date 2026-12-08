import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.LC101_2000
import BrLaw.Norms.LC160_2017
import BrLaw.Norms.LC24_1975

/-! Cross-references from LC 160/2017, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.LC160_2017Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.LC160_2017.art1, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.CF88.art155, path := "par2/incXII/ali_g", idx := some 46 }, phrase := "alínea \"g\" do inciso XII do § 2º do art. 155" },
  { citing := { art := BrLaw.Norms.LC160_2017.art1, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.LC160_2017.art1, path := "incI", idx := some 0 }, phrase := "inciso I deste artigo" },
  { citing := { art := BrLaw.Norms.LC160_2017.art2, path := "", idx := none }, target := { art := BrLaw.Norms.LC160_2017.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.LC160_2017.art3, path := "", idx := none }, target := { art := BrLaw.Norms.LC160_2017.art1, path := "", idx := none }, phrase := "art. 1" },
  { citing := { art := BrLaw.Norms.LC160_2017.art3, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.LC160_2017.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.LC160_2017.art3, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.LC160_2017.art3, path := "incI", idx := some 0 }, phrase := "inciso I deste artigo" },
  { citing := { art := BrLaw.Norms.LC160_2017.art3, path := "par1", idx := some 2 }, target := { art := BrLaw.Norms.LC160_2017.art1, path := "", idx := none }, phrase := "art. 1" },
  { citing := { art := BrLaw.Norms.LC160_2017.art3, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.LC160_2017.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.LC160_2017.art3, path := "par2-A", idx := some 9 }, target := { art := BrLaw.Norms.LC160_2017.art3, path := "par2", idx := some 3 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.LC160_2017.art3, path := "par5", idx := some 12 }, target := { art := BrLaw.Norms.LC160_2017.art3, path := "par4", idx := some 11 }, phrase := "§ 4º deste artigo" },
  { citing := { art := BrLaw.Norms.LC160_2017.art3, path := "par6", idx := some 13 }, target := { art := BrLaw.Norms.LC160_2017.art3, path := "incII", idx := some 1 }, phrase := "inciso II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.LC160_2017.art4, path := "", idx := none }, target := { art := BrLaw.Norms.LC101_2000.art14, path := "", idx := none }, phrase := "art. 14" },
  { citing := { art := BrLaw.Norms.LC160_2017.art5, path := "", idx := none }, target := { art := BrLaw.Norms.LC24_1975.art8, path := "", idx := none }, phrase := "art. 8º" },
  { citing := { art := BrLaw.Norms.LC160_2017.art6, path := "", idx := none }, target := { art := BrLaw.Norms.LC101_2000.art23, path := "par3", idx := some 2 }, phrase := "§ 3º do art. 23" },
  { citing := { art := BrLaw.Norms.LC160_2017.art7, path := "", idx := none }, target := { art := BrLaw.Norms.LC160_2017.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.LC160_2017.art8, path := "", idx := none }, target := { art := BrLaw.Norms.LC160_2017.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.LC160_2017.art8, path := "", idx := none }, target := { art := BrLaw.Norms.LC160_2017.art2, path := "", idx := none }, phrase := "arts. 1º a 6º" },
  { citing := { art := BrLaw.Norms.LC160_2017.art8, path := "", idx := none }, target := { art := BrLaw.Norms.LC160_2017.art3, path := "", idx := none }, phrase := "arts. 1º a 6º" },
  { citing := { art := BrLaw.Norms.LC160_2017.art8, path := "", idx := none }, target := { art := BrLaw.Norms.LC160_2017.art4, path := "", idx := none }, phrase := "arts. 1º a 6º" },
  { citing := { art := BrLaw.Norms.LC160_2017.art8, path := "", idx := none }, target := { art := BrLaw.Norms.LC160_2017.art5, path := "", idx := none }, phrase := "arts. 1º a 6º" },
  { citing := { art := BrLaw.Norms.LC160_2017.art8, path := "", idx := none }, target := { art := BrLaw.Norms.LC160_2017.art6, path := "", idx := none }, phrase := "arts. 1º a 6º" },
  { citing := { art := BrLaw.Norms.LC160_2017.art10, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art155, path := "par2/incXII", idx := some 39 }, phrase := "inciso XII do § 2º do art. 155" },
  { citing := { art := BrLaw.Norms.LC160_2017.art10, path := "", idx := none }, target := { art := BrLaw.Norms.LC160_2017.art3, path := "", idx := none }, phrase := "art. 3º" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.LC160_2017Refs
