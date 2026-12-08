import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.LC101_2000
import BrLaw.Norms.Lei12527_2011

/-! Cross-references from Lei de Acesso à Informação (12.527/2011), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei12527_2011Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei12527_2011.art1, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art5, path := "incXXXIII", idx := some 34 }, phrase := "inciso XXXIII do art. 5º" },
  { citing := { art := BrLaw.Norms.Lei12527_2011.art1, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art37, path := "par3/incII", idx := some 29 }, phrase := "inciso II do § 3º do art. 37" },
  { citing := { art := BrLaw.Norms.Lei12527_2011.art1, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art216, path := "par2", idx := some 6 }, phrase := "§ 2º do art. 216" },
  { citing := { art := BrLaw.Norms.Lei12527_2011.art7, path := "par4", idx := some 13 }, target := { art := BrLaw.Norms.Lei12527_2011.art1, path := "", idx := none }, phrase := "art. 1" },
  { citing := { art := BrLaw.Norms.Lei12527_2011.art7, path := "par4", idx := some 13 }, target := { art := BrLaw.Norms.Lei12527_2011.art32, path := "", idx := none }, phrase := "art. 32" },
  { citing := { art := BrLaw.Norms.Lei12527_2011.art7, path := "par6", idx := some 15 }, target := { art := BrLaw.Norms.Lei12527_2011.art7, path := "par5", idx := some 14 }, phrase := "§ 5º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12527_2011.art8, path := "par3/incVIII", idx := some 16 }, target := { art := BrLaw.Norms.Lei12527_2011.art9, path := "", idx := none }, phrase := "art. 9º" },
  { citing := { art := BrLaw.Norms.Lei12527_2011.art8, path := "par4", idx := some 17 }, target := { art := BrLaw.Norms.LC101_2000.art73_B, path := "", idx := none }, phrase := "art. 73-B" },
  { citing := { art := BrLaw.Norms.Lei12527_2011.art10, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12527_2011.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei12527_2011.art12, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei12527_2011.art12, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12527_2011.art17, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12527_2011.art16, path := "", idx := none }, phrase := "art. 16" },
  { citing := { art := BrLaw.Norms.Lei12527_2011.art18, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12527_2011.art15, path := "", idx := none }, phrase := "art. 15" },
  { citing := { art := BrLaw.Norms.Lei12527_2011.art27, path := "par3", idx := some 10 }, target := { art := BrLaw.Norms.Lei12527_2011.art28, path := "", idx := none }, phrase := "art. 28" },
  { citing := { art := BrLaw.Norms.Lei12527_2011.art28, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei12527_2011.art24, path := "", idx := none }, phrase := "art. 24" },
  { citing := { art := BrLaw.Norms.Lei12527_2011.art28, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei12527_2011.art24, path := "", idx := none }, phrase := "art. 24" },
  { citing := { art := BrLaw.Norms.Lei12527_2011.art29, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12527_2011.art24, path := "", idx := none }, phrase := "art. 24" },
  { citing := { art := BrLaw.Norms.Lei12527_2011.art41, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei12527_2011.art30, path := "", idx := none }, phrase := "art. 30" },
  { citing := { art := BrLaw.Norms.Lei12527_2011.art45, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12527_2011.art9, path := "", idx := none }, phrase := "art. 9º" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei12527_2011Refs
