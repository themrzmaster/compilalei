import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.Lei8080_1990
import BrLaw.Norms.Lei9782_1999

/-! Cross-references from Lei Orgânica da Saúde / SUS (8.080/1990), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei8080_1990Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei8080_1990.art5, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei8080_1990.art2, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei8080_1990.art6, path := "par5", idx := some 33 }, target := { art := BrLaw.Norms.Lei8080_1990.art6, path := "incXII", idx := some 17 }, phrase := "inciso XII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8080_1990.art7, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art198, path := "", idx := none }, phrase := "art. 198" },
  { citing := { art := BrLaw.Norms.Lei8080_1990.art7, path := "paru", idx := some 18 }, target := { art := BrLaw.Norms.Lei8080_1990.art7, path := "incXIV", idx := some 15 }, phrase := "inciso XIV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8080_1990.art9, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art198, path := "incI", idx := some 0 }, phrase := "inciso I do art. 198" },
  { citing := { art := BrLaw.Norms.Lei8080_1990.art16, path := "par3", idx := some 29 }, target := { art := BrLaw.Norms.Lei8080_1990.art16, path := "par2", idx := some 28 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8080_1990.art18, path := "incX", idx := some 15 }, target := { art := BrLaw.Norms.Lei8080_1990.art26, path := "", idx := none }, phrase := "art. 26" },
  { citing := { art := BrLaw.Norms.Lei8080_1990.art19_M, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8080_1990.art6, path := "incI/ali_d", idx := some 4 }, phrase := "alínea d do inciso I do art. 6º" },
  { citing := { art := BrLaw.Norms.Lei8080_1990.art19_M, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei8080_1990.art19_P, path := "", idx := none }, phrase := "art. 19-P" },
  { citing := { art := BrLaw.Norms.Lei8080_1990.art19_N, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8080_1990.art19_M, path := "", idx := none }, phrase := "art. 19-M" },
  { citing := { art := BrLaw.Norms.Lei8080_1990.art19_Q, path := "par3", idx := some 5 }, target := { art := BrLaw.Norms.Lei8080_1990.art19_Q, path := "par2/incII", idx := some 4 }, phrase := "inciso II do § 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8080_1990.art19_R, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8080_1990.art19_Q, path := "", idx := none }, phrase := "art. 19-Q" },
  { citing := { art := BrLaw.Norms.Lei8080_1990.art19_R, path := "par1/incI", idx := some 1 }, target := { art := BrLaw.Norms.Lei8080_1990.art19_Q, path := "par2", idx := some 2 }, phrase := "§ 2º do art. 19-Q" },
  { citing := { art := BrLaw.Norms.Lei8080_1990.art19_T, path := "paru/incII", idx := some 4 }, target := { art := BrLaw.Norms.Lei9782_1999.art8, path := "par5", idx := some 15 }, phrase := "§ 5º do art. 8º" },
  { citing := { art := BrLaw.Norms.Lei8080_1990.art30, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8080_1990.art12, path := "", idx := none }, phrase := "art. 12" },
  { citing := { art := BrLaw.Norms.Lei8080_1990.art34, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8080_1990.art34, path := "paru", idx := some 0 }, phrase := "parágrafo único deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8080_1990.art47_A, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei8080_1990.art47_A, path := "par2", idx := some 1 }, phrase := "§ 2º deste artigo" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei8080_1990Refs
