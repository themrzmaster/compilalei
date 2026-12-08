import BrLaw.Kernel.Basic
import BrLaw.Norms.DL37_1966
import BrLaw.Norms.Lei10833_2003
import BrLaw.Norms.Lei11196_2005
import BrLaw.Norms.Lei11508_2007
import BrLaw.Norms.Lei9430_1996

/-! Cross-references from Lei 11.508/2007, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei11508_2007Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei11508_2007.art2, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11508_2007.art2, path := "par6", idx := some 23 }, phrase := "§ 6º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art2, path := "par4-B", idx := some 18 }, target := { art := BrLaw.Norms.Lei11508_2007.art2, path := "par4-A/incII", idx := some 15 }, phrase := "inciso II do § 4º-A deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art2, path := "par4-C", idx := some 19 }, target := { art := BrLaw.Norms.Lei11508_2007.art2, path := "par4-B", idx := some 18 }, phrase := "§ 4º-B deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art2, path := "par4-D", idx := some 20 }, target := { art := BrLaw.Norms.Lei11508_2007.art2, path := "par4-C", idx := some 19 }, phrase := "§ 4º-C deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art2, path := "par4-D", idx := some 20 }, target := { art := BrLaw.Norms.Lei11508_2007.art2, path := "par4-A/incII", idx := some 15 }, phrase := "inciso II do § 4º-A deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art2, path := "par4-E", idx := some 21 }, target := { art := BrLaw.Norms.Lei11508_2007.art2, path := "par4-B", idx := some 18 }, phrase := "§ 4º-B deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art2, path := "par6", idx := some 23 }, target := { art := BrLaw.Norms.Lei11508_2007.art2, path := "par5", idx := some 22 }, phrase := "§ 5º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art2_A, path := "par2/incI", idx := some 2 }, target := { art := BrLaw.Norms.Lei11508_2007.art4, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 4º" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art3, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei11508_2007.art2, path := "par5", idx := some 22 }, phrase := "§ 5º do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art3, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei11508_2007.art2, path := "par4-A/incII", idx := some 15 }, phrase := "inciso II do § 4º-A do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art3, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei11508_2007.art25, path := "", idx := none }, phrase := "caput do art. 25" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art3, path := "incVII", idx := some 6 }, target := { art := BrLaw.Norms.Lei11508_2007.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art3, path := "incVII", idx := some 6 }, target := { art := BrLaw.Norms.Lei11508_2007.art25, path := "", idx := none }, phrase := "caput do art. 25" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art3, path := "par5", idx := some 18 }, target := { art := BrLaw.Norms.Lei11508_2007.art3, path := "par4", idx := some 15 }, phrase := "§ 4º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art3, path := "par7", idx := some 20 }, target := { art := BrLaw.Norms.Lei11508_2007.art3, path := "par3", idx := some 14 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art4, path := "par2/incI", idx := some 2 }, target := { art := BrLaw.Norms.Lei11508_2007.art6_A, path := "", idx := none }, phrase := "art. 6º-A" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art4, path := "par3", idx := some 4 }, target := { art := BrLaw.Norms.Lei11508_2007.art4, path := "par2/incII", idx := some 3 }, phrase := "inciso II do § 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art6_A, path := "par4", idx := some 10 }, target := { art := BrLaw.Norms.Lei11508_2007.art6_A, path := "par2", idx := some 8 }, phrase := "§§ 2º e 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art6_A, path := "par4", idx := some 10 }, target := { art := BrLaw.Norms.Lei11508_2007.art6_A, path := "par3", idx := some 9 }, phrase := "§§ 2º e 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art6_A, path := "par4", idx := some 10 }, target := { art := BrLaw.Norms.Lei11508_2007.art6_A, path := "par7", idx := some 15 }, phrase := "§ 7º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art6_A, path := "par7", idx := some 15 }, target := { art := BrLaw.Norms.Lei11508_2007.art6_A, path := "par4", idx := some 10 }, phrase := "§ 4º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art6_A, path := "par9", idx := some 19 }, target := { art := BrLaw.Norms.Lei9430_1996.art44, path := "", idx := none }, phrase := "art. 44" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art6_A, path := "par9", idx := some 19 }, target := { art := BrLaw.Norms.Lei11508_2007.art6_A, path := "par4", idx := some 10 }, phrase := "§ 4º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art6_B, path := "par1", idx := some 7 }, target := { art := BrLaw.Norms.Lei11508_2007.art6_C, path := "", idx := none }, phrase := "art. 6º-C" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art6_B, path := "par3/incIV", idx := some 15 }, target := { art := BrLaw.Norms.Lei11508_2007.art6_C, path := "", idx := none }, phrase := "art. 6º-C" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art6_C, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei11508_2007.art6_B, path := "", idx := none }, phrase := "caput do art. 6º-B" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art6_C, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei11508_2007.art6_B, path := "", idx := none }, phrase := "caput do art. 6º-B" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art6_C, path := "par1", idx := some 3 }, target := { art := BrLaw.Norms.Lei9430_1996.art44, path := "", idx := none }, phrase := "art. 44" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art6_C, path := "par1", idx := some 3 }, target := { art := BrLaw.Norms.Lei11508_2007.art6_C, path := "incI", idx := some 0 }, phrase := "incisos I, II e III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art6_C, path := "par1", idx := some 3 }, target := { art := BrLaw.Norms.Lei11508_2007.art6_C, path := "incII", idx := some 1 }, phrase := "incisos I, II e III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art6_C, path := "par1", idx := some 3 }, target := { art := BrLaw.Norms.Lei11508_2007.art6_C, path := "incIII", idx := some 2 }, phrase := "incisos I, II e III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art6_F, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11508_2007.art6_A, path := "", idx := none }, phrase := "arts. 6º-A e 6º-B" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art6_F, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11508_2007.art6_B, path := "", idx := none }, phrase := "arts. 6º-A e 6º-B" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art6_G, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11508_2007.art6_D, path := "", idx := none }, phrase := "art. 6º-D" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art6_G, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11508_2007.art21_A, path := "", idx := none }, phrase := "art. 21-A" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art12, path := "par3", idx := some 7 }, target := { art := BrLaw.Norms.DL37_1966.art17, path := "", idx := none }, phrase := "art. 17" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art12, path := "par3", idx := some 7 }, target := { art := BrLaw.Norms.Lei11508_2007.art6_A, path := "", idx := none }, phrase := "arts. 6º-A e 6º-B" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art12, path := "par3", idx := some 7 }, target := { art := BrLaw.Norms.Lei11508_2007.art6_B, path := "", idx := none }, phrase := "arts. 6º-A e 6º-B" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art12, path := "par4", idx := some 8 }, target := { art := BrLaw.Norms.Lei11508_2007.art6_A, path := "par3", idx := some 9 }, phrase := "§ 3º do art. 6º-A" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art12, path := "par4", idx := some 8 }, target := { art := BrLaw.Norms.Lei11508_2007.art12, path := "par3", idx := some 7 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art18_B, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei11196_2005.art17, path := "", idx := none }, phrase := "arts. 17 a 26" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art18_B, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei11196_2005.art18, path := "", idx := none }, phrase := "arts. 17 a 26" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art18_B, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei11196_2005.art19, path := "", idx := none }, phrase := "arts. 17 a 26" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art18_B, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei11196_2005.art20, path := "", idx := none }, phrase := "arts. 17 a 26" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art18_B, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei11196_2005.art21, path := "", idx := none }, phrase := "arts. 17 a 26" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art18_B, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei11196_2005.art22, path := "", idx := none }, phrase := "arts. 17 a 26" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art18_B, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei11196_2005.art23, path := "", idx := none }, phrase := "arts. 17 a 26" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art18_B, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei11196_2005.art24, path := "", idx := none }, phrase := "arts. 17 a 26" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art18_B, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei11196_2005.art25, path := "", idx := none }, phrase := "arts. 17 a 26" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art18_B, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei11196_2005.art26, path := "", idx := none }, phrase := "arts. 17 a 26" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art21_A, path := "par1", idx := some 2 }, target := { art := BrLaw.Norms.Lei11508_2007.art21_A, path := "incI", idx := some 0 }, phrase := "inciso I do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art21_A, path := "par3", idx := some 14 }, target := { art := BrLaw.Norms.Lei11508_2007.art21_A, path := "par2", idx := some 3 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art21_A, path := "par5", idx := some 16 }, target := { art := BrLaw.Norms.Lei11508_2007.art21_A, path := "incI", idx := some 0 }, phrase := "inciso I do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art21_B, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11508_2007.art21_A, path := "", idx := none }, phrase := "art. 21-A" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art21_C, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11508_2007.art21_A, path := "", idx := none }, phrase := "arts. 21-A e 21-B" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art21_C, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11508_2007.art21_B, path := "", idx := none }, phrase := "arts. 21-A e 21-B" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art21_C, path := "par1", idx := some 3 }, target := { art := BrLaw.Norms.Lei11508_2007.art21_C, path := "incIII", idx := some 2 }, phrase := "inciso III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art21_C, path := "par2", idx := some 4 }, target := { art := BrLaw.Norms.Lei11508_2007.art21_C, path := "par1", idx := some 3 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art21_C, path := "par5", idx := some 7 }, target := { art := BrLaw.Norms.Lei11508_2007.art21_C, path := "par1", idx := some 3 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11508_2007.art22, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10833_2003.art76, path := "", idx := none }, phrase := "art. 76" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei11508_2007Refs
