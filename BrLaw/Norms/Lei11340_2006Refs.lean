import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.DL2848_1940
import BrLaw.Norms.Lei10826_2003
import BrLaw.Norms.Lei11340_2006

/-! Cross-references from Lei Maria da Penha (11.340/2006), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei11340_2006Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei11340_2006.art1, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art226, path := "par8", idx := some 7 }, phrase := "§ 8º do art. 226" },
  { citing := { art := BrLaw.Norms.Lei11340_2006.art8, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.CF88.art1, path := "incIII", idx := some 2 }, phrase := "inciso III do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei11340_2006.art8, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.CF88.art3, path := "incIV", idx := some 3 }, phrase := "inciso IV do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei11340_2006.art8, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.CF88.art221, path := "incIV", idx := some 3 }, phrase := "inciso IV do art. 221" },
  { citing := { art := BrLaw.Norms.Lei11340_2006.art9, path := "par6", idx := some 8 }, target := { art := BrLaw.Norms.Lei11340_2006.art9, path := "par4", idx := some 6 }, phrase := "§§ 4º e 5º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11340_2006.art9, path := "par6", idx := some 8 }, target := { art := BrLaw.Norms.Lei11340_2006.art9, path := "par5", idx := some 7 }, phrase := "§§ 4º e 5º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11340_2006.art9, path := "par8", idx := some 10 }, target := { art := BrLaw.Norms.Lei11340_2006.art9, path := "par7", idx := some 9 }, phrase := "§ 7º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11340_2006.art12_C, path := "par1", idx := some 3 }, target := { art := BrLaw.Norms.Lei11340_2006.art12_C, path := "incII", idx := some 1 }, phrase := "incisos II e III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11340_2006.art12_C, path := "par1", idx := some 3 }, target := { art := BrLaw.Norms.Lei11340_2006.art12_C, path := "incIII", idx := some 2 }, phrase := "incisos II e III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11340_2006.art12_D, path := "paru", idx := some 2 }, target := { art := BrLaw.Norms.Lei11340_2006.art12_D, path := "incII", idx := some 1 }, phrase := "inciso II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11340_2006.art16_A, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art100, path := "par3", idx := some 2 }, phrase := "§ 3º do art. 100" },
  { citing := { art := BrLaw.Norms.Lei11340_2006.art22, path := "par2", idx := some 12 }, target := { art := BrLaw.Norms.Lei10826_2003.art6, path := "", idx := none }, phrase := "art. 6º" },
  { citing := { art := BrLaw.Norms.Lei11340_2006.art22, path := "par6", idx := some 16 }, target := { art := BrLaw.Norms.Lei11340_2006.art22, path := "incVIII", idx := some 10 }, phrase := "inciso VIII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11340_2006.art22, path := "par7", idx := some 17 }, target := { art := BrLaw.Norms.Lei11340_2006.art22, path := "incVIII", idx := some 10 }, phrase := "inciso VIII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11340_2006.art22, path := "par8", idx := some 18 }, target := { art := BrLaw.Norms.Lei11340_2006.art22, path := "incVIII", idx := some 10 }, phrase := "inciso VIII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11340_2006.art22, path := "par9", idx := some 19 }, target := { art := BrLaw.Norms.Lei11340_2006.art22, path := "par6", idx := some 16 }, phrase := "§ 6º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11340_2006.art24, path := "paru", idx := some 4 }, target := { art := BrLaw.Norms.Lei11340_2006.art24, path := "incII", idx := some 1 }, phrase := "incisos II e III deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11340_2006.art24, path := "paru", idx := some 4 }, target := { art := BrLaw.Norms.Lei11340_2006.art24, path := "incIII", idx := some 2 }, phrase := "incisos II e III deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11340_2006.art27, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11340_2006.art19, path := "", idx := none }, phrase := "art. 19" },
  { citing := { art := BrLaw.Norms.Lei11340_2006.art35, path := "paru", idx := some 5 }, target := { art := BrLaw.Norms.Lei11340_2006.art35, path := "incIV", idx := some 3 }, phrase := "inciso IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11340_2006.art40_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11340_2006.art5, path := "", idx := none }, phrase := "art. 5º" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei11340_2006Refs
