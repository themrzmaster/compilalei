import BrLaw.Kernel.Basic
import BrLaw.Norms.Dec10411_2020
import BrLaw.Norms.Lei13874_2019

/-! Cross-references from Decreto 10.411/2020 (Análise de Impacto Regulatório), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Dec10411_2020Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Dec10411_2020.art1, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13874_2019.art5, path := "", idx := none }, phrase := "art. 5º" },
  { citing := { art := BrLaw.Norms.Dec10411_2020.art4, path := "par2", idx := some 12 }, target := { art := BrLaw.Norms.Dec10411_2020.art12, path := "", idx := none }, phrase := "art. 12" },
  { citing := { art := BrLaw.Norms.Dec10411_2020.art7, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13874_2019.art5, path := "", idx := none }, phrase := "art. 5º" },
  { citing := { art := BrLaw.Norms.Dec10411_2020.art9, path := "par4", idx := some 16 }, target := { art := BrLaw.Norms.Dec10411_2020.art10, path := "", idx := none }, phrase := "art. 10" },
  { citing := { art := BrLaw.Norms.Dec10411_2020.art9, path := "par4/incII", idx := some 18 }, target := { art := BrLaw.Norms.Dec10411_2020.art3, path := "par2", idx := some 1 }, phrase := "§ 2º do art. 3º" },
  { citing := { art := BrLaw.Norms.Dec10411_2020.art9, path := "par4/incII", idx := some 18 }, target := { art := BrLaw.Norms.Dec10411_2020.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Dec10411_2020.art9_A, path := "", idx := none }, target := { art := BrLaw.Norms.Dec10411_2020.art3, path := "par2", idx := some 1 }, phrase := "§ 2º do art. 3º" },
  { citing := { art := BrLaw.Norms.Dec10411_2020.art9_A, path := "", idx := none }, target := { art := BrLaw.Norms.Dec10411_2020.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Dec10411_2020.art9_A, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Dec10411_2020.art9, path := "", idx := none }, phrase := "art. 9º" },
  { citing := { art := BrLaw.Norms.Dec10411_2020.art9_A, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Dec10411_2020.art4, path := "", idx := none }, phrase := "caput do art. 4º" },
  { citing := { art := BrLaw.Norms.Dec10411_2020.art10, path := "", idx := none }, target := { art := BrLaw.Norms.Dec10411_2020.art8, path := "", idx := none }, phrase := "art. 8º" },
  { citing := { art := BrLaw.Norms.Dec10411_2020.art10, path := "", idx := none }, target := { art := BrLaw.Norms.Dec10411_2020.art9, path := "", idx := none }, phrase := "art. 9º" },
  { citing := { art := BrLaw.Norms.Dec10411_2020.art10, path := "", idx := none }, target := { art := BrLaw.Norms.Dec10411_2020.art9_A, path := "", idx := none }, phrase := "art. 9º-A" },
  { citing := { art := BrLaw.Norms.Dec10411_2020.art10, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Dec10411_2020.art9, path := "par2", idx := some 8 }, phrase := "§ 2º do art. 9º" },
  { citing := { art := BrLaw.Norms.Dec10411_2020.art14, path := "", idx := none }, target := { art := BrLaw.Norms.Dec10411_2020.art4, path := "par1", idx := some 11 }, phrase := "§ 1º do art. 4º" },
  { citing := { art := BrLaw.Norms.Dec10411_2020.art19, path := "", idx := none }, target := { art := BrLaw.Norms.Dec10411_2020.art10, path := "", idx := none }, phrase := "art. 10" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Dec10411_2020Refs
