import BrLaw.Kernel.Basic
import BrLaw.Norms.LC116_2003

/-! Cross-references from Lei do ISS (LC 116/2003), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.LC116_2003Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.LC116_2003.art3, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.LC116_2003.art1, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 1º" },
  { citing := { art := BrLaw.Norms.LC116_2003.art3, path := "par4", idx := some 28 }, target := { art := BrLaw.Norms.LC116_2003.art8_A, path := "", idx := none }, phrase := "art. 8º-A" },
  { citing := { art := BrLaw.Norms.LC116_2003.art3, path := "par5", idx := some 29 }, target := { art := BrLaw.Norms.LC116_2003.art3, path := "incXXIII", idx := some 22 }, phrase := "incisos XXIII, XXIV e XXV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.LC116_2003.art3, path := "par5", idx := some 29 }, target := { art := BrLaw.Norms.LC116_2003.art3, path := "incXXIV", idx := some 23 }, phrase := "incisos XXIII, XXIV e XXV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.LC116_2003.art3, path := "par5", idx := some 29 }, target := { art := BrLaw.Norms.LC116_2003.art3, path := "incXXV", idx := some 24 }, phrase := "incisos XXIII, XXIV e XXV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.LC116_2003.art3, path := "par5", idx := some 29 }, target := { art := BrLaw.Norms.LC116_2003.art3, path := "par6", idx := some 30 }, phrase := "§§ 6º a 12 deste artigo" },
  { citing := { art := BrLaw.Norms.LC116_2003.art3, path := "par5", idx := some 29 }, target := { art := BrLaw.Norms.LC116_2003.art3, path := "par7", idx := some 31 }, phrase := "§§ 6º a 12 deste artigo" },
  { citing := { art := BrLaw.Norms.LC116_2003.art3, path := "par5", idx := some 29 }, target := { art := BrLaw.Norms.LC116_2003.art3, path := "par8", idx := some 32 }, phrase := "§§ 6º a 12 deste artigo" },
  { citing := { art := BrLaw.Norms.LC116_2003.art3, path := "par5", idx := some 29 }, target := { art := BrLaw.Norms.LC116_2003.art3, path := "par9", idx := some 33 }, phrase := "§§ 6º a 12 deste artigo" },
  { citing := { art := BrLaw.Norms.LC116_2003.art3, path := "par5", idx := some 29 }, target := { art := BrLaw.Norms.LC116_2003.art3, path := "par10", idx := some 37 }, phrase := "§§ 6º a 12 deste artigo" },
  { citing := { art := BrLaw.Norms.LC116_2003.art3, path := "par5", idx := some 29 }, target := { art := BrLaw.Norms.LC116_2003.art3, path := "par11", idx := some 38 }, phrase := "§§ 6º a 12 deste artigo" },
  { citing := { art := BrLaw.Norms.LC116_2003.art3, path := "par5", idx := some 29 }, target := { art := BrLaw.Norms.LC116_2003.art3, path := "par12", idx := some 39 }, phrase := "§§ 6º a 12 deste artigo" },
  { citing := { art := BrLaw.Norms.LC116_2003.art3, path := "par7", idx := some 31 }, target := { art := BrLaw.Norms.LC116_2003.art3, path := "par6", idx := some 30 }, phrase := "§ 6º deste artigo" },
  { citing := { art := BrLaw.Norms.LC116_2003.art6, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.LC116_2003.art6, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.LC116_2003.art6, path := "par2/incIII", idx := some 4 }, target := { art := BrLaw.Norms.LC116_2003.art3, path := "par4", idx := some 28 }, phrase := "§ 4º do art. 3º" },
  { citing := { art := BrLaw.Norms.LC116_2003.art6, path := "par2/incIV", idx := some 5 }, target := { art := BrLaw.Norms.LC116_2003.art3, path := "par9", idx := some 33 }, phrase := "§ 9º do art. 3º" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.LC116_2003Refs
