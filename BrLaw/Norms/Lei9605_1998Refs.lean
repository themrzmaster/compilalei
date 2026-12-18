import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.DL2848_1940
import BrLaw.Norms.Lei9099_1995
import BrLaw.Norms.Lei9605_1998

/-! Cross-references from Crimes Ambientais (9.605/1998), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei9605_1998Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei9605_1998.art17, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art78, path := "par2", idx := some 1 }, phrase := "§ 2º do art. 78" },
  { citing := { art := BrLaw.Norms.Lei9605_1998.art21, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9605_1998.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei9605_1998.art25, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei9605_1998.art25, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9605_1998.art27, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9099_1995.art76, path := "", idx := none }, phrase := "art. 76" },
  { citing := { art := BrLaw.Norms.Lei9605_1998.art28, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9099_1995.art89, path := "", idx := none }, phrase := "art. 89" },
  { citing := { art := BrLaw.Norms.Lei9605_1998.art28, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei9605_1998.art28, path := "incII", idx := some 1 }, phrase := "inciso II deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9605_1998.art29_A, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei9605_1998.art29_A, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9605_1998.art29_A, path := "par2/incVI", idx := some 7 }, target := { art := BrLaw.Norms.CF88.art215, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 215" },
  { citing := { art := BrLaw.Norms.Lei9605_1998.art32, path := "par3", idx := some 7 }, target := { art := BrLaw.Norms.Lei9605_1998.art37, path := "", idx := none }, phrase := "art. 37" },
  { citing := { art := BrLaw.Norms.Lei9605_1998.art72, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9605_1998.art6, path := "", idx := none }, phrase := "art. 6º" },
  { citing := { art := BrLaw.Norms.Lei9605_1998.art72, path := "par6", idx := some 18 }, target := { art := BrLaw.Norms.Lei9605_1998.art25, path := "", idx := none }, phrase := "art. 25" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei9605_1998Refs
