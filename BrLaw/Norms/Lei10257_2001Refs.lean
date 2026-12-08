import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.Lei10257_2001

/-! Cross-references from Estatuto da Cidade (10.257/2001), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei10257_2001Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei10257_2001.art1, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art182, path := "", idx := none }, phrase := "arts. 182 e 183" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art1, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art183, path := "", idx := none }, phrase := "arts. 182 e 183" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art6, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10257_2001.art5, path := "", idx := none }, phrase := "art. 5º" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art7, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10257_2001.art5, path := "", idx := none }, phrase := "caput do art. 5º" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art7, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10257_2001.art5, path := "par5", idx := some 10 }, phrase := "§ 5º do art. 5º" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art7, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei10257_2001.art5, path := "", idx := none }, phrase := "caput do art. 5º" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art7, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei10257_2001.art8, path := "", idx := none }, phrase := "art. 8º" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art8, path := "par2/incI", idx := some 2 }, target := { art := BrLaw.Norms.Lei10257_2001.art5, path := "par2", idx := some 3 }, phrase := "§ 2º do art. 5º" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art8, path := "par6", idx := some 7 }, target := { art := BrLaw.Norms.Lei10257_2001.art5, path := "", idx := none }, phrase := "art. 5°" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art26, path := "paru", idx := some 9 }, target := { art := BrLaw.Norms.Lei10257_2001.art25, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 25" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art31, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10257_2001.art26, path := "", idx := none }, phrase := "art. 26" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art33, path := "incVI", idx := some 5 }, target := { art := BrLaw.Norms.Lei10257_2001.art32, path := "par2", idx := some 1 }, phrase := "§ 2º do art. 32" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art33, path := "incVIII", idx := some 7 }, target := { art := BrLaw.Norms.Lei10257_2001.art32, path := "par2/incIII", idx := some 4 }, phrase := "inciso III do § 2º do art. 32" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art33, path := "par1", idx := some 8 }, target := { art := BrLaw.Norms.Lei10257_2001.art33, path := "incVI", idx := some 5 }, phrase := "inciso VI deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art34_A, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei10257_2001.art32, path := "", idx := none }, phrase := "arts. 32 a 34" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art34_A, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei10257_2001.art33, path := "", idx := none }, phrase := "arts. 32 a 34" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art34_A, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei10257_2001.art34, path := "", idx := none }, phrase := "arts. 32 a 34" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art39, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10257_2001.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art41, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.CF88.art182, path := "par4", idx := some 3 }, phrase := "§ 4º do art. 182" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art42, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei10257_2001.art5, path := "", idx := none }, phrase := "art. 5º" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art42, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei10257_2001.art25, path := "", idx := none }, phrase := "arts. 25, 28, 29, 32 e 35" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art42, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei10257_2001.art28, path := "", idx := none }, phrase := "arts. 25, 28, 29, 32 e 35" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art42, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei10257_2001.art29, path := "", idx := none }, phrase := "arts. 25, 28, 29, 32 e 35" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art42, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei10257_2001.art32, path := "", idx := none }, phrase := "arts. 25, 28, 29, 32 e 35" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art42, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei10257_2001.art35, path := "", idx := none }, phrase := "arts. 25, 28, 29, 32 e 35" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art42_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10257_2001.art42, path := "", idx := none }, phrase := "art. 42" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art42_A, path := "par4", idx := some 9 }, target := { art := BrLaw.Norms.Lei10257_2001.art41, path := "incVI", idx := some 5 }, phrase := "inciso VI do art. 41" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art44, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10257_2001.art4, path := "incIII/ali_f", idx := some 8 }, phrase := "alínea f do inciso III do art. 4º" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art46, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10257_2001.art5, path := "", idx := none }, phrase := "caput do art. 5º" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art50, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10257_2001.art41, path := "", idx := none }, phrase := "caput do art. 41" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art52, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei10257_2001.art8, path := "par4", idx := some 5 }, phrase := "§ 4º do art. 8°" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art52, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei10257_2001.art26, path := "", idx := none }, phrase := "art. 26" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art52, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei10257_2001.art31, path := "", idx := none }, phrase := "art. 31" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art52, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei10257_2001.art33, path := "par1", idx := some 8 }, phrase := "§ 1º do art. 33" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art52, path := "incVI", idx := some 5 }, target := { art := BrLaw.Norms.Lei10257_2001.art40, path := "par4", idx := some 3 }, phrase := "§ 4º do art. 40" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art52, path := "incVII", idx := some 6 }, target := { art := BrLaw.Norms.Lei10257_2001.art40, path := "par3", idx := some 2 }, phrase := "§ 3º do art. 40" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art52, path := "incVII", idx := some 6 }, target := { art := BrLaw.Norms.Lei10257_2001.art50, path := "", idx := none }, phrase := "art. 50" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art52, path := "incVIII", idx := some 7 }, target := { art := BrLaw.Norms.Lei10257_2001.art25, path := "", idx := none }, phrase := "arts. 25 a 27" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art52, path := "incVIII", idx := some 7 }, target := { art := BrLaw.Norms.Lei10257_2001.art26, path := "", idx := none }, phrase := "arts. 25 a 27" },
  { citing := { art := BrLaw.Norms.Lei10257_2001.art52, path := "incVIII", idx := some 7 }, target := { art := BrLaw.Norms.Lei10257_2001.art27, path := "", idx := none }, phrase := "arts. 25 a 27" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei10257_2001Refs
