import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.LC105_2001
import BrLaw.Norms.Lei5172_1966
import BrLaw.Norms.Lei7689_1988

/-! Cross-references from Lei 7.689/1988, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei7689_1988Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei7689_1988.art3, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.LC105_2001.art1, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei7689_1988.art3, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei7689_1988.art3, path := "incV", idx := some 11 }, phrase := "inciso V deste artigo" },
  { citing := { art := BrLaw.Norms.Lei7689_1988.art3, path := "incII-A", idx := some 2 }, target := { art := BrLaw.Norms.LC105_2001.art1, path := "par1/incI", idx := some 1 }, phrase := "inciso I do § 1º do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei7689_1988.art3, path := "incII-B", idx := some 3 }, target := { art := BrLaw.Norms.LC105_2001.art1, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei7689_1988.art3, path := "incII-C", idx := some 6 }, target := { art := BrLaw.Norms.LC105_2001.art1, path := "par1/incIV", idx := some 4 }, phrase := "inciso IV do § 1º do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei7689_1988.art4, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art150, path := "incVI/ali_b", idx := some 10 }, phrase := "alínea 'b' do inciso VI do caput do art. 150" },
  { citing := { art := BrLaw.Norms.Lei7689_1988.art4, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.CF88.art150, path := "incVI/ali_b", idx := some 10 }, phrase := "alínea “b” do inciso VI do caput do art. 150" },
  { citing := { art := BrLaw.Norms.Lei7689_1988.art4, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei5172_1966.art106, path := "", idx := none }, phrase := "arts. 106 e 110" },
  { citing := { art := BrLaw.Norms.Lei7689_1988.art4, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei5172_1966.art110, path := "", idx := none }, phrase := "arts. 106 e 110" },
  { citing := { art := BrLaw.Norms.Lei7689_1988.art5, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei7689_1988.art2, path := "par1", idx := some 0 }, phrase := "art. 2º, § 1º" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei7689_1988Refs
