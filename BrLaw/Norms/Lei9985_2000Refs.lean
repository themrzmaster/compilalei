import BrLaw.Kernel.Basic
import BrLaw.Norms.Lei9605_1998
import BrLaw.Norms.Lei9985_2000

/-! Cross-references from Lei 9.985/2000, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei9985_2000Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei9985_2000.art18, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei9985_2000.art23, path := "", idx := none }, phrase := "art. 23" },
  { citing := { art := BrLaw.Norms.Lei9985_2000.art20, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei9985_2000.art23, path := "", idx := none }, phrase := "art. 23" },
  { citing := { art := BrLaw.Norms.Lei9985_2000.art22, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei9985_2000.art22, path := "par2", idx := some 1 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9985_2000.art22, path := "par5", idx := some 4 }, target := { art := BrLaw.Norms.Lei9985_2000.art22, path := "par2", idx := some 1 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9985_2000.art22, path := "par6", idx := some 5 }, target := { art := BrLaw.Norms.Lei9985_2000.art22, path := "par2", idx := some 1 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9985_2000.art29, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9985_2000.art42, path := "par2", idx := some 1 }, phrase := "§ 2º do art. 42" },
  { citing := { art := BrLaw.Norms.Lei9985_2000.art39, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9605_1998.art40, path := "", idx := none }, phrase := "art. 40" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei9985_2000Refs
