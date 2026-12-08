import BrLaw.Kernel.Basic
import BrLaw.Norms.Dec10543_2020
import BrLaw.Norms.Lei13709_2018

/-! Cross-references from Decreto 10.543/2020 (Assinaturas Eletrônicas), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Dec10543_2020Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Dec10543_2020.art5, path := "par3", idx := some 8 }, target := { art := BrLaw.Norms.Lei13709_2018.art23, path := "incI", idx := some 0 }, phrase := "inciso I do caput do art. 23" },
  { citing := { art := BrLaw.Norms.Dec10543_2020.art6, path := "", idx := none }, target := { art := BrLaw.Norms.Dec10543_2020.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Dec10543_2020.art10, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Dec10543_2020.art4, path := "", idx := none }, phrase := "art. 4º" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Dec10543_2020Refs
