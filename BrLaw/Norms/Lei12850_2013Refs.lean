import BrLaw.Kernel.Basic
import BrLaw.Norms.DL2848_1940
import BrLaw.Norms.DL3689_1941
import BrLaw.Norms.Lei12850_2013

/-! Cross-references from Organizações Criminosas (12.850/2013), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei12850_2013Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei12850_2013.art3, path := "incVII", idx := some 6 }, target := { art := BrLaw.Norms.Lei12850_2013.art11, path := "", idx := none }, phrase := "art. 11" },
  { citing := { art := BrLaw.Norms.Lei12850_2013.art4, path := "par2", idx := some 6 }, target := { art := BrLaw.Norms.DL3689_1941.art28, path := "", idx := none }, phrase := "art. 28" },
  { citing := { art := BrLaw.Norms.Lei12850_2013.art4, path := "par7", idx := some 14 }, target := { art := BrLaw.Norms.Lei12850_2013.art4, path := "par6", idx := some 13 }, phrase := "§ 6º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12850_2013.art4, path := "par7/incII", idx := some 16 }, target := { art := BrLaw.Norms.DL2848_1940.art33, path := "", idx := none }, phrase := "art. 33" },
  { citing := { art := BrLaw.Norms.Lei12850_2013.art4, path := "par7/incII", idx := some 16 }, target := { art := BrLaw.Norms.Lei12850_2013.art4, path := "par4", idx := some 8 }, phrase := "§§ 4º e 5º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12850_2013.art4, path := "par7/incII", idx := some 16 }, target := { art := BrLaw.Norms.Lei12850_2013.art4, path := "par5", idx := some 12 }, phrase := "§§ 4º e 5º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12850_2013.art4, path := "par7/incIII", idx := some 17 }, target := { art := BrLaw.Norms.Lei12850_2013.art4, path := "incI", idx := some 0 }, phrase := "incisos I, II, III, IV e V do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12850_2013.art4, path := "par7/incIII", idx := some 17 }, target := { art := BrLaw.Norms.Lei12850_2013.art4, path := "incII", idx := some 1 }, phrase := "incisos I, II, III, IV e V do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12850_2013.art4, path := "par7/incIII", idx := some 17 }, target := { art := BrLaw.Norms.Lei12850_2013.art4, path := "incIII", idx := some 2 }, phrase := "incisos I, II, III, IV e V do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12850_2013.art4, path := "par7/incIII", idx := some 17 }, target := { art := BrLaw.Norms.Lei12850_2013.art4, path := "incIV", idx := some 3 }, phrase := "incisos I, II, III, IV e V do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12850_2013.art4, path := "par7/incIII", idx := some 17 }, target := { art := BrLaw.Norms.Lei12850_2013.art4, path := "incV", idx := some 4 }, phrase := "incisos I, II, III, IV e V do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12850_2013.art10, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei12850_2013.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei12850_2013.art10_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12850_2013.art10, path := "", idx := none }, phrase := "caput do art. 10" },
  { citing := { art := BrLaw.Norms.Lei12850_2013.art10_A, path := "par3", idx := some 4 }, target := { art := BrLaw.Norms.Lei12850_2013.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei12850_2013.art10_A, path := "par5", idx := some 6 }, target := { art := BrLaw.Norms.Lei12850_2013.art10_A, path := "par4", idx := some 5 }, phrase := "§ 4º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12850_2013.art10_C, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12850_2013.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei12850_2013.art17, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12850_2013.art15, path := "", idx := none }, phrase := "art. 15" },
  { citing := { art := BrLaw.Norms.Lei12850_2013.art22, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12850_2013.art22, path := "paru", idx := some 0 }, phrase := "parágrafo único deste artigo" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei12850_2013Refs
