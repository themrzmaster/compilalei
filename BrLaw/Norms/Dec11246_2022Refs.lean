import BrLaw.Kernel.Basic
import BrLaw.Norms.Dec11246_2022
import BrLaw.Norms.Lei14133_2021
import BrLaw.Norms.Lei9784_1999

/-! Cross-references from Decreto 11.246/2022 (Agente de Contratação — Lei 14.133), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Dec11246_2022Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Dec11246_2022.art1, path := "", idx := none }, target := { art := BrLaw.Norms.Lei14133_2021.art8, path := "par3", idx := some 2 }, phrase := "§ 3º do art. 8º" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art1, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei14133_2021.art176, path := "", idx := none }, phrase := "art. 176" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art3, path := "", idx := none }, target := { art := BrLaw.Norms.Lei14133_2021.art8, path := "", idx := none }, phrase := "art. 8º" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art3, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei14133_2021.art5, path := "", idx := none }, phrase := "art. 5º" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art3, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei14133_2021.art10, path := "", idx := none }, phrase := "art. 10" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art3, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei14133_2021.art8, path := "par2", idx := some 1 }, phrase := "§ 2º do art. 8º" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art4, path := "", idx := none }, target := { art := BrLaw.Norms.Dec11246_2022.art10, path := "", idx := none }, phrase := "art. 10" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art4, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Dec11246_2022.art13, path := "", idx := none }, phrase := "art. 13" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art5, path := "", idx := none }, target := { art := BrLaw.Norms.Dec11246_2022.art10, path := "", idx := none }, phrase := "art. 10" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art8, path := "", idx := none }, target := { art := BrLaw.Norms.Dec11246_2022.art21, path := "", idx := none }, phrase := "art. 21" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art8, path := "", idx := none }, target := { art := BrLaw.Norms.Dec11246_2022.art24, path := "", idx := none }, phrase := "art. 24" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art8, path := "", idx := none }, target := { art := BrLaw.Norms.Dec11246_2022.art10, path := "", idx := none }, phrase := "art. 10" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art8, path := "par3", idx := some 6 }, target := { art := BrLaw.Norms.Lei14133_2021.art18, path := "par1/incX", idx := some 21 }, phrase := "inciso X do § 1º do art. 18" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art9, path := "", idx := none }, target := { art := BrLaw.Norms.Dec11246_2022.art26, path := "", idx := none }, phrase := "art. 26" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art11, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Dec11246_2022.art8, path := "par3", idx := some 6 }, phrase := "§ 3º do art. 8º" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art13, path := "", idx := none }, target := { art := BrLaw.Norms.Lei14133_2021.art9, path := "", idx := none }, phrase := "art. 9º" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art14, path := "incIII/ali_e/ite1", idx := some 8 }, target := { art := BrLaw.Norms.Lei14133_2021.art64, path := "par1", idx := some 2 }, phrase := "§ 1º do art. 64" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art14, path := "incIII/ali_e/ite2", idx := some 9 }, target := { art := BrLaw.Norms.Lei14133_2021.art78, path := "", idx := none }, phrase := "art. 78" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art14, path := "par1", idx := some 14 }, target := { art := BrLaw.Norms.Dec11246_2022.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art14, path := "par5", idx := some 18 }, target := { art := BrLaw.Norms.Dec11246_2022.art10, path := "", idx := none }, phrase := "art. 10" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art14, path := "par5", idx := some 18 }, target := { art := BrLaw.Norms.Lei9784_1999.art13, path := "", idx := none }, phrase := "art. 13" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art15, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei9784_1999.art50, path := "par1", idx := some 8 }, phrase := "§ 1º do art. 50" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art16, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Dec11246_2022.art15, path := "", idx := none }, phrase := "art. 15" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art17, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Dec11246_2022.art14, path := "", idx := none }, phrase := "art. 14" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art17, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Dec11246_2022.art3, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 3º" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art17, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Dec11246_2022.art10, path := "", idx := none }, phrase := "art. 10" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art17, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Dec11246_2022.art14, path := "", idx := none }, phrase := "art. 14" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art17, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei14133_2021.art78, path := "", idx := none }, phrase := "art. 78" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art18, path := "", idx := none }, target := { art := BrLaw.Norms.Dec11246_2022.art15, path := "", idx := none }, phrase := "art. 15" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art20, path := "", idx := none }, target := { art := BrLaw.Norms.Dec11246_2022.art19, path := "", idx := none }, phrase := "art. 19" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art21, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Dec11246_2022.art19, path := "", idx := none }, phrase := "caput do art. 19" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art21, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Dec11246_2022.art19, path := "incI", idx := some 0 }, phrase := "inciso I do caput do art. 19" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art21, path := "incVI", idx := some 5 }, target := { art := BrLaw.Norms.Lei14133_2021.art174, path := "par3/incVI/ali_d", idx := some 23 }, phrase := "alínea \"d\" do inciso VI do § 3º do art. 174" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art21, path := "incIX", idx := some 8 }, target := { art := BrLaw.Norms.Dec11246_2022.art25, path := "", idx := none }, phrase := "art. 25" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art21, path := "incX", idx := some 9 }, target := { art := BrLaw.Norms.Lei14133_2021.art158, path := "", idx := none }, phrase := "art. 158" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art21_A, path := "", idx := none }, target := { art := BrLaw.Norms.Dec11246_2022.art21, path := "", idx := none }, phrase := "art. 21" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art22, path := "incVIII", idx := some 7 }, target := { art := BrLaw.Norms.Dec11246_2022.art21, path := "incVII", idx := some 6 }, phrase := "inciso VII do caput do art. 21" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art22, path := "incIX", idx := some 8 }, target := { art := BrLaw.Norms.Dec11246_2022.art21, path := "incVIII", idx := some 7 }, phrase := "inciso VIII do caput do art. 21" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art22, path := "incX", idx := some 9 }, target := { art := BrLaw.Norms.Dec11246_2022.art25, path := "", idx := none }, phrase := "art. 25" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art23, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Dec11246_2022.art21, path := "incVII", idx := some 6 }, phrase := "inciso VII do caput do art. 21" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art23, path := "incVI", idx := some 5 }, target := { art := BrLaw.Norms.Dec11246_2022.art21, path := "incVIII", idx := some 7 }, phrase := "inciso VIII do caput do art. 21" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art23, path := "incVII", idx := some 6 }, target := { art := BrLaw.Norms.Dec11246_2022.art25, path := "", idx := none }, phrase := "art. 25" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art24, path := "", idx := none }, target := { art := BrLaw.Norms.Dec11246_2022.art22, path := "", idx := none }, phrase := "art. 22" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art24, path := "", idx := none }, target := { art := BrLaw.Norms.Dec11246_2022.art23, path := "", idx := none }, phrase := "art. 23" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art25, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei14133_2021.art140, path := "par3", idx := some 8 }, phrase := "§ 3º do art. 140" },
  { citing := { art := BrLaw.Norms.Dec11246_2022.art27, path := "", idx := none }, target := { art := BrLaw.Norms.Dec11246_2022.art15, path := "", idx := none }, phrase := "art. 15" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Dec11246_2022Refs
