import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.Dec70235_1972
import BrLaw.Norms.Lei10522_2002
import BrLaw.Norms.Lei5172_1966
import BrLaw.Norms.Lei7689_1988
import BrLaw.Norms.Lei9249_1995
import BrLaw.Norms.Lei9430_1996

/-! Cross-references from Decreto 70.235/1972 (PAF — Processo Administrativo Fiscal), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Dec70235_1972Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Dec70235_1972.art5_A, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Dec70235_1972.art25, path := "incII", idx := some 3 }, phrase := "inciso II do art. 25" },
  { citing := { art := BrLaw.Norms.Dec70235_1972.art7, path := "par2", idx := some 4 }, target := { art := BrLaw.Norms.Dec70235_1972.art7, path := "incI", idx := some 0 }, phrase := "incisos I e II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Dec70235_1972.art7, path := "par2", idx := some 4 }, target := { art := BrLaw.Norms.Dec70235_1972.art7, path := "incII", idx := some 1 }, phrase := "incisos I e II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Dec70235_1972.art9, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Dec70235_1972.art7, path := "", idx := none }, phrase := "art. 7º" },
  { citing := { art := BrLaw.Norms.Dec70235_1972.art14_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei5172_1966.art151, path := "incIII", idx := some 2 }, phrase := "inciso III do art. 151" },
  { citing := { art := BrLaw.Norms.Dec70235_1972.art16, path := "par1", idx := some 5 }, target := { art := BrLaw.Norms.Dec70235_1972.art16, path := "incIV", idx := some 3 }, phrase := "inciso IV do art. 16" },
  { citing := { art := BrLaw.Norms.Dec70235_1972.art18, path := "", idx := none }, target := { art := BrLaw.Norms.Dec70235_1972.art28, path := "", idx := none }, phrase := "art. 28" },
  { citing := { art := BrLaw.Norms.Dec70235_1972.art21, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Dec70235_1972.art63, path := "", idx := none }, phrase := "art. 63" },
  { citing := { art := BrLaw.Norms.Dec70235_1972.art23, path := "par2/incII", idx := some 11 }, target := { art := BrLaw.Norms.Dec70235_1972.art23, path := "incII", idx := some 1 }, phrase := "inciso II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Dec70235_1972.art23, path := "par9", idx := some 25 }, target := { art := BrLaw.Norms.Dec70235_1972.art23, path := "par8", idx := some 24 }, phrase := "§ 8º deste artigo" },
  { citing := { art := BrLaw.Norms.Dec70235_1972.art25, path := "par9-A", idx := some 17 }, target := { art := BrLaw.Norms.Lei9430_1996.art83, path := "", idx := none }, phrase := "art. 83" },
  { citing := { art := BrLaw.Norms.Dec70235_1972.art25, path := "par9-A", idx := some 17 }, target := { art := BrLaw.Norms.Dec70235_1972.art25, path := "par9", idx := some 16 }, phrase := "§ 9º deste artigo" },
  { citing := { art := BrLaw.Norms.Dec70235_1972.art25, path := "par12", idx := some 20 }, target := { art := BrLaw.Norms.Dec70235_1972.art25, path := "incI", idx := some 0 }, phrase := "incisos I e II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Dec70235_1972.art25, path := "par12", idx := some 20 }, target := { art := BrLaw.Norms.Dec70235_1972.art25, path := "incII", idx := some 3 }, phrase := "incisos I e II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Dec70235_1972.art25, path := "par13", idx := some 21 }, target := { art := BrLaw.Norms.Dec70235_1972.art25, path := "incI", idx := some 0 }, phrase := "incisos I e II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Dec70235_1972.art25, path := "par13", idx := some 21 }, target := { art := BrLaw.Norms.Dec70235_1972.art25, path := "incII", idx := some 3 }, phrase := "incisos I e II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Dec70235_1972.art25_A, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Dec70235_1972.art25_A, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Dec70235_1972.art25_A, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Dec70235_1972.art25_A, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Dec70235_1972.art25_A, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Dec70235_1972.art25_A, path := "par3", idx := some 2 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Dec70235_1972.art25_A, path := "par4/incI", idx := some 4 }, target := { art := BrLaw.Norms.Lei9249_1995.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Dec70235_1972.art25_A, path := "par4/incII", idx := some 5 }, target := { art := BrLaw.Norms.Lei7689_1988.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Dec70235_1972.art25_A, path := "par5", idx := some 6 }, target := { art := BrLaw.Norms.Dec70235_1972.art25_A, path := "par3", idx := some 2 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Dec70235_1972.art25_A, path := "par6", idx := some 7 }, target := { art := BrLaw.Norms.Dec70235_1972.art25_A, path := "par3", idx := some 2 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Dec70235_1972.art25_A, path := "par7", idx := some 8 }, target := { art := BrLaw.Norms.Dec70235_1972.art25, path := "par9", idx := some 16 }, phrase := "§ 9º do art. 25" },
  { citing := { art := BrLaw.Norms.Dec70235_1972.art25_A, path := "par8/incII", idx := some 11 }, target := { art := BrLaw.Norms.Dec70235_1972.art25, path := "par9-A", idx := some 17 }, phrase := "§ 9º-A do art. 25" },
  { citing := { art := BrLaw.Norms.Dec70235_1972.art25_A, path := "par9", idx := some 12 }, target := { art := BrLaw.Norms.Lei5172_1966.art206, path := "", idx := none }, phrase := "art. 206" },
  { citing := { art := BrLaw.Norms.Dec70235_1972.art25_A, path := "par10", idx := some 13 }, target := { art := BrLaw.Norms.CF88.art100, path := "par11", idx := some 10 }, phrase := "§ 11 do art. 100" },
  { citing := { art := BrLaw.Norms.Dec70235_1972.art25_A, path := "par10", idx := some 13 }, target := { art := BrLaw.Norms.Dec70235_1972.art25_A, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Dec70235_1972.art26_A, path := "par6/incII/ali_a", idx := some 8 }, target := { art := BrLaw.Norms.Lei10522_2002.art18, path := "", idx := none }, phrase := "arts. 18 e 19" },
  { citing := { art := BrLaw.Norms.Dec70235_1972.art26_A, path := "par6/incII/ali_a", idx := some 8 }, target := { art := BrLaw.Norms.Lei10522_2002.art19, path := "", idx := none }, phrase := "arts. 18 e 19" },
  { citing := { art := BrLaw.Norms.Dec70235_1972.art27, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Dec70235_1972.art5_A, path := "", idx := none }, phrase := "art. 5º-A" },
  { citing := { art := BrLaw.Norms.Dec70235_1972.art37, path := "par5", idx := some 8 }, target := { art := BrLaw.Norms.Dec70235_1972.art37, path := "par2/incII", idx := some 3 }, phrase := "inciso II do § 2º deste artigo" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Dec70235_1972Refs
