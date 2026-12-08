import BrLaw.Kernel.Basic
import BrLaw.Norms.Lei9784_1999

/-! Cross-references from LPA (9.784/1999), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei9784_1999Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei9784_1999.art36, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9784_1999.art37, path := "", idx := none }, phrase := "art. 37" },
  { citing := { art := BrLaw.Norms.Lei9784_1999.art49_B, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9784_1999.art9, path := "", idx := none }, phrase := "art. 9º" },
  { citing := { art := BrLaw.Norms.Lei9784_1999.art49_D, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9784_1999.art26, path := "", idx := none }, phrase := "art. 26" },
  { citing := { art := BrLaw.Norms.Lei9784_1999.art49_G, path := "par3", idx := some 8 }, target := { art := BrLaw.Norms.Lei9784_1999.art49_G, path := "incIV", idx := some 3 }, phrase := "inciso IV do caput deste artigo" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei9784_1999Refs
