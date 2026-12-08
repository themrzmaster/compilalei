import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.Dec12002_2024

/-! Cross-references from Decreto 12.002/2024 (Redação de Atos Normativos), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Dec12002_2024Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Dec12002_2024.art4, path := "par2", idx := some 25 }, target := { art := BrLaw.Norms.CF88.art84, path := "incIV", idx := some 3 }, phrase := "art. 84, caput, inciso IV" },
  { citing := { art := BrLaw.Norms.Dec12002_2024.art11, path := "incII/ali_l/ite5", idx := some 42 }, target := { art := BrLaw.Norms.Dec12002_2024.art1, path := "incI", idx := some 0 }, phrase := "art. 1º, caput, inciso I" },
  { citing := { art := BrLaw.Norms.Dec12002_2024.art14, path := "incVI/ali_d", idx := some 11 }, target := { art := BrLaw.Norms.CF88.art52, path := "incX", idx := some 15 }, phrase := "art. 52, caput, inciso X" },
  { citing := { art := BrLaw.Norms.Dec12002_2024.art14, path := "incVIII/ali_a/ite2", idx := some 16 }, target := { art := BrLaw.Norms.CF88.art52, path := "incX", idx := some 15 }, phrase := "art. 52, caput, inciso X" },
  { citing := { art := BrLaw.Norms.Dec12002_2024.art24, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art150, path := "incIII", idx := some 2 }, phrase := "art. 150, caput, inciso III" },
  { citing := { art := BrLaw.Norms.Dec12002_2024.art24, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art195, path := "par6", idx := some 13 }, phrase := "art. 195, § 6º" },
  { citing := { art := BrLaw.Norms.Dec12002_2024.art24, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art150, path := "par1", idx := some 14 }, phrase := "art. 150, § 1º" },
  { citing := { art := BrLaw.Norms.Dec12002_2024.art36, path := "", idx := none }, target := { art := BrLaw.Norms.Dec12002_2024.art35, path := "par2", idx := some 7 }, phrase := "art. 35, § 2º" },
  { citing := { art := BrLaw.Norms.Dec12002_2024.art41, path := "", idx := none }, target := { art := BrLaw.Norms.Dec12002_2024.art33, path := "", idx := none }, phrase := "art. 33" },
  { citing := { art := BrLaw.Norms.Dec12002_2024.art48, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Dec12002_2024.art49, path := "incIV", idx := some 3 }, phrase := "art. 49, caput, inciso IV" },
  { citing := { art := BrLaw.Norms.Dec12002_2024.art58, path := "incVII", idx := some 8 }, target := { art := BrLaw.Norms.CF88.art64, path := "par1", idx := some 0 }, phrase := "art. 64, § 1º" },
  { citing := { art := BrLaw.Norms.Dec12002_2024.art58, path := "par2/incI", idx := some 11 }, target := { art := BrLaw.Norms.CF88.art167, path := "", idx := none }, phrase := "art. 167" },
  { citing := { art := BrLaw.Norms.Dec12002_2024.art58, path := "par2/incI", idx := some 11 }, target := { art := BrLaw.Norms.CF88.art169, path := "", idx := none }, phrase := "art. 169" },
  { citing := { art := BrLaw.Norms.Dec12002_2024.art58, path := "par2/incII", idx := some 12 }, target := { art := BrLaw.Norms.CF88.adct_art113, path := "", idx := none }, phrase := "art. 113" },
  { citing := { art := BrLaw.Norms.Dec12002_2024.art59, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art64, path := "par1", idx := some 0 }, phrase := "art. 64, § 1º" },
  { citing := { art := BrLaw.Norms.Dec12002_2024.art60, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art64, path := "par1", idx := some 0 }, phrase := "art. 64, § 1º" },
  { citing := { art := BrLaw.Norms.Dec12002_2024.art71, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.CF88.art49, path := "incI", idx := some 0 }, phrase := "art. 49, caput, inciso I" },
  { citing := { art := BrLaw.Norms.Dec12002_2024.art71, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.CF88.art84, path := "incVIII", idx := some 9 }, phrase := "art. 84, caput, inciso VIII" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Dec12002_2024Refs
