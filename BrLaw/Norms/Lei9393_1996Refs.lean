import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.Lei5172_1966
import BrLaw.Norms.Lei6015_1973
import BrLaw.Norms.Lei6830_1980
import BrLaw.Norms.Lei9249_1995
import BrLaw.Norms.Lei9393_1996

/-! Cross-references from Lei 9.393/1996, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei9393_1996Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei9393_1996.art2, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art153, path := "par4", idx := some 17 }, phrase := "art. 153, § 4º" },
  { citing := { art := BrLaw.Norms.Lei9393_1996.art3_A, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.CF88.adct_art68, path := "", idx := none }, phrase := "art. 68" },
  { citing := { art := BrLaw.Norms.Lei9393_1996.art3_A, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei9393_1996.art7, path := "", idx := none }, phrase := "arts. 7º e 9º" },
  { citing := { art := BrLaw.Norms.Lei9393_1996.art3_A, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei9393_1996.art9, path := "", idx := none }, phrase := "arts. 7º e 9º" },
  { citing := { art := BrLaw.Norms.Lei9393_1996.art5, path := "", idx := none }, target := { art := BrLaw.Norms.Lei5172_1966.art128, path := "", idx := none }, phrase := "arts. 128 a 133" },
  { citing := { art := BrLaw.Norms.Lei9393_1996.art5, path := "", idx := none }, target := { art := BrLaw.Norms.Lei5172_1966.art129, path := "", idx := none }, phrase := "arts. 128 a 133" },
  { citing := { art := BrLaw.Norms.Lei9393_1996.art5, path := "", idx := none }, target := { art := BrLaw.Norms.Lei5172_1966.art130, path := "", idx := none }, phrase := "arts. 128 a 133" },
  { citing := { art := BrLaw.Norms.Lei9393_1996.art5, path := "", idx := none }, target := { art := BrLaw.Norms.Lei5172_1966.art131, path := "", idx := none }, phrase := "arts. 128 a 133" },
  { citing := { art := BrLaw.Norms.Lei9393_1996.art5, path := "", idx := none }, target := { art := BrLaw.Norms.Lei5172_1966.art132, path := "", idx := none }, phrase := "arts. 128 a 133" },
  { citing := { art := BrLaw.Norms.Lei9393_1996.art5, path := "", idx := none }, target := { art := BrLaw.Norms.Lei5172_1966.art133, path := "", idx := none }, phrase := "arts. 128 a 133" },
  { citing := { art := BrLaw.Norms.Lei9393_1996.art6, path := "par3", idx := some 8 }, target := { art := BrLaw.Norms.Lei9393_1996.art4, path := "paru", idx := some 0 }, phrase := "parágrafo único do art. 4º" },
  { citing := { art := BrLaw.Norms.Lei9393_1996.art8, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei9393_1996.art2, path := "", idx := none }, phrase := "arts. 2º, 3º e 3º-A" },
  { citing := { art := BrLaw.Norms.Lei9393_1996.art8, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei9393_1996.art3, path := "", idx := none }, phrase := "arts. 2º, 3º e 3º-A" },
  { citing := { art := BrLaw.Norms.Lei9393_1996.art8, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei9393_1996.art3_A, path := "", idx := none }, phrase := "arts. 2º, 3º e 3º-A" },
  { citing := { art := BrLaw.Norms.Lei9393_1996.art9, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9393_1996.art7, path := "", idx := none }, phrase := "art. 7º" },
  { citing := { art := BrLaw.Norms.Lei9393_1996.art10, path := "par1/incIV/ali_b", idx := some 16 }, target := { art := BrLaw.Norms.Lei9393_1996.art10, path := "par1/incII", idx := some 6 }, phrase := "inciso II deste parágrafo" },
  { citing := { art := BrLaw.Norms.Lei9393_1996.art11, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei9393_1996.art10, path := "par1/incIV", idx := some 14 }, phrase := "art. 10, § 1º, inciso IV" },
  { citing := { art := BrLaw.Norms.Lei9393_1996.art13, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei9393_1996.art12, path := "paru/incIII", idx := some 3 }, phrase := "art. 12, parágrafo único, inciso III" },
  { citing := { art := BrLaw.Norms.Lei9393_1996.art16, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei5172_1966.art198, path := "", idx := none }, phrase := "art. 198" },
  { citing := { art := BrLaw.Norms.Lei9393_1996.art18, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6830_1980.art11, path := "", idx := none }, phrase := "art. 11" },
  { citing := { art := BrLaw.Norms.Lei9393_1996.art18, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei9393_1996.art14, path := "", idx := none }, phrase := "art. 14" },
  { citing := { art := BrLaw.Norms.Lei9393_1996.art18, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei6830_1980.art24, path := "paru", idx := some 4 }, phrase := "parágrafo único do art. 24" },
  { citing := { art := BrLaw.Norms.Lei9393_1996.art19, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9393_1996.art8, path := "", idx := none }, phrase := "art. 8º" },
  { citing := { art := BrLaw.Norms.Lei9393_1996.art19, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9393_1996.art14, path := "", idx := none }, phrase := "art. 14" },
  { citing := { art := BrLaw.Norms.Lei9393_1996.art19, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei9249_1995.art17, path := "", idx := none }, phrase := "art. 17" },
  { citing := { art := BrLaw.Norms.Lei9393_1996.art21, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6015_1973.art167, path := "", idx := none }, phrase := "arts. 167 e 168" },
  { citing := { art := BrLaw.Norms.Lei9393_1996.art21, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6015_1973.art168, path := "", idx := none }, phrase := "arts. 167 e 168" },
  { citing := { art := BrLaw.Norms.Lei9393_1996.art21, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei5172_1966.art134, path := "", idx := none }, phrase := "art. 134" },
  { citing := { art := BrLaw.Norms.Lei9393_1996.art22, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art184, path := "", idx := none }, phrase := "art. 184" },
  { citing := { art := BrLaw.Norms.Lei9393_1996.art22, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9393_1996.art14, path := "", idx := none }, phrase := "art. 14" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei9393_1996Refs
