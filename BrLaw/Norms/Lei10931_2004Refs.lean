import BrLaw.Kernel.Basic
import BrLaw.Norms.DL2848_1940
import BrLaw.Norms.Lei10406_2002
import BrLaw.Norms.Lei10931_2004
import BrLaw.Norms.Lei4591_1964
import BrLaw.Norms.Lei6385_1976
import BrLaw.Norms.Lei9514_1997

/-! Cross-references from Lei 10.931/2004, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei10931_2004Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei10931_2004.art2, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10931_2004.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art3, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10931_2004.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art4, path := "par4", idx := some 7 }, target := { art := BrLaw.Norms.Lei10931_2004.art4, path := "par3", idx := some 6 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art5, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10931_2004.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art6, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10931_2004.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art8, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10931_2004.art4, path := "par2", idx := some 5 }, phrase := "§ 2º do art. 4º" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art8, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10931_2004.art4, path := "", idx := none }, phrase := "caput do art. 4º" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art8, path := "paru", idx := some 4 }, target := { art := BrLaw.Norms.Lei10931_2004.art4, path := "par6", idx := some 9 }, phrase := "§ 6º do art. 4º" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art9, path := "", idx := none }, target := { art := BrLaw.Norms.Lei4591_1964.art31_F, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 31-F" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art17, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10931_2004.art13, path := "", idx := none }, phrase := "art. 13" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art18, path := "par4-A", idx := some 4 }, target := { art := BrLaw.Norms.Lei10931_2004.art18, path := "par4", idx := some 3 }, phrase := "§ 4º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art18, path := "par4-C", idx := some 6 }, target := { art := BrLaw.Norms.Lei10931_2004.art24, path := "", idx := none }, phrase := "art. 24" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art18, path := "par4-C", idx := some 6 }, target := { art := BrLaw.Norms.Lei10931_2004.art18, path := "par4-A", idx := some 4 }, phrase := "§ 4º-A deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art27_B, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei10931_2004.art27_A, path := "paru", idx := some 0 }, phrase := "parágrafo único do art. 27-A" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art27_B, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei10931_2004.art27_B, path := "incI", idx := some 0 }, phrase := "inciso I do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art27_B, path := "par1", idx := some 2 }, target := { art := BrLaw.Norms.Lei10931_2004.art27_A, path := "paru", idx := some 0 }, phrase := "parágrafo único do art. 27-A" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art27_C, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10931_2004.art27_A, path := "", idx := none }, phrase := "art. 27-A" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art29, path := "par5", idx := some 10 }, target := { art := BrLaw.Norms.Lei10931_2004.art29, path := "incVI", idx := some 5 }, phrase := "inciso VI do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art38, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10931_2004.art36, path := "", idx := none }, phrase := "arts. 36 e 37" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art38, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10931_2004.art37, path := "", idx := none }, phrase := "arts. 36 e 37" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art42_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10931_2004.art27_A, path := "", idx := none }, phrase := "art. 27-A" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art42_A, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei10931_2004.art29, path := "par1", idx := some 6 }, phrase := "§ 1º do art. 29" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art42_A, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei10931_2004.art29, path := "par4", idx := some 9 }, phrase := "§ 4º do art. 29" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art42_A, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei10931_2004.art43, path := "", idx := none }, phrase := "art. 43" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art42_A, path := "par1", idx := some 6 }, target := { art := BrLaw.Norms.Lei10931_2004.art27_A, path := "", idx := none }, phrase := "art. 27-A" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art42_A, path := "par2", idx := some 7 }, target := { art := BrLaw.Norms.Lei10931_2004.art27_A, path := "", idx := none }, phrase := "art. 27-A" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art43, path := "par3", idx := some 10 }, target := { art := BrLaw.Norms.Lei10931_2004.art27_A, path := "", idx := none }, phrase := "arts. 27-A, 27-B, 27-C, 27-D e 42-A" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art43, path := "par3", idx := some 10 }, target := { art := BrLaw.Norms.Lei10931_2004.art27_B, path := "", idx := none }, phrase := "arts. 27-A, 27-B, 27-C, 27-D e 42-A" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art43, path := "par3", idx := some 10 }, target := { art := BrLaw.Norms.Lei10931_2004.art27_C, path := "", idx := none }, phrase := "arts. 27-A, 27-B, 27-C, 27-D e 42-A" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art43, path := "par3", idx := some 10 }, target := { art := BrLaw.Norms.Lei10931_2004.art27_D, path := "", idx := none }, phrase := "arts. 27-A, 27-B, 27-C, 27-D e 42-A" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art43, path := "par3", idx := some 10 }, target := { art := BrLaw.Norms.Lei10931_2004.art42_A, path := "", idx := none }, phrase := "arts. 27-A, 27-B, 27-C, 27-D e 42-A" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art43, path := "par8", idx := some 18 }, target := { art := BrLaw.Norms.Lei10931_2004.art43, path := "par7/incIII", idx := some 17 }, phrase := "inciso III do § 7º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art43, path := "par8", idx := some 18 }, target := { art := BrLaw.Norms.Lei10931_2004.art43, path := "par3", idx := some 10 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art45_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6385_1976.art2, path := "par1", idx := some 10 }, phrase := "§ 1º do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art47, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10931_2004.art46, path := "", idx := none }, phrase := "caput do art. 46" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art50, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei10931_2004.art50, path := "par2", idx := some 1 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art66_B, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.DL2848_1940.art171, path := "par2/incI", idx := some 2 }, phrase := "art. 171, § 2º, I" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art66_B, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei9514_1997.art18, path := "", idx := none }, phrase := "arts. 18 a 20" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art66_B, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei9514_1997.art19, path := "", idx := none }, phrase := "arts. 18 a 20" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art66_B, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei9514_1997.art20, path := "", idx := none }, phrase := "arts. 18 a 20" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art66_B, path := "par5", idx := some 4 }, target := { art := BrLaw.Norms.Lei10406_2002.art1421, path := "", idx := none }, phrase := "arts. 1.421, 1.425, 1.426, 1.435 e 1.436" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art66_B, path := "par5", idx := some 4 }, target := { art := BrLaw.Norms.Lei10406_2002.art1425, path := "", idx := none }, phrase := "arts. 1.421, 1.425, 1.426, 1.435 e 1.436" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art66_B, path := "par5", idx := some 4 }, target := { art := BrLaw.Norms.Lei10406_2002.art1426, path := "", idx := none }, phrase := "arts. 1.421, 1.425, 1.426, 1.435 e 1.436" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art66_B, path := "par5", idx := some 4 }, target := { art := BrLaw.Norms.Lei10406_2002.art1435, path := "", idx := none }, phrase := "arts. 1.421, 1.425, 1.426, 1.435 e 1.436" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art66_B, path := "par5", idx := some 4 }, target := { art := BrLaw.Norms.Lei10406_2002.art1436, path := "", idx := none }, phrase := "arts. 1.421, 1.425, 1.426, 1.435 e 1.436" },
  { citing := { art := BrLaw.Norms.Lei10931_2004.art66_B, path := "par6", idx := some 5 }, target := { art := BrLaw.Norms.Lei10406_2002.art644, path := "", idx := none }, phrase := "art. 644" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei10931_2004Refs
