import BrLaw.Kernel.Basic
import BrLaw.Norms.Lei10637_2002
import BrLaw.Norms.Lei10833_2003
import BrLaw.Norms.Lei10973_2004
import BrLaw.Norms.Lei12598_2012

/-! Cross-references from Lei 12.598/2012, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei12598_2012Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei12598_2012.art2, path := "incIV/ali_a", idx := some 7 }, target := { art := BrLaw.Norms.Lei12598_2012.art10, path := "", idx := none }, phrase := "art. 10" },
  { citing := { art := BrLaw.Norms.Lei12598_2012.art2, path := "incX", idx := some 17 }, target := { art := BrLaw.Norms.Lei10973_2004.art2, path := "incV", idx := some 5 }, phrase := "inciso V do caput do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei12598_2012.art2_A, path := "par1/incI", idx := some 1 }, target := { art := BrLaw.Norms.Lei12598_2012.art2, path := "incIV", idx := some 6 }, phrase := "inciso IV do caput do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei12598_2012.art2_A, path := "par4", idx := some 5 }, target := { art := BrLaw.Norms.Lei12598_2012.art2_A, path := "par3", idx := some 4 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12598_2012.art2_A, path := "par5", idx := some 6 }, target := { art := BrLaw.Norms.Lei12598_2012.art2, path := "incIV", idx := some 6 }, phrase := "inciso IV do caput do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei12598_2012.art2_B, path := "paru/incII", idx := some 5 }, target := { art := BrLaw.Norms.Lei12598_2012.art2_A, path := "par4", idx := some 5 }, phrase := "§ 4º do art. 2º-A" },
  { citing := { art := BrLaw.Norms.Lei12598_2012.art2_B, path := "paru/incII", idx := some 5 }, target := { art := BrLaw.Norms.Lei12598_2012.art2_B, path := "incIII", idx := some 2 }, phrase := "inciso III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12598_2012.art3, path := "par1/incII", idx := some 2 }, target := { art := BrLaw.Norms.Lei12598_2012.art3, path := "par1/incI", idx := some 1 }, phrase := "inciso I deste parágrafo" },
  { citing := { art := BrLaw.Norms.Lei12598_2012.art4, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei12598_2012.art2, path := "incIV/ali_a", idx := some 7 }, phrase := "alínea a do inciso IV do caput do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei12598_2012.art6, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12598_2012.art8, path := "incI", idx := some 0 }, phrase := "inciso I do caput do art. 8º" },
  { citing := { art := BrLaw.Norms.Lei12598_2012.art8, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei12598_2012.art10, path := "", idx := none }, phrase := "art. 10" },
  { citing := { art := BrLaw.Norms.Lei12598_2012.art8, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei12598_2012.art10, path := "", idx := none }, phrase := "art. 10" },
  { citing := { art := BrLaw.Norms.Lei12598_2012.art8, path := "par6", idx := some 15 }, target := { art := BrLaw.Norms.Lei10637_2002.art8, path := "incII", idx := some 1 }, phrase := "inciso II do caput do art. 8º" },
  { citing := { art := BrLaw.Norms.Lei12598_2012.art8, path := "par6", idx := some 15 }, target := { art := BrLaw.Norms.Lei10833_2003.art10, path := "incII", idx := some 1 }, phrase := "inciso II do caput do art. 10" },
  { citing := { art := BrLaw.Norms.Lei12598_2012.art9, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12598_2012.art8, path := "", idx := none }, phrase := "art. 8º" },
  { citing := { art := BrLaw.Norms.Lei12598_2012.art9, path := "par2/incI", idx := some 8 }, target := { art := BrLaw.Norms.Lei12598_2012.art8, path := "incI", idx := some 0 }, phrase := "inciso I do caput do art. 8º" },
  { citing := { art := BrLaw.Norms.Lei12598_2012.art9, path := "par3", idx := some 10 }, target := { art := BrLaw.Norms.Lei12598_2012.art8, path := "par4", idx := some 10 }, phrase := "§ 4º do art. 8º" },
  { citing := { art := BrLaw.Norms.Lei12598_2012.art9_A, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei12598_2012.art8, path := "incI", idx := some 0 }, phrase := "inciso I do caput do art. 8" },
  { citing := { art := BrLaw.Norms.Lei12598_2012.art9_A, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei12598_2012.art10, path := "", idx := none }, phrase := "art. 10" },
  { citing := { art := BrLaw.Norms.Lei12598_2012.art9_B, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12598_2012.art8, path := "incI", idx := some 0 }, phrase := "inciso I do caput do art. 8º" },
  { citing := { art := BrLaw.Norms.Lei12598_2012.art10, path := "par1", idx := some 2 }, target := { art := BrLaw.Norms.Lei12598_2012.art8, path := "", idx := none }, phrase := "caput do art. 8º" },
  { citing := { art := BrLaw.Norms.Lei12598_2012.art10, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Lei12598_2012.art8, path := "", idx := none }, phrase := "art. 8" },
  { citing := { art := BrLaw.Norms.Lei12598_2012.art10, path := "par4", idx := some 7 }, target := { art := BrLaw.Norms.Lei12598_2012.art8, path := "", idx := none }, phrase := "art. 8º" },
  { citing := { art := BrLaw.Norms.Lei12598_2012.art11, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12598_2012.art9, path := "", idx := none }, phrase := "arts. 9º, 9º-A, 9º-B e 10" },
  { citing := { art := BrLaw.Norms.Lei12598_2012.art11, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12598_2012.art9_A, path := "", idx := none }, phrase := "arts. 9º, 9º-A, 9º-B e 10" },
  { citing := { art := BrLaw.Norms.Lei12598_2012.art11, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12598_2012.art9_B, path := "", idx := none }, phrase := "arts. 9º, 9º-A, 9º-B e 10" },
  { citing := { art := BrLaw.Norms.Lei12598_2012.art11, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12598_2012.art10, path := "", idx := none }, phrase := "arts. 9º, 9º-A, 9º-B e 10" },
  { citing := { art := BrLaw.Norms.Lei12598_2012.art18, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei12598_2012.art16, path := "", idx := none }, phrase := "art. 16" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei12598_2012Refs
