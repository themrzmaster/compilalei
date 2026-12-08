import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.Dec11531_2023
import BrLaw.Norms.Lei14133_2021

/-! Cross-references from Decreto 11.531/2023 (Convênios e Transferegov), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Dec11531_2023Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Dec11531_2023.art5, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Dec11531_2023.art10, path := "", idx := none }, phrase := "art. 10" },
  { citing := { art := BrLaw.Norms.Dec11531_2023.art12, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Dec11531_2023.art13, path := "", idx := none }, phrase := "art. 13" },
  { citing := { art := BrLaw.Norms.Dec11531_2023.art13, path := "incI/ali_b", idx := some 2 }, target := { art := BrLaw.Norms.Lei14133_2021.art25, path := "par5/incII", idx := some 6 }, phrase := "inciso II do § 5º do art. 25" },
  { citing := { art := BrLaw.Norms.Dec11531_2023.art13, path := "incI/ali_c", idx := some 3 }, target := { art := BrLaw.Norms.Lei14133_2021.art25, path := "par5/incI", idx := some 5 }, phrase := "inciso I do § 5º do art. 25" },
  { citing := { art := BrLaw.Norms.Dec11531_2023.art13, path := "incII/ali_b", idx := some 7 }, target := { art := BrLaw.Norms.Lei14133_2021.art25, path := "par5/incI", idx := some 5 }, phrase := "inciso I do § 5º do art. 25" },
  { citing := { art := BrLaw.Norms.Dec11531_2023.art13, path := "par2", idx := some 10 }, target := { art := BrLaw.Norms.Dec11531_2023.art26, path := "incI", idx := some 0 }, phrase := "art. 26, caput, inciso I" },
  { citing := { art := BrLaw.Norms.Dec11531_2023.art14, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.CF88.art199, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 199" },
  { citing := { art := BrLaw.Norms.Dec11531_2023.art18, path := "", idx := none }, target := { art := BrLaw.Norms.Dec11531_2023.art3, path := "par1/incII", idx := some 2 }, phrase := "inciso II do § 1º do art. 3º" },
  { citing := { art := BrLaw.Norms.Dec11531_2023.art23, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Dec11531_2023.art20, path := "par3", idx := some 2 }, phrase := "§ 3º do art. 20" },
  { citing := { art := BrLaw.Norms.Dec11531_2023.art26, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei14133_2021.art184_A, path := "", idx := none }, phrase := "art. 184-A" },
  { citing := { art := BrLaw.Norms.Dec11531_2023.art26, path := "par1", idx := some 2 }, target := { art := BrLaw.Norms.Lei14133_2021.art184_A, path := "", idx := none }, phrase := "art. 184-A" },
  { citing := { art := BrLaw.Norms.Dec11531_2023.art26, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Lei14133_2021.art184_A, path := "", idx := none }, phrase := "art. 184-A" },
  { citing := { art := BrLaw.Norms.Dec11531_2023.art31, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Dec11531_2023.art10, path := "", idx := none }, phrase := "art. 10" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Dec11531_2023Refs
