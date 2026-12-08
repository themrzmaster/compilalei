import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.Lei9249_1995
import BrLaw.Norms.Lei9250_1995
import BrLaw.Norms.Lei9430_1996
import BrLaw.Norms.Lei9440_1997
import BrLaw.Norms.Lei9532_1997

/-! Cross-references from Lei 9.532/1997, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei9532_1997Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei9532_1997.art3, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9440_1997.art1, path := "incVIII", idx := some 7 }, phrase := "inciso VIII do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art5, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9249_1995.art3, path := "par4", idx := some 3 }, phrase := "§ 4º do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art6, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9249_1995.art3, path := "par4", idx := some 3 }, phrase := "§ 4º do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art11, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9250_1995.art8, path := "incII/ali_e", idx := some 25 }, phrase := "alínea e do inciso II do art. 8º" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art11, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei9250_1995.art33, path := "", idx := none }, phrase := "art. 33" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art11, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei9249_1995.art13, path := "incV", idx := some 4 }, phrase := "inciso V do art. 13" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art11, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei9532_1997.art11, path := "par2", idx := some 1 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art11, path := "par6", idx := some 5 }, target := { art := BrLaw.Norms.Lei9250_1995.art4, path := "incVII", idx := some 24 }, phrase := "inciso VII do art. 4º" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art11, path := "par6", idx := some 5 }, target := { art := BrLaw.Norms.Lei9250_1995.art8, path := "incII/ali_i", idx := some 29 }, phrase := "alínea i do inciso II do art. 8º" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art12, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art150, path := "incVI", idx := some 8 }, phrase := "art. 150, inciso VI" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art15, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei9532_1997.art12, path := "par2", idx := some 1 }, phrase := "art. 12, § 2º" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art16, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9249_1995.art23, path := "", idx := none }, phrase := "art. 23" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art17, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei9249_1995.art17, path := "incI", idx := some 0 }, phrase := "inciso I do art. 17" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art21, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9250_1995.art3, path := "", idx := none }, phrase := "arts. 3º e 11" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art22, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9250_1995.art12, path := "", idx := none }, phrase := "art. 12" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art23, path := "par2/incI", idx := some 2 }, target := { art := BrLaw.Norms.Lei9250_1995.art7, path := "par4", idx := some 3 }, phrase := "art. 7º, § 4º" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art24, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9249_1995.art17, path := "", idx := none }, phrase := "art. 17" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art27, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9249_1995.art30, path := "", idx := none }, phrase := "art. 30" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art39, path := "par5/ali_b", idx := some 11 }, target := { art := BrLaw.Norms.Lei9430_1996.art61, path := "", idx := none }, phrase := "art. 61" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art40, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art150, path := "incVI/ali_d", idx := some 12 }, phrase := "alínea d do inciso VI do art. 150" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art45, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9532_1997.art46, path := "", idx := none }, phrase := "arts. 46 a 54" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art45, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9532_1997.art47, path := "", idx := none }, phrase := "arts. 46 a 54" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art45, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9532_1997.art48, path := "", idx := none }, phrase := "arts. 46 a 54" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art45, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9532_1997.art49, path := "", idx := none }, phrase := "arts. 46 a 54" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art45, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9532_1997.art50, path := "", idx := none }, phrase := "arts. 46 a 54" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art45, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9532_1997.art51, path := "", idx := none }, phrase := "arts. 46 a 54" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art45, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9532_1997.art52, path := "", idx := none }, phrase := "arts. 46 a 54" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art45, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9532_1997.art53, path := "", idx := none }, phrase := "arts. 46 a 54" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art45, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9532_1997.art54, path := "", idx := none }, phrase := "arts. 46 a 54" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art51, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9532_1997.art49, path := "par6", idx := some 7 }, phrase := "§ 6º do art. 49" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art55, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9440_1997.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art58, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9249_1995.art15, path := "par1/incIII/ali_d", idx := some 9 }, phrase := "alínea \"d\" do inciso III do § 1º do art. 15" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art63, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9532_1997.art61, path := "", idx := none }, phrase := "arts. 61 e 62" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art63, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9532_1997.art62, path := "", idx := none }, phrase := "arts. 61 e 62" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art64, path := "par10", idx := some 12 }, target := { art := BrLaw.Norms.Lei9532_1997.art64, path := "par7", idx := some 9 }, phrase := "§ 7º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art64, path := "par11", idx := some 13 }, target := { art := BrLaw.Norms.Lei9532_1997.art64, path := "par3", idx := some 2 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art64, path := "par12", idx := some 14 }, target := { art := BrLaw.Norms.Lei9532_1997.art64, path := "par2", idx := some 1 }, phrase := "§ 2º do art. 64" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art64_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9532_1997.art64, path := "", idx := none }, phrase := "art. 64" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art73, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9250_1995.art39, path := "par4", idx := some 3 }, phrase := "§ 4º do art. 39" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art76, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9532_1997.art43, path := "", idx := none }, phrase := "arts. 43, 55 e 56" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art76, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9532_1997.art55, path := "", idx := none }, phrase := "arts. 43, 55 e 56" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art76, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9532_1997.art56, path := "", idx := none }, phrase := "arts. 43, 55 e 56" },
  { citing := { art := BrLaw.Norms.Lei9532_1997.art76, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei9532_1997.art55, path := "", idx := none }, phrase := "art. 55" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei9532_1997Refs
