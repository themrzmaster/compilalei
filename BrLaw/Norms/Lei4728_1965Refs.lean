import BrLaw.Kernel.Basic
import BrLaw.Norms.DL2848_1940
import BrLaw.Norms.Lei10406_2002
import BrLaw.Norms.Lei4595_1964
import BrLaw.Norms.Lei4728_1965
import BrLaw.Norms.Lei9514_1997

/-! Cross-references from Lei 4.728/1965, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei4728_1965Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei4728_1965.art3, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei4728_1965.art8, path := "", idx := none }, phrase := "arts. 8º e 9º" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art4, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei4728_1965.art16, path := "par3", idx := some 9 }, phrase := "§ 3º do art. 16" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art4, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei4728_1965.art19, path := "", idx := none }, phrase := "arts. 19 e 20" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art4, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei4728_1965.art20, path := "", idx := none }, phrase := "arts. 19 e 20" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art5, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei4728_1965.art11, path := "", idx := none }, phrase := "art. 11" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art5, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei4728_1965.art12, path := "", idx := none }, phrase := "art. 12" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art8, path := "par5", idx := some 4 }, target := { art := BrLaw.Norms.Lei4728_1965.art20, path := "par1", idx := some 3 }, phrase := "art. 20, § 1º" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art9_A, path := "paru/incII", idx := some 4 }, target := { art := BrLaw.Norms.Lei4728_1965.art9_A, path := "paru/incI", idx := some 3 }, phrase := "inciso I deste parágrafo" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art9_A, path := "paru/incIII", idx := some 5 }, target := { art := BrLaw.Norms.Lei4728_1965.art9_A, path := "paru/incI", idx := some 3 }, phrase := "inciso I deste parágrafo" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art14, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei4728_1965.art15, path := "", idx := none }, phrase := "art. 15" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art16, path := "", idx := none }, target := { art := BrLaw.Norms.Lei4728_1965.art5, path := "", idx := none }, phrase := "art. 5º" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art19, path := "par1", idx := some 2 }, target := { art := BrLaw.Norms.Lei4728_1965.art17, path := "", idx := none }, phrase := "art. 17" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art26, path := "par6", idx := some 12 }, target := { art := BrLaw.Norms.Lei4728_1965.art26, path := "incII", idx := some 1 }, phrase := "inciso II deste artigo" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art27, path := "par1", idx := some 3 }, target := { art := BrLaw.Norms.Lei4728_1965.art26, path := "par3", idx := some 9 }, phrase := "art. 26, § 3º" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art29, path := "par2", idx := some 11 }, target := { art := BrLaw.Norms.Lei4728_1965.art28, path := "", idx := none }, phrase := "art. 28" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art31, path := "", idx := none }, target := { art := BrLaw.Norms.Lei4728_1965.art29, path := "", idx := none }, phrase := "art. 29" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art41, path := "", idx := none }, target := { art := BrLaw.Norms.Lei4728_1965.art32, path := "par3", idx := some 2 }, phrase := "§ 3º do art. 32" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art41, path := "", idx := none }, target := { art := BrLaw.Norms.Lei4728_1965.art33, path := "", idx := none }, phrase := "arts. 33 a 37" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art41, path := "", idx := none }, target := { art := BrLaw.Norms.Lei4728_1965.art34, path := "", idx := none }, phrase := "arts. 33 a 37" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art41, path := "", idx := none }, target := { art := BrLaw.Norms.Lei4728_1965.art35, path := "", idx := none }, phrase := "arts. 33 a 37" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art41, path := "", idx := none }, target := { art := BrLaw.Norms.Lei4728_1965.art36, path := "", idx := none }, phrase := "arts. 33 a 37" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art41, path := "", idx := none }, target := { art := BrLaw.Norms.Lei4728_1965.art37, path := "", idx := none }, phrase := "arts. 33 a 37" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art42, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei4728_1965.art38, path := "par2", idx := some 1 }, phrase := "art. 38, § 2º" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art54, path := "paru", idx := some 2 }, target := { art := BrLaw.Norms.Lei4728_1965.art54, path := "incI", idx := some 0 }, phrase := "inciso I deste artigo" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art55, path := "", idx := none }, target := { art := BrLaw.Norms.Lei4728_1965.art59, path := "", idx := none }, phrase := "art. 59" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art66_B, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.DL2848_1940.art171, path := "par2/incI", idx := some 2 }, phrase := "art. 171, § 2º, I" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art66_B, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei9514_1997.art18, path := "", idx := none }, phrase := "arts. 18 a 20" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art66_B, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei9514_1997.art19, path := "", idx := none }, phrase := "arts. 18 a 20" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art66_B, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei9514_1997.art20, path := "", idx := none }, phrase := "arts. 18 a 20" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art66_B, path := "par5", idx := some 4 }, target := { art := BrLaw.Norms.Lei10406_2002.art1421, path := "", idx := none }, phrase := "arts. 1.421, 1.425, 1.426, 1.435 e 1.436" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art66_B, path := "par5", idx := some 4 }, target := { art := BrLaw.Norms.Lei10406_2002.art1425, path := "", idx := none }, phrase := "arts. 1.421, 1.425, 1.426, 1.435 e 1.436" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art66_B, path := "par5", idx := some 4 }, target := { art := BrLaw.Norms.Lei10406_2002.art1426, path := "", idx := none }, phrase := "arts. 1.421, 1.425, 1.426, 1.435 e 1.436" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art66_B, path := "par5", idx := some 4 }, target := { art := BrLaw.Norms.Lei10406_2002.art1435, path := "", idx := none }, phrase := "arts. 1.421, 1.425, 1.426, 1.435 e 1.436" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art66_B, path := "par5", idx := some 4 }, target := { art := BrLaw.Norms.Lei10406_2002.art1436, path := "", idx := none }, phrase := "arts. 1.421, 1.425, 1.426, 1.435 e 1.436" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art66_B, path := "par6", idx := some 5 }, target := { art := BrLaw.Norms.Lei10406_2002.art644, path := "", idx := none }, phrase := "art. 644" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art71, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10406_2002.art1509, path := "", idx := none }, phrase := "art. 1.509" },
  { citing := { art := BrLaw.Norms.Lei4728_1965.art81, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei4595_1964.art22, path := "par2", idx := some 1 }, phrase := "§ 2º do art. 22" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei4728_1965Refs
