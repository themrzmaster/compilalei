import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.Lei10406_2002
import BrLaw.Norms.Lei14874_2024
import BrLaw.Norms.Lei9782_1999

/-! Cross-references from Pesquisa Clínica com Seres Humanos (14.874/2024), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei14874_2024Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei14874_2024.art2, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei9782_1999.art8, path := "", idx := none }, phrase := "art. 8º" },
  { citing := { art := BrLaw.Norms.Lei14874_2024.art8, path := "", idx := none }, target := { art := BrLaw.Norms.Lei14874_2024.art5, path := "incI", idx := some 0 }, phrase := "inciso I do art. 5º" },
  { citing := { art := BrLaw.Norms.Lei14874_2024.art9, path := "", idx := none }, target := { art := BrLaw.Norms.Lei14874_2024.art5, path := "incII", idx := some 1 }, phrase := "inciso II do art. 5º" },
  { citing := { art := BrLaw.Norms.Lei14874_2024.art16, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei14874_2024.art14, path := "", idx := none }, phrase := "art. 14" },
  { citing := { art := BrLaw.Norms.Lei14874_2024.art24, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei14874_2024.art18, path := "", idx := none }, phrase := "art. 18" },
  { citing := { art := BrLaw.Norms.Lei14874_2024.art24, path := "par1", idx := some 2 }, target := { art := BrLaw.Norms.Lei14874_2024.art24, path := "incI", idx := some 0 }, phrase := "inciso I do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei14874_2024.art24, path := "par3", idx := some 4 }, target := { art := BrLaw.Norms.Lei14874_2024.art24, path := "par2", idx := some 3 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei14874_2024.art33, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei14874_2024.art18, path := "", idx := none }, phrase := "art. 18" },
  { citing := { art := BrLaw.Norms.Lei14874_2024.art34, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei14874_2024.art34, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei14874_2024.art39, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei10406_2002.art14, path := "", idx := none }, phrase := "art. 14" },
  { citing := { art := BrLaw.Norms.Lei14874_2024.art46, path := "", idx := none }, target := { art := BrLaw.Norms.Lei14874_2024.art45, path := "", idx := none }, phrase := "art. 45" },
  { citing := { art := BrLaw.Norms.Lei14874_2024.art47, path := "", idx := none }, target := { art := BrLaw.Norms.Lei14874_2024.art45, path := "", idx := none }, phrase := "art. 45" },
  { citing := { art := BrLaw.Norms.Lei14874_2024.art48, path := "", idx := none }, target := { art := BrLaw.Norms.Lei14874_2024.art45, path := "", idx := none }, phrase := "art. 45" },
  { citing := { art := BrLaw.Norms.Lei14874_2024.art57, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei14874_2024.art60, path := "", idx := none }, phrase := "art. 60" },
  { citing := { art := BrLaw.Norms.Lei14874_2024.art58, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art218, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 218" },
  { citing := { art := BrLaw.Norms.Lei14874_2024.art60, path := "", idx := none }, target := { art := BrLaw.Norms.Lei14874_2024.art26, path := "", idx := none }, phrase := "arts. 26, 27, 35, 42, 51 e 55" },
  { citing := { art := BrLaw.Norms.Lei14874_2024.art60, path := "", idx := none }, target := { art := BrLaw.Norms.Lei14874_2024.art27, path := "", idx := none }, phrase := "arts. 26, 27, 35, 42, 51 e 55" },
  { citing := { art := BrLaw.Norms.Lei14874_2024.art60, path := "", idx := none }, target := { art := BrLaw.Norms.Lei14874_2024.art35, path := "", idx := none }, phrase := "arts. 26, 27, 35, 42, 51 e 55" },
  { citing := { art := BrLaw.Norms.Lei14874_2024.art60, path := "", idx := none }, target := { art := BrLaw.Norms.Lei14874_2024.art42, path := "", idx := none }, phrase := "arts. 26, 27, 35, 42, 51 e 55" },
  { citing := { art := BrLaw.Norms.Lei14874_2024.art60, path := "", idx := none }, target := { art := BrLaw.Norms.Lei14874_2024.art51, path := "", idx := none }, phrase := "arts. 26, 27, 35, 42, 51 e 55" },
  { citing := { art := BrLaw.Norms.Lei14874_2024.art60, path := "", idx := none }, target := { art := BrLaw.Norms.Lei14874_2024.art55, path := "", idx := none }, phrase := "arts. 26, 27, 35, 42, 51 e 55" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei14874_2024Refs
