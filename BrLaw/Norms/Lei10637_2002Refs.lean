import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.LC105_2001
import BrLaw.Norms.LC87_1996
import BrLaw.Norms.Lei10147_2000
import BrLaw.Norms.Lei10485_2002
import BrLaw.Norms.Lei10637_2002
import BrLaw.Norms.Lei10833_2003
import BrLaw.Norms.Lei10865_2004
import BrLaw.Norms.Lei5172_1966
import BrLaw.Norms.Lei6404_1976
import BrLaw.Norms.Lei8248_1991
import BrLaw.Norms.Lei9249_1995
import BrLaw.Norms.Lei9532_1997
import BrLaw.Norms.Lei9718_1998

/-! Cross-references from PIS Não Cumulativo (10.637/2002), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei10637_2002Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei10637_2002.art1, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei6404_1976.art183, path := "incVIII", idx := some 9 }, phrase := "inciso VIII do caput do art. 183" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art1, path := "par3/incVI", idx := some 10 }, target := { art := BrLaw.Norms.Lei6404_1976.art187, path := "incIV", idx := some 3 }, phrase := "inciso IV do caput do art. 187" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art1, path := "par3/incVII", idx := some 11 }, target := { art := BrLaw.Norms.LC87_1996.art25, path := "par1/incII", idx := some 2 }, phrase := "inciso II do § 1º do art. 25" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art1, path := "par3/incVIII", idx := some 12 }, target := { art := BrLaw.Norms.Lei6404_1976.art183, path := "incVIII", idx := some 9 }, phrase := "inciso VIII do caput do art. 183" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art2, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10637_2002.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art2, path := "par1/incI", idx := some 1 }, target := { art := BrLaw.Norms.Lei9718_1998.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art2, path := "par1/incII", idx := some 2 }, target := { art := BrLaw.Norms.Lei10147_2000.art1, path := "incI", idx := some 0 }, phrase := "inciso I do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art2, path := "par1/incIII", idx := some 3 }, target := { art := BrLaw.Norms.Lei10485_2002.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art2, path := "par1/incIV", idx := some 4 }, target := { art := BrLaw.Norms.Lei10485_2002.art3, path := "incII", idx := some 3 }, phrase := "inciso II do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art2, path := "par1/incV", idx := some 5 }, target := { art := BrLaw.Norms.Lei10485_2002.art5, path := "", idx := none }, phrase := "caput do art. 5º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art2, path := "par1/incX", idx := some 10 }, target := { art := BrLaw.Norms.Lei10865_2004.art23, path := "", idx := none }, phrase := "art. 23" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art2, path := "par1-A", idx := some 11 }, target := { art := BrLaw.Norms.Lei9718_1998.art5, path := "", idx := none }, phrase := "art. 5º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art2, path := "par2", idx := some 12 }, target := { art := BrLaw.Norms.CF88.art150, path := "incVI", idx := some 8 }, phrase := "art. 150, inciso VI" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art2, path := "par4", idx := some 14 }, target := { art := BrLaw.Norms.Lei10637_2002.art2, path := "par1", idx := some 0 }, phrase := "§§ 1º a 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art2, path := "par4", idx := some 14 }, target := { art := BrLaw.Norms.Lei10637_2002.art2, path := "par2", idx := some 12 }, phrase := "§§ 1º a 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art2, path := "par4", idx := some 14 }, target := { art := BrLaw.Norms.Lei10637_2002.art2, path := "par3", idx := some 13 }, phrase := "§§ 1º a 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art2, path := "par6", idx := some 24 }, target := { art := BrLaw.Norms.Lei10637_2002.art2, path := "par4", idx := some 14 }, phrase := "§ 4º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art2, path := "par6", idx := some 24 }, target := { art := BrLaw.Norms.Lei10637_2002.art2, path := "par5", idx := some 23 }, phrase := "§ 5º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art3, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10637_2002.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art3, path := "incI/ali_a", idx := some 1 }, target := { art := BrLaw.Norms.Lei10637_2002.art1, path := "par3/incIII", idx := some 5 }, phrase := "inciso III do § 3º do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art3, path := "incI/ali_b", idx := some 2 }, target := { art := BrLaw.Norms.Lei10637_2002.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art3, path := "incII", idx := some 3 }, target := { art := BrLaw.Norms.Lei10485_2002.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art3, path := "par1", idx := some 13 }, target := { art := BrLaw.Norms.Lei10637_2002.art2, path := "", idx := none }, phrase := "caput do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art3, path := "par12", idx := some 36 }, target := { art := BrLaw.Norms.Lei10637_2002.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art3, path := "par12", idx := some 36 }, target := { art := BrLaw.Norms.Lei10637_2002.art2, path := "par4/incII/ali_b", idx := some 20 }, phrase := "alínea b do inciso II do § 4º do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art3, path := "par12", idx := some 36 }, target := { art := BrLaw.Norms.Lei10637_2002.art3, path := "par2", idx := some 18 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art3, path := "par13", idx := some 37 }, target := { art := BrLaw.Norms.Lei10637_2002.art3, path := "par2", idx := some 18 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art3, path := "par13", idx := some 37 }, target := { art := BrLaw.Norms.Lei10637_2002.art3, path := "incVI", idx := some 7 }, phrase := "inciso VI do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art3, path := "par15", idx := some 39 }, target := { art := BrLaw.Norms.Lei10637_2002.art3, path := "par12", idx := some 36 }, phrase := "§ 12 deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art3, path := "par16", idx := some 40 }, target := { art := BrLaw.Norms.Lei10637_2002.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art3, path := "par16", idx := some 40 }, target := { art := BrLaw.Norms.Lei10637_2002.art3, path := "par2", idx := some 18 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art3, path := "par17", idx := some 41 }, target := { art := BrLaw.Norms.Lei6404_1976.art184, path := "incIII", idx := some 2 }, phrase := "inciso III do caput do art. 184" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art4, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10637_2002.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art5, path := "par1", idx := some 4 }, target := { art := BrLaw.Norms.Lei10637_2002.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art8, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10637_2002.art1, path := "", idx := none }, phrase := "arts. 1º a 6º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art8, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10637_2002.art2, path := "", idx := none }, phrase := "arts. 1º a 6º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art8, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10637_2002.art3, path := "", idx := none }, phrase := "arts. 1º a 6º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art8, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10637_2002.art4, path := "", idx := none }, phrase := "arts. 1º a 6º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art8, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10637_2002.art5, path := "", idx := none }, phrase := "arts. 1º a 6º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art8, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei9718_1998.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art8, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.CF88.adct_art61, path := "", idx := none }, phrase := "art. 61" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art10, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10637_2002.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art11, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10637_2002.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art11, path := "par5", idx := some 4 }, target := { art := BrLaw.Norms.Lei10637_2002.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art11, path := "par7", idx := some 6 }, target := { art := BrLaw.Norms.Lei10833_2003.art51, path := "", idx := none }, phrase := "art. 51" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art11, path := "par7", idx := some 6 }, target := { art := BrLaw.Norms.Lei10637_2002.art11, path := "par5", idx := some 4 }, phrase := "§ 5º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art13, path := "par4", idx := some 5 }, target := { art := BrLaw.Norms.Lei5172_1966.art151, path := "incIII", idx := some 2 }, phrase := "inciso III do art. 151" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art14, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10637_2002.art13, path := "", idx := none }, phrase := "art. 13" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art15, path := "par4", idx := some 6 }, target := { art := BrLaw.Norms.Lei10637_2002.art13, path := "", idx := none }, phrase := "art. 13" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art16, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10637_2002.art13, path := "", idx := none }, phrase := "arts. 13 e 14" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art16, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10637_2002.art14, path := "", idx := none }, phrase := "arts. 13 e 14" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art19, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10637_2002.art18, path := "", idx := none }, phrase := "art. 18" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art20, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10637_2002.art18, path := "", idx := none }, phrase := "art. 18" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art20, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei10637_2002.art19, path := "", idx := none }, phrase := "art. 19" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art21, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10637_2002.art18, path := "", idx := none }, phrase := "art. 18" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art21, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei10637_2002.art20, path := "incI", idx := some 0 }, phrase := "inciso I do art. 20" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art29, path := "par1/incI/ali_a", idx := some 2 }, target := { art := BrLaw.Norms.Lei10485_2002.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art29, path := "par1/incIII", idx := some 6 }, target := { art := BrLaw.Norms.Lei8248_1991.art16_A, path := "", idx := none }, phrase := "art. 16-A" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art29, path := "par4", idx := some 9 }, target := { art := BrLaw.Norms.Lei10637_2002.art29, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art30, path := "", idx := none }, target := { art := BrLaw.Norms.LC105_2001.art5, path := "", idx := none }, phrase := "art. 5º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art31, path := "", idx := none }, target := { art := BrLaw.Norms.LC105_2001.art6, path := "", idx := none }, phrase := "art. 6º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art31, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei10637_2002.art30, path := "", idx := none }, phrase := "art. 30" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art34, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9249_1995.art13, path := "par2/incIII", idx := some 12 }, phrase := "art. 13, § 2º, III" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art34, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9532_1997.art12, path := "par2", idx := some 1 }, phrase := "art. 12, § 2º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art47, path := "par6/incI", idx := some 12 }, target := { art := BrLaw.Norms.Lei10637_2002.art1, path := "", idx := none }, phrase := "arts. 1º a 6º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art47, path := "par6/incI", idx := some 12 }, target := { art := BrLaw.Norms.Lei10637_2002.art2, path := "", idx := none }, phrase := "arts. 1º a 6º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art47, path := "par6/incI", idx := some 12 }, target := { art := BrLaw.Norms.Lei10637_2002.art3, path := "", idx := none }, phrase := "arts. 1º a 6º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art47, path := "par6/incI", idx := some 12 }, target := { art := BrLaw.Norms.Lei10637_2002.art4, path := "", idx := none }, phrase := "arts. 1º a 6º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art47, path := "par6/incI", idx := some 12 }, target := { art := BrLaw.Norms.Lei10637_2002.art5, path := "", idx := none }, phrase := "arts. 1º a 6º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art57, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10637_2002.art13, path := "par3", idx := some 4 }, phrase := "§ 3º do art. 13" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art57, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10637_2002.art13, path := "", idx := none }, phrase := "arts. 13 e 14" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art57, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10637_2002.art14, path := "", idx := none }, phrase := "arts. 13 e 14" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art68, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei10637_2002.art29, path := "", idx := none }, phrase := "arts. 29 e 49" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art68, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei10637_2002.art49, path := "", idx := none }, phrase := "arts. 29 e 49" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art68, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei10637_2002.art1, path := "", idx := none }, phrase := "arts. 1º a 6º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art68, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei10637_2002.art2, path := "", idx := none }, phrase := "arts. 1º a 6º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art68, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei10637_2002.art3, path := "", idx := none }, phrase := "arts. 1º a 6º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art68, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei10637_2002.art4, path := "", idx := none }, phrase := "arts. 1º a 6º" },
  { citing := { art := BrLaw.Norms.Lei10637_2002.art68, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei10637_2002.art5, path := "", idx := none }, phrase := "arts. 1º a 6º" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei10637_2002Refs
