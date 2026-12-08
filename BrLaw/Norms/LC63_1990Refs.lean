import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.LC63_1990

/-! Cross-references from LC 63/1990, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.LC63_1990Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.LC63_1990.art1, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art158, path := "", idx := none }, phrase := "art. 158" },
  { citing := { art := BrLaw.Norms.LC63_1990.art1, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art159, path := "par3", idx := some 11 }, phrase := "§ 3º do art. 159" },
  { citing := { art := BrLaw.Norms.LC63_1990.art3, path := "par1-B", idx := some 6 }, target := { art := BrLaw.Norms.LC63_1990.art3, path := "par1-A", idx := some 5 }, phrase := "§ 1º-A deste artigo" },
  { citing := { art := BrLaw.Norms.LC63_1990.art3, path := "par2/incII", idx := some 9 }, target := { art := BrLaw.Norms.CF88.art155, path := "par2/incX", idx := some 33 }, phrase := "inciso X do § 2º do art. 155" },
  { citing := { art := BrLaw.Norms.LC63_1990.art3, path := "par2/incII", idx := some 9 }, target := { art := BrLaw.Norms.CF88.art150, path := "incVI/ali_d", idx := some 12 }, phrase := "alínea d do inciso VI do art. 150" },
  { citing := { art := BrLaw.Norms.LC63_1990.art5, path := "", idx := none }, target := { art := BrLaw.Norms.LC63_1990.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.LC63_1990.art6, path := "", idx := none }, target := { art := BrLaw.Norms.LC63_1990.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.LC63_1990.art6, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.LC63_1990.art6, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.LC63_1990.art7, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art159, path := "incII", idx := some 7 }, phrase := "inciso II do art. 159" },
  { citing := { art := BrLaw.Norms.LC63_1990.art7, path := "", idx := none }, target := { art := BrLaw.Norms.LC63_1990.art3, path := "", idx := none }, phrase := "arts. 3º e 4º" },
  { citing := { art := BrLaw.Norms.LC63_1990.art7, path := "", idx := none }, target := { art := BrLaw.Norms.LC63_1990.art4, path := "", idx := none }, phrase := "arts. 3º e 4º" },
  { citing := { art := BrLaw.Norms.LC63_1990.art8, path := "", idx := none }, target := { art := BrLaw.Norms.LC63_1990.art7, path := "", idx := none }, phrase := "art. 7º" },
  { citing := { art := BrLaw.Norms.LC63_1990.art8, path := "", idx := none }, target := { art := BrLaw.Norms.LC63_1990.art2, path := "", idx := none }, phrase := "arts. 2º e 3º" },
  { citing := { art := BrLaw.Norms.LC63_1990.art8, path := "", idx := none }, target := { art := BrLaw.Norms.LC63_1990.art3, path := "", idx := none }, phrase := "arts. 2º e 3º" },
  { citing := { art := BrLaw.Norms.LC63_1990.art9, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.LC63_1990.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.LC63_1990.art10, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art34, path := "incV/ali_b", idx := some 6 }, phrase := "alínea b do inciso V do art. 34" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.LC63_1990Refs
