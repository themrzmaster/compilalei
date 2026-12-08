import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.LC101_2000
import BrLaw.Norms.LC192_2022
import BrLaw.Norms.Lei10637_2002
import BrLaw.Norms.Lei10833_2003
import BrLaw.Norms.Lei10865_2004
import BrLaw.Norms.Lei11033_2004
import BrLaw.Norms.Lei11945_2009
import BrLaw.Norms.Lei9718_1998

/-! Cross-references from LC 192/2022, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.LC192_2022Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.LC192_2022.art1, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art155, path := "par2/incXII/ali_h", idx := some 47 }, phrase := "alínea h do inciso XII do § 2º do art. 155" },
  { citing := { art := BrLaw.Norms.LC192_2022.art2, path := "par1", idx := some 3 }, target := { art := BrLaw.Norms.LC192_2022.art2, path := "incI", idx := some 0 }, phrase := "incisos I e II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.LC192_2022.art2, path := "par1", idx := some 3 }, target := { art := BrLaw.Norms.LC192_2022.art2, path := "incII", idx := some 1 }, phrase := "incisos I e II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.LC192_2022.art2, path := "par2", idx := some 4 }, target := { art := BrLaw.Norms.LC192_2022.art2, path := "par3", idx := some 8 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.LC192_2022.art2, path := "par3", idx := some 8 }, target := { art := BrLaw.Norms.LC192_2022.art2, path := "par2", idx := some 4 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.LC192_2022.art3, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.CF88.art155, path := "par2/incX/ali_b", idx := some 35 }, phrase := "alínea b do inciso X do § 2º do art. 155" },
  { citing := { art := BrLaw.Norms.LC192_2022.art3, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.CF88.art155, path := "par2/incXII/ali_g", idx := some 46 }, phrase := "alínea g do inciso XII do § 2º do art. 155" },
  { citing := { art := BrLaw.Norms.LC192_2022.art3, path := "incV/ali_b", idx := some 6 }, target := { art := BrLaw.Norms.CF88.art155, path := "par4", idx := some 50 }, phrase := "§ 4º do art. 155" },
  { citing := { art := BrLaw.Norms.LC192_2022.art3, path := "incV/ali_c", idx := some 7 }, target := { art := BrLaw.Norms.CF88.art150, path := "incIII/ali_c", idx := some 5 }, phrase := "alínea c do inciso III do caput do art. 150" },
  { citing := { art := BrLaw.Norms.LC192_2022.art5, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.LC192_2022.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.LC192_2022.art5, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.LC192_2022.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.LC192_2022.art5, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.LC192_2022.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.LC192_2022.art6, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art155, path := "par2/incXII/ali_g", idx := some 46 }, phrase := "alínea g do inciso XII do § 2º do art. 155" },
  { citing := { art := BrLaw.Norms.LC192_2022.art6, path := "par1/incI", idx := some 1 }, target := { art := BrLaw.Norms.LC192_2022.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.LC192_2022.art6, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.LC192_2022.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.LC192_2022.art8, path := "", idx := none }, target := { art := BrLaw.Norms.LC101_2000.art14, path := "par2", idx := some 4 }, phrase := "§ 2º do art. 14" },
  { citing := { art := BrLaw.Norms.LC192_2022.art8, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art155, path := "incII", idx := some 1 }, phrase := "inciso II do caput do art. 155" },
  { citing := { art := BrLaw.Norms.LC192_2022.art8, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art177, path := "par4", idx := some 11 }, phrase := "§ 4º do art. 177" },
  { citing := { art := BrLaw.Norms.LC192_2022.art8, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art195, path := "incIV", idx := some 6 }, phrase := "inciso IV do caput do art. 195" },
  { citing := { art := BrLaw.Norms.LC192_2022.art8, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art239, path := "", idx := none }, phrase := "art. 239" },
  { citing := { art := BrLaw.Norms.LC192_2022.art9, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9718_1998.art4, path := "", idx := none }, phrase := "caput do art. 4º" },
  { citing := { art := BrLaw.Norms.LC192_2022.art9, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10865_2004.art23, path := "", idx := none }, phrase := "caput do art. 23" },
  { citing := { art := BrLaw.Norms.LC192_2022.art9, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei10865_2004.art8, path := "par8", idx := some 22 }, phrase := "§ 8º do art. 8º" },
  { citing := { art := BrLaw.Norms.LC192_2022.art9, path := "par2/incI", idx := some 2 }, target := { art := BrLaw.Norms.Lei10637_2002.art3, path := "incI/ali_b", idx := some 2 }, phrase := "alínea b do inciso I do art. 3º" },
  { citing := { art := BrLaw.Norms.LC192_2022.art9, path := "par2/incI", idx := some 2 }, target := { art := BrLaw.Norms.Lei10637_2002.art3, path := "par2/incII", idx := some 20 }, phrase := "inciso II do § 2º do art. 3º" },
  { citing := { art := BrLaw.Norms.LC192_2022.art9, path := "par2/incI", idx := some 2 }, target := { art := BrLaw.Norms.Lei10833_2003.art3, path := "incI/ali_b", idx := some 2 }, phrase := "alínea b do inciso I do art. 3º" },
  { citing := { art := BrLaw.Norms.LC192_2022.art9, path := "par2/incI", idx := some 2 }, target := { art := BrLaw.Norms.Lei10833_2003.art3, path := "par2/incII", idx := some 20 }, phrase := "inciso II do § 2º do art. 3º" },
  { citing := { art := BrLaw.Norms.LC192_2022.art9, path := "par2/incII", idx := some 3 }, target := { art := BrLaw.Norms.Lei10637_2002.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.LC192_2022.art9, path := "par2/incII", idx := some 3 }, target := { art := BrLaw.Norms.Lei10833_2003.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.LC192_2022.art9, path := "par2/incII", idx := some 3 }, target := { art := BrLaw.Norms.Lei11033_2004.art17, path := "", idx := none }, phrase := "art. 17" },
  { citing := { art := BrLaw.Norms.LC192_2022.art9, path := "par2/incII", idx := some 3 }, target := { art := BrLaw.Norms.LC192_2022.art9, path := "par2/incI", idx := some 2 }, phrase := "inciso I deste parágrafo" },
  { citing := { art := BrLaw.Norms.LC192_2022.art9, path := "par3", idx := some 4 }, target := { art := BrLaw.Norms.Lei10637_2002.art3, path := "incII", idx := some 3 }, phrase := "inciso II do caput do art. 3º" },
  { citing := { art := BrLaw.Norms.LC192_2022.art9, path := "par3", idx := some 4 }, target := { art := BrLaw.Norms.Lei10833_2003.art3, path := "incII", idx := some 3 }, phrase := "inciso II do caput do art. 3º" },
  { citing := { art := BrLaw.Norms.LC192_2022.art9, path := "par4", idx := some 5 }, target := { art := BrLaw.Norms.Lei10637_2002.art2, path := "", idx := none }, phrase := "caput do art. 2º" },
  { citing := { art := BrLaw.Norms.LC192_2022.art9, path := "par4", idx := some 5 }, target := { art := BrLaw.Norms.Lei10833_2003.art2, path := "", idx := none }, phrase := "caput do art. 2º" },
  { citing := { art := BrLaw.Norms.LC192_2022.art9, path := "par4", idx := some 5 }, target := { art := BrLaw.Norms.LC192_2022.art9, path := "par3", idx := some 4 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.LC192_2022.art9, path := "par5", idx := some 6 }, target := { art := BrLaw.Norms.LC192_2022.art9, path := "par3", idx := some 4 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.LC192_2022.art9, path := "par5/incI", idx := some 7 }, target := { art := BrLaw.Norms.Lei10637_2002.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.LC192_2022.art9, path := "par5/incI", idx := some 7 }, target := { art := BrLaw.Norms.Lei10833_2003.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.LC192_2022.art9, path := "par5/incI", idx := some 7 }, target := { art := BrLaw.Norms.Lei10637_2002.art3, path := "par8", idx := some 30 }, phrase := "§ 8º do art. 3º" },
  { citing := { art := BrLaw.Norms.LC192_2022.art9, path := "par5/incI", idx := some 7 }, target := { art := BrLaw.Norms.Lei10833_2003.art3, path := "par8", idx := some 30 }, phrase := "§ 8º do art. 3º" },
  { citing := { art := BrLaw.Norms.LC192_2022.art9, path := "par5/incI", idx := some 7 }, target := { art := BrLaw.Norms.LC192_2022.art6, path := "par3", idx := some 4 }, phrase := "§ 3º do art. 6º" },
  { citing := { art := BrLaw.Norms.LC192_2022.art9, path := "par6", idx := some 9 }, target := { art := BrLaw.Norms.LC192_2022.art9, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.LC192_2022.art9, path := "par7", idx := some 10 }, target := { art := BrLaw.Norms.LC192_2022.art9, path := "par6", idx := some 9 }, phrase := "§ 6º deste artigo" },
  { citing := { art := BrLaw.Norms.LC192_2022.art9, path := "par8", idx := some 11 }, target := { art := BrLaw.Norms.Lei11945_2009.art22, path := "", idx := none }, phrase := "art. 22" },
  { citing := { art := BrLaw.Norms.LC192_2022.art9, path := "par8", idx := some 11 }, target := { art := BrLaw.Norms.LC192_2022.art9, path := "par6", idx := some 9 }, phrase := "§§ 6º e 7º deste artigo" },
  { citing := { art := BrLaw.Norms.LC192_2022.art9, path := "par8", idx := some 11 }, target := { art := BrLaw.Norms.LC192_2022.art9, path := "par7", idx := some 10 }, phrase := "§§ 6º e 7º deste artigo" },
  { citing := { art := BrLaw.Norms.LC192_2022.art9, path := "par9", idx := some 12 }, target := { art := BrLaw.Norms.LC192_2022.art9, path := "par6", idx := some 9 }, phrase := "§§ 6º, 7º e 8º deste artigo" },
  { citing := { art := BrLaw.Norms.LC192_2022.art9, path := "par9", idx := some 12 }, target := { art := BrLaw.Norms.LC192_2022.art9, path := "par7", idx := some 10 }, phrase := "§§ 6º, 7º e 8º deste artigo" },
  { citing := { art := BrLaw.Norms.LC192_2022.art9, path := "par9", idx := some 12 }, target := { art := BrLaw.Norms.LC192_2022.art9, path := "par8", idx := some 11 }, phrase := "§§ 6º, 7º e 8º deste artigo" },
  { citing := { art := BrLaw.Norms.LC192_2022.art9_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9718_1998.art4, path := "incI", idx := some 0 }, phrase := "inciso I do caput do art. 4º" },
  { citing := { art := BrLaw.Norms.LC192_2022.art9_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10865_2004.art23, path := "incI", idx := some 0 }, phrase := "inciso I do caput do art. 23" },
  { citing := { art := BrLaw.Norms.LC192_2022.art9_A, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei10865_2004.art8, path := "par8", idx := some 22 }, phrase := "§ 8º do art. 8º" },
  { citing := { art := BrLaw.Norms.LC192_2022.art9_B, path := "", idx := none }, target := { art := BrLaw.Norms.LC192_2022.art9, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 9º" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.LC192_2022Refs
