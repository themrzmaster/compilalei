import BrLaw.Kernel.Basic
import BrLaw.Norms.LC123_2006
import BrLaw.Norms.Lei10637_2002
import BrLaw.Norms.Lei10833_2003
import BrLaw.Norms.Lei11488_2007
import BrLaw.Norms.Lei9430_1996

/-! Cross-references from Lei 11.488/2007, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei11488_2007Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei11488_2007.art2_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11488_2007.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei11488_2007.art2_A, path := "par3", idx := some 4 }, target := { art := BrLaw.Norms.Lei11488_2007.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei11488_2007.art3, path := "par1", idx := some 2 }, target := { art := BrLaw.Norms.Lei11488_2007.art3, path := "incI", idx := some 0 }, phrase := "inciso I do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11488_2007.art4, path := "par1", idx := some 2 }, target := { art := BrLaw.Norms.Lei11488_2007.art3, path := "", idx := none }, phrase := "art. 3°" },
  { citing := { art := BrLaw.Norms.Lei11488_2007.art4, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Lei11488_2007.art4, path := "incI", idx := some 0 }, phrase := "inciso I do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11488_2007.art5, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11488_2007.art3, path := "", idx := none }, phrase := "arts. 3º e 4º" },
  { citing := { art := BrLaw.Norms.Lei11488_2007.art5, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11488_2007.art4, path := "", idx := none }, phrase := "arts. 3º e 4º" },
  { citing := { art := BrLaw.Norms.Lei11488_2007.art6, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10637_2002.art3, path := "incVII", idx := some 8 }, phrase := "inciso VII do caput do art. 3°" },
  { citing := { art := BrLaw.Norms.Lei11488_2007.art6, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10833_2003.art3, path := "incVII", idx := some 8 }, phrase := "inciso VII do caput do art. 3°" },
  { citing := { art := BrLaw.Norms.Lei11488_2007.art6, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei10637_2002.art2, path := "", idx := none }, phrase := "caput do art. 2°" },
  { citing := { art := BrLaw.Norms.Lei11488_2007.art6, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei10833_2003.art2, path := "", idx := none }, phrase := "art. 2°" },
  { citing := { art := BrLaw.Norms.Lei11488_2007.art6, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei11488_2007.art6, path := "par1", idx := some 0 }, phrase := "§ 1° deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11488_2007.art6, path := "par3", idx := some 5 }, target := { art := BrLaw.Norms.Lei11488_2007.art6, path := "par2/incI", idx := some 2 }, phrase := "inciso I do § 2° deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11488_2007.art6, path := "par4", idx := some 6 }, target := { art := BrLaw.Norms.Lei11488_2007.art6, path := "par2", idx := some 1 }, phrase := "§ 2° deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11488_2007.art6, path := "par6", idx := some 8 }, target := { art := BrLaw.Norms.Lei11488_2007.art6, path := "par5", idx := some 7 }, phrase := "§ 5° deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11488_2007.art27, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei11488_2007.art27, path := "par2", idx := some 1 }, phrase := "§ 2° deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11488_2007.art28, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11488_2007.art27, path := "", idx := none }, phrase := "art. 27" },
  { citing := { art := BrLaw.Norms.Lei11488_2007.art28, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei11488_2007.art27, path := "", idx := none }, phrase := "art. 27" },
  { citing := { art := BrLaw.Norms.Lei11488_2007.art29, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11488_2007.art27, path := "", idx := none }, phrase := "art. 27" },
  { citing := { art := BrLaw.Norms.Lei11488_2007.art30, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei11488_2007.art28, path := "", idx := none }, phrase := "art. 28" },
  { citing := { art := BrLaw.Norms.Lei11488_2007.art30, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei11488_2007.art27, path := "par2", idx := some 1 }, phrase := "§ 2° do art. 27" },
  { citing := { art := BrLaw.Norms.Lei11488_2007.art30, path := "par1", idx := some 2 }, target := { art := BrLaw.Norms.Lei11488_2007.art30, path := "incI", idx := some 0 }, phrase := "inciso I do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11488_2007.art30, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Lei11488_2007.art30, path := "incI", idx := some 0 }, phrase := "inciso I do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11488_2007.art33, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei9430_1996.art81, path := "", idx := none }, phrase := "art. 81" },
  { citing := { art := BrLaw.Norms.Lei11488_2007.art34, path := "", idx := none }, target := { art := BrLaw.Norms.LC123_2006.art3, path := "incII", idx := some 1 }, phrase := "inciso II do caput do art. 3°" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei11488_2007Refs
