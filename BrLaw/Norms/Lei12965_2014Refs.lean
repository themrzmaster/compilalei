import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.Lei10406_2002
import BrLaw.Norms.Lei12965_2014

/-! Cross-references from Marco Civil (12.965/2014), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei12965_2014Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei12965_2014.art9, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.CF88.art84, path := "incIV", idx := some 3 }, phrase := "inciso IV do art. 84" },
  { citing := { art := BrLaw.Norms.Lei12965_2014.art9, path := "par2/incI", idx := some 4 }, target := { art := BrLaw.Norms.Lei10406_2002.art927, path := "", idx := none }, phrase := "art. 927" },
  { citing := { art := BrLaw.Norms.Lei12965_2014.art10, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei12965_2014.art7, path := "", idx := none }, phrase := "art. 7º" },
  { citing := { art := BrLaw.Norms.Lei12965_2014.art10, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei12965_2014.art7, path := "", idx := none }, phrase := "art. 7º" },
  { citing := { art := BrLaw.Norms.Lei12965_2014.art12, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12965_2014.art10, path := "", idx := none }, phrase := "arts. 10 e 11" },
  { citing := { art := BrLaw.Norms.Lei12965_2014.art12, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12965_2014.art11, path := "", idx := none }, phrase := "arts. 10 e 11" },
  { citing := { art := BrLaw.Norms.Lei12965_2014.art12, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei12965_2014.art11, path := "", idx := none }, phrase := "art. 11" },
  { citing := { art := BrLaw.Norms.Lei12965_2014.art12, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei12965_2014.art11, path := "", idx := none }, phrase := "art. 11" },
  { citing := { art := BrLaw.Norms.Lei12965_2014.art15, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei12965_2014.art13, path := "", idx := none }, phrase := "art. 13" },
  { citing := { art := BrLaw.Norms.Lei12965_2014.art16, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei12965_2014.art7, path := "", idx := none }, phrase := "art. 7º" },
  { citing := { art := BrLaw.Norms.Lei12965_2014.art19, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.CF88.art5, path := "", idx := none }, phrase := "art. 5º" },
  { citing := { art := BrLaw.Norms.Lei12965_2014.art20, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12965_2014.art19, path := "", idx := none }, phrase := "art. 19" },
  { citing := { art := BrLaw.Norms.Lei12965_2014.art31, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12965_2014.art19, path := "par2", idx := some 1 }, phrase := "§ 2º do art. 19" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei12965_2014Refs
