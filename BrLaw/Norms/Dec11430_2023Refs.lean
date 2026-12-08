import BrLaw.Kernel.Basic
import BrLaw.Norms.Dec11430_2023
import BrLaw.Norms.Lei11340_2006
import BrLaw.Norms.Lei14133_2021

/-! Cross-references from Decreto 11.430/2023 (Cotas para Mulheres — Lei 14.133), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Dec11430_2023Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Dec11430_2023.art1, path := "", idx := none }, target := { art := BrLaw.Norms.Lei14133_2021.art25, path := "par9/incI", idx := some 13 }, phrase := "inciso I do § 9º do art. 25" },
  { citing := { art := BrLaw.Norms.Dec11430_2023.art1, path := "", idx := none }, target := { art := BrLaw.Norms.Lei14133_2021.art60, path := "incIII", idx := some 2 }, phrase := "inciso III do caput do art. 60" },
  { citing := { art := BrLaw.Norms.Dec11430_2023.art2, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei11340_2006.art5, path := "", idx := none }, phrase := "art. 5º" },
  { citing := { art := BrLaw.Norms.Dec11430_2023.art3, path := "", idx := none }, target := { art := BrLaw.Norms.Lei14133_2021.art6, path := "incXVI", idx := some 15 }, phrase := "art. 6º, caput, inciso XVI" },
  { citing := { art := BrLaw.Norms.Dec11430_2023.art3, path := "par3/incI", idx := some 4 }, target := { art := BrLaw.Norms.Lei11340_2006.art5, path := "", idx := none }, phrase := "art. 5º" },
  { citing := { art := BrLaw.Norms.Dec11430_2023.art3, path := "par3/incIII", idx := some 6 }, target := { art := BrLaw.Norms.Dec11430_2023.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Dec11430_2023.art4, path := "par1/incI", idx := some 1 }, target := { art := BrLaw.Norms.Dec11430_2023.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Dec11430_2023.art4, path := "par1/incII", idx := some 2 }, target := { art := BrLaw.Norms.Dec11430_2023.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Dec11430_2023.art5, path := "", idx := none }, target := { art := BrLaw.Norms.Lei14133_2021.art60, path := "incIII", idx := some 2 }, phrase := "inciso III do caput do art. 60" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Dec11430_2023Refs
