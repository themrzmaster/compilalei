import BrLaw.Kernel.Basic
import BrLaw.Norms.Lei10485_2002
import BrLaw.Norms.Lei9826_1999

/-! Cross-references from Lei 10.485/2002, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei10485_2002Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei10485_2002.art2, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei10485_2002.art1, path := "par2", idx := some 1 }, phrase := "§ 2º do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei10485_2002.art3, path := "incI/ali_a", idx := some 1 }, target := { art := BrLaw.Norms.Lei10485_2002.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei10485_2002.art3, path := "par2/incII", idx := some 7 }, target := { art := BrLaw.Norms.Lei10485_2002.art1, path := "", idx := none }, phrase := "caput do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei10485_2002.art3, path := "par3/incI", idx := some 9 }, target := { art := BrLaw.Norms.Lei10485_2002.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei10485_2002.art3, path := "par3/incII", idx := some 10 }, target := { art := BrLaw.Norms.Lei10485_2002.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei10485_2002.art3, path := "par4", idx := some 11 }, target := { art := BrLaw.Norms.Lei10485_2002.art3, path := "par3", idx := some 8 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10485_2002.art3, path := "par6", idx := some 13 }, target := { art := BrLaw.Norms.Lei10485_2002.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei10485_2002.art3, path := "par6", idx := some 13 }, target := { art := BrLaw.Norms.Lei10485_2002.art3, path := "incII", idx := some 3 }, phrase := "inciso II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10485_2002.art3, path := "par7", idx := some 14 }, target := { art := BrLaw.Norms.Lei10485_2002.art3, path := "par3", idx := some 8 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10485_2002.art4, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei9826_1999.art5, path := "par2/incI", idx := some 2 }, phrase := "inciso I do § 2º do art. 5º" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei10485_2002Refs
