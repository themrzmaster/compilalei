import BrLaw.Kernel.Basic
import BrLaw.Norms.Lei12690_2012
import BrLaw.Norms.Lei5764_1971

/-! Cross-references from Lei 12.690/2012, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei12690_2012Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei12690_2012.art7, path := "par1", idx := some 7 }, target := { art := BrLaw.Norms.Lei12690_2012.art7, path := "incIII", idx := some 2 }, phrase := "incisos III e IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12690_2012.art7, path := "par1", idx := some 7 }, target := { art := BrLaw.Norms.Lei12690_2012.art7, path := "incIV", idx := some 3 }, phrase := "incisos III e IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12690_2012.art7, path := "par2", idx := some 8 }, target := { art := BrLaw.Norms.Lei12690_2012.art7, path := "incI", idx := some 0 }, phrase := "incisos I, III, IV, V, VI e VII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12690_2012.art7, path := "par2", idx := some 8 }, target := { art := BrLaw.Norms.Lei12690_2012.art7, path := "incIII", idx := some 2 }, phrase := "incisos I, III, IV, V, VI e VII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12690_2012.art7, path := "par2", idx := some 8 }, target := { art := BrLaw.Norms.Lei12690_2012.art7, path := "incIV", idx := some 3 }, phrase := "incisos I, III, IV, V, VI e VII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12690_2012.art7, path := "par2", idx := some 8 }, target := { art := BrLaw.Norms.Lei12690_2012.art7, path := "incV", idx := some 4 }, phrase := "incisos I, III, IV, V, VI e VII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12690_2012.art7, path := "par2", idx := some 8 }, target := { art := BrLaw.Norms.Lei12690_2012.art7, path := "incVI", idx := some 5 }, phrase := "incisos I, III, IV, V, VI e VII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12690_2012.art7, path := "par2", idx := some 8 }, target := { art := BrLaw.Norms.Lei12690_2012.art7, path := "incVII", idx := some 6 }, phrase := "incisos I, III, IV, V, VI e VII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12690_2012.art7, path := "par5", idx := some 11 }, target := { art := BrLaw.Norms.Lei12690_2012.art4, path := "incI", idx := some 0 }, phrase := "inciso I do caput do art. 4º" },
  { citing := { art := BrLaw.Norms.Lei12690_2012.art7, path := "par5", idx := some 11 }, target := { art := BrLaw.Norms.Lei12690_2012.art7, path := "incI", idx := some 0 }, phrase := "incisos I e VII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12690_2012.art7, path := "par5", idx := some 11 }, target := { art := BrLaw.Norms.Lei12690_2012.art7, path := "incVII", idx := some 6 }, phrase := "incisos I e VII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12690_2012.art7, path := "par6", idx := some 12 }, target := { art := BrLaw.Norms.Lei12690_2012.art4, path := "incII", idx := some 1 }, phrase := "inciso II do caput do art. 4º" },
  { citing := { art := BrLaw.Norms.Lei12690_2012.art9, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12690_2012.art4, path := "incII", idx := some 1 }, phrase := "inciso II do caput do art. 4º" },
  { citing := { art := BrLaw.Norms.Lei12690_2012.art15, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12690_2012.art16, path := "", idx := none }, phrase := "art. 16" },
  { citing := { art := BrLaw.Norms.Lei12690_2012.art16, path := "", idx := none }, target := { art := BrLaw.Norms.Lei5764_1971.art56, path := "", idx := none }, phrase := "art. 56" },
  { citing := { art := BrLaw.Norms.Lei12690_2012.art17, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei12690_2012.art7, path := "par6", idx := some 12 }, phrase := "§ 6º do art. 7º" },
  { citing := { art := BrLaw.Norms.Lei12690_2012.art28, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12690_2012.art4, path := "incII", idx := some 1 }, phrase := "inciso II do caput do art. 4º" },
  { citing := { art := BrLaw.Norms.Lei12690_2012.art28, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12690_2012.art7, path := "", idx := none }, phrase := "caput do art. 7º" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei12690_2012Refs
