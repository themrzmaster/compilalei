import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.LC101_2000
import BrLaw.Norms.LC200_2023
import BrLaw.Norms.LC214_2025
import BrLaw.Norms.LC235_2026
import BrLaw.Norms.Lei10637_2002
import BrLaw.Norms.Lei10833_2003
import BrLaw.Norms.Lei12351_2010
import BrLaw.Norms.Lei9430_1996

/-! Cross-references from LC 235/2026, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.LC235_2026Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.LC235_2026.art1, path := "", idx := none }, target := { art := BrLaw.Norms.LC101_2000.art14_A, path := "", idx := none }, phrase := "art. 14-A" },
  { citing := { art := BrLaw.Norms.LC235_2026.art2, path := "", idx := none }, target := { art := BrLaw.Norms.LC101_2000.art14, path := "", idx := none }, phrase := "art. 14" },
  { citing := { art := BrLaw.Norms.LC235_2026.art2, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.CF88.art225, path := "par1/incVIII", idx := some 8 }, phrase := "art. 225, § 1º, inciso VIII" },
  { citing := { art := BrLaw.Norms.LC235_2026.art2, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.LC235_2026.art2, path := "par3", idx := some 2 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.LC235_2026.art2, path := "par6", idx := some 5 }, target := { art := BrLaw.Norms.LC235_2026.art2, path := "par3", idx := some 2 }, phrase := "§§ 3º, 4º e 5º deste artigo" },
  { citing := { art := BrLaw.Norms.LC235_2026.art2, path := "par6", idx := some 5 }, target := { art := BrLaw.Norms.LC235_2026.art2, path := "par4", idx := some 3 }, phrase := "§§ 3º, 4º e 5º deste artigo" },
  { citing := { art := BrLaw.Norms.LC235_2026.art2, path := "par6", idx := some 5 }, target := { art := BrLaw.Norms.LC235_2026.art2, path := "par5", idx := some 4 }, phrase := "§§ 3º, 4º e 5º deste artigo" },
  { citing := { art := BrLaw.Norms.LC235_2026.art3, path := "par1/incII", idx := some 2 }, target := { art := BrLaw.Norms.Lei12351_2010.art45, path := "", idx := none }, phrase := "art. 45" },
  { citing := { art := BrLaw.Norms.LC235_2026.art3, path := "par2", idx := some 5 }, target := { art := BrLaw.Norms.LC235_2026.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.LC235_2026.art5, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10637_2002.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.LC235_2026.art5, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10833_2003.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.LC235_2026.art5, path := "par5", idx := some 4 }, target := { art := BrLaw.Norms.Lei9430_1996.art74, path := "", idx := none }, phrase := "art. 74" },
  { citing := { art := BrLaw.Norms.LC235_2026.art5, path := "par6", idx := some 5 }, target := { art := BrLaw.Norms.LC235_2026.art5, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.LC235_2026.art5, path := "par7", idx := some 6 }, target := { art := BrLaw.Norms.LC214_2025.art378, path := "incIII", idx := some 2 }, phrase := "inciso III do art. 378" },
  { citing := { art := BrLaw.Norms.LC235_2026.art7, path := "par4", idx := some 8 }, target := { art := BrLaw.Norms.LC235_2026.art7, path := "par3", idx := some 7 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.LC235_2026.art7, path := "par5", idx := some 9 }, target := { art := BrLaw.Norms.LC235_2026.art7, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.LC235_2026.art7, path := "par8", idx := some 34 }, target := { art := BrLaw.Norms.LC235_2026.art7, path := "par6", idx := some 10 }, phrase := "§ 6º deste artigo" },
  { citing := { art := BrLaw.Norms.LC235_2026.art7, path := "par11", idx := some 37 }, target := { art := BrLaw.Norms.LC235_2026.art7, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.LC235_2026.art8, path := "", idx := none }, target := { art := BrLaw.Norms.LC235_2026.art7, path := "", idx := none }, phrase := "art. 7º" },
  { citing := { art := BrLaw.Norms.LC235_2026.art9, path := "", idx := none }, target := { art := BrLaw.Norms.LC235_2026.art7, path := "", idx := none }, phrase := "art. 7º" },
  { citing := { art := BrLaw.Norms.LC235_2026.art14, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.LC200_2023.art3, path := "incI", idx := some 0 }, phrase := "inciso I do art. 3º" },
  { citing := { art := BrLaw.Norms.LC235_2026.art14, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.LC101_2000.art2, path := "incIV", idx := some 3 }, phrase := "inciso IV do art. 2º" },
  { citing := { art := BrLaw.Norms.LC235_2026.art14, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei12351_2010.art46, path := "", idx := none }, phrase := "art. 46" },
  { citing := { art := BrLaw.Norms.LC235_2026.art14, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.LC101_2000.art2, path := "incIV", idx := some 3 }, phrase := "inciso IV do art. 2º" },
  { citing := { art := BrLaw.Norms.LC235_2026.art14, path := "par1", idx := some 3 }, target := { art := BrLaw.Norms.LC200_2023.art3, path := "incI", idx := some 0 }, phrase := "inciso I do caput do art. 3º" },
  { citing := { art := BrLaw.Norms.LC235_2026.art14, path := "par2", idx := some 4 }, target := { art := BrLaw.Norms.LC200_2023.art4, path := "", idx := none }, phrase := "art. 4º" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.LC235_2026Refs
