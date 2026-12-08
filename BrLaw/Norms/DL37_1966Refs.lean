import BrLaw.Kernel.Basic
import BrLaw.Norms.DL37_1966

/-! Cross-references from DL 37/1966, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.DL37_1966Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.DL37_1966.art1, path := "par3", idx := some 7 }, target := { art := BrLaw.Norms.DL37_1966.art1, path := "par2", idx := some 6 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.DL37_1966.art13, path := "par5", idx := some 18 }, target := { art := BrLaw.Norms.DL37_1966.art13, path := "incIII", idx := some 2 }, phrase := "inciso III deste artigo" },
  { citing := { art := BrLaw.Norms.DL37_1966.art17, path := "paru/incI", idx := some 1 }, target := { art := BrLaw.Norms.DL37_1966.art13, path := "", idx := none }, phrase := "art. 13" },
  { citing := { art := BrLaw.Norms.DL37_1966.art17, path := "paru/incI", idx := some 1 }, target := { art := BrLaw.Norms.DL37_1966.art15, path := "", idx := none }, phrase := "art. 15" },
  { citing := { art := BrLaw.Norms.DL37_1966.art23, path := "paru/incI", idx := some 1 }, target := { art := BrLaw.Norms.DL37_1966.art1, path := "par2", idx := some 6 }, phrase := "§ 2º do art. 1º" },
  { citing := { art := BrLaw.Norms.DL37_1966.art23, path := "paru/incII", idx := some 2 }, target := { art := BrLaw.Norms.DL37_1966.art1, path := "par4/incIII", idx := some 11 }, phrase := "inciso III do § 4º do art. 1º" },
  { citing := { art := BrLaw.Norms.DL37_1966.art25, path := "", idx := none }, target := { art := BrLaw.Norms.DL37_1966.art60, path := "", idx := none }, phrase := "art. 60" },
  { citing := { art := BrLaw.Norms.DL37_1966.art28, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.DL37_1966.art28, path := "incII", idx := some 1 }, phrase := "inciso II deste artigo" },
  { citing := { art := BrLaw.Norms.DL37_1966.art60, path := "par2/incI", idx := some 4 }, target := { art := BrLaw.Norms.DL37_1966.art41, path := "", idx := none }, phrase := "art. 41" },
  { citing := { art := BrLaw.Norms.DL37_1966.art71, path := "", idx := none }, target := { art := BrLaw.Norms.DL37_1966.art71, path := "par3", idx := some 2 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.DL37_1966.art89, path := "", idx := none }, target := { art := BrLaw.Norms.DL37_1966.art78, path := "", idx := none }, phrase := "art. 78" },
  { citing := { art := BrLaw.Norms.DL37_1966.art92, path := "", idx := none }, target := { art := BrLaw.Norms.DL37_1966.art92, path := "par3", idx := some 2 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.DL37_1966.art105, path := "incIX", idx := some 8 }, target := { art := BrLaw.Norms.DL37_1966.art58, path := "", idx := none }, phrase := "art. 58" },
  { citing := { art := BrLaw.Norms.DL37_1966.art105, path := "incXIII", idx := some 12 }, target := { art := BrLaw.Norms.DL37_1966.art13, path := "incIII", idx := some 2 }, phrase := "inciso III do art. 13" },
  { citing := { art := BrLaw.Norms.DL37_1966.art107, path := "incVII/ali_b", idx := some 14 }, target := { art := BrLaw.Norms.DL37_1966.art105, path := "incXIX", idx := some 18 }, phrase := "inciso XIX do art. 105" },
  { citing := { art := BrLaw.Norms.DL37_1966.art107, path := "incXI/ali_a", idx := some 32 }, target := { art := BrLaw.Norms.DL37_1966.art105, path := "incIV", idx := some 3 }, phrase := "inciso IV do art. 105" },
  { citing := { art := BrLaw.Norms.DL37_1966.art124, path := "par1", idx := some 4 }, target := { art := BrLaw.Norms.DL37_1966.art124, path := "incII", idx := some 1 }, phrase := "inciso II deste artigo" },
  { citing := { art := BrLaw.Norms.DL37_1966.art169, path := "par2/incII", idx := some 12 }, target := { art := BrLaw.Norms.DL37_1966.art169, path := "incIII", idx := some 4 }, phrase := "inciso III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.DL37_1966.art169, path := "par4", idx := some 14 }, target := { art := BrLaw.Norms.DL37_1966.art169, path := "incII", idx := some 3 }, phrase := "inciso II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.DL37_1966.art169, path := "par7/incII", idx := some 22 }, target := { art := BrLaw.Norms.DL37_1966.art169, path := "incIII", idx := some 4 }, phrase := "inciso III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.DL37_1966.art172, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.DL37_1966.art15, path := "", idx := none }, phrase := "art. 15" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.DL37_1966Refs
