import BrLaw.Kernel.Basic
import BrLaw.Norms.Dec7983_2013

/-! Cross-references from Decreto 7.983/2013 (SINAPI / Obras Públicas), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Dec7983_2013Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Dec7983_2013.art5, path := "", idx := none }, target := { art := BrLaw.Norms.Dec7983_2013.art3, path := "", idx := none }, phrase := "arts. 3º e 4º" },
  { citing := { art := BrLaw.Norms.Dec7983_2013.art5, path := "", idx := none }, target := { art := BrLaw.Norms.Dec7983_2013.art4, path := "", idx := none }, phrase := "arts. 3º e 4º" },
  { citing := { art := BrLaw.Norms.Dec7983_2013.art5, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Dec7983_2013.art3, path := "", idx := none }, phrase := "arts. 3º e 4º" },
  { citing := { art := BrLaw.Norms.Dec7983_2013.art5, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Dec7983_2013.art4, path := "", idx := none }, phrase := "arts. 3º e 4º" },
  { citing := { art := BrLaw.Norms.Dec7983_2013.art6, path := "", idx := none }, target := { art := BrLaw.Norms.Dec7983_2013.art3, path := "", idx := none }, phrase := "arts. 3º, 4º e 5º" },
  { citing := { art := BrLaw.Norms.Dec7983_2013.art6, path := "", idx := none }, target := { art := BrLaw.Norms.Dec7983_2013.art4, path := "", idx := none }, phrase := "arts. 3º, 4º e 5º" },
  { citing := { art := BrLaw.Norms.Dec7983_2013.art6, path := "", idx := none }, target := { art := BrLaw.Norms.Dec7983_2013.art5, path := "", idx := none }, phrase := "arts. 3º, 4º e 5º" },
  { citing := { art := BrLaw.Norms.Dec7983_2013.art13, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Dec7983_2013.art9, path := "", idx := none }, phrase := "art. 9º" },
  { citing := { art := BrLaw.Norms.Dec7983_2013.art13, path := "paru", idx := some 2 }, target := { art := BrLaw.Norms.Dec7983_2013.art11, path := "", idx := none }, phrase := "art. 11" },
  { citing := { art := BrLaw.Norms.Dec7983_2013.art17, path := "", idx := none }, target := { art := BrLaw.Norms.Dec7983_2013.art16, path := "", idx := none }, phrase := "art. 16" },
  { citing := { art := BrLaw.Norms.Dec7983_2013.art17_A, path := "", idx := none }, target := { art := BrLaw.Norms.Dec7983_2013.art17, path := "par4", idx := some 11 }, phrase := "§ 4º do art. 17" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Dec7983_2013Refs
