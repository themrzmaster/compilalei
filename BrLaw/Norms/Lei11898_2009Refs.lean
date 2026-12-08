import BrLaw.Kernel.Basic
import BrLaw.Norms.DL37_1966
import BrLaw.Norms.LC123_2006
import BrLaw.Norms.Lei10833_2003
import BrLaw.Norms.Lei11898_2009

/-! Cross-references from Lei 11.898/2009, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei11898_2009Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei11898_2009.art2, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11898_2009.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei11898_2009.art2, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11898_2009.art7, path := "", idx := none }, phrase := "art. 7º" },
  { citing := { art := BrLaw.Norms.Lei11898_2009.art3, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11898_2009.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei11898_2009.art4, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei11898_2009.art2, path := "", idx := none }, phrase := "caput do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei11898_2009.art5, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11898_2009.art3, path := "", idx := none }, phrase := "arts. 3º e 4º" },
  { citing := { art := BrLaw.Norms.Lei11898_2009.art5, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11898_2009.art4, path := "", idx := none }, phrase := "arts. 3º e 4º" },
  { citing := { art := BrLaw.Norms.Lei11898_2009.art5, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Lei11898_2009.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei11898_2009.art5, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Lei11898_2009.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Lei11898_2009.art6, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11898_2009.art5, path := "", idx := none }, phrase := "art. 5º" },
  { citing := { art := BrLaw.Norms.Lei11898_2009.art7, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11898_2009.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei11898_2009.art7, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.LC123_2006.art56, path := "", idx := none }, phrase := "art. 56" },
  { citing := { art := BrLaw.Norms.Lei11898_2009.art7, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei11898_2009.art7, path := "par2", idx := some 1 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11898_2009.art8, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11898_2009.art3, path := "", idx := none }, phrase := "caput do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei11898_2009.art8, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei11898_2009.art8, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11898_2009.art9, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11898_2009.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei11898_2009.art10, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11898_2009.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei11898_2009.art10, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11898_2009.art9, path := "par3", idx := some 6 }, phrase := "§ 3º do art. 9º" },
  { citing := { art := BrLaw.Norms.Lei11898_2009.art10, path := "par2", idx := some 5 }, target := { art := BrLaw.Norms.Lei11898_2009.art10, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11898_2009.art11, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11898_2009.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei11898_2009.art12, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11898_2009.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei11898_2009.art12, path := "par1", idx := some 9 }, target := { art := BrLaw.Norms.Lei10833_2003.art76, path := "", idx := none }, phrase := "art. 76" },
  { citing := { art := BrLaw.Norms.Lei11898_2009.art12, path := "par2", idx := some 10 }, target := { art := BrLaw.Norms.Lei11898_2009.art12, path := "incII", idx := some 4 }, phrase := "inciso II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11898_2009.art12, path := "par3", idx := some 11 }, target := { art := BrLaw.Norms.Lei10833_2003.art76, path := "", idx := none }, phrase := "art. 76" },
  { citing := { art := BrLaw.Norms.Lei11898_2009.art13, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11898_2009.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei11898_2009.art14, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11898_2009.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei11898_2009.art14, path := "paru", idx := some 2 }, target := { art := BrLaw.Norms.DL37_1966.art105, path := "incXII", idx := some 11 }, phrase := "inciso XII do caput do art. 105" },
  { citing := { art := BrLaw.Norms.Lei11898_2009.art14, path := "paru", idx := some 2 }, target := { art := BrLaw.Norms.Lei11898_2009.art14, path := "incI", idx := some 0 }, phrase := "inciso I do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11898_2009.art15, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11898_2009.art13, path := "", idx := none }, phrase := "arts. 13 e 14" },
  { citing := { art := BrLaw.Norms.Lei11898_2009.art15, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11898_2009.art14, path := "", idx := none }, phrase := "arts. 13 e 14" },
  { citing := { art := BrLaw.Norms.Lei11898_2009.art18, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11898_2009.art12, path := "par2", idx := some 10 }, phrase := "§ 2º do art. 12" },
  { citing := { art := BrLaw.Norms.Lei11898_2009.art26, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei11898_2009.art26, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11898_2009.art27, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11898_2009.art26, path := "", idx := none }, phrase := "art. 26" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei11898_2009Refs
