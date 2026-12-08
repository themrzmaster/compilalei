import BrLaw.Kernel.Basic
import BrLaw.Norms.Lei10485_2002
import BrLaw.Norms.Lei10833_2003
import BrLaw.Norms.Lei10865_2004
import BrLaw.Norms.Lei11051_2004
import BrLaw.Norms.Lei5172_1966
import BrLaw.Norms.Lei9250_1995
import BrLaw.Norms.Lei9430_1996
import BrLaw.Norms.Lei9532_1997
import BrLaw.Norms.Lei9718_1998

/-! Cross-references from Lei 11.051/2004, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei11051_2004Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei11051_2004.art1, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei11051_2004.art1, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11051_2004.art1, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei11051_2004.art1, path := "par3", idx := some 2 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11051_2004.art1, path := "par5", idx := some 4 }, target := { art := BrLaw.Norms.Lei11051_2004.art1, path := "par1", idx := some 0 }, phrase := "§§ 1º e 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11051_2004.art1, path := "par5", idx := some 4 }, target := { art := BrLaw.Norms.Lei11051_2004.art1, path := "par3", idx := some 2 }, phrase := "§§ 1º e 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11051_2004.art1, path := "par7", idx := some 6 }, target := { art := BrLaw.Norms.Lei11051_2004.art1, path := "par6", idx := some 5 }, phrase := "§ 6º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11051_2004.art1, path := "par8", idx := some 7 }, target := { art := BrLaw.Norms.Lei11051_2004.art1, path := "par7", idx := some 6 }, phrase := "§ 7º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11051_2004.art2, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10865_2004.art15, path := "par4", idx := some 10 }, phrase := "§ 4º do art. 15" },
  { citing := { art := BrLaw.Norms.Lei11051_2004.art2, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11051_2004.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei11051_2004.art7, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10833_2003.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Lei11051_2004.art8, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10865_2004.art14, path := "", idx := none }, phrase := "arts. 14 e 14-A" },
  { citing := { art := BrLaw.Norms.Lei11051_2004.art8, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10865_2004.art14_A, path := "", idx := none }, phrase := "arts. 14 e 14-A" },
  { citing := { art := BrLaw.Norms.Lei11051_2004.art10, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei9718_1998.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Lei11051_2004.art10, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei10485_2002.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei11051_2004.art10, path := "incIII/ali_a", idx := some 3 }, target := { art := BrLaw.Norms.Lei10485_2002.art3, path := "incI", idx := some 0 }, phrase := "inciso I do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei11051_2004.art10, path := "incIII/ali_b", idx := some 4 }, target := { art := BrLaw.Norms.Lei10485_2002.art3, path := "incII", idx := some 3 }, phrase := "inciso II do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei11051_2004.art10, path := "incIV", idx := some 5 }, target := { art := BrLaw.Norms.Lei10485_2002.art5, path := "", idx := none }, phrase := "caput do art. 5º" },
  { citing := { art := BrLaw.Norms.Lei11051_2004.art10, path := "par1", idx := some 8 }, target := { art := BrLaw.Norms.Lei10865_2004.art23, path := "", idx := none }, phrase := "art. 23" },
  { citing := { art := BrLaw.Norms.Lei11051_2004.art13, path := "", idx := none }, target := { art := BrLaw.Norms.Lei5172_1966.art205, path := "", idx := none }, phrase := "art. 205" },
  { citing := { art := BrLaw.Norms.Lei11051_2004.art13, path := "par3", idx := some 4 }, target := { art := BrLaw.Norms.Lei11051_2004.art13, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11051_2004.art13, path := "par6", idx := some 7 }, target := { art := BrLaw.Norms.Lei11051_2004.art13, path := "par1/incII", idx := some 2 }, phrase := "inciso II do § 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11051_2004.art16, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei9430_1996.art74, path := "", idx := none }, phrase := "art. 74" },
  { citing := { art := BrLaw.Norms.Lei11051_2004.art16, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei11051_2004.art16, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11051_2004.art16, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei9250_1995.art39, path := "", idx := none }, phrase := "art. 39" },
  { citing := { art := BrLaw.Norms.Lei11051_2004.art16, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei9532_1997.art73, path := "", idx := none }, phrase := "art. 73" },
  { citing := { art := BrLaw.Norms.Lei11051_2004.art22, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11051_2004.art21, path := "", idx := none }, phrase := "art. 21" },
  { citing := { art := BrLaw.Norms.Lei11051_2004.art22, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei10865_2004.art42, path := "", idx := none }, phrase := "art. 42" },
  { citing := { art := BrLaw.Norms.Lei11051_2004.art22, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei11051_2004.art21, path := "", idx := none }, phrase := "art. 21" },
  { citing := { art := BrLaw.Norms.Lei11051_2004.art24, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11051_2004.art23, path := "", idx := none }, phrase := "art. 23" },
  { citing := { art := BrLaw.Norms.Lei11051_2004.art24, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10833_2003.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei11051_2004.art27, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11051_2004.art26, path := "", idx := none }, phrase := "art. 26" },
  { citing := { art := BrLaw.Norms.Lei11051_2004.art30_B, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11051_2004.art30_A, path := "", idx := none }, phrase := "art. 30-A" },
  { citing := { art := BrLaw.Norms.Lei11051_2004.art34, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei11051_2004.art7, path := "", idx := none }, phrase := "art. 7º" },
  { citing := { art := BrLaw.Norms.Lei11051_2004.art34, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei11051_2004.art9, path := "", idx := none }, phrase := "arts. 9º, 10 e 11" },
  { citing := { art := BrLaw.Norms.Lei11051_2004.art34, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei11051_2004.art10, path := "", idx := none }, phrase := "arts. 9º, 10 e 11" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei11051_2004Refs
