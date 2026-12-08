import BrLaw.Kernel.Basic
import BrLaw.Norms.LC8_1970

/-! Cross-references from LC 8/1970, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.LC8_1970Refs

def refs_0 : List Ref := []
theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.LC8_1970Refs
