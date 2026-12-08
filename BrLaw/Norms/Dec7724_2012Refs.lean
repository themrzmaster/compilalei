import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.Dec7724_2012
import BrLaw.Norms.Lei10406_2002
import BrLaw.Norms.Lei12527_2011

/-! Cross-references from Decreto 7.724/2012 (Regulamento da LAI), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Dec7724_2012Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Dec7724_2012.art1, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art5, path := "incXXXIII", idx := some 34 }, phrase := "inciso XXXIII do caput do art. 5º" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art1, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art37, path := "par3/incII", idx := some 29 }, phrase := "inciso II do § 3º do art. 37" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art1, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art216, path := "par2", idx := some 6 }, phrase := "§ 2º do art. 216" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art5, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.CF88.art173, path := "", idx := none }, phrase := "art. 173" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art6, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei12527_2011.art7, path := "par1", idx := some 10 }, phrase := "§1º do art. 7º" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art7, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12527_2011.art7, path := "", idx := none }, phrase := "arts. 7º e 8º" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art7, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12527_2011.art8, path := "", idx := none }, phrase := "arts. 7º e 8º" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art7, path := "par3/incVIII", idx := some 12 }, target := { art := BrLaw.Norms.Lei12527_2011.art40, path := "", idx := none }, phrase := "art. 40" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art7, path := "par5", idx := some 15 }, target := { art := BrLaw.Norms.CF88.art173, path := "", idx := none }, phrase := "art. 173" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art7, path := "par5", idx := some 15 }, target := { art := BrLaw.Norms.Dec7724_2012.art5, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 5º" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art7, path := "par8/incIII", idx := some 21 }, target := { art := BrLaw.Norms.Dec7724_2012.art13, path := "", idx := none }, phrase := "art. 13" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art11, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Dec7724_2012.art12, path := "", idx := none }, phrase := "art. 12" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art11_A, path := "", idx := none }, target := { art := BrLaw.Norms.Dec7724_2012.art5, path := "", idx := none }, phrase := "art. 5º" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art11_A, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Dec7724_2012.art11, path := "par3", idx := some 2 }, phrase := "§ 3º do art. 11" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art12, path := "paru", idx := some 4 }, target := { art := BrLaw.Norms.Dec7724_2012.art11_A, path := "", idx := none }, phrase := "art. 11-A" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art22, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12527_2011.art40, path := "", idx := none }, phrase := "art. 40" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art23, path := "", idx := none }, target := { art := BrLaw.Norms.Dec7724_2012.art21, path := "paru", idx := some 0 }, phrase := "parágrafo único do art. 21" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art23, path := "", idx := none }, target := { art := BrLaw.Norms.Dec7724_2012.art22, path := "", idx := none }, phrase := "art. 22" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art24, path := "", idx := none }, target := { art := BrLaw.Norms.Dec7724_2012.art21, path := "", idx := none }, phrase := "caput do art. 21" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art25, path := "incVII", idx := some 6 }, target := { art := BrLaw.Norms.Dec7724_2012.art6, path := "incII", idx := some 1 }, phrase := "inciso II do caput do art. 6º" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art28, path := "par2", idx := some 5 }, target := { art := BrLaw.Norms.Lei12527_2011.art24, path := "par4", idx := some 6 }, phrase := "§ 4º do art. 24" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art31, path := "incVII", idx := some 6 }, target := { art := BrLaw.Norms.Dec7724_2012.art27, path := "", idx := none }, phrase := "art. 27" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art31, path := "incVIII", idx := some 8 }, target := { art := BrLaw.Norms.Dec7724_2012.art28, path := "", idx := none }, phrase := "art. 28" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art31, path := "par3", idx := some 13 }, target := { art := BrLaw.Norms.Dec7724_2012.art30, path := "par5", idx := some 12 }, phrase := "§ 5º do art. 30" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art32, path := "", idx := none }, target := { art := BrLaw.Norms.Dec7724_2012.art31, path := "", idx := none }, phrase := "caput do art. 31" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art32, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Dec7724_2012.art31, path := "incVII", idx := some 6 }, phrase := "inciso VII do caput do art. 31" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art32, path := "par1", idx := some 2 }, target := { art := BrLaw.Norms.Dec7724_2012.art68, path := "", idx := none }, phrase := "art. 68" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art32, path := "par1/incII", idx := some 4 }, target := { art := BrLaw.Norms.Dec7724_2012.art47, path := "incI", idx := some 0 }, phrase := "inciso I do caput do art. 47" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art32, path := "par2/incI", idx := some 6 }, target := { art := BrLaw.Norms.Dec7724_2012.art31, path := "incVII-A", idx := some 7 }, phrase := "inciso VII-A do caput do art. 31" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art35, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Dec7724_2012.art27, path := "", idx := none }, phrase := "art. 27" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art35, path := "paru/incI", idx := some 1 }, target := { art := BrLaw.Norms.Dec7724_2012.art28, path := "", idx := none }, phrase := "art. 28" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art35, path := "paru/incII", idx := some 2 }, target := { art := BrLaw.Norms.Dec7724_2012.art47, path := "incI", idx := some 0 }, phrase := "inciso I do caput do art. 47" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art45, path := "incII/ali_e", idx := some 6 }, target := { art := BrLaw.Norms.Dec7724_2012.art31, path := "incVII-A", idx := some 7 }, phrase := "inciso VII-A do caput do art. 31" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art49, path := "", idx := none }, target := { art := BrLaw.Norms.Dec7724_2012.art47, path := "incIV", idx := some 5 }, phrase := "inciso IV do caput do art. 47" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art50, path := "", idx := none }, target := { art := BrLaw.Norms.Dec7724_2012.art47, path := "incIII", idx := some 2 }, phrase := "inciso III do caput do art. 47" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art52, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Dec7724_2012.art47, path := "", idx := none }, phrase := "caput do art.47" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art55, path := "paru", idx := some 2 }, target := { art := BrLaw.Norms.Lei10406_2002.art20, path := "paru", idx := some 0 }, phrase := "parágrafo único do art. 20" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art57, path := "", idx := none }, target := { art := BrLaw.Norms.Dec7724_2012.art55, path := "incII", idx := some 1 }, phrase := "inciso II do caput do art. 55" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art58, path := "", idx := none }, target := { art := BrLaw.Norms.Dec7724_2012.art55, path := "", idx := none }, phrase := "art. 55" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art59, path := "", idx := none }, target := { art := BrLaw.Norms.Dec7724_2012.art58, path := "incII", idx := some 1 }, phrase := "inciso II do caput do art. 58" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art60, path := "paru/incI", idx := some 1 }, target := { art := BrLaw.Norms.Dec7724_2012.art55, path := "incII", idx := some 1 }, phrase := "inciso II do caput do art. 55" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art60, path := "paru/incII", idx := some 2 }, target := { art := BrLaw.Norms.Dec7724_2012.art58, path := "", idx := none }, phrase := "art. 58" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art60, path := "paru/incIII", idx := some 3 }, target := { art := BrLaw.Norms.Dec7724_2012.art59, path := "", idx := none }, phrase := "art. 59" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art64, path := "", idx := none }, target := { art := BrLaw.Norms.Dec7724_2012.art63, path := "", idx := none }, phrase := "art. 63" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art64_A, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Dec7724_2012.art7, path := "par3", idx := some 4 }, phrase := "§ 3º do art. 7º" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art64_A, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Dec7724_2012.art7, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 7º" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art64_A, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Dec7724_2012.art8, path := "", idx := none }, phrase := "art. 8º" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art64_A, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Dec7724_2012.art9, path := "", idx := none }, phrase := "art. 9º" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art64_A, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Dec7724_2012.art10, path := "", idx := none }, phrase := "art. 10" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art64_A, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Dec7724_2012.art55, path := "", idx := none }, phrase := "art. 55" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art64_A, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Dec7724_2012.art58, path := "", idx := none }, phrase := "art. 58" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art64_A, path := "par4", idx := some 5 }, target := { art := BrLaw.Norms.Dec7724_2012.art22, path := "", idx := none }, phrase := "art. 22" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art64_A, path := "par5", idx := some 6 }, target := { art := BrLaw.Norms.Dec7724_2012.art66, path := "", idx := none }, phrase := "art. 66" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art66, path := "", idx := none }, target := { art := BrLaw.Norms.Dec7724_2012.art65, path := "", idx := none }, phrase := "art. 65" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art67, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Dec7724_2012.art22, path := "", idx := none }, phrase := "art. 22" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art68, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Dec7724_2012.art11, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 11" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art68, path := "incVII", idx := some 10 }, target := { art := BrLaw.Norms.Dec7724_2012.art47, path := "incV", idx := some 6 }, phrase := "inciso V do caput do art. 47" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art68, path := "incVIII", idx := some 11 }, target := { art := BrLaw.Norms.Dec7724_2012.art45, path := "", idx := none }, phrase := "art. 45" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art68, path := "paru", idx := some 12 }, target := { art := BrLaw.Norms.Dec7724_2012.art5, path := "", idx := none }, phrase := "art. 5º" },
  { citing := { art := BrLaw.Norms.Dec7724_2012.art73, path := "", idx := none }, target := { art := BrLaw.Norms.Dec7724_2012.art45, path := "", idx := none }, phrase := "art. 45" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Dec7724_2012Refs
