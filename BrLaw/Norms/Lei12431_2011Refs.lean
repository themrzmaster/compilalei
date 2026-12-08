import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.DL37_1966
import BrLaw.Norms.Lei10406_2002
import BrLaw.Norms.Lei10637_2002
import BrLaw.Norms.Lei10833_2003
import BrLaw.Norms.Lei11033_2004
import BrLaw.Norms.Lei12431_2011
import BrLaw.Norms.Lei9430_1996

/-! Cross-references from Lei 12.431/2011, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei12431_2011Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei12431_2011.art1, path := "par5", idx := some 37 }, target := { art := BrLaw.Norms.Lei12431_2011.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei12431_2011.art1, path := "par10", idx := some 48 }, target := { art := BrLaw.Norms.Lei9430_1996.art24, path := "", idx := none }, phrase := "art. 24" },
  { citing := { art := BrLaw.Norms.Lei12431_2011.art2, path := "par1", idx := some 2 }, target := { art := BrLaw.Norms.Lei12431_2011.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei12431_2011.art2, path := "par1", idx := some 2 }, target := { art := BrLaw.Norms.Lei12431_2011.art1, path := "par2", idx := some 31 }, phrase := "§ 2º do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei12431_2011.art2, path := "par9", idx := some 13 }, target := { art := BrLaw.Norms.Lei12431_2011.art2, path := "par1-A", idx := some 3 }, phrase := "§ 1º-A deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12431_2011.art2, path := "par10", idx := some 16 }, target := { art := BrLaw.Norms.Lei12431_2011.art2, path := "par9/incI", idx := some 14 }, phrase := "inciso I do § 9º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12431_2011.art3, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12431_2011.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei12431_2011.art3, path := "par6", idx := some 14 }, target := { art := BrLaw.Norms.Lei11033_2004.art1, path := "", idx := none }, phrase := "caput do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei12431_2011.art15, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art21, path := "incXXIII", idx := some 28 }, phrase := "inciso XXIII do art. 21" },
  { citing := { art := BrLaw.Norms.Lei12431_2011.art15, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art49, path := "incXIV", idx := some 15 }, phrase := "inciso XIV do art. 49" },
  { citing := { art := BrLaw.Norms.Lei12431_2011.art15, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei10637_2002.art8, path := "incII", idx := some 1 }, phrase := "inciso II do art. 8º" },
  { citing := { art := BrLaw.Norms.Lei12431_2011.art15, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei10833_2003.art10, path := "incII", idx := some 1 }, phrase := "inciso II do art. 10" },
  { citing := { art := BrLaw.Norms.Lei12431_2011.art16, path := "par5", idx := some 7 }, target := { art := BrLaw.Norms.DL37_1966.art17, path := "", idx := none }, phrase := "art. 17" },
  { citing := { art := BrLaw.Norms.Lei12431_2011.art16_D, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12431_2011.art16, path := "", idx := none }, phrase := "arts. 16 e 16-A" },
  { citing := { art := BrLaw.Norms.Lei12431_2011.art16_D, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12431_2011.art16_A, path := "", idx := none }, phrase := "arts. 16 e 16-A" },
  { citing := { art := BrLaw.Norms.Lei12431_2011.art30, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art100, path := "", idx := none }, phrase := "art. 100" },
  { citing := { art := BrLaw.Norms.Lei12431_2011.art31, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12431_2011.art30, path := "par3", idx := some 2 }, phrase := "§ 3º do art. 30" },
  { citing := { art := BrLaw.Norms.Lei12431_2011.art34, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12431_2011.art33, path := "", idx := none }, phrase := "art. 33" },
  { citing := { art := BrLaw.Norms.Lei12431_2011.art35, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12431_2011.art34, path := "", idx := none }, phrase := "art. 34" },
  { citing := { art := BrLaw.Norms.Lei12431_2011.art36, path := "par7", idx := some 8 }, target := { art := BrLaw.Norms.Lei12431_2011.art39, path := "par4", idx := some 3 }, phrase := "§ 4º do art. 39" },
  { citing := { art := BrLaw.Norms.Lei12431_2011.art37, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12431_2011.art33, path := "paru", idx := some 0 }, phrase := "parágrafo único do art. 33" },
  { citing := { art := BrLaw.Norms.Lei12431_2011.art39, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art100, path := "par12", idx := some 16 }, phrase := "§ 12 do art. 100" },
  { citing := { art := BrLaw.Norms.Lei12431_2011.art42, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.adct_art78, path := "", idx := none }, phrase := "art. 78" },
  { citing := { art := BrLaw.Norms.Lei12431_2011.art42, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei12431_2011.art39, path := "par4", idx := some 3 }, phrase := "§ 4º do art. 39" },
  { citing := { art := BrLaw.Norms.Lei12431_2011.art43, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei10406_2002.art1097, path := "", idx := none }, phrase := "arts. 1.097 a 1.099" },
  { citing := { art := BrLaw.Norms.Lei12431_2011.art43, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei10406_2002.art1098, path := "", idx := none }, phrase := "arts. 1.097 a 1.099" },
  { citing := { art := BrLaw.Norms.Lei12431_2011.art43, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei10406_2002.art1099, path := "", idx := none }, phrase := "arts. 1.097 a 1.099" },
  { citing := { art := BrLaw.Norms.Lei12431_2011.art51, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12431_2011.art50, path := "", idx := none }, phrase := "art. 50" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei12431_2011Refs
