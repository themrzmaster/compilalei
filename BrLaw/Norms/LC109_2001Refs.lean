import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.LC109_2001
import BrLaw.Norms.Lei10406_2002

/-! Cross-references from Previdência Complementar (LC 109/2001), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.LC109_2001Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.LC109_2001.art1, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art202, path := "", idx := none }, phrase := "caput do art. 202" },
  { citing := { art := BrLaw.Norms.LC109_2001.art5, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art84, path := "incVI", idx := some 5 }, phrase := "inciso VI do art. 84" },
  { citing := { art := BrLaw.Norms.LC109_2001.art10, path := "par1/incIII", idx := some 3 }, target := { art := BrLaw.Norms.LC109_2001.art26, path := "incII", idx := some 1 }, phrase := "inciso II do art. 26" },
  { citing := { art := BrLaw.Norms.LC109_2001.art12, path := "", idx := none }, target := { art := BrLaw.Norms.LC109_2001.art31, path := "", idx := none }, phrase := "art. 31" },
  { citing := { art := BrLaw.Norms.LC109_2001.art14, path := "par2", idx := some 5 }, target := { art := BrLaw.Norms.LC109_2001.art14, path := "incII", idx := some 1 }, phrase := "inciso II deste artigo" },
  { citing := { art := BrLaw.Norms.LC109_2001.art14, path := "par3", idx := some 6 }, target := { art := BrLaw.Norms.LC109_2001.art14, path := "incII", idx := some 1 }, phrase := "inciso II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.LC109_2001.art14, path := "par4", idx := some 9 }, target := { art := BrLaw.Norms.LC109_2001.art14, path := "incII", idx := some 1 }, phrase := "inciso II deste artigo" },
  { citing := { art := BrLaw.Norms.LC109_2001.art26, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.LC109_2001.art26, path := "incII", idx := some 1 }, phrase := "inciso II deste artigo" },
  { citing := { art := BrLaw.Norms.LC109_2001.art31, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.LC109_2001.art31, path := "incII", idx := some 1 }, phrase := "inciso II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.LC109_2001.art31, path := "par2/incII", idx := some 5 }, target := { art := BrLaw.Norms.LC109_2001.art7, path := "paru", idx := some 0 }, phrase := "parágrafo único do art. 7º" },
  { citing := { art := BrLaw.Norms.LC109_2001.art32, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.LC109_2001.art76, path := "", idx := none }, phrase := "art. 76" },
  { citing := { art := BrLaw.Norms.LC109_2001.art33, path := "par1", idx := some 4 }, target := { art := BrLaw.Norms.LC109_2001.art33, path := "incIII", idx := some 2 }, phrase := "inciso III deste artigo" },
  { citing := { art := BrLaw.Norms.LC109_2001.art35, path := "par7", idx := some 9 }, target := { art := BrLaw.Norms.LC109_2001.art31, path := "par1", idx := some 2 }, phrase := "§ 1º do art. 31" },
  { citing := { art := BrLaw.Norms.LC109_2001.art39, path := "paru", idx := some 2 }, target := { art := BrLaw.Norms.LC109_2001.art39, path := "incII", idx := some 1 }, phrase := "inciso II deste artigo" },
  { citing := { art := BrLaw.Norms.LC109_2001.art42, path := "", idx := none }, target := { art := BrLaw.Norms.LC109_2001.art44, path := "", idx := none }, phrase := "arts. 44 e 48" },
  { citing := { art := BrLaw.Norms.LC109_2001.art42, path := "", idx := none }, target := { art := BrLaw.Norms.LC109_2001.art48, path := "", idx := none }, phrase := "arts. 44 e 48" },
  { citing := { art := BrLaw.Norms.LC109_2001.art43, path := "", idx := none }, target := { art := BrLaw.Norms.LC109_2001.art44, path := "", idx := none }, phrase := "art. 44" },
  { citing := { art := BrLaw.Norms.LC109_2001.art44, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.LC109_2001.art26, path := "incII", idx := some 1 }, phrase := "inciso II do art. 26" },
  { citing := { art := BrLaw.Norms.LC109_2001.art55, path := "", idx := none }, target := { art := BrLaw.Norms.LC109_2001.art45, path := "", idx := none }, phrase := "arts. 45, 46 e 48" },
  { citing := { art := BrLaw.Norms.LC109_2001.art55, path := "", idx := none }, target := { art := BrLaw.Norms.LC109_2001.art46, path := "", idx := none }, phrase := "arts. 45, 46 e 48" },
  { citing := { art := BrLaw.Norms.LC109_2001.art55, path := "", idx := none }, target := { art := BrLaw.Norms.LC109_2001.art48, path := "", idx := none }, phrase := "arts. 45, 46 e 48" },
  { citing := { art := BrLaw.Norms.LC109_2001.art57, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.LC109_2001.art63, path := "paru", idx := some 0 }, phrase := "parágrafo único do art. 63" },
  { citing := { art := BrLaw.Norms.LC109_2001.art61, path := "", idx := none }, target := { art := BrLaw.Norms.LC109_2001.art59, path := "", idx := none }, phrase := "caput do art. 59" },
  { citing := { art := BrLaw.Norms.LC109_2001.art61, path := "", idx := none }, target := { art := BrLaw.Norms.LC109_2001.art63, path := "", idx := none }, phrase := "arts. 63 a 65" },
  { citing := { art := BrLaw.Norms.LC109_2001.art61, path := "", idx := none }, target := { art := BrLaw.Norms.LC109_2001.art64, path := "", idx := none }, phrase := "arts. 63 a 65" },
  { citing := { art := BrLaw.Norms.LC109_2001.art61, path := "", idx := none }, target := { art := BrLaw.Norms.LC109_2001.art65, path := "", idx := none }, phrase := "arts. 63 a 65" },
  { citing := { art := BrLaw.Norms.LC109_2001.art61, path := "par2/incI", idx := some 2 }, target := { art := BrLaw.Norms.LC109_2001.art59, path := "", idx := none }, phrase := "art. 59" },
  { citing := { art := BrLaw.Norms.LC109_2001.art65, path := "par3", idx := some 6 }, target := { art := BrLaw.Norms.LC109_2001.art65, path := "incIV", idx := some 3 }, phrase := "inciso IV deste artigo" },
  { citing := { art := BrLaw.Norms.LC109_2001.art67, path := "", idx := none }, target := { art := BrLaw.Norms.LC109_2001.art65, path := "incIV", idx := some 3 }, phrase := "inciso IV do art. 65" },
  { citing := { art := BrLaw.Norms.LC109_2001.art72, path := "", idx := none }, target := { art := BrLaw.Norms.LC109_2001.art31, path := "", idx := none }, phrase := "art. 31" },
  { citing := { art := BrLaw.Norms.LC109_2001.art72, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10406_2002.art26, path := "", idx := none }, phrase := "arts. 26 e 30" },
  { citing := { art := BrLaw.Norms.LC109_2001.art72, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10406_2002.art30, path := "", idx := none }, phrase := "arts. 26 e 30" },
  { citing := { art := BrLaw.Norms.LC109_2001.art74, path := "", idx := none }, target := { art := BrLaw.Norms.LC109_2001.art5, path := "", idx := none }, phrase := "art. 5º" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.LC109_2001Refs
