import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.Lei11952_2009
import BrLaw.Norms.Lei6015_1973

/-! Cross-references from Lei 11.952/2009, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei11952_2009Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei11952_2009.art2, path := "incIX", idx := some 12 }, target := { art := BrLaw.Norms.Lei11952_2009.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art4, path := "par1", idx := some 4 }, target := { art := BrLaw.Norms.CF88.art20, path := "", idx := none }, phrase := "art. 20" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art6, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11952_2009.art5, path := "", idx := none }, phrase := "art. 5º" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art6, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei11952_2009.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art6, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei11952_2009.art4, path := "par1", idx := some 4 }, phrase := "§ 1º do art. 4º" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art10, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei6015_1973.art176, path := "", idx := none }, phrase := "art. 176" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art11, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11952_2009.art6, path := "par4", idx := some 3 }, phrase := "§ 4º do art. 6º" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art12, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11952_2009.art6, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 6º" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art12, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11952_2009.art6, path := "par4", idx := some 3 }, phrase := "§ 4º do art. 6º" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art12, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei11952_2009.art12, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art12, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei11952_2009.art12, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art12, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei11952_2009.art12, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art14, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11952_2009.art6, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 6º" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art15, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11952_2009.art6, path := "par4", idx := some 3 }, phrase := "§ 4º do art. 6º" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art15, path := "par1", idx := some 4 }, target := { art := BrLaw.Norms.Lei11952_2009.art15, path := "incIV", idx := some 3 }, phrase := "inciso IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art15, path := "par2", idx := some 5 }, target := { art := BrLaw.Norms.Lei11952_2009.art12, path := "", idx := none }, phrase := "art. 12" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art15, path := "par2", idx := some 5 }, target := { art := BrLaw.Norms.Lei11952_2009.art17, path := "", idx := none }, phrase := "art. 17" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art15, path := "par3", idx := some 6 }, target := { art := BrLaw.Norms.Lei11952_2009.art15, path := "par2", idx := some 5 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art15_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11952_2009.art16_A, path := "", idx := none }, phrase := "art. 16-A" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art16_A, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei11952_2009.art15_A, path := "", idx := none }, phrase := "art. 15-A" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art17, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11952_2009.art12, path := "", idx := none }, phrase := "art. 12" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art17, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei11952_2009.art15, path := "par2", idx := some 5 }, phrase := "§ 2º do art. 15" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art17, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei11952_2009.art17, path := "par2", idx := some 1 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art18, path := "par4", idx := some 4 }, target := { art := BrLaw.Norms.Lei11952_2009.art18, path := "par3", idx := some 3 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art18, path := "par7/incIII", idx := some 12 }, target := { art := BrLaw.Norms.Lei11952_2009.art18, path := "par7/incII", idx := some 9 }, phrase := "inciso II deste parágrafo" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art18, path := "par9", idx := some 14 }, target := { art := BrLaw.Norms.Lei11952_2009.art18, path := "par7", idx := some 7 }, phrase := "§ 7º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art19, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei11952_2009.art11, path := "", idx := none }, phrase := "arts. 11 e 12" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art19, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei11952_2009.art12, path := "", idx := none }, phrase := "arts. 11 e 12" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art19, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei11952_2009.art15, path := "", idx := none }, phrase := "art. 15" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art21, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11952_2009.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art21, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei11952_2009.art4, path := "par1", idx := some 4 }, phrase := "§ 1º do art. 4º" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art21, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei11952_2009.art21, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art22, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11952_2009.art21, path := "", idx := none }, phrase := "art. 21" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art22, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11952_2009.art2, path := "incVII", idx := some 6 }, phrase := "inciso VII do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art22, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei11952_2009.art22, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art23, path := "par1/incIV", idx := some 6 }, target := { art := BrLaw.Norms.Lei11952_2009.art22, path := "par2", idx := some 1 }, phrase := "§ 2º do art. 22" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art25, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11952_2009.art21, path := "par2", idx := some 1 }, phrase := "§ 2º do art. 21" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art26, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6015_1973.art167, path := "incI", idx := some 0 }, phrase := "inciso I do art. 167" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art26, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei11952_2009.art21, path := "par2", idx := some 1 }, phrase := "§ 2º do art. 21" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art26, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei11952_2009.art4, path := "", idx := none }, phrase := "caput do art. 4º" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art26, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei6015_1973.art167, path := "incI", idx := some 0 }, phrase := "inciso I do art. 167" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art26, path := "par5", idx := some 4 }, target := { art := BrLaw.Norms.Lei6015_1973.art176, path := "par3", idx := some 11 }, phrase := "§ 3º do art. 176" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art28, path := "par3/incI", idx := some 3 }, target := { art := BrLaw.Norms.Lei11952_2009.art30, path := "", idx := none }, phrase := "art. 30" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art31, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei11952_2009.art29, path := "", idx := none }, phrase := "arts. 29 e 30" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art31, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei11952_2009.art30, path := "", idx := none }, phrase := "arts. 29 e 30" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art33, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11952_2009.art21, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 21" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art38, path := "paru", idx := some 2 }, target := { art := BrLaw.Norms.Lei11952_2009.art12, path := "", idx := none }, phrase := "art. 12" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art38, path := "paru", idx := some 2 }, target := { art := BrLaw.Norms.Lei11952_2009.art6, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 6º" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art38, path := "paru", idx := some 2 }, target := { art := BrLaw.Norms.Lei11952_2009.art15, path := "", idx := none }, phrase := "arts. 15 e 16" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art38, path := "paru", idx := some 2 }, target := { art := BrLaw.Norms.Lei11952_2009.art16, path := "", idx := none }, phrase := "arts. 15 e 16" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art38, path := "paru/incI", idx := some 3 }, target := { art := BrLaw.Norms.Lei11952_2009.art4, path := "", idx := none }, phrase := "arts. 4º e 5º" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art38, path := "paru/incI", idx := some 3 }, target := { art := BrLaw.Norms.Lei11952_2009.art5, path := "", idx := none }, phrase := "arts. 4º e 5º" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art38, path := "paru/incII", idx := some 4 }, target := { art := BrLaw.Norms.Lei11952_2009.art4, path := "", idx := none }, phrase := "arts. 4º e 5º" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art38, path := "paru/incII", idx := some 4 }, target := { art := BrLaw.Norms.Lei11952_2009.art5, path := "", idx := none }, phrase := "arts. 4º e 5º" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art40_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11952_2009.art11, path := "", idx := none }, phrase := "art. 11" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art40_A, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei11952_2009.art12, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 12" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art40_A, path := "par3/incII", idx := some 4 }, target := { art := BrLaw.Norms.Lei11952_2009.art21, path := "", idx := none }, phrase := "arts. 21 a 30" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art40_A, path := "par3/incII", idx := some 4 }, target := { art := BrLaw.Norms.Lei11952_2009.art22, path := "", idx := none }, phrase := "arts. 21 a 30" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art40_A, path := "par3/incII", idx := some 4 }, target := { art := BrLaw.Norms.Lei11952_2009.art23, path := "", idx := none }, phrase := "arts. 21 a 30" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art40_A, path := "par3/incII", idx := some 4 }, target := { art := BrLaw.Norms.Lei11952_2009.art24, path := "", idx := none }, phrase := "arts. 21 a 30" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art40_A, path := "par3/incII", idx := some 4 }, target := { art := BrLaw.Norms.Lei11952_2009.art25, path := "", idx := none }, phrase := "arts. 21 a 30" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art40_A, path := "par3/incII", idx := some 4 }, target := { art := BrLaw.Norms.Lei11952_2009.art26, path := "", idx := none }, phrase := "arts. 21 a 30" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art40_A, path := "par3/incII", idx := some 4 }, target := { art := BrLaw.Norms.Lei11952_2009.art27, path := "", idx := none }, phrase := "arts. 21 a 30" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art40_A, path := "par3/incII", idx := some 4 }, target := { art := BrLaw.Norms.Lei11952_2009.art28, path := "", idx := none }, phrase := "arts. 21 a 30" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art40_A, path := "par3/incII", idx := some 4 }, target := { art := BrLaw.Norms.Lei11952_2009.art29, path := "", idx := none }, phrase := "arts. 21 a 30" },
  { citing := { art := BrLaw.Norms.Lei11952_2009.art40_A, path := "par3/incII", idx := some 4 }, target := { art := BrLaw.Norms.Lei11952_2009.art30, path := "", idx := none }, phrase := "arts. 21 a 30" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei11952_2009Refs
