import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.DL2848_1940
import BrLaw.Norms.Lei8987_1995
import BrLaw.Norms.Lei9250_1995
import BrLaw.Norms.Lei9427_1996

/-! Cross-references from Energia Elétrica / ANEEL (9.427/1996), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei9427_1996Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei9427_1996.art3, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8987_1995.art29, path := "", idx := none }, phrase := "art. 29" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art3, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8987_1995.art30, path := "", idx := none }, phrase := "art. 30" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art3, path := "incXVI", idx := some 15 }, target := { art := BrLaw.Norms.Lei9427_1996.art3, path := "incXV", idx := some 14 }, phrase := "inciso XV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art3, path := "par8", idx := some 34 }, target := { art := BrLaw.Norms.Lei9427_1996.art3, path := "incXXII", idx := some 23 }, phrase := "inciso XXII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art3_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8987_1995.art29, path := "", idx := none }, phrase := "art. 29" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art3_A, path := "par1", idx := some 2 }, target := { art := BrLaw.Norms.Lei8987_1995.art29, path := "incIV", idx := some 3 }, phrase := "inciso IV do art. 29" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art3_A, path := "par1", idx := some 2 }, target := { art := BrLaw.Norms.Lei9427_1996.art3_A, path := "incI", idx := some 0 }, phrase := "incisos I e II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art3_A, path := "par1", idx := some 2 }, target := { art := BrLaw.Norms.Lei9427_1996.art3_A, path := "incII", idx := some 1 }, phrase := "incisos I e II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art3_A, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Lei9427_1996.art3_A, path := "incI", idx := some 0 }, phrase := "inciso I do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art3_A, path := "par3", idx := some 4 }, target := { art := BrLaw.Norms.Lei9427_1996.art3_A, path := "incII", idx := some 1 }, phrase := "inciso II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art3_A, path := "par4", idx := some 5 }, target := { art := BrLaw.Norms.Lei8987_1995.art29, path := "", idx := none }, phrase := "art. 29" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art3_B, path := "par1/incI", idx := some 1 }, target := { art := BrLaw.Norms.Lei9250_1995.art39, path := "par4", idx := some 3 }, phrase := "§ 4º do art. 39" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art3_B, path := "par3", idx := some 7 }, target := { art := BrLaw.Norms.Lei9427_1996.art3_B, path := "par1/incII", idx := some 2 }, phrase := "inciso II do § 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art3_B, path := "par4", idx := some 10 }, target := { art := BrLaw.Norms.Lei9427_1996.art3_B, path := "par3", idx := some 7 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art3_B, path := "par5", idx := some 11 }, target := { art := BrLaw.Norms.Lei9427_1996.art3_B, path := "par3", idx := some 7 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art3_B, path := "par7", idx := some 13 }, target := { art := BrLaw.Norms.Lei9427_1996.art3_B, path := "par6", idx := some 12 }, phrase := "§ 6º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art5, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9427_1996.art29, path := "", idx := none }, phrase := "art. 29" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art5, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.CF88.art52, path := "incIII/ali_f", idx := some 8 }, phrase := "alínea \"f\" do inciso III do art. 52" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art9, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.DL2848_1940.art321, path := "", idx := none }, phrase := "art. 321" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art10, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9427_1996.art29, path := "", idx := none }, phrase := "art. 29" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art11, path := "paru", idx := some 7 }, target := { art := BrLaw.Norms.CF88.art165, path := "par5/incI", idx := some 8 }, phrase := "inciso I do § 5º do art. 165" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art13, path := "par2/incIV", idx := some 5 }, target := { art := BrLaw.Norms.CF88.art159, path := "incI/ali_c", idx := some 3 }, phrase := "alínea c do inciso I do art. 159" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art15, path := "par1", idx := some 4 }, target := { art := BrLaw.Norms.Lei9427_1996.art15, path := "incIV", idx := some 3 }, phrase := "inciso IV deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art16, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8987_1995.art23, path := "incV", idx := some 4 }, phrase := "inciso V do art. 23" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art19, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8987_1995.art36, path := "", idx := none }, phrase := "art. 36" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art20, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art21, path := "incXII/ali_b", idx := some 13 }, phrase := "alínea b do inciso XII do art. 21" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art20, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art23, path := "incXI", idx := some 10 }, phrase := "inciso XI do art. 23" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art26, path := "par1", idx := some 6 }, target := { art := BrLaw.Norms.Lei9427_1996.art26, path := "incI", idx := some 0 }, phrase := "inciso I do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art26, path := "par1-E", idx := some 17 }, target := { art := BrLaw.Norms.Lei9427_1996.art26, path := "par1-D", idx := some 16 }, phrase := "§ 1º-D deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art26, path := "par1-H", idx := some 20 }, target := { art := BrLaw.Norms.Lei9427_1996.art26, path := "par1-G", idx := some 19 }, phrase := "§ 1º-G deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art26, path := "par1-I", idx := some 21 }, target := { art := BrLaw.Norms.Lei9427_1996.art26, path := "par1-G", idx := some 19 }, phrase := "§ 1º-G deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art26, path := "par1-J", idx := some 22 }, target := { art := BrLaw.Norms.Lei9427_1996.art26, path := "par1-G", idx := some 19 }, phrase := "§ 1º-G deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art26, path := "par1-W", idx := some 35 }, target := { art := BrLaw.Norms.Lei9427_1996.art26, path := "par1-C", idx := some 13 }, phrase := "§ 1º-C deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art26, path := "par4", idx := some 39 }, target := { art := BrLaw.Norms.Lei9427_1996.art26, path := "incI", idx := some 0 }, phrase := "inciso I do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art26, path := "par5", idx := some 40 }, target := { art := BrLaw.Norms.Lei9427_1996.art26, path := "incI", idx := some 0 }, phrase := "incisos I e VI do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art26, path := "par5", idx := some 40 }, target := { art := BrLaw.Norms.Lei9427_1996.art26, path := "incVI", idx := some 5 }, phrase := "incisos I e VI do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art26, path := "par5", idx := some 40 }, target := { art := BrLaw.Norms.Lei9427_1996.art26, path := "par1", idx := some 6 }, phrase := "§§ 1º e 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art26, path := "par5", idx := some 40 }, target := { art := BrLaw.Norms.Lei9427_1996.art26, path := "par2", idx := some 37 }, phrase := "§§ 1º e 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art26, path := "par6", idx := some 41 }, target := { art := BrLaw.Norms.Lei9427_1996.art26, path := "incV", idx := some 4 }, phrase := "inciso V deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art26, path := "par7", idx := some 42 }, target := { art := BrLaw.Norms.Lei9427_1996.art26, path := "incV", idx := some 4 }, phrase := "inciso V deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art26, path := "par8", idx := some 43 }, target := { art := BrLaw.Norms.Lei9427_1996.art26, path := "par5", idx := some 40 }, phrase := "§ 5º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art26, path := "par14/incI", idx := some 50 }, target := { art := BrLaw.Norms.Lei9427_1996.art26, path := "par5", idx := some 40 }, phrase := "§ 5º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art29, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9427_1996.art5, path := "paru", idx := some 0 }, phrase := "parágrafo único do art. 5º" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art31, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.CF88.art20, path := "par1", idx := some 11 }, phrase := "§ 1º do art. 20" },
  { citing := { art := BrLaw.Norms.Lei9427_1996.art34, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9427_1996.art29, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 29" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei9427_1996Refs
