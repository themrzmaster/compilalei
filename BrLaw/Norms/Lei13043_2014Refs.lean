import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.LC105_2001
import BrLaw.Norms.Lei10522_2002
import BrLaw.Norms.Lei10833_2003
import BrLaw.Norms.Lei11033_2004
import BrLaw.Norms.Lei11196_2005
import BrLaw.Norms.Lei12249_2010
import BrLaw.Norms.Lei12546_2011
import BrLaw.Norms.Lei12865_2013
import BrLaw.Norms.Lei12973_2014
import BrLaw.Norms.Lei13043_2014
import BrLaw.Norms.Lei8036_1990
import BrLaw.Norms.Lei9311_1996
import BrLaw.Norms.Lei9430_1996
import BrLaw.Norms.Lei9440_1997
import BrLaw.Norms.Lei9826_1999

/-! Cross-references from Lei 13.043/2014, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei13043_2014Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei13043_2014.art1, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11196_2005.art70, path := "incI/ali_b", idx := some 4 }, phrase := "alínea b do inciso I do caput do art. 70" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art2, path := "par6", idx := some 8 }, target := { art := BrLaw.Norms.Lei9430_1996.art24, path := "", idx := none }, phrase := "art. 24" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art4, path := "par6", idx := some 7 }, target := { art := BrLaw.Norms.Lei11196_2005.art70, path := "incI/ali_b", idx := some 4 }, phrase := "alínea b do inciso I do caput do art. 70" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art17, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13043_2014.art16, path := "", idx := none }, phrase := "caput do art. 16" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art17, path := "par3", idx := some 6 }, target := { art := BrLaw.Norms.Lei11033_2004.art3, path := "incI", idx := some 0 }, phrase := "inciso I do caput do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art17, path := "par7", idx := some 10 }, target := { art := BrLaw.Norms.Lei13043_2014.art16, path := "", idx := none }, phrase := "art. 16" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art17, path := "par8", idx := some 13 }, target := { art := BrLaw.Norms.Lei11033_2004.art16, path := "", idx := none }, phrase := "art. 16" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art17, path := "par8", idx := some 13 }, target := { art := BrLaw.Norms.Lei11033_2004.art2, path := "par1", idx := some 2 }, phrase := "§ 1º do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art18, path := "par1/incI", idx := some 1 }, target := { art := BrLaw.Norms.Lei13043_2014.art16, path := "", idx := none }, phrase := "art. 16" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art18, path := "par4/incII", idx := some 10 }, target := { art := BrLaw.Norms.Lei13043_2014.art18, path := "par4/incI", idx := some 9 }, phrase := "inciso I deste parágrafo" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art19, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13043_2014.art16, path := "", idx := none }, phrase := "art. 16" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art19, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei13043_2014.art16, path := "", idx := none }, phrase := "art. 16" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art22, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13043_2014.art23, path := "", idx := none }, phrase := "art. 23" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art24, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13043_2014.art22, path := "", idx := none }, phrase := "art. 22" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art25, path := "paru/incII", idx := some 4 }, target := { art := BrLaw.Norms.Lei13043_2014.art22, path := "par5", idx := some 6 }, phrase := "§ 5º do art. 22" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art27, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9826_1999.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art27, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9440_1997.art11_A, path := "", idx := none }, phrase := "arts. 11-A e 11-B" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art27, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9440_1997.art11_B, path := "", idx := none }, phrase := "arts. 11-A e 11-B" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art28_A, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.CF88.art195, path := "incV", idx := some 7 }, phrase := "inciso V do caput do art. 195" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art28_A, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.CF88.art195, path := "incIV", idx := some 6 }, phrase := "inciso IV do caput do art. 195" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art28_A, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.CF88.art239, path := "", idx := none }, phrase := "art. 239" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art29, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13043_2014.art23, path := "incII", idx := some 1 }, phrase := "inciso II do caput do art. 23" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art29, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13043_2014.art21, path := "", idx := none }, phrase := "arts. 21 a 28" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art29, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13043_2014.art22, path := "", idx := none }, phrase := "arts. 21 a 28" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art29, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13043_2014.art23, path := "", idx := none }, phrase := "arts. 21 a 28" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art29, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13043_2014.art24, path := "", idx := none }, phrase := "arts. 21 a 28" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art29, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13043_2014.art25, path := "", idx := none }, phrase := "arts. 21 a 28" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art29, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13043_2014.art26, path := "", idx := none }, phrase := "arts. 21 a 28" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art29, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13043_2014.art27, path := "", idx := none }, phrase := "arts. 21 a 28" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art29, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13043_2014.art28, path := "", idx := none }, phrase := "arts. 21 a 28" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art33, path := "par5/incII", idx := some 8 }, target := { art := BrLaw.Norms.LC105_2001.art1, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art33, path := "par10", idx := some 14 }, target := { art := BrLaw.Norms.Lei13043_2014.art33, path := "par4/incI", idx := some 4 }, phrase := "inciso I do § 4º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art38, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12865_2013.art17, path := "", idx := none }, phrase := "art. 17" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art38, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12973_2014.art93, path := "", idx := none }, phrase := "art. 93" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art38, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12249_2010.art65, path := "", idx := none }, phrase := "art. 65" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art41, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9311_1996.art15, path := "", idx := none }, phrase := "art. 15" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art42, path := "par14", idx := some 23 }, target := { art := BrLaw.Norms.Lei10522_2002.art11, path := "", idx := none }, phrase := "art. 11" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art42, path := "par14", idx := some 23 }, target := { art := BrLaw.Norms.Lei10522_2002.art12, path := "", idx := none }, phrase := "art. 12" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art42, path := "par14", idx := some 23 }, target := { art := BrLaw.Norms.Lei10522_2002.art13, path := "", idx := none }, phrase := "caput do art. 13" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art42, path := "par14", idx := some 23 }, target := { art := BrLaw.Norms.Lei10522_2002.art14, path := "incIX", idx := some 8 }, phrase := "inciso IX do art. 14" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art49, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8036_1990.art25, path := "", idx := none }, phrase := "art. 25" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art55, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13043_2014.art54, path := "", idx := none }, phrase := "art. 54" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art58, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10833_2003.art76, path := "", idx := none }, phrase := "art. 76" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art58, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13043_2014.art54, path := "", idx := none }, phrase := "art. 54" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art74, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13043_2014.art114, path := "incVIII", idx := some 10 }, phrase := "inciso VIII do art. 114" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art75, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13043_2014.art114, path := "incIX", idx := some 11 }, phrase := "inciso IX do art. 114" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art111, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13043_2014.art1, path := "", idx := none }, phrase := "arts. 1º a 3º" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art111, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13043_2014.art2, path := "", idx := none }, phrase := "arts. 1º a 3º" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art111, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13043_2014.art3, path := "", idx := none }, phrase := "arts. 1º a 3º" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art112, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13043_2014.art16, path := "", idx := none }, phrase := "arts. 16 a 19" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art112, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13043_2014.art17, path := "", idx := none }, phrase := "arts. 16 a 19" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art112, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13043_2014.art18, path := "", idx := none }, phrase := "arts. 16 a 19" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art112, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13043_2014.art19, path := "", idx := none }, phrase := "arts. 16 a 19" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art113, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei13043_2014.art22, path := "", idx := none }, phrase := "caput do art. 22" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art113, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei13043_2014.art21, path := "", idx := none }, phrase := "arts. 21 a 28" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art113, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei13043_2014.art23, path := "", idx := none }, phrase := "arts. 21 a 28" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art113, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei13043_2014.art24, path := "", idx := none }, phrase := "arts. 21 a 28" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art113, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei13043_2014.art25, path := "", idx := none }, phrase := "arts. 21 a 28" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art113, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei13043_2014.art26, path := "", idx := none }, phrase := "arts. 21 a 28" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art113, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei13043_2014.art27, path := "", idx := none }, phrase := "arts. 21 a 28" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art113, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei13043_2014.art28, path := "", idx := none }, phrase := "arts. 21 a 28" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art113, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei13043_2014.art1, path := "", idx := none }, phrase := "arts. 1º a 15" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art113, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei13043_2014.art2, path := "", idx := none }, phrase := "arts. 1º a 15" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art113, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei13043_2014.art3, path := "", idx := none }, phrase := "arts. 1º a 15" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art113, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei13043_2014.art4, path := "", idx := none }, phrase := "arts. 1º a 15" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art113, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei13043_2014.art5, path := "", idx := none }, phrase := "arts. 1º a 15" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art113, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei13043_2014.art86, path := "", idx := none }, phrase := "art. 86" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art113, path := "incIV/ali_a", idx := some 4 }, target := { art := BrLaw.Norms.Lei12546_2011.art7, path := "", idx := none }, phrase := "caput do art. 7º" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art113, path := "incIV/ali_a", idx := some 4 }, target := { art := BrLaw.Norms.Lei13043_2014.art50, path := "", idx := none }, phrase := "art. 50" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art113, path := "incIV/ali_a", idx := some 4 }, target := { art := BrLaw.Norms.Lei13043_2014.art51, path := "", idx := none }, phrase := "arts. 51 a 53" },
  { citing := { art := BrLaw.Norms.Lei13043_2014.art113, path := "incIV/ali_a", idx := some 4 }, target := { art := BrLaw.Norms.Lei13043_2014.art53, path := "", idx := none }, phrase := "arts. 51 a 53" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei13043_2014Refs
