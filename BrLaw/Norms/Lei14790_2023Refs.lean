import BrLaw.Kernel.Basic
import BrLaw.Norms.Lei14790_2023

/-! Cross-references from Apostas de Quota Fixa / Bets (14.790/2023), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei14790_2023Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei14790_2023.art58, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei14790_2023.art57, path := "incIII/ali_b", idx := some 8 }, phrase := "alínea b do inciso III do caput do art. 57" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei14790_2023Refs
