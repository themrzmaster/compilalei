import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.LC160_2017
import BrLaw.Norms.LC192_2022
import BrLaw.Norms.LC87_1996

/-! Cross-references from Lei Kandir (LC 87/1996), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.LC87_1996Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.LC87_1996.art8, path := "par6", idx := some 13 }, target := { art := BrLaw.Norms.LC87_1996.art8, path := "par4", idx := some 11 }, phrase := "§ 4º deste artigo" },
  { citing := { art := BrLaw.Norms.LC87_1996.art9, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.LC87_1996.art6, path := "", idx := none }, phrase := "art. 6º" },
  { citing := { art := BrLaw.Norms.LC87_1996.art11, path := "incIII/ali_c", idx := some 17 }, target := { art := BrLaw.Norms.LC87_1996.art12, path := "incXIII", idx := some 14 }, phrase := "inciso XIII do art. 12" },
  { citing := { art := BrLaw.Norms.LC87_1996.art11, path := "par6", idx := some 33 }, target := { art := BrLaw.Norms.LC87_1996.art11, path := "incIII", idx := some 14 }, phrase := "inciso III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.LC87_1996.art11, path := "par8/incI", idx := some 36 }, target := { art := BrLaw.Norms.LC87_1996.art11, path := "par7", idx := some 34 }, phrase := "§ 7º deste artigo" },
  { citing := { art := BrLaw.Norms.LC87_1996.art11, path := "par8/incI", idx := some 36 }, target := { art := BrLaw.Norms.LC87_1996.art11, path := "incII", idx := some 10 }, phrase := "inciso II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.LC87_1996.art12, path := "par4/incI", idx := some 22 }, target := { art := BrLaw.Norms.CF88.art155, path := "par2/incIV", idx := some 19 }, phrase := "inciso IV do § 2º do art. 155" },
  { citing := { art := BrLaw.Norms.LC87_1996.art12, path := "par4/incII", idx := some 23 }, target := { art := BrLaw.Norms.LC87_1996.art12, path := "par4/incI", idx := some 22 }, phrase := "inciso I deste parágrafo" },
  { citing := { art := BrLaw.Norms.LC87_1996.art12, path := "par5", idx := some 24 }, target := { art := BrLaw.Norms.LC87_1996.art12, path := "par4", idx := some 21 }, phrase := "§ 4º deste artigo" },
  { citing := { art := BrLaw.Norms.LC87_1996.art12, path := "par5/incII", idx := some 26 }, target := { art := BrLaw.Norms.CF88.art155, path := "par2/incIV", idx := some 19 }, phrase := "inciso IV do § 2º do art. 155" },
  { citing := { art := BrLaw.Norms.LC87_1996.art13, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.LC87_1996.art12, path := "", idx := none }, phrase := "art. 12" },
  { citing := { art := BrLaw.Norms.LC87_1996.art13, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.LC87_1996.art12, path := "incII", idx := some 1 }, phrase := "inciso II do art. 12" },
  { citing := { art := BrLaw.Norms.LC87_1996.art13, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.LC87_1996.art12, path := "incVIII", idx := some 7 }, phrase := "inciso VIII do art. 12" },
  { citing := { art := BrLaw.Norms.LC87_1996.art13, path := "incV", idx := some 6 }, target := { art := BrLaw.Norms.LC87_1996.art12, path := "incIX", idx := some 10 }, phrase := "inciso IX do art. 12" },
  { citing := { art := BrLaw.Norms.LC87_1996.art13, path := "incV/ali_a", idx := some 7 }, target := { art := BrLaw.Norms.LC87_1996.art14, path := "", idx := none }, phrase := "art. 14" },
  { citing := { art := BrLaw.Norms.LC87_1996.art13, path := "incVI", idx := some 12 }, target := { art := BrLaw.Norms.LC87_1996.art12, path := "incX", idx := some 11 }, phrase := "inciso X do art. 12" },
  { citing := { art := BrLaw.Norms.LC87_1996.art13, path := "incVII", idx := some 13 }, target := { art := BrLaw.Norms.LC87_1996.art12, path := "incXI", idx := some 12 }, phrase := "inciso XI do art. 12" },
  { citing := { art := BrLaw.Norms.LC87_1996.art13, path := "incVIII", idx := some 14 }, target := { art := BrLaw.Norms.LC87_1996.art12, path := "incXII", idx := some 13 }, phrase := "inciso XII do art. 12" },
  { citing := { art := BrLaw.Norms.LC87_1996.art13, path := "incIX", idx := some 15 }, target := { art := BrLaw.Norms.LC87_1996.art12, path := "", idx := none }, phrase := "caput do art. 12" },
  { citing := { art := BrLaw.Norms.LC87_1996.art13, path := "incX", idx := some 18 }, target := { art := BrLaw.Norms.LC87_1996.art12, path := "", idx := none }, phrase := "caput do art. 12" },
  { citing := { art := BrLaw.Norms.LC87_1996.art13, path := "par1", idx := some 19 }, target := { art := BrLaw.Norms.LC87_1996.art13, path := "incV", idx := some 6 }, phrase := "incisos V, IX e X do caput deste artigo" },
  { citing := { art := BrLaw.Norms.LC87_1996.art13, path := "par1", idx := some 19 }, target := { art := BrLaw.Norms.LC87_1996.art13, path := "incIX", idx := some 15 }, phrase := "incisos V, IX e X do caput deste artigo" },
  { citing := { art := BrLaw.Norms.LC87_1996.art13, path := "par1", idx := some 19 }, target := { art := BrLaw.Norms.LC87_1996.art13, path := "incX", idx := some 18 }, phrase := "incisos V, IX e X do caput deste artigo" },
  { citing := { art := BrLaw.Norms.LC87_1996.art13, path := "par1/incIII", idx := some 24 }, target := { art := BrLaw.Norms.CF88.art153, path := "incVIII", idx := some 7 }, phrase := "inciso VIII do caput do art. 153" },
  { citing := { art := BrLaw.Norms.LC87_1996.art13, path := "par3", idx := some 26 }, target := { art := BrLaw.Norms.LC87_1996.art13, path := "incX", idx := some 18 }, phrase := "inciso X do caput deste artigo" },
  { citing := { art := BrLaw.Norms.LC87_1996.art13, path := "par6", idx := some 29 }, target := { art := BrLaw.Norms.LC87_1996.art13, path := "incIX", idx := some 15 }, phrase := "inciso IX do caput deste artigo" },
  { citing := { art := BrLaw.Norms.LC87_1996.art13, path := "par7", idx := some 32 }, target := { art := BrLaw.Norms.LC87_1996.art13, path := "incX", idx := some 18 }, phrase := "inciso X do caput deste artigo" },
  { citing := { art := BrLaw.Norms.LC87_1996.art15, path := "", idx := none }, target := { art := BrLaw.Norms.LC87_1996.art13, path := "", idx := none }, phrase := "art. 13" },
  { citing := { art := BrLaw.Norms.LC87_1996.art20, path := "par5/incIII", idx := some 9 }, target := { art := BrLaw.Norms.LC87_1996.art20, path := "par5/incI", idx := some 7 }, phrase := "incisos I e II deste parágrafo" },
  { citing := { art := BrLaw.Norms.LC87_1996.art20, path := "par5/incIII", idx := some 9 }, target := { art := BrLaw.Norms.LC87_1996.art20, path := "par5/incII", idx := some 8 }, phrase := "incisos I e II deste parágrafo" },
  { citing := { art := BrLaw.Norms.LC87_1996.art20, path := "par5/incVI", idx := some 12 }, target := { art := BrLaw.Norms.LC87_1996.art19, path := "", idx := none }, phrase := "art. 19" },
  { citing := { art := BrLaw.Norms.LC87_1996.art20, path := "par5/incVI", idx := some 12 }, target := { art := BrLaw.Norms.LC87_1996.art20, path := "par5/incI", idx := some 7 }, phrase := "incisos I a V deste parágrafo" },
  { citing := { art := BrLaw.Norms.LC87_1996.art20, path := "par5/incVI", idx := some 12 }, target := { art := BrLaw.Norms.LC87_1996.art20, path := "par5/incII", idx := some 8 }, phrase := "incisos I a V deste parágrafo" },
  { citing := { art := BrLaw.Norms.LC87_1996.art20, path := "par5/incVI", idx := some 12 }, target := { art := BrLaw.Norms.LC87_1996.art20, path := "par5/incIII", idx := some 9 }, phrase := "incisos I a V deste parágrafo" },
  { citing := { art := BrLaw.Norms.LC87_1996.art20, path := "par5/incVI", idx := some 12 }, target := { art := BrLaw.Norms.LC87_1996.art20, path := "par5/incIV", idx := some 10 }, phrase := "incisos I a V deste parágrafo" },
  { citing := { art := BrLaw.Norms.LC87_1996.art20, path := "par5/incVI", idx := some 12 }, target := { art := BrLaw.Norms.LC87_1996.art20, path := "par5/incV", idx := some 11 }, phrase := "incisos I a V deste parágrafo" },
  { citing := { art := BrLaw.Norms.LC87_1996.art20_A, path := "", idx := none }, target := { art := BrLaw.Norms.LC87_1996.art12, path := "", idx := none }, phrase := "caput do art. 12" },
  { citing := { art := BrLaw.Norms.LC87_1996.art21, path := "par3", idx := some 6 }, target := { art := BrLaw.Norms.LC87_1996.art20, path := "par3", idx := some 2 }, phrase := "§ 3º do art. 20" },
  { citing := { art := BrLaw.Norms.LC87_1996.art24_A, path := "par2", idx := some 5 }, target := { art := BrLaw.Norms.LC87_1996.art4, path := "par2/incII", idx := some 7 }, phrase := "inciso II do § 2º do art. 4º" },
  { citing := { art := BrLaw.Norms.LC87_1996.art24_A, path := "par3", idx := some 6 }, target := { art := BrLaw.Norms.LC87_1996.art24_A, path := "par2", idx := some 5 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.LC87_1996.art24_A, path := "par4", idx := some 7 }, target := { art := BrLaw.Norms.LC87_1996.art4, path := "par2/incII", idx := some 7 }, phrase := "inciso II do § 2º do art. 4º" },
  { citing := { art := BrLaw.Norms.LC87_1996.art24_A, path := "par4", idx := some 7 }, target := { art := BrLaw.Norms.LC87_1996.art12, path := "incXVI", idx := some 17 }, phrase := "inciso XVI do caput do art. 12" },
  { citing := { art := BrLaw.Norms.LC87_1996.art25, path := "", idx := none }, target := { art := BrLaw.Norms.LC87_1996.art24, path := "", idx := none }, phrase := "art. 24" },
  { citing := { art := BrLaw.Norms.LC87_1996.art25, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.LC87_1996.art3, path := "incII", idx := some 1 }, phrase := "inciso II do art. 3º" },
  { citing := { art := BrLaw.Norms.LC87_1996.art31_A, path := "par7", idx := some 12 }, target := { art := BrLaw.Norms.LC160_2017.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.LC87_1996.art32_A, path := "par2", idx := some 4 }, target := { art := BrLaw.Norms.LC192_2022.art3, path := "incV/ali_b", idx := some 6 }, phrase := "alínea b do inciso V do caput do art. 3º" },
  { citing := { art := BrLaw.Norms.LC87_1996.art32_A, path := "par2", idx := some 4 }, target := { art := BrLaw.Norms.LC87_1996.art32_A, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.LC87_1996.art33, path := "", idx := none }, target := { art := BrLaw.Norms.LC87_1996.art20, path := "", idx := none }, phrase := "art. 20" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.LC87_1996Refs
