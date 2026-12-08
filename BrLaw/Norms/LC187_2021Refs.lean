import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.DL5452_1943
import BrLaw.Norms.LC123_2006
import BrLaw.Norms.LC187_2021
import BrLaw.Norms.Lei10406_2002
import BrLaw.Norms.Lei10741_2003
import BrLaw.Norms.Lei11096_2005
import BrLaw.Norms.Lei13019_2014

/-! Cross-references from LC 187/2021, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.LC187_2021Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.LC187_2021.art1, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art146, path := "incII", idx := some 1 }, phrase := "inciso II do caput do art. 146" },
  { citing := { art := BrLaw.Norms.LC187_2021.art1, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art195, path := "par7", idx := some 14 }, phrase := "§ 7º do art. 195" },
  { citing := { art := BrLaw.Norms.LC187_2021.art3, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art195, path := "par7", idx := some 14 }, phrase := "§ 7º do art. 195" },
  { citing := { art := BrLaw.Norms.LC187_2021.art3, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.CF88.art195, path := "par7", idx := some 14 }, phrase := "§ 7º do art. 195" },
  { citing := { art := BrLaw.Norms.LC187_2021.art3, path := "incVII", idx := some 6 }, target := { art := BrLaw.Norms.LC123_2006.art3, path := "incII", idx := some 1 }, phrase := "inciso II do caput do art. 3º" },
  { citing := { art := BrLaw.Norms.LC187_2021.art3, path := "par1", idx := some 8 }, target := { art := BrLaw.Norms.LC187_2021.art3, path := "incI", idx := some 0 }, phrase := "inciso I do caput deste artigo" },
  { citing := { art := BrLaw.Norms.LC187_2021.art3, path := "par2", idx := some 13 }, target := { art := BrLaw.Norms.LC187_2021.art3, path := "par1", idx := some 8 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.LC187_2021.art4, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art195, path := "", idx := none }, phrase := "caput do art. 195" },
  { citing := { art := BrLaw.Norms.LC187_2021.art4, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art239, path := "", idx := none }, phrase := "art. 239" },
  { citing := { art := BrLaw.Norms.LC187_2021.art6, path := "", idx := none }, target := { art := BrLaw.Norms.LC187_2021.art34, path := "", idx := none }, phrase := "art. 34" },
  { citing := { art := BrLaw.Norms.LC187_2021.art6, path := "", idx := none }, target := { art := BrLaw.Norms.LC187_2021.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.LC187_2021.art6, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.LC187_2021.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.LC187_2021.art7, path := "par2", idx := some 6 }, target := { art := BrLaw.Norms.LC187_2021.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.LC187_2021.art9, path := "par1", idx := some 2 }, target := { art := BrLaw.Norms.LC187_2021.art9, path := "incII", idx := some 1 }, phrase := "inciso II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.LC187_2021.art9, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.LC187_2021.art9, path := "incII", idx := some 1 }, phrase := "inciso II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.LC187_2021.art9, path := "par3", idx := some 4 }, target := { art := BrLaw.Norms.LC187_2021.art9, path := "par2", idx := some 3 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.LC187_2021.art9, path := "par4", idx := some 5 }, target := { art := BrLaw.Norms.LC187_2021.art9, path := "incII", idx := some 1 }, phrase := "inciso II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.LC187_2021.art9, path := "par5", idx := some 6 }, target := { art := BrLaw.Norms.LC187_2021.art9, path := "incI", idx := some 0 }, phrase := "incisos I e II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.LC187_2021.art9, path := "par5", idx := some 6 }, target := { art := BrLaw.Norms.LC187_2021.art9, path := "incII", idx := some 1 }, phrase := "incisos I e II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.LC187_2021.art11, path := "", idx := none }, target := { art := BrLaw.Norms.LC187_2021.art9, path := "incII", idx := some 1 }, phrase := "inciso II do caput do art. 9º" },
  { citing := { art := BrLaw.Norms.LC187_2021.art11, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.LC187_2021.art9, path := "incII", idx := some 1 }, phrase := "inciso II do caput do art. 9º" },
  { citing := { art := BrLaw.Norms.LC187_2021.art16, path := "", idx := none }, target := { art := BrLaw.Norms.LC187_2021.art15, path := "", idx := none }, phrase := "art. 15" },
  { citing := { art := BrLaw.Norms.LC187_2021.art16, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.LC187_2021.art14, path := "par1", idx := some 4 }, phrase := "§ 1º do art. 14" },
  { citing := { art := BrLaw.Norms.LC187_2021.art16, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.LC187_2021.art16, path := "par2", idx := some 1 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.LC187_2021.art16, path := "par5", idx := some 4 }, target := { art := BrLaw.Norms.LC187_2021.art16, path := "par4", idx := some 3 }, phrase := "§ 4º deste artigo" },
  { citing := { art := BrLaw.Norms.LC187_2021.art19, path := "par3", idx := some 4 }, target := { art := BrLaw.Norms.LC187_2021.art19, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.LC187_2021.art19, path := "par4", idx := some 5 }, target := { art := BrLaw.Norms.LC187_2021.art19, path := "par3", idx := some 4 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.LC187_2021.art19, path := "par10", idx := some 17 }, target := { art := BrLaw.Norms.LC187_2021.art19, path := "par9", idx := some 16 }, phrase := "§ 9º deste artigo" },
  { citing := { art := BrLaw.Norms.LC187_2021.art20, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.LC187_2021.art19, path := "", idx := none }, phrase := "art. 19" },
  { citing := { art := BrLaw.Norms.LC187_2021.art20, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.LC187_2021.art20, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.LC187_2021.art20, path := "par3", idx := some 4 }, target := { art := BrLaw.Norms.LC187_2021.art20, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.LC187_2021.art20, path := "par4", idx := some 7 }, target := { art := BrLaw.Norms.LC187_2021.art20, path := "par3", idx := some 4 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.LC187_2021.art20, path := "par6", idx := some 9 }, target := { art := BrLaw.Norms.LC187_2021.art19, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 19" },
  { citing := { art := BrLaw.Norms.LC187_2021.art20, path := "par6", idx := some 9 }, target := { art := BrLaw.Norms.LC187_2021.art20, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.LC187_2021.art20, path := "par8", idx := some 11 }, target := { art := BrLaw.Norms.LC187_2021.art20, path := "par7", idx := some 10 }, phrase := "§ 7º deste artigo" },
  { citing := { art := BrLaw.Norms.LC187_2021.art21, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11096_2005.art11_A, path := "", idx := none }, phrase := "caput do art. 11-A" },
  { citing := { art := BrLaw.Norms.LC187_2021.art21, path := "", idx := none }, target := { art := BrLaw.Norms.LC187_2021.art20, path := "", idx := none }, phrase := "art. 20" },
  { citing := { art := BrLaw.Norms.LC187_2021.art21, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.LC187_2021.art20, path := "par6", idx := some 9 }, phrase := "§ 6º do art. 20" },
  { citing := { art := BrLaw.Norms.LC187_2021.art21, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.LC187_2021.art19, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 19" },
  { citing := { art := BrLaw.Norms.LC187_2021.art22, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11096_2005.art10_A, path := "", idx := none }, phrase := "art. 10-A" },
  { citing := { art := BrLaw.Norms.LC187_2021.art22, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.LC187_2021.art19, path := "", idx := none }, phrase := "art. 19" },
  { citing := { art := BrLaw.Norms.LC187_2021.art22, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.LC187_2021.art22, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.LC187_2021.art22, path := "par3", idx := some 4 }, target := { art := BrLaw.Norms.LC187_2021.art22, path := "par1/incII", idx := some 2 }, phrase := "inciso II do § 1º deste artigo" },
  { citing := { art := BrLaw.Norms.LC187_2021.art22, path := "par4", idx := some 5 }, target := { art := BrLaw.Norms.LC187_2021.art20, path := "par6", idx := some 9 }, phrase := "§ 6º do art. 20" },
  { citing := { art := BrLaw.Norms.LC187_2021.art22, path := "par4", idx := some 5 }, target := { art := BrLaw.Norms.LC187_2021.art22, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.LC187_2021.art23, path := "", idx := none }, target := { art := BrLaw.Norms.LC187_2021.art20, path := "", idx := none }, phrase := "art. 20" },
  { citing := { art := BrLaw.Norms.LC187_2021.art24, path := "", idx := none }, target := { art := BrLaw.Norms.LC187_2021.art20, path := "par1/incI", idx := some 1 }, phrase := "inciso I do § 1º do art. 20" },
  { citing := { art := BrLaw.Norms.LC187_2021.art24, path := "", idx := none }, target := { art := BrLaw.Norms.LC187_2021.art20, path := "", idx := none }, phrase := "arts. 20, 21, 22 e 23" },
  { citing := { art := BrLaw.Norms.LC187_2021.art24, path := "", idx := none }, target := { art := BrLaw.Norms.LC187_2021.art21, path := "", idx := none }, phrase := "arts. 20, 21, 22 e 23" },
  { citing := { art := BrLaw.Norms.LC187_2021.art24, path := "", idx := none }, target := { art := BrLaw.Norms.LC187_2021.art22, path := "", idx := none }, phrase := "arts. 20, 21, 22 e 23" },
  { citing := { art := BrLaw.Norms.LC187_2021.art24, path := "", idx := none }, target := { art := BrLaw.Norms.LC187_2021.art23, path := "", idx := none }, phrase := "arts. 20, 21, 22 e 23" },
  { citing := { art := BrLaw.Norms.LC187_2021.art24, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.LC187_2021.art21, path := "", idx := none }, phrase := "arts. 21 e 22" },
  { citing := { art := BrLaw.Norms.LC187_2021.art24, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.LC187_2021.art22, path := "", idx := none }, phrase := "arts. 21 e 22" },
  { citing := { art := BrLaw.Norms.LC187_2021.art26, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.LC187_2021.art23, path := "paru", idx := some 0 }, phrase := "parágrafo único do art. 23" },
  { citing := { art := BrLaw.Norms.LC187_2021.art26, path := "par5", idx := some 4 }, target := { art := BrLaw.Norms.LC187_2021.art19, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 19" },
  { citing := { art := BrLaw.Norms.LC187_2021.art28, path := "", idx := none }, target := { art := BrLaw.Norms.LC187_2021.art20, path := "", idx := none }, phrase := "arts. 20, 21, 22 e 23" },
  { citing := { art := BrLaw.Norms.LC187_2021.art28, path := "", idx := none }, target := { art := BrLaw.Norms.LC187_2021.art21, path := "", idx := none }, phrase := "arts. 20, 21, 22 e 23" },
  { citing := { art := BrLaw.Norms.LC187_2021.art28, path := "", idx := none }, target := { art := BrLaw.Norms.LC187_2021.art22, path := "", idx := none }, phrase := "arts. 20, 21, 22 e 23" },
  { citing := { art := BrLaw.Norms.LC187_2021.art28, path := "", idx := none }, target := { art := BrLaw.Norms.LC187_2021.art23, path := "", idx := none }, phrase := "arts. 20, 21, 22 e 23" },
  { citing := { art := BrLaw.Norms.LC187_2021.art29, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.DL5452_1943.art430, path := "incII", idx := some 1 }, phrase := "inciso II do caput do art. 430" },
  { citing := { art := BrLaw.Norms.LC187_2021.art29, path := "paru", idx := some 4 }, target := { art := BrLaw.Norms.Lei10741_2003.art35, path := "", idx := none }, phrase := "art. 35" },
  { citing := { art := BrLaw.Norms.LC187_2021.art30, path := "", idx := none }, target := { art := BrLaw.Norms.LC187_2021.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.LC187_2021.art31, path := "incV/ali_b", idx := some 6 }, target := { art := BrLaw.Norms.LC187_2021.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.LC187_2021.art31, path := "par3", idx := some 9 }, target := { art := BrLaw.Norms.LC187_2021.art31, path := "incII", idx := some 1 }, phrase := "incisos II e III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.LC187_2021.art31, path := "par3", idx := some 9 }, target := { art := BrLaw.Norms.LC187_2021.art31, path := "incIII", idx := some 2 }, phrase := "incisos II e III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.LC187_2021.art31, path := "par4", idx := some 12 }, target := { art := BrLaw.Norms.LC187_2021.art30, path := "", idx := none }, phrase := "art. 30" },
  { citing := { art := BrLaw.Norms.LC187_2021.art31, path := "par6", idx := some 14 }, target := { art := BrLaw.Norms.LC187_2021.art31, path := "par5", idx := some 13 }, phrase := "§ 5º deste artigo" },
  { citing := { art := BrLaw.Norms.LC187_2021.art31, path := "par7", idx := some 18 }, target := { art := BrLaw.Norms.LC187_2021.art30, path := "", idx := none }, phrase := "art. 30" },
  { citing := { art := BrLaw.Norms.LC187_2021.art32, path := "par4", idx := some 5 }, target := { art := BrLaw.Norms.Lei10406_2002.art44, path := "", idx := none }, phrase := "caput do art. 44" },
  { citing := { art := BrLaw.Norms.LC187_2021.art32, path := "par4", idx := some 5 }, target := { art := BrLaw.Norms.Lei13019_2014.art2, path := "incI/ali_a", idx := some 1 }, phrase := "alínea a do inciso I do caput do art. 2º" },
  { citing := { art := BrLaw.Norms.LC187_2021.art32, path := "par4", idx := some 5 }, target := { art := BrLaw.Norms.LC187_2021.art32, path := "par2", idx := some 3 }, phrase := "§§ 2º e 3º deste artigo" },
  { citing := { art := BrLaw.Norms.LC187_2021.art32, path := "par4", idx := some 5 }, target := { art := BrLaw.Norms.LC187_2021.art32, path := "par3", idx := some 4 }, phrase := "§§ 2º e 3º deste artigo" },
  { citing := { art := BrLaw.Norms.LC187_2021.art32, path := "par6", idx := some 7 }, target := { art := BrLaw.Norms.LC187_2021.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.LC187_2021.art33, path := "", idx := none }, target := { art := BrLaw.Norms.LC187_2021.art32, path := "", idx := none }, phrase := "art. 32" },
  { citing := { art := BrLaw.Norms.LC187_2021.art33, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.LC187_2021.art32, path := "par5", idx := some 6 }, phrase := "§ 5º do art. 32" },
  { citing := { art := BrLaw.Norms.LC187_2021.art33, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.LC187_2021.art32, path := "", idx := none }, phrase := "art. 32" },
  { citing := { art := BrLaw.Norms.LC187_2021.art34, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.LC187_2021.art34, path := "par2", idx := some 1 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.LC187_2021.art34, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.LC187_2021.art34, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.LC187_2021.art35, path := "par3", idx := some 7 }, target := { art := BrLaw.Norms.LC187_2021.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.LC187_2021.art35, path := "par4", idx := some 10 }, target := { art := BrLaw.Norms.LC187_2021.art29, path := "incII", idx := some 1 }, phrase := "inciso II do caput do art. 29" },
  { citing := { art := BrLaw.Norms.LC187_2021.art35, path := "par4", idx := some 10 }, target := { art := BrLaw.Norms.LC187_2021.art31, path := "", idx := none }, phrase := "art. 31" },
  { citing := { art := BrLaw.Norms.LC187_2021.art35, path := "par4/incI", idx := some 11 }, target := { art := BrLaw.Norms.LC187_2021.art7, path := "par1", idx := some 5 }, phrase := "§ 1º do art. 7º" },
  { citing := { art := BrLaw.Norms.LC187_2021.art35, path := "par4/incII", idx := some 12 }, target := { art := BrLaw.Norms.LC187_2021.art18, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 18" },
  { citing := { art := BrLaw.Norms.LC187_2021.art38, path := "", idx := none }, target := { art := BrLaw.Norms.LC187_2021.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.LC187_2021.art38, path := "par2", idx := some 6 }, target := { art := BrLaw.Norms.LC187_2021.art38, path := "par1/incII", idx := some 2 }, phrase := "inciso II do § 1º deste artigo" },
  { citing := { art := BrLaw.Norms.LC187_2021.art38, path := "par2", idx := some 6 }, target := { art := BrLaw.Norms.LC187_2021.art38, path := "par4", idx := some 8 }, phrase := "§ 4º deste artigo" },
  { citing := { art := BrLaw.Norms.LC187_2021.art38, path := "par6", idx := some 10 }, target := { art := BrLaw.Norms.LC187_2021.art38, path := "par4", idx := some 8 }, phrase := "§ 4º deste artigo" },
  { citing := { art := BrLaw.Norms.LC187_2021.art38, path := "par6", idx := some 10 }, target := { art := BrLaw.Norms.LC187_2021.art38, path := "par2", idx := some 6 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.LC187_2021.art40, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.CF88.art195, path := "par7", idx := some 14 }, phrase := "§ 7º do art. 195" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.LC187_2021Refs
