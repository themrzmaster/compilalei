import BrLaw.Kernel.Basic
import BrLaw.Norms.Lei13105_2015
import BrLaw.Norms.Lei9307_1996

/-! Cross-references from Lei de Arbitragem (9.307/1996), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei9307_1996Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei9307_1996.art6, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei9307_1996.art7, path := "", idx := none }, phrase := "art. 7°" },
  { citing := { art := BrLaw.Norms.Lei9307_1996.art7, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei9307_1996.art10, path := "", idx := none }, phrase := "arts. 10 e 21" },
  { citing := { art := BrLaw.Norms.Lei9307_1996.art7, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei9307_1996.art21, path := "", idx := none }, phrase := "arts. 10 e 21" },
  { citing := { art := BrLaw.Norms.Lei9307_1996.art12, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei9307_1996.art11, path := "incIII", idx := some 2 }, phrase := "art. 11, inciso III" },
  { citing := { art := BrLaw.Norms.Lei9307_1996.art13, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei9307_1996.art7, path := "", idx := none }, phrase := "art. 7º" },
  { citing := { art := BrLaw.Norms.Lei9307_1996.art15, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9307_1996.art20, path := "", idx := none }, phrase := "art. 20" },
  { citing := { art := BrLaw.Norms.Lei9307_1996.art15, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei9307_1996.art16, path := "", idx := none }, phrase := "art. 16" },
  { citing := { art := BrLaw.Norms.Lei9307_1996.art16, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei9307_1996.art7, path := "", idx := none }, phrase := "art. 7º" },
  { citing := { art := BrLaw.Norms.Lei9307_1996.art20, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei9307_1996.art16, path := "", idx := none }, phrase := "art. 16" },
  { citing := { art := BrLaw.Norms.Lei9307_1996.art20, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei9307_1996.art33, path := "", idx := none }, phrase := "art. 33" },
  { citing := { art := BrLaw.Norms.Lei9307_1996.art21, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei9307_1996.art28, path := "", idx := none }, phrase := "art. 28" },
  { citing := { art := BrLaw.Norms.Lei9307_1996.art28, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9307_1996.art26, path := "", idx := none }, phrase := "art. 26" },
  { citing := { art := BrLaw.Norms.Lei9307_1996.art32, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei9307_1996.art26, path := "", idx := none }, phrase := "art. 26" },
  { citing := { art := BrLaw.Norms.Lei9307_1996.art32, path := "incVII", idx := some 6 }, target := { art := BrLaw.Norms.Lei9307_1996.art12, path := "incIII", idx := some 2 }, phrase := "art. 12, inciso III" },
  { citing := { art := BrLaw.Norms.Lei9307_1996.art32, path := "incVIII", idx := some 7 }, target := { art := BrLaw.Norms.Lei9307_1996.art21, path := "par2", idx := some 1 }, phrase := "art. 21, § 2°" },
  { citing := { art := BrLaw.Norms.Lei9307_1996.art36, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13105_2015.art483, path := "", idx := none }, phrase := "arts. 483 e 484" },
  { citing := { art := BrLaw.Norms.Lei9307_1996.art36, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13105_2015.art484, path := "", idx := none }, phrase := "arts. 483 e 484" },
  { citing := { art := BrLaw.Norms.Lei9307_1996.art37, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13105_2015.art282, path := "", idx := none }, phrase := "art. 282" },
  { citing := { art := BrLaw.Norms.Lei9307_1996.art42, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13105_2015.art520, path := "", idx := none }, phrase := "art. 520" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei9307_1996Refs
