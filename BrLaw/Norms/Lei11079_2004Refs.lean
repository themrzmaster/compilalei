import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.LC101_2000
import BrLaw.Norms.Lei11079_2004
import BrLaw.Norms.Lei12546_2011
import BrLaw.Norms.Lei12973_2014
import BrLaw.Norms.Lei4595_1964
import BrLaw.Norms.Lei6404_1976
import BrLaw.Norms.Lei8987_1995

/-! Cross-references from PPPs (11.079/2004), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei11079_2004Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei11079_2004.art3, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8987_1995.art21, path := "", idx := none }, phrase := "arts. 21, 23, 25 e 27" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art3, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8987_1995.art23, path := "", idx := none }, phrase := "arts. 21, 23, 25 e 27" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art3, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8987_1995.art25, path := "", idx := none }, phrase := "arts. 21, 23, 25 e 27" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art3, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8987_1995.art27, path := "", idx := none }, phrase := "arts. 21, 23, 25 e 27" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art5, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8987_1995.art23, path := "", idx := none }, phrase := "art. 23" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art5, path := "incVIII", idx := some 7 }, target := { art := BrLaw.Norms.Lei8987_1995.art18, path := "incXV", idx := some 14 }, phrase := "inciso XV do art. 18" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art5, path := "incXI", idx := some 10 }, target := { art := BrLaw.Norms.Lei11079_2004.art6, path := "par2", idx := some 6 }, phrase := "§ 2º do art. 6º" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art5_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11079_2004.art5, path := "par2/incI", idx := some 13 }, phrase := "inciso I do § 2º do art. 5º" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art5_A, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei6404_1976.art116, path := "", idx := none }, phrase := "art. 116" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art6, path := "par2", idx := some 6 }, target := { art := BrLaw.Norms.Lei8987_1995.art18, path := "", idx := none }, phrase := "caput do art. 18" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art6, path := "par3/incIII", idx := some 10 }, target := { art := BrLaw.Norms.Lei12546_2011.art7, path := "", idx := none }, phrase := "arts. 7º e 8º" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art6, path := "par3/incIII", idx := some 10 }, target := { art := BrLaw.Norms.Lei12546_2011.art8, path := "", idx := none }, phrase := "arts. 7º e 8º" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art6, path := "par4", idx := some 11 }, target := { art := BrLaw.Norms.Lei12973_2014.art75, path := "", idx := none }, phrase := "art. 75" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art6, path := "par4", idx := some 11 }, target := { art := BrLaw.Norms.Lei8987_1995.art35, path := "", idx := none }, phrase := "art. 35" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art6, path := "par4", idx := some 11 }, target := { art := BrLaw.Norms.Lei11079_2004.art6, path := "par2", idx := some 6 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art6, path := "par6", idx := some 13 }, target := { art := BrLaw.Norms.Lei12973_2014.art75, path := "", idx := none }, phrase := "art. 75" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art7, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei11079_2004.art6, path := "par2", idx := some 6 }, phrase := "§ 2º do art. 6º" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art8, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.CF88.art167, path := "incIV", idx := some 3 }, phrase := "inciso IV do art. 167" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art9, path := "par5", idx := some 4 }, target := { art := BrLaw.Norms.Lei11079_2004.art9, path := "par4", idx := some 3 }, phrase := "§ 4º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art10, path := "incI/ali_b", idx := some 2 }, target := { art := BrLaw.Norms.LC101_2000.art4, path := "par1", idx := some 9 }, phrase := "§ 1º do art. 4º" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art10, path := "incI/ali_c", idx := some 3 }, target := { art := BrLaw.Norms.Lei11079_2004.art25, path := "", idx := none }, phrase := "art. 25" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art10, path := "incI/ali_c", idx := some 3 }, target := { art := BrLaw.Norms.LC101_2000.art29, path := "", idx := none }, phrase := "arts. 29, 30 e 32" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art10, path := "incI/ali_c", idx := some 3 }, target := { art := BrLaw.Norms.LC101_2000.art30, path := "", idx := none }, phrase := "arts. 29, 30 e 32" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art10, path := "incI/ali_c", idx := some 3 }, target := { art := BrLaw.Norms.LC101_2000.art32, path := "", idx := none }, phrase := "arts. 29, 30 e 32" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art10, path := "par1", idx := some 10 }, target := { art := BrLaw.Norms.Lei11079_2004.art10, path := "incI", idx := some 0 }, phrase := "inciso I do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art10, path := "par2", idx := some 11 }, target := { art := BrLaw.Norms.Lei11079_2004.art10, path := "incI", idx := some 0 }, phrase := "incisos I a IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art10, path := "par2", idx := some 11 }, target := { art := BrLaw.Norms.Lei11079_2004.art10, path := "incII", idx := some 4 }, phrase := "incisos I a IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art10, path := "par2", idx := some 11 }, target := { art := BrLaw.Norms.Lei11079_2004.art10, path := "incIII", idx := some 5 }, phrase := "incisos I a IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art10, path := "par2", idx := some 11 }, target := { art := BrLaw.Norms.Lei11079_2004.art10, path := "incIV", idx := some 6 }, phrase := "incisos I a IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art11, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8987_1995.art15, path := "", idx := none }, phrase := "art. 15" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art11, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8987_1995.art18, path := "", idx := none }, phrase := "arts. 18, 19 e 21" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art11, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8987_1995.art19, path := "", idx := none }, phrase := "arts. 18, 19 e 21" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art11, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8987_1995.art21, path := "", idx := none }, phrase := "arts. 18, 19 e 21" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art12, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei8987_1995.art15, path := "", idx := none }, phrase := "art. 15" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art12, path := "par1", idx := some 8 }, target := { art := BrLaw.Norms.Lei11079_2004.art12, path := "incIII/ali_b", idx := some 6 }, phrase := "alínea b do inciso III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art14, path := "par3/incII", idx := some 11 }, target := { art := BrLaw.Norms.Lei11079_2004.art22, path := "", idx := none }, phrase := "art. 22" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art14, path := "par6", idx := some 14 }, target := { art := BrLaw.Norms.Lei11079_2004.art4, path := "incV", idx := some 4 }, phrase := "inciso V do art. 4º" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art14, path := "par6", idx := some 14 }, target := { art := BrLaw.Norms.Lei11079_2004.art14, path := "par5", idx := some 13 }, phrase := "§ 5º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art14_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11079_2004.art14, path := "", idx := none }, phrase := "art. 14" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art15, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei11079_2004.art14, path := "", idx := none }, phrase := "caput do art. 14" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art16, path := "par6", idx := some 5 }, target := { art := BrLaw.Norms.Lei11079_2004.art16, path := "par4", idx := some 3 }, phrase := "§ 4º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11079_2004.art17, path := "", idx := none }, target := { art := BrLaw.Norms.Lei4595_1964.art4, path := "incXXII", idx := some 21 }, phrase := "inciso XXII do art. 4º" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei11079_2004Refs
