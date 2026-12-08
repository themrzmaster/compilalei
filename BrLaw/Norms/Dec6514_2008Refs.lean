import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.Dec6514_2008
import BrLaw.Norms.Lei13105_2015
import BrLaw.Norms.Lei6938_1981
import BrLaw.Norms.Lei9605_1998
import BrLaw.Norms.Lei9784_1999

/-! Cross-references from Decreto 6.514/2008 (Infrações Ambientais), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Dec6514_2008Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Dec6514_2008.art3, path := "par2", idx := some 11 }, target := { art := BrLaw.Norms.Lei9605_1998.art72, path := "par3", idx := some 13 }, phrase := "§ 3º do art. 72" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art9, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Dec6514_2008.art113, path := "", idx := none }, phrase := "caput do art. 113" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art10, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Dec6514_2008.art97, path := "", idx := none }, phrase := "art. 97" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art10, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Dec6514_2008.art9, path := "", idx := none }, phrase := "art. 9º" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art11, path := "par4", idx := some 5 }, target := { art := BrLaw.Norms.Dec6514_2008.art124, path := "", idx := none }, phrase := "art. 124" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art13, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei9605_1998.art73, path := "", idx := none }, phrase := "art. 73" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art15, path := "", idx := none }, target := { art := BrLaw.Norms.Dec6514_2008.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art18, path := "", idx := none }, target := { art := BrLaw.Norms.Dec6514_2008.art79, path := "", idx := none }, phrase := "art. 79" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art19, path := "par1", idx := some 2 }, target := { art := BrLaw.Norms.Dec6514_2008.art112, path := "", idx := none }, phrase := "art. 112" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art20, path := "par1", idx := some 5 }, target := { art := BrLaw.Norms.Dec6514_2008.art124, path := "", idx := none }, phrase := "art. 124" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art23, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6938_1981.art17_B, path := "", idx := none }, phrase := "art. 17-B" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art24, path := "par4", idx := some 8 }, target := { art := BrLaw.Norms.Lei9605_1998.art29, path := "par2", idx := some 4 }, phrase := "§ 2º do art. 29" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art50, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Dec6514_2008.art49, path := "", idx := none }, phrase := "art. 49" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art54, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Dec6514_2008.art18, path := "par1", idx := some 2 }, phrase := "§ 1º do art. 18" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art60, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Dec6514_2008.art46, path := "", idx := none }, phrase := "art. 46" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art60, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Dec6514_2008.art58, path := "", idx := none }, phrase := "art. 58" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art60, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Dec6514_2008.art58_A, path := "", idx := none }, phrase := "art. 58-A" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art60, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Dec6514_2008.art58_B, path := "", idx := none }, phrase := "art. 58-B" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art60_A, path := "", idx := none }, target := { art := BrLaw.Norms.Dec6514_2008.art50, path := "", idx := none }, phrase := "arts. 50, 51, 52 e 53" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art60_A, path := "", idx := none }, target := { art := BrLaw.Norms.Dec6514_2008.art51, path := "", idx := none }, phrase := "arts. 50, 51, 52 e 53" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art60_A, path := "", idx := none }, target := { art := BrLaw.Norms.Dec6514_2008.art52, path := "", idx := none }, phrase := "arts. 50, 51, 52 e 53" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art60_A, path := "", idx := none }, target := { art := BrLaw.Norms.Dec6514_2008.art53, path := "", idx := none }, phrase := "arts. 50, 51, 52 e 53" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art62, path := "", idx := none }, target := { art := BrLaw.Norms.Dec6514_2008.art61, path := "", idx := none }, phrase := "art. 61" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art76, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6938_1981.art17, path := "", idx := none }, phrase := "art.17" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art94, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.CF88.art84, path := "incVI", idx := some 5 }, phrase := "art. 84, inciso VI" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art95, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9784_1999.art2, path := "paru", idx := some 0 }, phrase := "parágrafo único do art. 2º" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art95_A, path := "", idx := none }, target := { art := BrLaw.Norms.Dec6514_2008.art96, path := "par5/incII", idx := some 10 }, phrase := "inciso II do § 5º do art. 96" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art95_B, path := "", idx := none }, target := { art := BrLaw.Norms.Dec6514_2008.art96, path := "par5/incII", idx := some 10 }, phrase := "inciso II do § 5º do art. 96" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art97_B, path := "", idx := none }, target := { art := BrLaw.Norms.Dec6514_2008.art96, path := "par5/incII", idx := some 10 }, phrase := "inciso II do § 5º do art. 96" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art97_B, path := "paru", idx := some 3 }, target := { art := BrLaw.Norms.Lei13105_2015.art487, path := "incIII/ali_c", idx := some 5 }, phrase := "alínea \"c\" do inciso III do caput do art. 487" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art102, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9605_1998.art72, path := "incIV", idx := some 3 }, phrase := "inciso IV do art. 72" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art102, path := "", idx := none }, target := { art := BrLaw.Norms.Dec6514_2008.art101, path := "incI", idx := some 0 }, phrase := "inciso I do art. 101" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art106, path := "", idx := none }, target := { art := BrLaw.Norms.Dec6514_2008.art105, path := "", idx := none }, phrase := "art. 105" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art107, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Dec6514_2008.art103, path := "", idx := none }, phrase := "art.103" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art107, path := "par2", idx := some 4 }, target := { art := BrLaw.Norms.Dec6514_2008.art135, path := "", idx := none }, phrase := "art. 135" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art108, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Dec6514_2008.art18, path := "", idx := none }, phrase := "arts. 18 e 79" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art108, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Dec6514_2008.art79, path := "", idx := none }, phrase := "arts. 18 e 79" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art122, path := "par2", idx := some 2 }, target := { art := BrLaw.Norms.Dec6514_2008.art122, path := "par1", idx := some 1 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art122, path := "par2/incII", idx := some 4 }, target := { art := BrLaw.Norms.Dec6514_2008.art96, path := "par4", idx := some 7 }, phrase := "§ 4º do art. 96" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art123, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Dec6514_2008.art124, path := "", idx := none }, phrase := "art. 124" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art123, path := "paru/incII", idx := some 2 }, target := { art := BrLaw.Norms.Dec6514_2008.art96, path := "par4", idx := some 7 }, phrase := "§ 4º do art. 96" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art124, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Dec6514_2008.art101, path := "", idx := none }, phrase := "art. 101" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art124, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei9784_1999.art17, path := "", idx := none }, phrase := "art. 17" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art127, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Dec6514_2008.art148, path := "par2", idx := some 4 }, phrase := "§ 2º do art. 148" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art128, path := "", idx := none }, target := { art := BrLaw.Norms.Dec6514_2008.art127, path := "", idx := none }, phrase := "art. 127" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art128, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Dec6514_2008.art127, path := "", idx := none }, phrase := "art. 127" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art134, path := "", idx := none }, target := { art := BrLaw.Norms.Dec6514_2008.art107, path := "", idx := none }, phrase := "art. 107" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art134, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei9605_1998.art72, path := "incIV", idx := some 3 }, phrase := "inciso IV do art. 72" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art139, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei9605_1998.art72, path := "par4", idx := some 16 }, phrase := "§ 4º do art. 72" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art140_B, path := "", idx := none }, target := { art := BrLaw.Norms.Dec6514_2008.art140, path := "", idx := none }, phrase := "art. 140" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art142, path := "", idx := none }, target := { art := BrLaw.Norms.Dec6514_2008.art122, path := "", idx := none }, phrase := "art. 122" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art142_A, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Dec6514_2008.art140, path := "", idx := none }, phrase := "caput do art. 140" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art142_A, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Dec6514_2008.art140_B, path := "", idx := none }, phrase := "art. 140-B" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art142_A, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Dec6514_2008.art140, path := "", idx := none }, phrase := "caput do art. 140" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art143, path := "par2/incI", idx := some 2 }, target := { art := BrLaw.Norms.Dec6514_2008.art142_A, path := "incI", idx := some 0 }, phrase := "inciso I do caput do art. 142-A" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art143, path := "par2/incII", idx := some 3 }, target := { art := BrLaw.Norms.Dec6514_2008.art142_A, path := "incI", idx := some 0 }, phrase := "inciso I do caput do art.142-A" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art143, path := "par4-A", idx := some 9 }, target := { art := BrLaw.Norms.Dec6514_2008.art142_A, path := "", idx := none }, phrase := "caput do art. 142-A" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art143, path := "par6-A", idx := some 13 }, target := { art := BrLaw.Norms.Dec6514_2008.art140, path := "", idx := none }, phrase := "art. 140" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art144_A, path := "", idx := none }, target := { art := BrLaw.Norms.Dec6514_2008.art142_A, path := "incI", idx := some 0 }, phrase := "inciso I do caput do art. 142-A" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art145, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Dec6514_2008.art141, path := "", idx := none }, phrase := "art. 141" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art145, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Dec6514_2008.art146, path := "", idx := none }, phrase := "art. 146" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art145, path := "par4", idx := some 5 }, target := { art := BrLaw.Norms.Dec6514_2008.art127, path := "", idx := none }, phrase := "art. 127" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art146, path := "par2", idx := some 13 }, target := { art := BrLaw.Norms.Dec6514_2008.art142_A, path := "incI", idx := some 0 }, phrase := "inciso I do caput do art. 142-A" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art146, path := "par3-A", idx := some 19 }, target := { art := BrLaw.Norms.Dec6514_2008.art142_A, path := "incII", idx := some 1 }, phrase := "inciso II do caput do art. 142-A" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art146, path := "par3-A/incI", idx := some 20 }, target := { art := BrLaw.Norms.Dec6514_2008.art143, path := "par3-A", idx := some 7 }, phrase := "§ 3º-A do art. 143" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art146, path := "par3-A/incV", idx := some 24 }, target := { art := BrLaw.Norms.Dec6514_2008.art146, path := "par3-A/incI", idx := some 20 }, phrase := "inciso I deste parágrafo" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art149, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei6938_1981.art9, path := "incVII", idx := some 6 }, phrase := "art. 9º, inciso VII" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art149_A, path := "", idx := none }, target := { art := BrLaw.Norms.Dec6514_2008.art11, path := "", idx := none }, phrase := "art. 11" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art150, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9605_1998.art70, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 70" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art150_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9784_1999.art66, path := "", idx := none }, phrase := "caput do art. 66" },
  { citing := { art := BrLaw.Norms.Dec6514_2008.art152, path := "", idx := none }, target := { art := BrLaw.Norms.Dec6514_2008.art55, path := "", idx := none }, phrase := "art. 55" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Dec6514_2008Refs
