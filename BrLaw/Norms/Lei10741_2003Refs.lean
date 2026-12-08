import BrLaw.Kernel.Basic
import BrLaw.Norms.DL2848_1940
import BrLaw.Norms.Lei10741_2003
import BrLaw.Norms.Lei13105_2015
import BrLaw.Norms.Lei8213_1991

/-! Cross-references from Estatuto da Pessoa Idosa (10.741/2003), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei10741_2003Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei10741_2003.art30, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei8213_1991.art35, path := "", idx := none }, phrase := "art. 35" },
  { citing := { art := BrLaw.Norms.Lei10741_2003.art35, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei10741_2003.art35, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10741_2003.art45, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10741_2003.art43, path := "", idx := none }, phrase := "art.43" },
  { citing := { art := BrLaw.Norms.Lei10741_2003.art56, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10741_2003.art50, path := "", idx := none }, phrase := "art. 50" },
  { citing := { art := BrLaw.Norms.Lei10741_2003.art68, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10741_2003.art69, path := "", idx := none }, phrase := "art. 69" },
  { citing := { art := BrLaw.Norms.Lei10741_2003.art74, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei10741_2003.art43, path := "", idx := none }, phrase := "art. 43" },
  { citing := { art := BrLaw.Norms.Lei10741_2003.art74, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei10741_2003.art43, path := "", idx := none }, phrase := "art. 43" },
  { citing := { art := BrLaw.Norms.Lei10741_2003.art83, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei13105_2015.art273, path := "", idx := none }, phrase := "art. 273" },
  { citing := { art := BrLaw.Norms.Lei10741_2003.art95, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art181, path := "", idx := none }, phrase := "arts. 181 e 182" },
  { citing := { art := BrLaw.Norms.Lei10741_2003.art95, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art182, path := "", idx := none }, phrase := "arts. 181 e 182" },
  { citing := { art := BrLaw.Norms.Lei10741_2003.art118, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10741_2003.art36, path := "", idx := none }, phrase := "caput do art. 36" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei10741_2003Refs
