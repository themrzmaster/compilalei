import BrLaw.Kernel.Basic
import BrLaw.Norms.DL37_1966
import BrLaw.Norms.Lei10485_2002
import BrLaw.Norms.Lei10637_2002
import BrLaw.Norms.Lei10833_2003
import BrLaw.Norms.Lei9440_1997
import BrLaw.Norms.Lei9532_1997

/-! Cross-references from Lei 9.440/1997, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei9440_1997Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei9440_1997.art1, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei9532_1997.art55, path := "", idx := none }, phrase := "art. 55" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art1, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei9532_1997.art55, path := "", idx := none }, phrase := "art. 55" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art1, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei9532_1997.art55, path := "", idx := none }, phrase := "art. 55" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art1, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei9440_1997.art1, path := "par1", idx := some 9 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art1, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei9532_1997.art55, path := "", idx := none }, phrase := "art. 55" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art1, path := "incIX", idx := some 8 }, target := { art := BrLaw.Norms.Lei9440_1997.art1, path := "par1", idx := some 9 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art1, path := "par2", idx := some 18 }, target := { art := BrLaw.Norms.DL37_1966.art17, path := "", idx := none }, phrase := "arts. 17 e 18" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art1, path := "par2", idx := some 18 }, target := { art := BrLaw.Norms.DL37_1966.art18, path := "", idx := none }, phrase := "arts. 17 e 18" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art1, path := "par7", idx := some 23 }, target := { art := BrLaw.Norms.DL37_1966.art11, path := "", idx := none }, phrase := "art. 11" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art1, path := "par7", idx := some 23 }, target := { art := BrLaw.Norms.Lei9440_1997.art1, path := "par3", idx := some 19 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art2, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9440_1997.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art3, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9440_1997.art2, path := "", idx := none }, phrase := "arts. 2º e 4º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art3, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9440_1997.art4, path := "", idx := none }, phrase := "arts. 2º e 4º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art4, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei9440_1997.art1, path := "par1", idx := some 9 }, phrase := "§ 1º do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art4, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei9440_1997.art1, path := "par1", idx := some 9 }, phrase := "§ 1º do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art4, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei9440_1997.art1, path := "par1", idx := some 9 }, phrase := "§ 1º do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art6, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9440_1997.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art7, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9440_1997.art1, path := "par1", idx := some 9 }, phrase := "§ 1º do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art8, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9440_1997.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art10, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9440_1997.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art11, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9440_1997.art1, path := "par1", idx := some 9 }, phrase := "§ 1º do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art11, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei9440_1997.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art11_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9440_1997.art1, path := "par1", idx := some 9 }, phrase := "§ 1º do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art11_A, path := "par2", idx := some 6 }, target := { art := BrLaw.Norms.Lei10637_2002.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art11_A, path := "par2", idx := some 6 }, target := { art := BrLaw.Norms.Lei10833_2003.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art11_B, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9440_1997.art1, path := "par1", idx := some 9 }, phrase := "§ 1º do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art11_B, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9440_1997.art12, path := "", idx := none }, phrase := "art. 12" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art11_B, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei10485_2002.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art11_B, path := "par3", idx := some 7 }, target := { art := BrLaw.Norms.Lei9440_1997.art11_A, path := "", idx := none }, phrase := "art. 11-A" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art11_B, path := "par5", idx := some 9 }, target := { art := BrLaw.Norms.Lei9440_1997.art1, path := "par1", idx := some 9 }, phrase := "§ 1º do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art11_B, path := "par5", idx := some 9 }, target := { art := BrLaw.Norms.Lei9440_1997.art11_B, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art11_B, path := "par6", idx := some 10 }, target := { art := BrLaw.Norms.Lei9440_1997.art11_B, path := "par2", idx := some 1 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art11_C, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9440_1997.art1, path := "par1", idx := some 9 }, phrase := "§ 1º do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art11_C, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9440_1997.art12, path := "", idx := none }, phrase := "art. 12" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art11_C, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9440_1997.art11_B, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 11-B" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art11_C, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9440_1997.art11_B, path := "par2", idx := some 1 }, phrase := "§ 2º do art. 11-B" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art11_C, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei10485_2002.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art11_C, path := "par5", idx := some 7 }, target := { art := BrLaw.Norms.Lei9440_1997.art11_C, path := "par1", idx := some 0 }, phrase := "§§ 1º e 4º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art11_C, path := "par5", idx := some 7 }, target := { art := BrLaw.Norms.Lei9440_1997.art11_C, path := "par4", idx := some 6 }, phrase := "§§ 1º e 4º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art11_C, path := "par6", idx := some 8 }, target := { art := BrLaw.Norms.Lei9440_1997.art11_C, path := "par5", idx := some 7 }, phrase := "§ 5º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art12, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei9440_1997.art1, path := "par1/ali_h", idx := some 17 }, phrase := "alínea h do § 1º do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art14, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9440_1997.art2, path := "", idx := none }, phrase := "arts. 2º e 7º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art14, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9440_1997.art7, path := "", idx := none }, phrase := "arts. 2º e 7º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art14, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei9440_1997.art1, path := "incI", idx := some 0 }, phrase := "inciso I do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art14, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei9440_1997.art2, path := "incII", idx := some 1 }, phrase := "inciso II do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art14, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei9440_1997.art1, path := "incI", idx := some 0 }, phrase := "inciso I do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art14, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei9440_1997.art2, path := "par1", idx := some 4 }, phrase := "§ 1º do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art14, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei9440_1997.art1, path := "incI", idx := some 0 }, phrase := "inciso I do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art14, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei9440_1997.art2, path := "par1", idx := some 4 }, phrase := "§ 1º do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art14, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei9440_1997.art1, path := "incII", idx := some 1 }, phrase := "inciso II do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art14, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei9440_1997.art2, path := "par1", idx := some 4 }, phrase := "§ 1º do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art14, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei9440_1997.art1, path := "incII", idx := some 1 }, phrase := "inciso II do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art14, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei9440_1997.art7, path := "", idx := none }, phrase := "caput do art. 7º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art14, path := "incVI", idx := some 5 }, target := { art := BrLaw.Norms.Lei9440_1997.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art14, path := "incVI", idx := some 5 }, target := { art := BrLaw.Norms.Lei9440_1997.art2, path := "incI", idx := some 0 }, phrase := "inciso I do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art14, path := "incVII", idx := some 6 }, target := { art := BrLaw.Norms.Lei9440_1997.art1, path := "incII", idx := some 1 }, phrase := "inciso II do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art14, path := "incVII", idx := some 6 }, target := { art := BrLaw.Norms.Lei9440_1997.art2, path := "incIV", idx := some 3 }, phrase := "inciso IV do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art16, path := "paru", idx := some 2 }, target := { art := BrLaw.Norms.Lei9440_1997.art1, path := "", idx := none }, phrase := "arts. 1º, 11, 11-A, 11-B e 11-C" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art16, path := "paru", idx := some 2 }, target := { art := BrLaw.Norms.Lei9440_1997.art11, path := "", idx := none }, phrase := "arts. 1º, 11, 11-A, 11-B e 11-C" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art16, path := "paru", idx := some 2 }, target := { art := BrLaw.Norms.Lei9440_1997.art11_A, path := "", idx := none }, phrase := "arts. 1º, 11, 11-A, 11-B e 11-C" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art16, path := "paru", idx := some 2 }, target := { art := BrLaw.Norms.Lei9440_1997.art11_B, path := "", idx := none }, phrase := "arts. 1º, 11, 11-A, 11-B e 11-C" },
  { citing := { art := BrLaw.Norms.Lei9440_1997.art16, path := "paru", idx := some 2 }, target := { art := BrLaw.Norms.Lei9440_1997.art11_C, path := "", idx := none }, phrase := "arts. 1º, 11, 11-A, 11-B e 11-C" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei9440_1997Refs
