import BrLaw.Kernel.Basic
import BrLaw.Norms.Lei10833_2003
import BrLaw.Norms.Lei11033_2004
import BrLaw.Norms.Lei9311_1996

/-! Cross-references from Lei 11.033/2004, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei11033_2004Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei11033_2004.art1, path := "par1/incII", idx := some 6 }, target := { art := BrLaw.Norms.Lei11033_2004.art1, path := "incI", idx := some 0 }, phrase := "incisos I a IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11033_2004.art1, path := "par1/incII", idx := some 6 }, target := { art := BrLaw.Norms.Lei11033_2004.art1, path := "incII", idx := some 1 }, phrase := "incisos I a IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11033_2004.art1, path := "par1/incII", idx := some 6 }, target := { art := BrLaw.Norms.Lei11033_2004.art1, path := "incIII", idx := some 2 }, phrase := "incisos I a IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11033_2004.art1, path := "par1/incII", idx := some 6 }, target := { art := BrLaw.Norms.Lei11033_2004.art1, path := "incIV", idx := some 3 }, phrase := "incisos I a IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11033_2004.art2, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11033_2004.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei11033_2004.art2, path := "par2", idx := some 9 }, target := { art := BrLaw.Norms.Lei11033_2004.art2, path := "par1", idx := some 2 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11033_2004.art2, path := "par2/incII", idx := some 11 }, target := { art := BrLaw.Norms.Lei11033_2004.art2, path := "par1/incIV", idx := some 8 }, phrase := "inciso IV do § 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11033_2004.art2, path := "par4", idx := some 13 }, target := { art := BrLaw.Norms.Lei11033_2004.art2, path := "par1", idx := some 2 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11033_2004.art2, path := "par6", idx := some 15 }, target := { art := BrLaw.Norms.Lei11033_2004.art2, path := "par2/incII", idx := some 11 }, phrase := "inciso II do § 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11033_2004.art2, path := "par7", idx := some 16 }, target := { art := BrLaw.Norms.Lei11033_2004.art2, path := "par1", idx := some 2 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11033_2004.art2, path := "par7/incIII", idx := some 19 }, target := { art := BrLaw.Norms.Lei11033_2004.art2, path := "par7/incI", idx := some 17 }, phrase := "incisos I e II deste parágrafo" },
  { citing := { art := BrLaw.Norms.Lei11033_2004.art2, path := "par7/incIII", idx := some 19 }, target := { art := BrLaw.Norms.Lei11033_2004.art2, path := "par7/incII", idx := some 18 }, phrase := "incisos I e II deste parágrafo" },
  { citing := { art := BrLaw.Norms.Lei11033_2004.art2, path := "par8", idx := some 21 }, target := { art := BrLaw.Norms.Lei11033_2004.art2, path := "par1", idx := some 2 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11033_2004.art3, path := "par1", idx := some 5 }, target := { art := BrLaw.Norms.Lei11033_2004.art3, path := "incIII", idx := some 2 }, phrase := "inciso III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11033_2004.art3, path := "par2", idx := some 9 }, target := { art := BrLaw.Norms.Lei11033_2004.art3, path := "par1/incI", idx := some 6 }, phrase := "inciso I do § 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11033_2004.art3, path := "par3", idx := some 10 }, target := { art := BrLaw.Norms.Lei11033_2004.art3, path := "par1/incI", idx := some 6 }, phrase := "inciso I do § 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11033_2004.art3, path := "par4", idx := some 11 }, target := { art := BrLaw.Norms.Lei11033_2004.art3, path := "par1/incI", idx := some 6 }, phrase := "inciso I do § 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11033_2004.art4, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11033_2004.art1, path := "", idx := none }, phrase := "arts. 1º e 2º" },
  { citing := { art := BrLaw.Norms.Lei11033_2004.art4, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11033_2004.art2, path := "", idx := none }, phrase := "arts. 1º e 2º" },
  { citing := { art := BrLaw.Norms.Lei11033_2004.art7, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10833_2003.art10, path := "incXXIII", idx := some 30 }, phrase := "inciso XXIII do art. 10" },
  { citing := { art := BrLaw.Norms.Lei11033_2004.art11, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9311_1996.art8, path := "par10/incI", idx := some 25 }, phrase := "inciso I do § 10 do art. 8º" },
  { citing := { art := BrLaw.Norms.Lei11033_2004.art11, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9311_1996.art16, path := "incI", idx := some 0 }, phrase := "inciso I do caput do art. 16" },
  { citing := { art := BrLaw.Norms.Lei11033_2004.art14, path := "par5", idx := some 10 }, target := { art := BrLaw.Norms.Lei11033_2004.art14, path := "par1", idx := some 6 }, phrase := "§§ 1º e 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11033_2004.art14, path := "par5", idx := some 10 }, target := { art := BrLaw.Norms.Lei11033_2004.art14, path := "par2", idx := some 7 }, phrase := "§§ 1º e 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11033_2004.art14, path := "par6", idx := some 11 }, target := { art := BrLaw.Norms.Lei11033_2004.art14, path := "par5", idx := some 10 }, phrase := "§ 5º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11033_2004.art14, path := "par6/incI", idx := some 12 }, target := { art := BrLaw.Norms.Lei11033_2004.art14, path := "par3", idx := some 8 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11033_2004.art14, path := "par11", idx := some 18 }, target := { art := BrLaw.Norms.Lei11033_2004.art14, path := "par10", idx := some 17 }, phrase := "§ 10 deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11033_2004.art14, path := "par12", idx := some 19 }, target := { art := BrLaw.Norms.Lei11033_2004.art14, path := "par11", idx := some 18 }, phrase := "§ 11 deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11033_2004.art15, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei11033_2004.art14, path := "par8", idx := some 15 }, phrase := "§ 8º do art. 14" },
  { citing := { art := BrLaw.Norms.Lei11033_2004.art16, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11033_2004.art15, path := "", idx := none }, phrase := "art. 15" },
  { citing := { art := BrLaw.Norms.Lei11033_2004.art23, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei11033_2004.art1, path := "", idx := none }, phrase := "arts. 1º a 5º" },
  { citing := { art := BrLaw.Norms.Lei11033_2004.art23, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei11033_2004.art2, path := "", idx := none }, phrase := "arts. 1º a 5º" },
  { citing := { art := BrLaw.Norms.Lei11033_2004.art23, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei11033_2004.art3, path := "", idx := none }, phrase := "arts. 1º a 5º" },
  { citing := { art := BrLaw.Norms.Lei11033_2004.art23, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei11033_2004.art4, path := "", idx := none }, phrase := "arts. 1º a 5º" },
  { citing := { art := BrLaw.Norms.Lei11033_2004.art23, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei11033_2004.art5, path := "", idx := none }, phrase := "arts. 1º a 5º" },
  { citing := { art := BrLaw.Norms.Lei11033_2004.art23, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei11033_2004.art11, path := "", idx := none }, phrase := "art. 11" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei11033_2004Refs
