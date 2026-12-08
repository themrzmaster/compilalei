import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.Lei10522_2002
import BrLaw.Norms.Lei10637_2002
import BrLaw.Norms.Lei10833_2003
import BrLaw.Norms.Lei10865_2004
import BrLaw.Norms.Lei12249_2010
import BrLaw.Norms.Lei12865_2013
import BrLaw.Norms.Lei5172_1966
import BrLaw.Norms.Lei6404_1976

/-! Cross-references from Arranjos de Pagamento / Pix (12.865/2013), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei12865_2013Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei12865_2013.art1, path := "paru/incIII", idx := some 3 }, target := { art := BrLaw.Norms.Lei12865_2013.art1, path := "paru/incI", idx := some 1 }, phrase := "incisos I e II deste parágrafo" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art1, path := "paru/incIII", idx := some 3 }, target := { art := BrLaw.Norms.Lei12865_2013.art1, path := "paru/incII", idx := some 2 }, phrase := "incisos I e II deste parágrafo" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art2, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12865_2013.art1, path := "", idx := none }, phrase := "caput do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art2, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei12865_2013.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art3, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art195, path := "par3", idx := some 10 }, phrase := "§ 3º do art. 195" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art3, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12865_2013.art1, path := "", idx := none }, phrase := "arts. 1º e 2º" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art3, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12865_2013.art2, path := "", idx := none }, phrase := "arts. 1º e 2º" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art4, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12865_2013.art1, path := "", idx := none }, phrase := "arts. 1º e 2º" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art4, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12865_2013.art2, path := "", idx := none }, phrase := "arts. 1º e 2º" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art6, path := "par4", idx := some 17 }, target := { art := BrLaw.Norms.Lei12865_2013.art6, path := "par5", idx := some 18 }, phrase := "§ 5º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art6, path := "par5", idx := some 18 }, target := { art := BrLaw.Norms.Lei12865_2013.art6, path := "par4", idx := some 17 }, phrase := "§ 4º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art8, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei12865_2013.art6, path := "incIII", idx := some 2 }, phrase := "inciso III do art. 6" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art9, path := "par3", idx := some 19 }, target := { art := BrLaw.Norms.Lei12865_2013.art11, path := "", idx := none }, phrase := "art. 11" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art12_A, path := "par1", idx := some 4 }, target := { art := BrLaw.Norms.Lei12865_2013.art12_A, path := "incIV", idx := some 3 }, phrase := "inciso IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art12_A, path := "par4", idx := some 7 }, target := { art := BrLaw.Norms.Lei12865_2013.art12_A, path := "incIV", idx := some 3 }, phrase := "inciso IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art12_A, path := "par5", idx := some 8 }, target := { art := BrLaw.Norms.Lei12865_2013.art12_A, path := "incIII", idx := some 2 }, phrase := "inciso III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art12_B, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12865_2013.art6, path := "par4", idx := some 17 }, phrase := "§ 4º do art. 6º" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art12_B, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12865_2013.art12, path := "", idx := none }, phrase := "arts. 12 e 12-A" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art12_B, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12865_2013.art12_A, path := "", idx := none }, phrase := "arts. 12 e 12-A" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art12_C, path := "par1", idx := some 2 }, target := { art := BrLaw.Norms.Lei12865_2013.art12_C, path := "incI", idx := some 0 }, phrase := "incisos I e II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art12_C, path := "par1", idx := some 2 }, target := { art := BrLaw.Norms.Lei12865_2013.art12_C, path := "incII", idx := some 1 }, phrase := "incisos I e II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art17, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12249_2010.art65, path := "par18", idx := some 33 }, phrase := "§ 18 do art. 65" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art17, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei12249_2010.art65, path := "", idx := none }, phrase := "art. 65" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art17, path := "par2/incII", idx := some 3 }, target := { art := BrLaw.Norms.Lei12249_2010.art65, path := "par6", idx := some 12 }, phrase := "§ 6º do art. 65" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art17, path := "par4", idx := some 5 }, target := { art := BrLaw.Norms.Lei12249_2010.art65, path := "par32", idx := some 49 }, phrase := "§ 32 do art. 65" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art17, path := "par5", idx := some 6 }, target := { art := BrLaw.Norms.Lei12249_2010.art65, path := "", idx := none }, phrase := "art. 65" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art17, path := "par5", idx := some 6 }, target := { art := BrLaw.Norms.Lei12865_2013.art39, path := "par16", idx := some 23 }, phrase := "§ 16 do art. 39" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art31, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei10637_2002.art2, path := "", idx := none }, phrase := "caput do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art31, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei10833_2003.art2, path := "", idx := none }, phrase := "caput do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art31, path := "par3/incI", idx := some 9 }, target := { art := BrLaw.Norms.Lei12865_2013.art31, path := "par2/incI", idx := some 2 }, phrase := "inciso I do § 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art31, path := "par3/incII", idx := some 14 }, target := { art := BrLaw.Norms.Lei12865_2013.art31, path := "par2/incII", idx := some 3 }, phrase := "inciso II do § 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art32, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10637_2002.art31, path := "", idx := none }, phrase := "art. 31" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art32, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10637_2002.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art32, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10833_2003.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art32, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10865_2004.art15, path := "", idx := none }, phrase := "art. 15" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art32, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei12865_2013.art31, path := "", idx := none }, phrase := "art. 31" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art39, path := "par13", idx := some 18 }, target := { art := BrLaw.Norms.Lei10522_2002.art11, path := "", idx := none }, phrase := "art. 11" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art39, path := "par13", idx := some 18 }, target := { art := BrLaw.Norms.Lei10522_2002.art12, path := "", idx := none }, phrase := "art. 12" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art39, path := "par13", idx := some 18 }, target := { art := BrLaw.Norms.Lei10522_2002.art13, path := "", idx := none }, phrase := "caput do art. 13" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art39, path := "par13", idx := some 18 }, target := { art := BrLaw.Norms.Lei10522_2002.art14, path := "incIX", idx := some 8 }, phrase := "inciso IX do art. 14" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art40, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Lei5172_1966.art151, path := "", idx := none }, phrase := "art. 151" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art40, path := "par7", idx := some 8 }, target := { art := BrLaw.Norms.Lei12865_2013.art40, path := "par8/incII", idx := some 11 }, phrase := "inciso II do § 8º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art40, path := "par8/incIII", idx := some 12 }, target := { art := BrLaw.Norms.Lei6404_1976.art243, path := "par2", idx := some 1 }, phrase := "§ 2º do art. 243" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art40, path := "par15", idx := some 23 }, target := { art := BrLaw.Norms.Lei10522_2002.art11, path := "", idx := none }, phrase := "art. 11" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art40, path := "par15", idx := some 23 }, target := { art := BrLaw.Norms.Lei10522_2002.art12, path := "", idx := none }, phrase := "art. 12" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art40, path := "par15", idx := some 23 }, target := { art := BrLaw.Norms.Lei10522_2002.art13, path := "", idx := none }, phrase := "caput do art. 13" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art40, path := "par15", idx := some 23 }, target := { art := BrLaw.Norms.Lei10522_2002.art14, path := "", idx := none }, phrase := "caput do art. 14" },
  { citing := { art := BrLaw.Norms.Lei12865_2013.art43, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei12865_2013.art34, path := "", idx := none }, phrase := "art. 34" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei12865_2013Refs
