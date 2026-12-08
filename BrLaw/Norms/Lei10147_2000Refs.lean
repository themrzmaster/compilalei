import BrLaw.Kernel.Basic
import BrLaw.Norms.Lei10147_2000
import BrLaw.Norms.Lei10637_2002
import BrLaw.Norms.Lei10833_2003
import BrLaw.Norms.Lei10865_2004
import BrLaw.Norms.Lei7347_1985

/-! Cross-references from Lei 10.147/2000, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei10147_2000Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei10147_2000.art3, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10147_2000.art1, path := "incI", idx := some 0 }, phrase := "inciso I do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei10147_2000.art3, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei7347_1985.art5, path := "par6", idx := some 12 }, phrase := "§ 6º do art. 5º" },
  { citing := { art := BrLaw.Norms.Lei10147_2000.art3, path := "par1/incI", idx := some 3 }, target := { art := BrLaw.Norms.Lei10147_2000.art1, path := "incI/ali_a", idx := some 1 }, phrase := "alínea a do inciso I do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei10147_2000.art3, path := "par2", idx := some 5 }, target := { art := BrLaw.Norms.Lei10147_2000.art3, path := "incI", idx := some 0 }, phrase := "incisos I e II deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10147_2000.art3, path := "par2", idx := some 5 }, target := { art := BrLaw.Norms.Lei10147_2000.art3, path := "incII", idx := some 1 }, phrase := "incisos I e II deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10147_2000.art3, path := "par4", idx := some 7 }, target := { art := BrLaw.Norms.Lei10637_2002.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei10147_2000.art3, path := "par4", idx := some 7 }, target := { art := BrLaw.Norms.Lei10833_2003.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei10147_2000.art3, path := "par4", idx := some 7 }, target := { art := BrLaw.Norms.Lei10865_2004.art15, path := "", idx := none }, phrase := "art. 15" },
  { citing := { art := BrLaw.Norms.Lei10147_2000.art4, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10147_2000.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei10147_2000.art4, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10147_2000.art1, path := "", idx := none }, phrase := "arts. 1º, 2º e 3º" },
  { citing := { art := BrLaw.Norms.Lei10147_2000.art4, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10147_2000.art2, path := "", idx := none }, phrase := "arts. 1º, 2º e 3º" },
  { citing := { art := BrLaw.Norms.Lei10147_2000.art6, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10147_2000.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei10147_2000.art6, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10147_2000.art3, path := "", idx := none }, phrase := "arts. 3º e 4º" },
  { citing := { art := BrLaw.Norms.Lei10147_2000.art6, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10147_2000.art4, path := "", idx := none }, phrase := "arts. 3º e 4º" },
  { citing := { art := BrLaw.Norms.Lei10147_2000.art6, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10147_2000.art2, path := "", idx := none }, phrase := "arts. 1º e 2º" },
  { citing := { art := BrLaw.Norms.Lei10147_2000.art7, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10147_2000.art4, path := "", idx := none }, phrase := "art. 4º" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei10147_2000Refs
