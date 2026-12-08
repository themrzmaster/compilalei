import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.LC101_2000
import BrLaw.Norms.Lei4320_1964

/-! Cross-references from Direito Financeiro (4.320/1964), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei4320_1964Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei4320_1964.art1, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art5, path := "incXV", idx := some 14 }, phrase := "art. 5º, inciso XV" },
  { citing := { art := BrLaw.Norms.Lei4320_1964.art13, path := "", idx := none }, target := { art := BrLaw.Norms.Lei4320_1964.art12, path := "", idx := none }, phrase := "art. 12" },
  { citing := { art := BrLaw.Norms.Lei4320_1964.art39_A, path := "par4", idx := some 10 }, target := { art := BrLaw.Norms.LC101_2000.art29, path := "", idx := none }, phrase := "art. 29" },
  { citing := { art := BrLaw.Norms.Lei4320_1964.art39_A, path := "par4", idx := some 10 }, target := { art := BrLaw.Norms.LC101_2000.art37, path := "", idx := none }, phrase := "art. 37" },
  { citing := { art := BrLaw.Norms.Lei4320_1964.art39_A, path := "par5", idx := some 11 }, target := { art := BrLaw.Norms.CF88.art167, path := "incIV", idx := some 3 }, phrase := "inciso IV do art. 167" },
  { citing := { art := BrLaw.Norms.Lei4320_1964.art39_A, path := "par5", idx := some 11 }, target := { art := BrLaw.Norms.Lei4320_1964.art39_A, path := "par2", idx := some 8 }, phrase := "§§ 2º e 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei4320_1964.art39_A, path := "par5", idx := some 11 }, target := { art := BrLaw.Norms.Lei4320_1964.art39_A, path := "par3", idx := some 9 }, phrase := "§§ 2º e 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei4320_1964.art39_A, path := "par6", idx := some 12 }, target := { art := BrLaw.Norms.LC101_2000.art44, path := "", idx := none }, phrase := "art. 44" },
  { citing := { art := BrLaw.Norms.Lei4320_1964.art39_A, path := "par9", idx := some 18 }, target := { art := BrLaw.Norms.Lei4320_1964.art39_A, path := "par8", idx := some 14 }, phrase := "§ 8º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei4320_1964.art59, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.CF88.art67, path := "", idx := none }, phrase := "Art. 67" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei4320_1964Refs
