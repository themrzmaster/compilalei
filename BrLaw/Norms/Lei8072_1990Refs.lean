import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.DL2848_1940
import BrLaw.Norms.Lei10826_2003
import BrLaw.Norms.Lei8069_1990
import BrLaw.Norms.Lei8072_1990

/-! Cross-references from Crimes Hediondos (8.072/1990), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei8072_1990Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.DL2848_1940.art121, path := "", idx := none }, phrase := "art. 121" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.DL2848_1940.art121, path := "par2", idx := some 1 }, phrase := "art. 121, § 2º" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "incI-A", idx := some 1 }, target := { art := BrLaw.Norms.DL2848_1940.art129, path := "par2", idx := some 5 }, phrase := "art. 129, § 2º" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "incI-A", idx := some 1 }, target := { art := BrLaw.Norms.DL2848_1940.art129, path := "par3", idx := some 11 }, phrase := "art. 129, § 3º" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "incI-A/ali_a", idx := some 2 }, target := { art := BrLaw.Norms.CF88.art142, path := "", idx := none }, phrase := "arts. 142 e 144" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "incI-A/ali_a", idx := some 2 }, target := { art := BrLaw.Norms.CF88.art144, path := "", idx := none }, phrase := "arts. 142 e 144" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "incI-A/ali_b", idx := some 3 }, target := { art := BrLaw.Norms.CF88.art131, path := "", idx := none }, phrase := "arts. 131 e 132" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "incI-A/ali_b", idx := some 3 }, target := { art := BrLaw.Norms.CF88.art132, path := "", idx := none }, phrase := "arts. 131 e 132" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "incI-B", idx := some 5 }, target := { art := BrLaw.Norms.DL2848_1940.art121_A, path := "", idx := none }, phrase := "art. 121-A" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "incI-C", idx := some 6 }, target := { art := BrLaw.Norms.DL2848_1940.art121_B, path := "", idx := none }, phrase := "art. 121-B" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "incII/ali_a", idx := some 8 }, target := { art := BrLaw.Norms.DL2848_1940.art157, path := "par2/incV", idx := some 7 }, phrase := "art. 157, § 2º, inciso V" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "incII/ali_b", idx := some 9 }, target := { art := BrLaw.Norms.DL2848_1940.art157, path := "par2-A/incI", idx := some 15 }, phrase := "art. 157, § 2º-A, inciso I" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "incII/ali_b", idx := some 9 }, target := { art := BrLaw.Norms.DL2848_1940.art157, path := "par2-B", idx := some 23 }, phrase := "art. 157, § 2º-B" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "incII/ali_c", idx := some 10 }, target := { art := BrLaw.Norms.DL2848_1940.art157, path := "par3", idx := some 24 }, phrase := "art. 157, § 3º" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "incIII", idx := some 11 }, target := { art := BrLaw.Norms.DL2848_1940.art158, path := "par3", idx := some 2 }, phrase := "art. 158, § 3º" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "incIV", idx := some 12 }, target := { art := BrLaw.Norms.DL2848_1940.art159, path := "", idx := none }, phrase := "art. 159, caput" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "incV", idx := some 13 }, target := { art := BrLaw.Norms.DL2848_1940.art213, path := "", idx := none }, phrase := "art. 213, caput" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "incVI", idx := some 14 }, target := { art := BrLaw.Norms.DL2848_1940.art217_A, path := "", idx := none }, phrase := "art. 217-A, caput" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "incVII", idx := some 15 }, target := { art := BrLaw.Norms.DL2848_1940.art267, path := "par1", idx := some 0 }, phrase := "art. 267, § 1º" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "incVIII", idx := some 18 }, target := { art := BrLaw.Norms.DL2848_1940.art218_B, path := "", idx := none }, phrase := "art. 218-B, caput" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "incIX", idx := some 19 }, target := { art := BrLaw.Norms.DL2848_1940.art155, path := "par4-A", idx := some 9 }, phrase := "art. 155, § 4º-A" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "incX", idx := some 20 }, target := { art := BrLaw.Norms.DL2848_1940.art122, path := "", idx := none }, phrase := "art. 122, caput" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "incXI", idx := some 21 }, target := { art := BrLaw.Norms.DL2848_1940.art148, path := "par1/incIV", idx := some 4 }, phrase := "art. 148, § 1º, inciso IV" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "incXII", idx := some 22 }, target := { art := BrLaw.Norms.DL2848_1940.art149_A, path := "", idx := none }, phrase := "art. 149-A, caput" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "paru/incII", idx := some 25 }, target := { art := BrLaw.Norms.Lei10826_2003.art16, path := "", idx := none }, phrase := "art. 16" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "paru/incIII", idx := some 26 }, target := { art := BrLaw.Norms.Lei10826_2003.art17, path := "", idx := none }, phrase := "art. 17" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "paru/incIV", idx := some 27 }, target := { art := BrLaw.Norms.Lei10826_2003.art18, path := "", idx := none }, phrase := "art. 18" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "paru/incVI", idx := some 29 }, target := { art := BrLaw.Norms.Lei8072_1990.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "paru/incVII", idx := some 30 }, target := { art := BrLaw.Norms.Lei8069_1990.art240, path := "", idx := none }, phrase := "art. 240" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "paru/incVII", idx := some 30 }, target := { art := BrLaw.Norms.Lei8069_1990.art241, path := "paru", idx := some 0 }, phrase := "parágrafo único do art. 241" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "paru/incVII", idx := some 30 }, target := { art := BrLaw.Norms.Lei8069_1990.art241_A, path := "", idx := none }, phrase := "art. 241-A" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "paru/incVII", idx := some 30 }, target := { art := BrLaw.Norms.Lei8069_1990.art241, path := "", idx := none }, phrase := "caput do art. 241" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "paru/incVII", idx := some 30 }, target := { art := BrLaw.Norms.Lei8069_1990.art241_D, path := "", idx := none }, phrase := "art. 241-D" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "paru/incVII", idx := some 30 }, target := { art := BrLaw.Norms.Lei8069_1990.art244_A, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 244-A" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "paru/incVIII", idx := some 31 }, target := { art := BrLaw.Norms.Lei8072_1990.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art1, path := "paru/incVIII", idx := some 31 }, target := { art := BrLaw.Norms.Lei8072_1990.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art5, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art83, path := "", idx := none }, phrase := "art. 83" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art7, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art159, path := "", idx := none }, phrase := "art. 159" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art8, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art288, path := "", idx := none }, phrase := "art. 288" },
  { citing := { art := BrLaw.Norms.Lei8072_1990.art9, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art6, path := "", idx := none }, phrase := "art. 6º" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei8072_1990Refs
