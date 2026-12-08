import BrLaw.Kernel.Basic
import BrLaw.Norms.LC105_2001
import BrLaw.Norms.Lei9311_1996

/-! Cross-references from Sigilo Bancário (LC 105/2001), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.LC105_2001Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.LC105_2001.art1, path := "par3/incIII", idx := some 18 }, target := { art := BrLaw.Norms.Lei9311_1996.art11, path := "par2", idx := some 1 }, phrase := "§ 2º do art. 11" },
  { citing := { art := BrLaw.Norms.LC105_2001.art7, path := "", idx := none }, target := { art := BrLaw.Norms.LC105_2001.art2, path := "par3", idx := some 4 }, phrase := "§ 3º do art. 2º" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.LC105_2001Refs
