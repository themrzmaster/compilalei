import BrLaw.Kernel.Basic
import BrLaw.Norms.Lei6385_1976

/-! Cross-references from Mercado de Valores / CVM (6.385/1976), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei6385_1976Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei6385_1976.art2, path := "par3/incIII", idx := some 17 }, target := { art := BrLaw.Norms.Lei6385_1976.art15, path := "", idx := none }, phrase := "art. 15" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art3, path := "par2", idx := some 9 }, target := { art := BrLaw.Norms.Lei6385_1976.art3, path := "incVI", idx := some 5 }, phrase := "inciso VI do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art8, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei6385_1976.art1, path := "", idx := none }, phrase := "Art. 1º" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art9, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6385_1976.art15, path := "par2", idx := some 12 }, phrase := "§ 2º do art. 15" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art9, path := "incI/ali_a", idx := some 1 }, target := { art := BrLaw.Norms.Lei6385_1976.art15, path := "", idx := none }, phrase := "Art. 15" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art9, path := "incI/ali_d", idx := some 4 }, target := { art := BrLaw.Norms.Lei6385_1976.art23, path := "", idx := none }, phrase := "Arts. 23 e 24" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art9, path := "incI/ali_d", idx := some 4 }, target := { art := BrLaw.Norms.Lei6385_1976.art24, path := "", idx := none }, phrase := "Arts. 23 e 24" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art9, path := "incI/ali_g", idx := some 7 }, target := { art := BrLaw.Norms.Lei6385_1976.art9, path := "incV", idx := some 11 }, phrase := "inciso V deste artigo" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art9, path := "incII", idx := some 8 }, target := { art := BrLaw.Norms.Lei6385_1976.art11, path := "", idx := none }, phrase := "art. 11" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art9, path := "incVI", idx := some 12 }, target := { art := BrLaw.Norms.Lei6385_1976.art11, path := "", idx := none }, phrase := "Art. 11" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art9, path := "par2", idx := some 18 }, target := { art := BrLaw.Norms.Lei6385_1976.art9, path := "incV", idx := some 11 }, phrase := "inciso V deste artigo" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art9, path := "par5", idx := some 21 }, target := { art := BrLaw.Norms.Lei6385_1976.art9, path := "incV", idx := some 11 }, phrase := "inciso V deste artigo" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art11, path := "par2", idx := some 13 }, target := { art := BrLaw.Norms.Lei6385_1976.art11, path := "par1", idx := some 8 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art11, path := "par3", idx := some 14 }, target := { art := BrLaw.Norms.Lei6385_1976.art11, path := "incIV", idx := some 3 }, phrase := "incisos IV, V, VI, VII e VIII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art11, path := "par3", idx := some 14 }, target := { art := BrLaw.Norms.Lei6385_1976.art11, path := "incV", idx := some 4 }, phrase := "incisos IV, V, VI, VII e VIII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art11, path := "par3", idx := some 14 }, target := { art := BrLaw.Norms.Lei6385_1976.art11, path := "incVI", idx := some 5 }, phrase := "incisos IV, V, VI, VII e VIII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art11, path := "par3", idx := some 14 }, target := { art := BrLaw.Norms.Lei6385_1976.art11, path := "incVII", idx := some 6 }, phrase := "incisos IV, V, VI, VII e VIII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art11, path := "par3", idx := some 14 }, target := { art := BrLaw.Norms.Lei6385_1976.art11, path := "incVIII", idx := some 7 }, phrase := "incisos IV, V, VI, VII e VIII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art11, path := "par4", idx := some 15 }, target := { art := BrLaw.Norms.Lei6385_1976.art9, path := "par2", idx := some 18 }, phrase := "§ 2º do art. 9º" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art11, path := "par10", idx := some 23 }, target := { art := BrLaw.Norms.Lei6385_1976.art11, path := "par5", idx := some 16 }, phrase := "§§ 5º a 9º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art11, path := "par10", idx := some 23 }, target := { art := BrLaw.Norms.Lei6385_1976.art11, path := "par6", idx := some 19 }, phrase := "§§ 5º a 9º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art11, path := "par10", idx := some 23 }, target := { art := BrLaw.Norms.Lei6385_1976.art11, path := "par7", idx := some 20 }, phrase := "§§ 5º a 9º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art11, path := "par10", idx := some 23 }, target := { art := BrLaw.Norms.Lei6385_1976.art11, path := "par8", idx := some 21 }, phrase := "§§ 5º a 9º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art11, path := "par10", idx := some 23 }, target := { art := BrLaw.Norms.Lei6385_1976.art11, path := "par9", idx := some 22 }, phrase := "§§ 5º a 9º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art11, path := "par11", idx := some 24 }, target := { art := BrLaw.Norms.Lei6385_1976.art9, path := "par1/incIV", idx := some 17 }, phrase := "inciso IV do § 1º do art. 9º" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art11, path := "par11", idx := some 24 }, target := { art := BrLaw.Norms.Lei6385_1976.art9, path := "incV", idx := some 11 }, phrase := "inciso V do caput do art. 9º" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art11, path := "par12", idx := some 27 }, target := { art := BrLaw.Norms.Lei6385_1976.art11, path := "par11", idx := some 24 }, phrase := "§ 11 deste artigo" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art11, path := "par15", idx := some 30 }, target := { art := BrLaw.Norms.Lei6385_1976.art11, path := "incII", idx := some 1 }, phrase := "inciso II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art12, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6385_1976.art9, path := "par2", idx := some 18 }, phrase := "§ 2º do art. 9º" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art16, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei6385_1976.art15, path := "incI", idx := some 0 }, phrase := "Art. 15, I" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art16, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei6385_1976.art15, path := "incII", idx := some 3 }, phrase := "Art. 15, II" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art18, path := "incI/ali_a", idx := some 1 }, target := { art := BrLaw.Norms.Lei6385_1976.art16, path := "", idx := none }, phrase := "art. 16" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art18, path := "incII/ali_c", idx := some 12 }, target := { art := BrLaw.Norms.Lei6385_1976.art15, path := "", idx := none }, phrase := "Art. 15" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art19, path := "par2/incIII", idx := some 4 }, target := { art := BrLaw.Norms.Lei6385_1976.art15, path := "incI", idx := some 0 }, phrase := "Art. 15, inciso I" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art19, path := "par4", idx := some 10 }, target := { art := BrLaw.Norms.Lei6385_1976.art15, path := "", idx := none }, phrase := "Art. 15" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art21, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6385_1976.art19, path := "", idx := none }, phrase := "Art. 19" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art21, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Lei6385_1976.art19, path := "", idx := none }, phrase := "art. 19" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art21, path := "par3", idx := some 4 }, target := { art := BrLaw.Norms.Lei6385_1976.art15, path := "", idx := none }, phrase := "art. 15" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art23, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei6385_1976.art8, path := "", idx := none }, phrase := "Art. 8º" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art27_F, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6385_1976.art27_C, path := "", idx := none }, phrase := "arts. 27-C e 27-D" },
  { citing := { art := BrLaw.Norms.Lei6385_1976.art27_F, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6385_1976.art27_D, path := "", idx := none }, phrase := "arts. 27-C e 27-D" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei6385_1976Refs
