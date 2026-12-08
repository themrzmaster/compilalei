import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.DL37_1966
import BrLaw.Norms.LC101_2000
import BrLaw.Norms.Lei10637_2002
import BrLaw.Norms.Lei10833_2003
import BrLaw.Norms.Lei10865_2004
import BrLaw.Norms.Lei11196_2005
import BrLaw.Norms.Lei11945_2009
import BrLaw.Norms.Lei8036_1990
import BrLaw.Norms.Lei9430_1996
import BrLaw.Norms.Lei9504_1997
import BrLaw.Norms.Lei9718_1998

/-! Cross-references from Lei 11.945/2009, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei11945_2009Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei11945_2009.art1, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.CF88.art150, path := "incVI/ali_d", idx := some 12 }, phrase := "alínea d do inciso VI do art. 150" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art1, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.CF88.art150, path := "incVI/ali_d", idx := some 12 }, phrase := "alínea d do inciso VI do art. 150" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art1, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Lei10637_2002.art2, path := "par2", idx := some 12 }, phrase := "§ 2º do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art1, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Lei10833_2003.art2, path := "par2", idx := some 12 }, phrase := "§ 2º do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art1, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Lei10833_2003.art3, path := "par15", idx := some 39 }, phrase := "§ 15 do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art1, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Lei10865_2004.art8, path := "par10", idx := some 29 }, phrase := "§ 10 do art. 8º" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art1, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Lei11945_2009.art1, path := "par1", idx := some 2 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art1, path := "par4", idx := some 7 }, target := { art := BrLaw.Norms.Lei11945_2009.art1, path := "par3/incII", idx := some 6 }, phrase := "inciso II do § 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art1, path := "par4/incII", idx := some 9 }, target := { art := BrLaw.Norms.Lei11945_2009.art1, path := "incI", idx := some 0 }, phrase := "inciso I deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art1, path := "par5", idx := some 10 }, target := { art := BrLaw.Norms.Lei11945_2009.art1, path := "par4/incII", idx := some 9 }, phrase := "inciso II do § 4º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art2, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11945_2009.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art2, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei11945_2009.art1, path := "par3/incII", idx := some 6 }, phrase := "inciso II do § 3º do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art2, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei11945_2009.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art2, path := "par2", idx := some 6 }, target := { art := BrLaw.Norms.Lei11945_2009.art2, path := "par1", idx := some 5 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art7, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art195, path := "par3", idx := some 10 }, phrase := "§ 3º do art. 195" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art7, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8036_1990.art27, path := "", idx := none }, phrase := "art. 27" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art8, path := "par1/incII", idx := some 4 }, target := { art := BrLaw.Norms.LC101_2000.art51, path := "", idx := none }, phrase := "arts. 51, 52 e 54" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art8, path := "par1/incII", idx := some 4 }, target := { art := BrLaw.Norms.LC101_2000.art52, path := "", idx := none }, phrase := "arts. 51, 52 e 54" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art8, path := "par1/incII", idx := some 4 }, target := { art := BrLaw.Norms.LC101_2000.art54, path := "", idx := none }, phrase := "arts. 51, 52 e 54" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art9, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11945_2009.art8, path := "", idx := none }, phrase := "art. 8º" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art10, path := "", idx := none }, target := { art := BrLaw.Norms.LC101_2000.art25, path := "", idx := none }, phrase := "art. 25" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art11, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11945_2009.art10, path := "", idx := none }, phrase := "art. 10" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art11, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9504_1997.art73, path := "incVI/ali_a", idx := some 11 }, phrase := "alínea a do inciso VI do art. 73" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art12, path := "par1/incII", idx := some 2 }, target := { art := BrLaw.Norms.Lei10637_2002.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art12, path := "par1/incII", idx := some 2 }, target := { art := BrLaw.Norms.Lei10833_2003.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art12, path := "par1/incII", idx := some 2 }, target := { art := BrLaw.Norms.Lei10865_2004.art15, path := "", idx := none }, phrase := "art. 15" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art12_A, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.DL37_1966.art89, path := "", idx := none }, phrase := "art. 89" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art12_A, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei11945_2009.art12, path := "", idx := none }, phrase := "art. 12" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art12_A, path := "par7", idx := some 27 }, target := { art := BrLaw.Norms.Lei11945_2009.art12_A, path := "par6", idx := some 26 }, phrase := "§ 6º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art12_A, path := "par9", idx := some 31 }, target := { art := BrLaw.Norms.Lei9430_1996.art44, path := "", idx := none }, phrase := "art. 44" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art12_A, path := "par9", idx := some 31 }, target := { art := BrLaw.Norms.Lei11945_2009.art12_A, path := "par8", idx := some 28 }, phrase := "§ 8º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art14, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11945_2009.art12, path := "", idx := none }, phrase := "art. 12" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incI/ali_a", idx := some 1 }, target := { art := BrLaw.Norms.Lei11945_2009.art4, path := "", idx := none }, phrase := "arts. 4º a 6º" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incI/ali_a", idx := some 1 }, target := { art := BrLaw.Norms.Lei11945_2009.art5, path := "", idx := none }, phrase := "arts. 4º a 6º" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incI/ali_a", idx := some 1 }, target := { art := BrLaw.Norms.Lei11945_2009.art6, path := "", idx := none }, phrase := "arts. 4º a 6º" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incI/ali_b", idx := some 2 }, target := { art := BrLaw.Norms.Lei9718_1998.art15, path := "", idx := none }, phrase := "art. 15" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incI/ali_c", idx := some 3 }, target := { art := BrLaw.Norms.Lei10637_2002.art16, path := "", idx := none }, phrase := "art. 16" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incI/ali_c", idx := some 3 }, target := { art := BrLaw.Norms.Lei10637_2002.art1, path := "par3/incVII", idx := some 11 }, phrase := "inciso VII do § 3º do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incI/ali_d", idx := some 4 }, target := { art := BrLaw.Norms.Lei10833_2003.art17, path := "", idx := none }, phrase := "art. 17" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incI/ali_d", idx := some 4 }, target := { art := BrLaw.Norms.Lei10833_2003.art1, path := "par3/incVI", idx := some 10 }, phrase := "inciso VI do § 3º do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incI/ali_d", idx := some 4 }, target := { art := BrLaw.Norms.Lei10833_2003.art58_J, path := "", idx := none }, phrase := "art. 58-J" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incI/ali_e", idx := some 5 }, target := { art := BrLaw.Norms.Lei10865_2004.art19, path := "", idx := none }, phrase := "art. 19" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incI/ali_e", idx := some 5 }, target := { art := BrLaw.Norms.Lei10865_2004.art15, path := "", idx := none }, phrase := "art. 15" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incI/ali_f", idx := some 6 }, target := { art := BrLaw.Norms.Lei11196_2005.art20, path := "", idx := none }, phrase := "art. 20" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incI/ali_f", idx := some 6 }, target := { art := BrLaw.Norms.Lei11196_2005.art64, path := "par6", idx := some 5 }, phrase := "§ 6º do art. 64" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incI/ali_f", idx := some 6 }, target := { art := BrLaw.Norms.Lei11196_2005.art65, path := "par8", idx := some 18 }, phrase := "§ 8º do art. 65" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incII", idx := some 7 }, target := { art := BrLaw.Norms.Lei10865_2004.art19, path := "", idx := none }, phrase := "art. 19" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incII", idx := some 7 }, target := { art := BrLaw.Norms.Lei10865_2004.art16, path := "par2", idx := some 1 }, phrase := "§ 2º do art. 16" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incIII", idx := some 8 }, target := { art := BrLaw.Norms.Lei11196_2005.art65, path := "", idx := none }, phrase := "art. 65" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incIII", idx := some 8 }, target := { art := BrLaw.Norms.Lei11196_2005.art20, path := "", idx := none }, phrase := "art. 20" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incIII", idx := some 8 }, target := { art := BrLaw.Norms.Lei11196_2005.art65, path := "par7", idx := some 17 }, phrase := "§ 7º do art. 65" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incIV/ali_a", idx := some 10 }, target := { art := BrLaw.Norms.Lei11945_2009.art1, path := "", idx := none }, phrase := "arts. 1º, 2º, 21, 22, 29, 30, 31 e 32" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incIV/ali_a", idx := some 10 }, target := { art := BrLaw.Norms.Lei11945_2009.art2, path := "", idx := none }, phrase := "arts. 1º, 2º, 21, 22, 29, 30, 31 e 32" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incIV/ali_a", idx := some 10 }, target := { art := BrLaw.Norms.Lei11945_2009.art21, path := "", idx := none }, phrase := "arts. 1º, 2º, 21, 22, 29, 30, 31 e 32" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incIV/ali_a", idx := some 10 }, target := { art := BrLaw.Norms.Lei11945_2009.art22, path := "", idx := none }, phrase := "arts. 1º, 2º, 21, 22, 29, 30, 31 e 32" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incIV/ali_a", idx := some 10 }, target := { art := BrLaw.Norms.Lei11945_2009.art29, path := "", idx := none }, phrase := "arts. 1º, 2º, 21, 22, 29, 30, 31 e 32" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incIV/ali_b", idx := some 11 }, target := { art := BrLaw.Norms.Lei10637_2002.art16, path := "", idx := none }, phrase := "art. 16" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incIV/ali_b", idx := some 11 }, target := { art := BrLaw.Norms.Lei10637_2002.art3, path := "par15", idx := some 39 }, phrase := "§ 15 do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incIV/ali_c", idx := some 12 }, target := { art := BrLaw.Norms.Lei10833_2003.art17, path := "", idx := none }, phrase := "art. 17" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incIV/ali_c", idx := some 12 }, target := { art := BrLaw.Norms.Lei10833_2003.art3, path := "par23", idx := some 53 }, phrase := "§ 23 do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incIV/ali_c", idx := some 12 }, target := { art := BrLaw.Norms.Lei10833_2003.art10, path := "incXX", idx := some 27 }, phrase := "inciso XX do art. 10" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incIV/ali_c", idx := some 12 }, target := { art := BrLaw.Norms.Lei10833_2003.art58_O, path := "par5", idx := some 4 }, phrase := "§ 5º do art. 58-O" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incIV/ali_d", idx := some 13 }, target := { art := BrLaw.Norms.Lei10865_2004.art19, path := "", idx := none }, phrase := "art. 19" },
  { citing := { art := BrLaw.Norms.Lei11945_2009.art33, path := "incIV/ali_d", idx := some 13 }, target := { art := BrLaw.Norms.Lei10865_2004.art16, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 16" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei11945_2009Refs
