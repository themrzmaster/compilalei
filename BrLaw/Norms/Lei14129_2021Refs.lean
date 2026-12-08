import BrLaw.Kernel.Basic
import BrLaw.Norms.LC101_2000
import BrLaw.Norms.Lei12527_2011
import BrLaw.Norms.Lei12965_2014
import BrLaw.Norms.Lei13709_2018
import BrLaw.Norms.Lei14129_2021
import BrLaw.Norms.Lei5172_1966
import BrLaw.Norms.Lei6404_1976
import BrLaw.Norms.Lei9503_1997

/-! Cross-references from Governo Digital (14.129/2021), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei14129_2021Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei14129_2021.art2, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei14129_2021.art2, path := "incI", idx := some 0 }, phrase := "incisos I e II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei14129_2021.art2, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei14129_2021.art2, path := "incII", idx := some 1 }, phrase := "incisos I e II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei14129_2021.art2, path := "par2", idx := some 4 }, target := { art := BrLaw.Norms.Lei14129_2021.art2, path := "incIII", idx := some 2 }, phrase := "inciso III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei14129_2021.art3, path := "incIX", idx := some 8 }, target := { art := BrLaw.Norms.Lei5172_1966.art198, path := "", idx := none }, phrase := "art. 198" },
  { citing := { art := BrLaw.Norms.Lei14129_2021.art3, path := "incXXIII", idx := some 22 }, target := { art := BrLaw.Norms.Lei13709_2018.art7, path := "", idx := none }, phrase := "arts. 7º e 11" },
  { citing := { art := BrLaw.Norms.Lei14129_2021.art3, path := "incXXIII", idx := some 22 }, target := { art := BrLaw.Norms.Lei13709_2018.art11, path := "", idx := none }, phrase := "arts. 7º e 11" },
  { citing := { art := BrLaw.Norms.Lei14129_2021.art3, path := "incXXV", idx := some 24 }, target := { art := BrLaw.Norms.Lei12965_2014.art24, path := "incV", idx := some 4 }, phrase := "inciso V do caput do art. 24" },
  { citing := { art := BrLaw.Norms.Lei14129_2021.art3, path := "incXXV", idx := some 24 }, target := { art := BrLaw.Norms.Lei12965_2014.art25, path := "", idx := none }, phrase := "art. 25" },
  { citing := { art := BrLaw.Norms.Lei14129_2021.art5, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei14129_2021.art7, path := "", idx := none }, phrase := "art. 7º" },
  { citing := { art := BrLaw.Norms.Lei14129_2021.art7, path := "par1/incII", idx := some 2 }, target := { art := BrLaw.Norms.Lei6404_1976.art289, path := "", idx := none }, phrase := "art. 289" },
  { citing := { art := BrLaw.Norms.Lei14129_2021.art7, path := "par1/incIV", idx := some 4 }, target := { art := BrLaw.Norms.Lei9503_1997.art282_A, path := "", idx := none }, phrase := "art. 282-A" },
  { citing := { art := BrLaw.Norms.Lei14129_2021.art11, path := "", idx := none }, target := { art := BrLaw.Norms.Lei14129_2021.art7, path := "", idx := none }, phrase := "art. 7º" },
  { citing := { art := BrLaw.Norms.Lei14129_2021.art15, path := "", idx := none }, target := { art := BrLaw.Norms.Lei14129_2021.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei14129_2021.art17, path := "par1", idx := some 4 }, target := { art := BrLaw.Norms.Lei14129_2021.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei14129_2021.art21, path := "", idx := none }, target := { art := BrLaw.Norms.Lei14129_2021.art20, path := "incI", idx := some 0 }, phrase := "inciso I do caput do art. 20" },
  { citing := { art := BrLaw.Norms.Lei14129_2021.art22, path := "", idx := none }, target := { art := BrLaw.Norms.Lei14129_2021.art20, path := "incII", idx := some 1 }, phrase := "inciso II do caput do art. 20" },
  { citing := { art := BrLaw.Norms.Lei14129_2021.art25, path := "par1/incI", idx := some 1 }, target := { art := BrLaw.Norms.Lei13709_2018.art4, path := "incIII", idx := some 4 }, phrase := "inciso III do caput do art. 4º" },
  { citing := { art := BrLaw.Norms.Lei14129_2021.art25, path := "par1/incII", idx := some 2 }, target := { art := BrLaw.Norms.Lei13709_2018.art18, path := "", idx := none }, phrase := "art. 18" },
  { citing := { art := BrLaw.Norms.Lei14129_2021.art28, path := "par2", idx := some 16 }, target := { art := BrLaw.Norms.Lei14129_2021.art28, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei14129_2021.art29, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13709_2018.art6, path := "", idx := none }, phrase := "art. 6º" },
  { citing := { art := BrLaw.Norms.Lei14129_2021.art29, path := "par1/incIX", idx := some 9 }, target := { art := BrLaw.Norms.Lei13709_2018.art26, path := "", idx := none }, phrase := "art. 26" },
  { citing := { art := BrLaw.Norms.Lei14129_2021.art29, path := "par2", idx := some 11 }, target := { art := BrLaw.Norms.Lei14129_2021.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei14129_2021.art29, path := "par2/incII", idx := some 13 }, target := { art := BrLaw.Norms.LC101_2000.art48, path := "", idx := none }, phrase := "arts. 48 e 48-A" },
  { citing := { art := BrLaw.Norms.Lei14129_2021.art29, path := "par2/incII", idx := some 13 }, target := { art := BrLaw.Norms.LC101_2000.art48_A, path := "", idx := none }, phrase := "arts. 48 e 48-A" },
  { citing := { art := BrLaw.Norms.Lei14129_2021.art38, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei14129_2021.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei14129_2021.art41, path := "", idx := none }, target := { art := BrLaw.Norms.Lei14129_2021.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei14129_2021.art42, path := "", idx := none }, target := { art := BrLaw.Norms.Lei14129_2021.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei14129_2021.art43, path := "", idx := none }, target := { art := BrLaw.Norms.Lei14129_2021.art42, path := "", idx := none }, phrase := "art. 42" },
  { citing := { art := BrLaw.Norms.Lei14129_2021.art47, path := "", idx := none }, target := { art := BrLaw.Norms.Lei14129_2021.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei14129_2021.art48, path := "", idx := none }, target := { art := BrLaw.Norms.Lei14129_2021.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei14129_2021.art52, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12527_2011.art12, path := "", idx := none }, phrase := "art. 12" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei14129_2021Refs
