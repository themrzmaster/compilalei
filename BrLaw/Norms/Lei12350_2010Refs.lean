import BrLaw.Kernel.Basic
import BrLaw.Norms.LC101_2000
import BrLaw.Norms.Lei10637_2002
import BrLaw.Norms.Lei10833_2003
import BrLaw.Norms.Lei10865_2004
import BrLaw.Norms.Lei10973_2004
import BrLaw.Norms.Lei11196_2005
import BrLaw.Norms.Lei12350_2010
import BrLaw.Norms.Lei5172_1966
import BrLaw.Norms.Lei8212_1991
import BrLaw.Norms.Lei8987_1995
import BrLaw.Norms.Lei9532_1997

/-! Cross-references from Lei 12.350/2010, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei12350_2010Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei12350_2010.art3, path := "par4", idx := some 16 }, target := { art := BrLaw.Norms.Lei12350_2010.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art4, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12350_2010.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art4, path := "par2", idx := some 6 }, target := { art := BrLaw.Norms.Lei12350_2010.art3, path := "par1", idx := some 5 }, phrase := "§ 1º do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art5, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12350_2010.art3, path := "par1", idx := some 5 }, phrase := "§ 1º do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art5, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12350_2010.art3, path := "par2", idx := some 14 }, phrase := "§ 2º do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art5, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei12350_2010.art62, path := "", idx := none }, phrase := "art. 62" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art5, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei12350_2010.art62, path := "", idx := none }, phrase := "art. 62" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art5, path := "incII/ali_a", idx := some 2 }, target := { art := BrLaw.Norms.Lei5172_1966.art14, path := "", idx := none }, phrase := "art. 14" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art5, path := "incII/ali_a", idx := some 2 }, target := { art := BrLaw.Norms.Lei9532_1997.art12, path := "par2", idx := some 1 }, phrase := "§ 2º do art. 12" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art5, path := "incIII", idx := some 4 }, target := { art := BrLaw.Norms.Lei12350_2010.art62, path := "", idx := none }, phrase := "art. 62" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art5, path := "incIII/ali_a", idx := some 5 }, target := { art := BrLaw.Norms.Lei5172_1966.art14, path := "", idx := none }, phrase := "art. 14" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art5, path := "incIII/ali_a", idx := some 5 }, target := { art := BrLaw.Norms.Lei9532_1997.art12, path := "par2", idx := some 1 }, phrase := "§ 2º do art. 12" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art5, path := "incIII/ali_c", idx := some 7 }, target := { art := BrLaw.Norms.Lei9532_1997.art12, path := "par2", idx := some 1 }, phrase := "§ 2º do art. 12" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art7, path := "incII/ali_a", idx := some 4 }, target := { art := BrLaw.Norms.Lei8212_1991.art11, path := "paru/ali_a", idx := some 4 }, phrase := "alínea a do parágrafo único do art. 11" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art7, path := "par4", idx := some 19 }, target := { art := BrLaw.Norms.Lei5172_1966.art126, path := "", idx := none }, phrase := "art. 126" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art7, path := "par6/incII", idx := some 23 }, target := { art := BrLaw.Norms.Lei8212_1991.art21, path := "", idx := none }, phrase := "art. 21" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art7, path := "par6/incIII", idx := some 24 }, target := { art := BrLaw.Norms.Lei8212_1991.art20, path := "", idx := none }, phrase := "art. 20" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art8, path := "incII/ali_d", idx := some 9 }, target := { art := BrLaw.Norms.Lei8212_1991.art11, path := "paru/ali_a", idx := some 4 }, phrase := "alínea a do parágrafo único do art. 11" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art8, path := "par3", idx := some 19 }, target := { art := BrLaw.Norms.Lei12350_2010.art16, path := "", idx := none }, phrase := "art. 16" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art8, path := "par5", idx := some 21 }, target := { art := BrLaw.Norms.Lei10637_2002.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art8, path := "par5", idx := some 21 }, target := { art := BrLaw.Norms.Lei10833_2003.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art8, path := "par6/incI", idx := some 23 }, target := { art := BrLaw.Norms.Lei8212_1991.art21, path := "", idx := none }, phrase := "art. 21" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art8, path := "par6/incII", idx := some 24 }, target := { art := BrLaw.Norms.Lei8212_1991.art20, path := "", idx := none }, phrase := "art. 20" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art9, path := "par3/incI", idx := some 12 }, target := { art := BrLaw.Norms.Lei12350_2010.art16, path := "", idx := none }, phrase := "art. 16" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art10, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei12350_2010.art62, path := "", idx := none }, phrase := "art. 62" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art14, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei12350_2010.art5, path := "", idx := none }, phrase := "art. 5º" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art15, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei12350_2010.art17, path := "", idx := none }, phrase := "art. 17" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art15, path := "par6", idx := some 5 }, target := { art := BrLaw.Norms.Lei12350_2010.art5, path := "", idx := none }, phrase := "art. 5º" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art16, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10637_2002.art8, path := "", idx := none }, phrase := "art. 8º" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art16, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10833_2003.art10, path := "", idx := none }, phrase := "art. 10" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art16, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12350_2010.art8, path := "par3", idx := some 19 }, phrase := "§ 3º do art. 8º" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art18, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei10637_2002.art8, path := "incII", idx := some 1 }, phrase := "inciso II do art. 8º" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art18, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei10833_2003.art10, path := "incII", idx := some 1 }, phrase := "inciso II do art. 10" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art19, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12350_2010.art18, path := "", idx := none }, phrase := "caput do art. 18" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art19, path := "par2", idx := some 8 }, target := { art := BrLaw.Norms.Lei12350_2010.art18, path := "", idx := none }, phrase := "caput do art. 18" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art19, path := "par3", idx := some 9 }, target := { art := BrLaw.Norms.Lei12350_2010.art18, path := "", idx := none }, phrase := "caput do art. 18" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art20, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12350_2010.art18, path := "", idx := none }, phrase := "art. 18" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art20, path := "par1", idx := some 2 }, target := { art := BrLaw.Norms.Lei12350_2010.art19, path := "", idx := none }, phrase := "art. 19" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art20, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Lei12350_2010.art17, path := "", idx := none }, phrase := "arts. 17 e 18" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art20, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Lei12350_2010.art18, path := "", idx := none }, phrase := "arts. 17 e 18" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art21, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12350_2010.art18, path := "", idx := none }, phrase := "arts. 18 a 20" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art21, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12350_2010.art19, path := "", idx := none }, phrase := "arts. 18 a 20" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art21, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12350_2010.art20, path := "", idx := none }, phrase := "arts. 18 a 20" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art25, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei12350_2010.art22, path := "", idx := none }, phrase := "art. 22" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art26, path := "", idx := none }, target := { art := BrLaw.Norms.LC101_2000.art68, path := "", idx := none }, phrase := "art. 68" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art30, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10973_2004.art19, path := "", idx := none }, phrase := "art. 19" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art30, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11196_2005.art21, path := "", idx := none }, phrase := "art. 21" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art31, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Lei10637_2002.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art31, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Lei10833_2003.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art31, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Lei10865_2004.art15, path := "", idx := none }, phrase := "art. 15" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art33, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12350_2010.art31, path := "", idx := none }, phrase := "art. 31" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art34, path := "par2", idx := some 11 }, target := { art := BrLaw.Norms.Lei12350_2010.art34, path := "par1/incVI", idx := some 6 }, phrase := "inciso VI do § 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art35, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12350_2010.art34, path := "", idx := none }, phrase := "art. 34" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art36, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12350_2010.art34, path := "", idx := none }, phrase := "arts. 34 e 35" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art36, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12350_2010.art35, path := "", idx := none }, phrase := "arts. 34 e 35" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art36, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei12350_2010.art34, path := "", idx := none }, phrase := "art. 34" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art36, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei12350_2010.art34, path := "par1/incIV", idx := some 4 }, phrase := "inciso IV do § 1º do art. 34" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art36, path := "par3", idx := some 4 }, target := { art := BrLaw.Norms.Lei12350_2010.art34, path := "par1/incIV", idx := some 4 }, phrase := "inciso IV do § 1º do art. 34" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art36, path := "par3", idx := some 4 }, target := { art := BrLaw.Norms.Lei12350_2010.art37, path := "", idx := none }, phrase := "arts. 37 e 38" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art36, path := "par3", idx := some 4 }, target := { art := BrLaw.Norms.Lei12350_2010.art38, path := "", idx := none }, phrase := "arts. 37 e 38" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art37, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10833_2003.art76, path := "", idx := none }, phrase := "art. 76" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art37, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12350_2010.art35, path := "", idx := none }, phrase := "arts. 35 e 36" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art37, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12350_2010.art36, path := "", idx := none }, phrase := "arts. 35 e 36" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art37, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei12350_2010.art34, path := "", idx := none }, phrase := "art. 34" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art37, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei12350_2010.art34, path := "", idx := none }, phrase := "caput do art. 34" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art37, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Lei12350_2010.art38, path := "", idx := none }, phrase := "art. 38" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art37, path := "par5/incIII", idx := some 14 }, target := { art := BrLaw.Norms.Lei8987_1995.art38, path := "par2", idx := some 8 }, phrase := "§ 2º do art. 38" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art38, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12350_2010.art34, path := "", idx := none }, phrase := "art. 34" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art38, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12350_2010.art36, path := "", idx := none }, phrase := "art. 36" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art38, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei12350_2010.art37, path := "", idx := none }, phrase := "art. 37" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art39, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12350_2010.art34, path := "", idx := none }, phrase := "arts. 34 a 37" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art39, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12350_2010.art35, path := "", idx := none }, phrase := "arts. 34 a 37" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art39, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12350_2010.art36, path := "", idx := none }, phrase := "arts. 34 a 37" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art39, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12350_2010.art37, path := "", idx := none }, phrase := "arts. 34 a 37" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art55, path := "par1", idx := some 3 }, target := { art := BrLaw.Norms.Lei12350_2010.art55, path := "incI", idx := some 0 }, phrase := "incisos I a III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art55, path := "par1", idx := some 3 }, target := { art := BrLaw.Norms.Lei12350_2010.art55, path := "incII", idx := some 1 }, phrase := "incisos I a III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art55, path := "par1", idx := some 3 }, target := { art := BrLaw.Norms.Lei12350_2010.art55, path := "incIII", idx := some 2 }, phrase := "incisos I a III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art55, path := "par2", idx := some 4 }, target := { art := BrLaw.Norms.Lei10637_2002.art3, path := "par4", idx := some 26 }, phrase := "§ 4º do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art55, path := "par2", idx := some 4 }, target := { art := BrLaw.Norms.Lei10833_2003.art3, path := "par4", idx := some 26 }, phrase := "§ 4º do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art55, path := "par2", idx := some 4 }, target := { art := BrLaw.Norms.Lei12350_2010.art55, path := "par1", idx := some 3 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art55, path := "par3", idx := some 5 }, target := { art := BrLaw.Norms.Lei10637_2002.art2, path := "", idx := none }, phrase := "caput do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art55, path := "par3", idx := some 5 }, target := { art := BrLaw.Norms.Lei10833_2003.art2, path := "", idx := none }, phrase := "caput do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art55, path := "par3", idx := some 5 }, target := { art := BrLaw.Norms.Lei12350_2010.art55, path := "par1", idx := some 3 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art55, path := "par4", idx := some 6 }, target := { art := BrLaw.Norms.Lei10637_2002.art2, path := "", idx := none }, phrase := "caput do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art55, path := "par4", idx := some 6 }, target := { art := BrLaw.Norms.Lei10833_2003.art2, path := "", idx := none }, phrase := "caput do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art55, path := "par4", idx := some 6 }, target := { art := BrLaw.Norms.Lei12350_2010.art55, path := "par1", idx := some 3 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art55, path := "par5", idx := some 7 }, target := { art := BrLaw.Norms.Lei12350_2010.art55, path := "par1", idx := some 3 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art55, path := "par7", idx := some 11 }, target := { art := BrLaw.Norms.Lei12350_2010.art55, path := "par6", idx := some 10 }, phrase := "§ 6º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art55, path := "par8", idx := some 14 }, target := { art := BrLaw.Norms.Lei12350_2010.art55, path := "par7", idx := some 11 }, phrase := "§ 7º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art56, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10637_2002.art2, path := "", idx := none }, phrase := "caput do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art56, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10833_2003.art2, path := "", idx := none }, phrase := "caput do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art56, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei10637_2002.art3, path := "par4", idx := some 26 }, phrase := "§ 4º do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art56, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei10833_2003.art3, path := "par4", idx := some 26 }, phrase := "§ 4º do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art56_A, path := "par2", idx := some 5 }, target := { art := BrLaw.Norms.Lei10637_2002.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art56_A, path := "par2", idx := some 5 }, target := { art := BrLaw.Norms.Lei10833_2003.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art56_B, path := "paru", idx := some 2 }, target := { art := BrLaw.Norms.Lei10637_2002.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei12350_2010.art56_B, path := "paru", idx := some 2 }, target := { art := BrLaw.Norms.Lei10833_2003.art3, path := "", idx := none }, phrase := "art. 3º" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei12350_2010Refs
