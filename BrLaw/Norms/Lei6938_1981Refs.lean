import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.Lei6938_1981
import BrLaw.Norms.Lei9985_2000

/-! Cross-references from Lei 6.938/1981, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei6938_1981Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei6938_1981.art1, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art23, path := "", idx := none }, phrase := "art. 23" },
  { citing := { art := BrLaw.Norms.Lei6938_1981.art1, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art235, path := "", idx := none }, phrase := "art. 235" },
  { citing := { art := BrLaw.Norms.Lei6938_1981.art5, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6938_1981.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei6938_1981.art9_B, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei9985_2000.art21, path := "", idx := none }, phrase := "art. 21" },
  { citing := { art := BrLaw.Norms.Lei6938_1981.art14, path := "par3", idx := some 6 }, target := { art := BrLaw.Norms.Lei6938_1981.art14, path := "incII", idx := some 1 }, phrase := "incisos II e III deste artigo" },
  { citing := { art := BrLaw.Norms.Lei6938_1981.art14, path := "par3", idx := some 6 }, target := { art := BrLaw.Norms.Lei6938_1981.art14, path := "incIII", idx := some 2 }, phrase := "incisos II e III deste artigo" },
  { citing := { art := BrLaw.Norms.Lei6938_1981.art14, path := "par5", idx := some 8 }, target := { art := BrLaw.Norms.Lei6938_1981.art14, path := "par1", idx := some 4 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei6938_1981.art17_C, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6938_1981.anexo_VIII, path := "", idx := none }, phrase := "Anexo VIII" },
  { citing := { art := BrLaw.Norms.Lei6938_1981.art17_D, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6938_1981.anexo_IX, path := "", idx := none }, phrase := "Anexo IX" },
  { citing := { art := BrLaw.Norms.Lei6938_1981.art17_D, path := "par2", idx := some 4 }, target := { art := BrLaw.Norms.Lei6938_1981.anexo_VIII, path := "", idx := none }, phrase := "Anexo VIII" },
  { citing := { art := BrLaw.Norms.Lei6938_1981.art17_G, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6938_1981.anexo_IX, path := "", idx := none }, phrase := "Anexo IX" },
  { citing := { art := BrLaw.Norms.Lei6938_1981.art17_I, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6938_1981.art17, path := "", idx := none }, phrase := "art. 17" },
  { citing := { art := BrLaw.Norms.Lei6938_1981.art17_O, path := "par4", idx := some 4 }, target := { art := BrLaw.Norms.Lei6938_1981.art17_H, path := "", idx := none }, phrase := "art. 17-H" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei6938_1981Refs
