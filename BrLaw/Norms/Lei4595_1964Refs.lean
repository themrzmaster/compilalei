import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.LC101_2000
import BrLaw.Norms.Lei4595_1964
import BrLaw.Norms.Lei6404_1976

/-! Cross-references from Sistema Financeiro Nacional (4.595/1964), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei4595_1964Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei4595_1964.art4, path := "incVII", idx := some 6 }, target := { art := BrLaw.Norms.Lei4595_1964.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art4, path := "incXXIX", idx := some 28 }, target := { art := BrLaw.Norms.CF88.art63, path := "", idx := none }, phrase := "art. 63" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art4, path := "par1", idx := some 32 }, target := { art := BrLaw.Norms.Lei4595_1964.art4, path := "incVIII", idx := some 7 }, phrase := "inciso VIII deste artigo" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art4, path := "par5", idx := some 36 }, target := { art := BrLaw.Norms.Lei4595_1964.art4, path := "", idx := none }, phrase := "art. 4" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art4, path := "par5", idx := some 36 }, target := { art := BrLaw.Norms.Lei4595_1964.art49, path := "par6", idx := some 5 }, phrase := "§ 6º do art. 49" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art5, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art104, path := "", idx := none }, phrase := "art. 104" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art10, path := "incIV", idx := some 8 }, target := { art := BrLaw.Norms.Lei4595_1964.art19, path := "par2", idx := some 21 }, phrase := "§ 2º do art. 19" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art10, path := "incXII", idx := some 23 }, target := { art := BrLaw.Norms.LC101_2000.art39, path := "", idx := none }, phrase := "art. 39" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art10, path := "par1", idx := some 27 }, target := { art := BrLaw.Norms.Lei4595_1964.art10, path := "incIX", idx := some 13 }, phrase := "inciso IX deste artigo" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art10, path := "par3", idx := some 29 }, target := { art := BrLaw.Norms.Lei4595_1964.art10, path := "incV", idx := some 9 }, phrase := "inciso V do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art11, path := "par1", idx := some 8 }, target := { art := BrLaw.Norms.Lei4595_1964.art10, path := "incVIII", idx := some 12 }, phrase := "inciso VIII do art. 10" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art15, path := "", idx := none }, target := { art := BrLaw.Norms.Lei4595_1964.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art16, path := "par1", idx := some 3 }, target := { art := BrLaw.Norms.Lei4595_1964.art16, path := "incII", idx := some 1 }, phrase := "inciso II deste artigo" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art16, path := "par2/ali_a", idx := some 5 }, target := { art := BrLaw.Norms.Lei4595_1964.art19, path := "par1", idx := some 20 }, phrase := "§ 1º do art. 19" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art16, path := "par3", idx := some 7 }, target := { art := BrLaw.Norms.Lei4595_1964.art19, path := "par1", idx := some 20 }, phrase := "§ 1º do art. 19" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art19, path := "incI/ali_a", idx := some 1 }, target := { art := BrLaw.Norms.Lei4595_1964.art49, path := "", idx := none }, phrase := "art. 49" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art19, path := "incII", idx := some 8 }, target := { art := BrLaw.Norms.Lei4595_1964.art19, path := "par5", idx := some 24 }, phrase := "§ 5º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art19, path := "incIII", idx := some 9 }, target := { art := BrLaw.Norms.Lei4595_1964.art10, path := "", idx := none }, phrase := "art. 10" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art19, path := "incV", idx := some 11 }, target := { art := BrLaw.Norms.Lei4595_1964.art27, path := "", idx := none }, phrase := "art. 27" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art19, path := "incVII", idx := some 13 }, target := { art := BrLaw.Norms.Lei4595_1964.art13, path := "", idx := none }, phrase := "art. 13" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art19, path := "incX", idx := some 16 }, target := { art := BrLaw.Norms.Lei4595_1964.art4, path := "incIX", idx := some 8 }, phrase := "art. 4º, inciso IX" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art19, path := "par2", idx := some 21 }, target := { art := BrLaw.Norms.Lei4595_1964.art19, path := "incIII", idx := some 9 }, phrase := "inciso III deste artigo" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art19, path := "par2", idx := some 21 }, target := { art := BrLaw.Norms.Lei4595_1964.art19, path := "incIV", idx := some 10 }, phrase := "inciso IV deste artigo" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art19, path := "par5", idx := some 24 }, target := { art := BrLaw.Norms.Lei4595_1964.art19, path := "incII", idx := some 8 }, phrase := "inciso II deste artigo" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art22, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei4595_1964.art21, path := "", idx := none }, phrase := "art. 21" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art22, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei4595_1964.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art24, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei4595_1964.art16, path := "", idx := none }, phrase := "art. 16" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art33, path := "", idx := none }, target := { art := BrLaw.Norms.Lei4595_1964.art10, path := "incX", idx := some 14 }, phrase := "art. 10, inciso X" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art33, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei4595_1964.art10, path := "incX", idx := some 14 }, phrase := "art. 10, inciso X" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art34, path := "par3/incI", idx := some 8 }, target := { art := BrLaw.Norms.Lei6404_1976.art116, path := "", idx := none }, phrase := "art. 116" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art34, path := "par3/incIII", idx := some 10 }, target := { art := BrLaw.Norms.Lei4595_1964.art34, path := "par3/incI", idx := some 8 }, phrase := "incisos I e II deste parágrafo" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art34, path := "par3/incIII", idx := some 10 }, target := { art := BrLaw.Norms.Lei4595_1964.art34, path := "par3/incII", idx := some 9 }, phrase := "incisos I e II deste parágrafo" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art34, path := "par4/incIII", idx := some 20 }, target := { art := BrLaw.Norms.Lei4595_1964.art10, path := "incV", idx := some 9 }, phrase := "inciso V do art. 10" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art34, path := "par4/incIV", idx := some 21 }, target := { art := BrLaw.Norms.Lei4595_1964.art4, path := "incXXXII", idx := some 31 }, phrase := "inciso XXXII do caput do art. 4º" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art52, path := "par5", idx := some 7 }, target := { art := BrLaw.Norms.Lei4595_1964.art52, path := "incII", idx := some 1 }, phrase := "incisos II e III deste artigo" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art52, path := "par5", idx := some 7 }, target := { art := BrLaw.Norms.Lei4595_1964.art52, path := "incIII", idx := some 2 }, phrase := "incisos II e III deste artigo" },
  { citing := { art := BrLaw.Norms.Lei4595_1964.art64, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei4595_1964.art30, path := "", idx := none }, phrase := "art. 30" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei4595_1964Refs
