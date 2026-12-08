import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.DL2848_1940
import BrLaw.Norms.LC214_2025
import BrLaw.Norms.Lei5172_1966
import BrLaw.Norms.Lei5764_1971
import BrLaw.Norms.Lei6404_1976
import BrLaw.Norms.Lei8137_1990
import BrLaw.Norms.Lei9249_1995
import BrLaw.Norms.Lei9250_1995
import BrLaw.Norms.Lei9430_1996

/-! Cross-references from Legislação Tributária Federal (9.430/1996), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei9430_1996Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei9430_1996.art1, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei9249_1995.art21, path := "", idx := none }, phrase := "art. 21" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art2, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9249_1995.art15, path := "", idx := none }, phrase := "art. 15" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art2, path := "par4/incI", idx := some 4 }, target := { art := BrLaw.Norms.Lei9249_1995.art3, path := "par4", idx := some 3 }, phrase := "§ 4º do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art3, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9430_1996.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art3, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9430_1996.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art3, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei9430_1996.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art5, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9430_1996.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art6, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9430_1996.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art6, path := "par1/incII", idx := some 2 }, target := { art := BrLaw.Norms.Lei9430_1996.art74, path := "", idx := none }, phrase := "art. 74" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art6, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Lei9430_1996.art5, path := "par3", idx := some 2 }, phrase := "§ 3º do art. 5º" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art7, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei9430_1996.art5, path := "par3", idx := some 2 }, phrase := "§ 3º do art. 5º" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art8, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9430_1996.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art8, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei9430_1996.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art9_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9430_1996.art9, path := "par7/incIII/ali_b", idx := some 21 }, phrase := "alínea b do inciso III do § 7º do art. 9º" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art9_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9430_1996.art11, path := "", idx := none }, phrase := "art. 11" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art10, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei9430_1996.art9, path := "par1/incII/ali_a", idx := some 3 }, phrase := "alínea \"a\" do inciso II do § 1º do art. 9º" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art10, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei9430_1996.art9, path := "par7/incII/ali_a", idx := some 16 }, phrase := "alínea \"a\" do inciso II do § 7º do art. 9º" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art11, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei9430_1996.art9, path := "par1/incII", idx := some 2 }, phrase := "inciso II do § 1º do art. 9º" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art11, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei9430_1996.art9, path := "par7/incII", idx := some 15 }, phrase := "inciso II do § 7º do art. 9º" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art11, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei9430_1996.art9, path := "par7/incIII/ali_a", idx := some 20 }, phrase := "alínea \"a\" do inciso III do § 7º do art. 9º" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art13, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9430_1996.art9, path := "", idx := none }, phrase := "arts. 9º a 12" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art13, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9430_1996.art10, path := "", idx := none }, phrase := "arts. 9º a 12" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art13, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9430_1996.art11, path := "", idx := none }, phrase := "arts. 9º a 12" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art13, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9430_1996.art12, path := "", idx := none }, phrase := "arts. 9º a 12" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art14, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei9430_1996.art9, path := "", idx := none }, phrase := "arts. 9º a 12" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art14, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei9430_1996.art10, path := "", idx := none }, phrase := "arts. 9º a 12" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art14, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei9430_1996.art11, path := "", idx := none }, phrase := "arts. 9º a 12" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art14, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei9430_1996.art12, path := "", idx := none }, phrase := "arts. 9º a 12" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art14, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei9430_1996.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art15, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9249_1995.art26, path := "", idx := none }, phrase := "art. 26" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art16, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9249_1995.art25, path := "", idx := none }, phrase := "arts. 25, 26 e 27" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art16, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9249_1995.art26, path := "", idx := none }, phrase := "arts. 25, 26 e 27" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art16, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9249_1995.art27, path := "", idx := none }, phrase := "arts. 25, 26 e 27" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art16, path := "par2/incI", idx := some 4 }, target := { art := BrLaw.Norms.Lei9430_1996.art16, path := "incII", idx := some 1 }, phrase := "inciso II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art16, path := "par2/incII", idx := some 5 }, target := { art := BrLaw.Norms.Lei9249_1995.art26, path := "par2", idx := some 1 }, phrase := "§ 2º do art. 26" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art24_B, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9430_1996.art24, path := "", idx := none }, phrase := "caput do art. 24" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art24_B, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9430_1996.art24_A, path := "paru", idx := some 0 }, phrase := "parágrafo único do art. 24-A" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art24_C, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9430_1996.art24, path := "", idx := none }, phrase := "arts. 24 e 24-A" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art24_C, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9430_1996.art24_A, path := "", idx := none }, phrase := "arts. 24 e 24-A" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art25, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei9249_1995.art15, path := "", idx := none }, phrase := "art. 15" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art25, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei9430_1996.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art25, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei6404_1976.art183, path := "incVIII", idx := some 9 }, phrase := "inciso VIII do caput do art. 183" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art25, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Lei6404_1976.art184, path := "incIII", idx := some 2 }, phrase := "inciso III do caput do art. 184" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art27, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei9249_1995.art16, path := "", idx := none }, phrase := "art. 16" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art27, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei9430_1996.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art27, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei6404_1976.art183, path := "incVIII", idx := some 9 }, phrase := "inciso VIII do caput do art. 183" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art27, path := "par4", idx := some 5 }, target := { art := BrLaw.Norms.Lei6404_1976.art184, path := "incIII", idx := some 2 }, phrase := "inciso III do caput do art. 184" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art28, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9430_1996.art1, path := "", idx := none }, phrase := "arts. 1º a 3º" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art28, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9430_1996.art2, path := "", idx := none }, phrase := "arts. 1º a 3º" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art28, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9430_1996.art3, path := "", idx := none }, phrase := "arts. 1º a 3º" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art29, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei9249_1995.art20, path := "", idx := none }, phrase := "art. 20" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art29, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei6404_1976.art183, path := "incVIII", idx := some 9 }, phrase := "inciso VIII do caput do art. 183" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art30, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9430_1996.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art32, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.CF88.art150, path := "incVI/ali_c", idx := some 11 }, phrase := "alínea c do inciso VI do art. 150" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art33, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei5172_1966.art200, path := "", idx := none }, phrase := "art. 200" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art33, path := "par5", idx := some 16 }, target := { art := BrLaw.Norms.Lei9430_1996.art44, path := "incI", idx := some 0 }, phrase := "inciso I do caput do art. 44" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art43, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei9430_1996.art5, path := "par3", idx := some 2 }, phrase := "§ 3º do art. 5º" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art44, path := "incII/ali_b", idx := some 3 }, target := { art := BrLaw.Norms.Lei9430_1996.art2, path := "", idx := none }, phrase := "art. 2°" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art44, path := "par1", idx := some 4 }, target := { art := BrLaw.Norms.Lei9430_1996.art44, path := "incI", idx := some 0 }, phrase := "inciso I do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art44, path := "par1-A", idx := some 12 }, target := { art := BrLaw.Norms.Lei9430_1996.art44, path := "par1/incVII", idx := some 11 }, phrase := "inciso VII do § 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art44, path := "par1-C", idx := some 14 }, target := { art := BrLaw.Norms.Lei9430_1996.art44, path := "par1", idx := some 4 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art44, path := "par2", idx := some 19 }, target := { art := BrLaw.Norms.Lei9430_1996.art44, path := "par1", idx := some 4 }, phrase := "§ 1° deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art44, path := "par2/incIII", idx := some 22 }, target := { art := BrLaw.Norms.Lei9430_1996.art38, path := "", idx := none }, phrase := "art. 38" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art50, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9430_1996.art48, path := "", idx := none }, phrase := "art. 48" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art50, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei9430_1996.art48, path := "par1/incI", idx := some 1 }, phrase := "inciso I do § 1º do art. 48" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art50, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei9430_1996.art50, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art50, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei9430_1996.art48, path := "par1/incI", idx := some 1 }, phrase := "inciso I do § 1º do art. 48" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art51, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9249_1995.art9, path := "", idx := none }, phrase := "art. 9º" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art61, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei9430_1996.art5, path := "par3", idx := some 2 }, phrase := "§ 3º do art. 5º" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art62, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9250_1995.art14, path := "incIII", idx := some 2 }, phrase := "inciso III do art. 14" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art62, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9250_1995.art16, path := "", idx := none }, phrase := "art. 16" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art62, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9430_1996.art5, path := "par3", idx := some 2 }, phrase := "§ 3º do art. 5º" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art62, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei9430_1996.art5, path := "par3", idx := some 2 }, phrase := "§ 3º do art. 5º" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art63, path := "", idx := none }, target := { art := BrLaw.Norms.Lei5172_1966.art151, path := "", idx := none }, phrase := "art. 151" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art64, path := "par5", idx := some 4 }, target := { art := BrLaw.Norms.Lei9249_1995.art15, path := "", idx := none }, phrase := "art. 15" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art66, path := "", idx := none }, target := { art := BrLaw.Norms.Lei5764_1971.art82, path := "", idx := none }, phrase := "art. 82" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art68_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9430_1996.art67, path := "", idx := none }, phrase := "arts. 67 e 68" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art68_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9430_1996.art68, path := "", idx := none }, phrase := "arts. 67 e 68" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art74, path := "par3/incIX", idx := some 11 }, target := { art := BrLaw.Norms.Lei9430_1996.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art74, path := "par3/incX", idx := some 12 }, target := { art := BrLaw.Norms.Lei9430_1996.art74_A, path := "", idx := none }, phrase := "art. 74-A" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art74, path := "par11", idx := some 20 }, target := { art := BrLaw.Norms.Lei5172_1966.art151, path := "incIII", idx := some 2 }, phrase := "inciso III do art. 151" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art74, path := "par12/incI", idx := some 22 }, target := { art := BrLaw.Norms.Lei9430_1996.art74, path := "par3", idx := some 2 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art74, path := "par13", idx := some 32 }, target := { art := BrLaw.Norms.Lei9430_1996.art74, path := "par12", idx := some 21 }, phrase := "§ 12 deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art74, path := "par18", idx := some 37 }, target := { art := BrLaw.Norms.Lei5172_1966.art151, path := "incIII", idx := some 2 }, phrase := "inciso III do art. 151" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art81, path := "incVIII", idx := some 14 }, target := { art := BrLaw.Norms.LC214_2025.art471_D, path := "", idx := none }, phrase := "art. 471-D" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art81, path := "incVIII", idx := some 14 }, target := { art := BrLaw.Norms.LC214_2025.art471_E, path := "", idx := none }, phrase := "art. 471-E" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art81, path := "par2", idx := some 16 }, target := { art := BrLaw.Norms.Lei9430_1996.art81, path := "incII", idx := some 1 }, phrase := "inciso II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art83, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8137_1990.art1, path := "", idx := none }, phrase := "arts. 1º e 2º" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art83, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8137_1990.art2, path := "", idx := none }, phrase := "arts. 1º e 2º" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art83, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art168_A, path := "", idx := none }, phrase := "arts. 168-A e 337-A" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art83, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art337_A, path := "", idx := none }, phrase := "arts. 168-A e 337-A" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art83, path := "par6", idx := some 7 }, target := { art := BrLaw.Norms.Lei9249_1995.art34, path := "", idx := none }, phrase := "caput do art. 34" },
  { citing := { art := BrLaw.Norms.Lei9430_1996.art83, path := "par7", idx := some 8 }, target := { art := BrLaw.Norms.Lei9430_1996.art83, path := "par5/incII", idx := some 6 }, phrase := "inciso II do § 5º deste artigo" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei9430_1996Refs
