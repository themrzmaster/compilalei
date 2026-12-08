import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.Lei6404_1976
import BrLaw.Norms.Lei8987_1995

/-! Cross-references from Concessões (8.987/1995), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei8987_1995Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei8987_1995.art1, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art175, path := "", idx := none }, phrase := "art. 175" },
  { citing := { art := BrLaw.Norms.Lei8987_1995.art6, path := "par4", idx := some 5 }, target := { art := BrLaw.Norms.Lei8987_1995.art6, path := "par3/incII", idx := some 4 }, phrase := "inciso II do § 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8987_1995.art11, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8987_1995.art17, path := "", idx := none }, phrase := "art. 17" },
  { citing := { art := BrLaw.Norms.Lei8987_1995.art16, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8987_1995.art5, path := "", idx := none }, phrase := "art. 5º" },
  { citing := { art := BrLaw.Norms.Lei8987_1995.art18, path := "incXIV", idx := some 13 }, target := { art := BrLaw.Norms.Lei8987_1995.art23, path := "", idx := none }, phrase := "art. 23" },
  { citing := { art := BrLaw.Norms.Lei8987_1995.art19, path := "par1", idx := some 4 }, target := { art := BrLaw.Norms.Lei8987_1995.art19, path := "incI", idx := some 0 }, phrase := "inciso I deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8987_1995.art27_A, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei6404_1976.art116, path := "", idx := none }, phrase := "art. 116" },
  { citing := { art := BrLaw.Norms.Lei8987_1995.art28_A, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei8987_1995.art28_A, path := "incI", idx := some 0 }, phrase := "inciso I do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8987_1995.art28_A, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei8987_1995.art28_A, path := "incIV", idx := some 3 }, phrase := "inciso IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8987_1995.art35, path := "par4", idx := some 9 }, target := { art := BrLaw.Norms.Lei8987_1995.art36, path := "", idx := none }, phrase := "arts. 36 e 37" },
  { citing := { art := BrLaw.Norms.Lei8987_1995.art35, path := "par4", idx := some 9 }, target := { art := BrLaw.Norms.Lei8987_1995.art37, path := "", idx := none }, phrase := "arts. 36 e 37" },
  { citing := { art := BrLaw.Norms.Lei8987_1995.art35, path := "par4", idx := some 9 }, target := { art := BrLaw.Norms.Lei8987_1995.art35, path := "incI", idx := some 0 }, phrase := "incisos I e II deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8987_1995.art35, path := "par4", idx := some 9 }, target := { art := BrLaw.Norms.Lei8987_1995.art35, path := "incII", idx := some 1 }, phrase := "incisos I e II deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8987_1995.art38, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8987_1995.art27, path := "", idx := none }, phrase := "art. 27" },
  { citing := { art := BrLaw.Norms.Lei8987_1995.art38, path := "par3", idx := some 9 }, target := { art := BrLaw.Norms.Lei8987_1995.art38, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8987_1995.art38, path := "par5", idx := some 11 }, target := { art := BrLaw.Norms.Lei8987_1995.art36, path := "", idx := none }, phrase := "art. 36" },
  { citing := { art := BrLaw.Norms.Lei8987_1995.art42, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8987_1995.art43, path := "", idx := none }, phrase := "art. 43" },
  { citing := { art := BrLaw.Norms.Lei8987_1995.art42, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei8987_1995.art42, path := "par2", idx := some 1 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8987_1995.art42, path := "par3/incII", idx := some 4 }, target := { art := BrLaw.Norms.Lei8987_1995.art42, path := "par3/incI", idx := some 3 }, phrase := "inciso I deste parágrafo" },
  { citing := { art := BrLaw.Norms.Lei8987_1995.art42, path := "par3/incIII", idx := some 5 }, target := { art := BrLaw.Norms.Lei8987_1995.art42, path := "par3/incI", idx := some 3 }, phrase := "incisos I e II deste parágrafo" },
  { citing := { art := BrLaw.Norms.Lei8987_1995.art42, path := "par3/incIII", idx := some 5 }, target := { art := BrLaw.Norms.Lei8987_1995.art42, path := "par3/incII", idx := some 4 }, phrase := "incisos I e II deste parágrafo" },
  { citing := { art := BrLaw.Norms.Lei8987_1995.art42, path := "par4", idx := some 6 }, target := { art := BrLaw.Norms.Lei8987_1995.art42, path := "par3/incII", idx := some 4 }, phrase := "inciso II do § 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8987_1995.art42, path := "par5", idx := some 7 }, target := { art := BrLaw.Norms.Lei8987_1995.art42, path := "par4", idx := some 6 }, phrase := "§ 4º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8987_1995.art42, path := "par6", idx := some 8 }, target := { art := BrLaw.Norms.Lei8987_1995.art42, path := "par5", idx := some 7 }, phrase := "§ 5º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8987_1995.art45, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8987_1995.art43, path := "", idx := none }, phrase := "arts. 43 e 44" },
  { citing := { art := BrLaw.Norms.Lei8987_1995.art45, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8987_1995.art44, path := "", idx := none }, phrase := "arts. 43 e 44" },
  { citing := { art := BrLaw.Norms.Lei8987_1995.art45, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei8987_1995.art15, path := "incIII", idx := some 2 }, phrase := "inciso III do art. 15" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei8987_1995Refs
