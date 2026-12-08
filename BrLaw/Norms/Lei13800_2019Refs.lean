import BrLaw.Kernel.Basic
import BrLaw.Norms.Lei13800_2019

/-! Cross-references from Lei 13.800/2019, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei13800_2019Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei13800_2019.art2, path := "paru", idx := some 9 }, target := { art := BrLaw.Norms.Lei13800_2019.art2, path := "incII", idx := some 1 }, phrase := "inciso II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13800_2019.art5, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei13800_2019.art21, path := "", idx := none }, phrase := "art. 21" },
  { citing := { art := BrLaw.Norms.Lei13800_2019.art5, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei13800_2019.art6, path := "", idx := none }, phrase := "art. 6º" },
  { citing := { art := BrLaw.Norms.Lei13800_2019.art5, path := "par2", idx := some 9 }, target := { art := BrLaw.Norms.Lei13800_2019.art3, path := "paru", idx := some 0 }, phrase := "parágrafo único do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei13800_2019.art5, path := "par2", idx := some 9 }, target := { art := BrLaw.Norms.Lei13800_2019.art5, path := "par1", idx := some 8 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13800_2019.art9, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei13800_2019.art10, path := "par1", idx := some 3 }, phrase := "§ 1º do art. 10" },
  { citing := { art := BrLaw.Norms.Lei13800_2019.art9, path := "paru", idx := some 5 }, target := { art := BrLaw.Norms.Lei13800_2019.art9, path := "incI", idx := some 0 }, phrase := "incisos I, II e IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13800_2019.art9, path := "paru", idx := some 5 }, target := { art := BrLaw.Norms.Lei13800_2019.art9, path := "incII", idx := some 1 }, phrase := "incisos I, II e IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13800_2019.art9, path := "paru", idx := some 5 }, target := { art := BrLaw.Norms.Lei13800_2019.art9, path := "incIV", idx := some 3 }, phrase := "incisos I, II e IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13800_2019.art10, path := "par1", idx := some 3 }, target := { art := BrLaw.Norms.Lei13800_2019.art10, path := "incI", idx := some 0 }, phrase := "inciso I do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13800_2019.art10, path := "par2", idx := some 4 }, target := { art := BrLaw.Norms.Lei13800_2019.art10, path := "par1", idx := some 3 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13800_2019.art11, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Lei13800_2019.art8, path := "par5", idx := some 9 }, phrase := "§ 5º do art. 8º" },
  { citing := { art := BrLaw.Norms.Lei13800_2019.art13, path := "par8", idx := some 20 }, target := { art := BrLaw.Norms.Lei13800_2019.art13, path := "par7", idx := some 19 }, phrase := "§ 7º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13800_2019.art13, path := "par9", idx := some 21 }, target := { art := BrLaw.Norms.Lei13800_2019.art14, path := "", idx := none }, phrase := "caput do art. 14" },
  { citing := { art := BrLaw.Norms.Lei13800_2019.art14, path := "par3", idx := some 5 }, target := { art := BrLaw.Norms.Lei13800_2019.art15, path := "", idx := none }, phrase := "art. 15" },
  { citing := { art := BrLaw.Norms.Lei13800_2019.art15, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13800_2019.art14, path := "par3", idx := some 5 }, phrase := "§ 3º do art. 14" },
  { citing := { art := BrLaw.Norms.Lei13800_2019.art16, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13800_2019.art15, path := "", idx := none }, phrase := "art. 15" },
  { citing := { art := BrLaw.Norms.Lei13800_2019.art19, path := "par2", idx := some 5 }, target := { art := BrLaw.Norms.Lei13800_2019.art19, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13800_2019.art25, path := "par4", idx := some 8 }, target := { art := BrLaw.Norms.Lei13800_2019.art25, path := "par2", idx := some 6 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13800_2019.art25, path := "par5", idx := some 9 }, target := { art := BrLaw.Norms.Lei13800_2019.art25, path := "par4", idx := some 8 }, phrase := "§ 4º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13800_2019.art27, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13800_2019.art19, path := "par2/incII", idx := some 7 }, phrase := "inciso II do § 2º do art. 19" },
  { citing := { art := BrLaw.Norms.Lei13800_2019.art27, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13800_2019.art25, path := "", idx := none }, phrase := "arts. 25 e 26" },
  { citing := { art := BrLaw.Norms.Lei13800_2019.art27, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13800_2019.art26, path := "", idx := none }, phrase := "arts. 25 e 26" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei13800_2019Refs
