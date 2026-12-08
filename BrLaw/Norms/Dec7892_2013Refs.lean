import BrLaw.Kernel.Basic
import BrLaw.Norms.Dec7892_2013

/-! Cross-references from Decreto 7.892/2013 (Antigo SRP), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Dec7892_2013Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Dec7892_2013.art4, path := "", idx := none }, target := { art := BrLaw.Norms.Dec7892_2013.art5, path := "", idx := none }, phrase := "caput do art. 5º" },
  { citing := { art := BrLaw.Norms.Dec7892_2013.art4, path := "", idx := none }, target := { art := BrLaw.Norms.Dec7892_2013.art6, path := "", idx := none }, phrase := "caput do art. 6º" },
  { citing := { art := BrLaw.Norms.Dec7892_2013.art5, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Dec7892_2013.art6, path := "", idx := none }, phrase := "art. 6º" },
  { citing := { art := BrLaw.Norms.Dec7892_2013.art5, path := "incXI", idx := some 10 }, target := { art := BrLaw.Norms.Dec7892_2013.art22, path := "par6", idx := some 10 }, phrase := "§ 6º do art. 22" },
  { citing := { art := BrLaw.Norms.Dec7892_2013.art6, path := "par5", idx := some 7 }, target := { art := BrLaw.Norms.Dec7892_2013.art6, path := "", idx := none }, phrase := "art. 6º" },
  { citing := { art := BrLaw.Norms.Dec7892_2013.art9, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Dec7892_2013.art22, path := "par4", idx := some 5 }, phrase := "§ 4º do art. 22" },
  { citing := { art := BrLaw.Norms.Dec7892_2013.art9, path := "incVI", idx := some 5 }, target := { art := BrLaw.Norms.Dec7892_2013.art12, path := "", idx := none }, phrase := "caput do art. 12" },
  { citing := { art := BrLaw.Norms.Dec7892_2013.art11, path := "par1", idx := some 4 }, target := { art := BrLaw.Norms.Dec7892_2013.art20, path := "", idx := none }, phrase := "arts. 20 e 21" },
  { citing := { art := BrLaw.Norms.Dec7892_2013.art11, path := "par1", idx := some 4 }, target := { art := BrLaw.Norms.Dec7892_2013.art21, path := "", idx := none }, phrase := "arts. 20 e 21" },
  { citing := { art := BrLaw.Norms.Dec7892_2013.art11, path := "par3", idx := some 6 }, target := { art := BrLaw.Norms.Dec7892_2013.art13, path := "paru", idx := some 0 }, phrase := "parágrafo único do art. 13" },
  { citing := { art := BrLaw.Norms.Dec7892_2013.art11, path := "par3", idx := some 6 }, target := { art := BrLaw.Norms.Dec7892_2013.art20, path := "", idx := none }, phrase := "arts. 20 e 21" },
  { citing := { art := BrLaw.Norms.Dec7892_2013.art11, path := "par3", idx := some 6 }, target := { art := BrLaw.Norms.Dec7892_2013.art21, path := "", idx := none }, phrase := "arts. 20 e 21" },
  { citing := { art := BrLaw.Norms.Dec7892_2013.art25, path := "", idx := none }, target := { art := BrLaw.Norms.Dec7892_2013.art5, path := "par1", idx := some 11 }, phrase := "§ 1º do art. 5º" },
  { citing := { art := BrLaw.Norms.Dec7892_2013.art26, path := "", idx := none }, target := { art := BrLaw.Norms.Dec7892_2013.art11, path := "", idx := none }, phrase := "caput do art. 11" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Dec7892_2013Refs
