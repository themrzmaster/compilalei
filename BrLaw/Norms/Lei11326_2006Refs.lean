import BrLaw.Kernel.Basic
import BrLaw.Norms.Lei11326_2006

/-! Cross-references from Lei 11.326/2006, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei11326_2006Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei11326_2006.art3, path := "par1", idx := some 4 }, target := { art := BrLaw.Norms.Lei11326_2006.art3, path := "incI", idx := some 0 }, phrase := "inciso I do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11326_2006.art3, path := "par2/incIII", idx := some 8 }, target := { art := BrLaw.Norms.Lei11326_2006.art3, path := "incII", idx := some 1 }, phrase := "incisos II, III e IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11326_2006.art3, path := "par2/incIII", idx := some 8 }, target := { art := BrLaw.Norms.Lei11326_2006.art3, path := "incIII", idx := some 2 }, phrase := "incisos II, III e IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11326_2006.art3, path := "par2/incIII", idx := some 8 }, target := { art := BrLaw.Norms.Lei11326_2006.art3, path := "incIV", idx := some 3 }, phrase := "incisos II, III e IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11326_2006.art3, path := "par2/incIV", idx := some 9 }, target := { art := BrLaw.Norms.Lei11326_2006.art3, path := "incI", idx := some 0 }, phrase := "incisos I, II, III e IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11326_2006.art3, path := "par2/incIV", idx := some 9 }, target := { art := BrLaw.Norms.Lei11326_2006.art3, path := "incII", idx := some 1 }, phrase := "incisos I, II, III e IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11326_2006.art3, path := "par2/incIV", idx := some 9 }, target := { art := BrLaw.Norms.Lei11326_2006.art3, path := "incIII", idx := some 2 }, phrase := "incisos I, II, III e IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11326_2006.art3, path := "par2/incIV", idx := some 9 }, target := { art := BrLaw.Norms.Lei11326_2006.art3, path := "incIV", idx := some 3 }, phrase := "incisos I, II, III e IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11326_2006.art3, path := "par2/incV", idx := some 10 }, target := { art := BrLaw.Norms.Lei11326_2006.art3, path := "", idx := none }, phrase := "caput do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei11326_2006.art3, path := "par2/incVI", idx := some 11 }, target := { art := BrLaw.Norms.Lei11326_2006.art3, path := "", idx := none }, phrase := "caput do art. 3º" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei11326_2006Refs
