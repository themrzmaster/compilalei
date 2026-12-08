import BrLaw.Kernel.Basic
import BrLaw.Norms.Lei10406_2002
import BrLaw.Norms.Lei11101_2005
import BrLaw.Norms.Lei13105_2015
import BrLaw.Norms.Lei6015_1973
import BrLaw.Norms.Lei9514_1997

/-! Cross-references from Lei 9.514/1997, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei9514_1997Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei9514_1997.art17, path := "par1", idx := some 4 }, target := { art := BrLaw.Norms.Lei9514_1997.art17, path := "incII", idx := some 1 }, phrase := "incisos II, III e IV deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art17, path := "par1", idx := some 4 }, target := { art := BrLaw.Norms.Lei9514_1997.art17, path := "incIII", idx := some 2 }, phrase := "incisos II, III e IV deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art17, path := "par1", idx := some 4 }, target := { art := BrLaw.Norms.Lei9514_1997.art17, path := "incIV", idx := some 3 }, phrase := "incisos II, III e IV deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art17, path := "par2", idx := some 5 }, target := { art := BrLaw.Norms.Lei9514_1997.art17, path := "incIII", idx := some 2 }, phrase := "inciso III deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art19, path := "par1", idx := some 4 }, target := { art := BrLaw.Norms.Lei9514_1997.art19, path := "incIV", idx := some 3 }, phrase := "inciso IV deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art22, path := "par2", idx := some 7 }, target := { art := BrLaw.Norms.Lei9514_1997.art22, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art22, path := "par5", idx := some 10 }, target := { art := BrLaw.Norms.Lei10406_2002.art346, path := "incI", idx := some 0 }, phrase := "inciso I do caput do art. 346" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art22, path := "par6", idx := some 11 }, target := { art := BrLaw.Norms.Lei9514_1997.art31, path := "", idx := none }, phrase := "art. 31" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art22, path := "par7", idx := some 12 }, target := { art := BrLaw.Norms.Lei9514_1997.art22, path := "par3", idx := some 8 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art22, path := "par8", idx := some 13 }, target := { art := BrLaw.Norms.Lei9514_1997.art22, path := "par6", idx := some 11 }, phrase := "§ 6º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art22, path := "par9", idx := some 14 }, target := { art := BrLaw.Norms.Lei9514_1997.art26, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 26" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art22, path := "par9", idx := some 14 }, target := { art := BrLaw.Norms.Lei9514_1997.art22, path := "par6", idx := some 11 }, phrase := "§ 6º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art22, path := "par10", idx := some 15 }, target := { art := BrLaw.Norms.Lei11101_2005.art49, path := "par3", idx := some 2 }, phrase := "§ 3º do art. 49" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art24, path := "incVII", idx := some 6 }, target := { art := BrLaw.Norms.Lei9514_1997.art26_A, path := "", idx := none }, phrase := "arts. 26-A, 27 e 27-A" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art24, path := "incVII", idx := some 6 }, target := { art := BrLaw.Norms.Lei9514_1997.art27, path := "", idx := none }, phrase := "arts. 26-A, 27 e 27-A" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art24, path := "incVII", idx := some 6 }, target := { art := BrLaw.Norms.Lei9514_1997.art27_A, path := "", idx := none }, phrase := "arts. 26-A, 27 e 27-A" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art24, path := "paru", idx := some 7 }, target := { art := BrLaw.Norms.Lei9514_1997.art24, path := "incVI", idx := some 5 }, phrase := "inciso VI do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art25, path := "par1-A", idx := some 1 }, target := { art := BrLaw.Norms.Lei9514_1997.art25, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art26, path := "par2-A", idx := some 3 }, target := { art := BrLaw.Norms.Lei9514_1997.art26, path := "par2", idx := some 2 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art26, path := "par3", idx := some 4 }, target := { art := BrLaw.Norms.Lei6015_1973.art160, path := "", idx := none }, phrase := "art. 160" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art26, path := "par3", idx := some 4 }, target := { art := BrLaw.Norms.Lei9514_1997.art26_A, path := "", idx := none }, phrase := "arts. 26-A, 27 e 27-A" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art26, path := "par3", idx := some 4 }, target := { art := BrLaw.Norms.Lei9514_1997.art27, path := "", idx := none }, phrase := "arts. 26-A, 27 e 27-A" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art26, path := "par3", idx := some 4 }, target := { art := BrLaw.Norms.Lei9514_1997.art27_A, path := "", idx := none }, phrase := "arts. 26-A, 27 e 27-A" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art26, path := "par3-A", idx := some 5 }, target := { art := BrLaw.Norms.Lei13105_2015.art252, path := "", idx := none }, phrase := "arts. 252, 253 e 254" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art26, path := "par3-A", idx := some 5 }, target := { art := BrLaw.Norms.Lei13105_2015.art253, path := "", idx := none }, phrase := "arts. 252, 253 e 254" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art26, path := "par3-A", idx := some 5 }, target := { art := BrLaw.Norms.Lei13105_2015.art254, path := "", idx := none }, phrase := "arts. 252, 253 e 254" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art26, path := "par4-C", idx := some 10 }, target := { art := BrLaw.Norms.Lei9514_1997.art26, path := "par4", idx := some 7 }, phrase := "§ 4º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art26, path := "par8", idx := some 16 }, target := { art := BrLaw.Norms.Lei9514_1997.art27, path := "", idx := none }, phrase := "art. 27" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art26_A, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei9514_1997.art26, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 26" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art26_A, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei9514_1997.art27, path := "par3/incII", idx := some 6 }, phrase := "inciso II do § 3º do art. 27" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art26_A, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei9514_1997.art26_A, path := "par3", idx := some 2 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art27, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9514_1997.art26, path := "par7", idx := some 15 }, phrase := "§ 7º do art. 26" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art27, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei9514_1997.art24, path := "paru", idx := some 7 }, phrase := "parágrafo único do art. 24" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art27, path := "par2-A", idx := some 2 }, target := { art := BrLaw.Norms.Lei9514_1997.art27, path := "par1", idx := some 0 }, phrase := "§§ 1º e 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art27, path := "par2-A", idx := some 2 }, target := { art := BrLaw.Norms.Lei9514_1997.art27, path := "par2", idx := some 1 }, phrase := "§§ 1º e 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art27, path := "par4", idx := some 8 }, target := { art := BrLaw.Norms.Lei10406_2002.art516, path := "", idx := none }, phrase := "art. 516" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art27, path := "par4", idx := some 8 }, target := { art := BrLaw.Norms.Lei9514_1997.art27, path := "par3", idx := some 4 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art27, path := "par5", idx := some 9 }, target := { art := BrLaw.Norms.Lei9514_1997.art27, path := "par4", idx := some 8 }, phrase := "§ 4º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art27, path := "par5-A", idx := some 10 }, target := { art := BrLaw.Norms.Lei9514_1997.art26_A, path := "par4", idx := some 3 }, phrase := "§ 4º do art. 26-A" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art27, path := "par5-A", idx := some 10 }, target := { art := BrLaw.Norms.Lei9514_1997.art27, path := "par3", idx := some 4 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art27, path := "par6-A", idx := some 12 }, target := { art := BrLaw.Norms.Lei9514_1997.art27, path := "par2", idx := some 1 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art27, path := "par9", idx := some 15 }, target := { art := BrLaw.Norms.Lei9514_1997.art27, path := "par2-B", idx := some 3 }, phrase := "§ 2º-B deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art27, path := "par12", idx := some 18 }, target := { art := BrLaw.Norms.Lei9514_1997.art27, path := "par11", idx := some 17 }, phrase := "§ 11 deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art27_A, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei9514_1997.art27, path := "", idx := none }, phrase := "art. 27" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art30, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9514_1997.art26, path := "", idx := none }, phrase := "art. 26" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art30, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9514_1997.art26_A, path := "", idx := none }, phrase := "arts. 26-A, 27 e 27-A" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art30, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9514_1997.art27, path := "", idx := none }, phrase := "arts. 26-A, 27 e 27-A" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art30, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9514_1997.art27_A, path := "", idx := none }, phrase := "arts. 26-A, 27 e 27-A" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art33, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10406_2002.art647, path := "", idx := none }, phrase := "arts. 647 e 648" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art33, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10406_2002.art648, path := "", idx := none }, phrase := "arts. 647 e 648" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art33_B, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9514_1997.art33_A, path := "", idx := none }, phrase := "art. 33-A" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art33_C, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9514_1997.art33_A, path := "", idx := none }, phrase := "art. 33-A" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art33_E, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9514_1997.art31, path := "paru", idx := some 0 }, phrase := "parágrafo único do art. 31" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art35, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9514_1997.art3, path := "", idx := none }, phrase := "arts. 3º, 18 e 28" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art35, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9514_1997.art18, path := "", idx := none }, phrase := "arts. 3º, 18 e 28" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art35, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9514_1997.art28, path := "", idx := none }, phrase := "arts. 3º, 18 e 28" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art36, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9514_1997.art6, path := "", idx := none }, phrase := "arts. 6º, 7º e 8º" },
  { citing := { art := BrLaw.Norms.Lei9514_1997.art37_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9514_1997.art24, path := "paru", idx := some 7 }, phrase := "parágrafo único do art. 24" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei9514_1997Refs
