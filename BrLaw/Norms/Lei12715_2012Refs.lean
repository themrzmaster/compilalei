import BrLaw.Kernel.Basic
import BrLaw.Norms.Lei10637_2002
import BrLaw.Norms.Lei10833_2003
import BrLaw.Norms.Lei12546_2011
import BrLaw.Norms.Lei12715_2012
import BrLaw.Norms.Lei9249_1995
import BrLaw.Norms.Lei9440_1997
import BrLaw.Norms.Lei9826_1999

/-! Cross-references from Lei 12.715/2012, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei12715_2012Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei12715_2012.art4, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12715_2012.art1, path := "", idx := none }, phrase := "arts. 1º, 2º e 3º" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art4, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12715_2012.art2, path := "", idx := none }, phrase := "arts. 1º, 2º e 3º" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art4, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12715_2012.art3, path := "", idx := none }, phrase := "arts. 1º, 2º e 3º" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art4, path := "par6/incI/ali_e", idx := some 16 }, target := { art := BrLaw.Norms.Lei12715_2012.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art4, path := "par6/incI/ali_e", idx := some 16 }, target := { art := BrLaw.Norms.Lei12715_2012.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art4, path := "par6/incII/ali_d", idx := some 21 }, target := { art := BrLaw.Norms.Lei9249_1995.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art4, path := "par6/incII/ali_d", idx := some 21 }, target := { art := BrLaw.Norms.Lei9249_1995.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art4, path := "par6/incII/ali_d", idx := some 21 }, target := { art := BrLaw.Norms.Lei9249_1995.art3, path := "par4", idx := some 3 }, phrase := "§ 4º do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art5, path := "paru", idx := some 2 }, target := { art := BrLaw.Norms.Lei12715_2012.art4, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 4º" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art6, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12715_2012.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art6, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12715_2012.art3, path := "par4", idx := some 7 }, phrase := "§ 4º do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art7, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12715_2012.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art7, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12715_2012.art2, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art7, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12715_2012.art3, path := "par4", idx := some 7 }, phrase := "§ 4º do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art9, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12715_2012.art1, path := "", idx := none }, phrase := "arts. 1º a 3º" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art9, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12715_2012.art2, path := "", idx := none }, phrase := "arts. 1º a 3º" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art9, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12715_2012.art3, path := "", idx := none }, phrase := "arts. 1º a 3º" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art15, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12715_2012.art16, path := "", idx := none }, phrase := "arts. 16 a 23" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art15, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12715_2012.art17, path := "", idx := none }, phrase := "arts. 16 a 23" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art15, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12715_2012.art18, path := "", idx := none }, phrase := "arts. 16 a 23" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art15, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12715_2012.art19, path := "", idx := none }, phrase := "arts. 16 a 23" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art15, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12715_2012.art20, path := "", idx := none }, phrase := "arts. 16 a 23" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art15, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12715_2012.art21, path := "", idx := none }, phrase := "arts. 16 a 23" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art15, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12715_2012.art22, path := "", idx := none }, phrase := "arts. 16 a 23" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art15, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12715_2012.art23, path := "", idx := none }, phrase := "arts. 16 a 23" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art17, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei12715_2012.art16, path := "", idx := none }, phrase := "caput do art. 16" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art17, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei12715_2012.art16, path := "par4", idx := some 5 }, phrase := "§ 4º do art. 16" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art17, path := "par1", idx := some 2 }, target := { art := BrLaw.Norms.Lei12715_2012.art16, path := "par4", idx := some 5 }, phrase := "§ 4º do art. 16" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art17, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Lei10637_2002.art8, path := "incII", idx := some 1 }, phrase := "inciso II do caput do art. 8º" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art17, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Lei10833_2003.art10, path := "incII", idx := some 1 }, phrase := "inciso II do caput do art. 10" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art18, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei12715_2012.art16, path := "", idx := none }, phrase := "art. 16" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art18, path := "incII/ali_a", idx := some 2 }, target := { art := BrLaw.Norms.Lei12715_2012.art16, path := "", idx := none }, phrase := "art. 16" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art18, path := "incII/ali_b", idx := some 3 }, target := { art := BrLaw.Norms.Lei12715_2012.art16, path := "", idx := none }, phrase := "art. 16" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art18, path := "incIII/ali_a", idx := some 5 }, target := { art := BrLaw.Norms.Lei12715_2012.art16, path := "", idx := none }, phrase := "art. 16" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art18, path := "incIII/ali_b", idx := some 6 }, target := { art := BrLaw.Norms.Lei12715_2012.art16, path := "", idx := none }, phrase := "art. 16" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art19, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12715_2012.art16, path := "", idx := none }, phrase := "art. 16" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art22, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei12715_2012.art16, path := "par2/incII", idx := some 3 }, phrase := "inciso II do § 2º do art. 16" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art23, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12715_2012.art16, path := "", idx := none }, phrase := "art. 16" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art23, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12715_2012.art18, path := "", idx := none }, phrase := "art. 18" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art23, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei12715_2012.art18, path := "", idx := none }, phrase := "art. 18" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art24, path := "par6", idx := some 7 }, target := { art := BrLaw.Norms.Lei12715_2012.art25, path := "", idx := none }, phrase := "art. 25" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art25, path := "par4", idx := some 11 }, target := { art := BrLaw.Norms.Lei12715_2012.art25, path := "par3", idx := some 10 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art26, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12715_2012.art24, path := "", idx := none }, phrase := "art. 24" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art29, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12715_2012.art28, path := "", idx := none }, phrase := "art. 28" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art29, path := "par2", idx := some 9 }, target := { art := BrLaw.Norms.Lei12715_2012.art28, path := "par2", idx := some 1 }, phrase := "§ 2º do art. 28" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art30, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12715_2012.art29, path := "", idx := none }, phrase := "caput do art. 29" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art31, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12715_2012.art29, path := "", idx := none }, phrase := "art. 29" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art31, path := "par2", idx := some 0 }, target := { art := BrLaw.Norms.Lei12715_2012.art29, path := "", idx := none }, phrase := "art. 29" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art32, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12715_2012.art28, path := "", idx := none }, phrase := "arts. 28 a 31" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art32, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12715_2012.art29, path := "", idx := none }, phrase := "arts. 28 a 31" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art32, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12715_2012.art30, path := "", idx := none }, phrase := "arts. 28 a 31" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art32, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12715_2012.art31, path := "", idx := none }, phrase := "arts. 28 a 31" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art41, path := "par3", idx := some 10 }, target := { art := BrLaw.Norms.Lei12715_2012.art40, path := "par2/incIII", idx := some 4 }, phrase := "inciso III do § 2º do art. 40" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art42, path := "incI/ali_a", idx := some 1 }, target := { art := BrLaw.Norms.Lei12715_2012.art40, path := "par4/incII", idx := some 8 }, phrase := "inciso II do § 4º do art. 40" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art42, path := "incI/ali_b", idx := some 2 }, target := { art := BrLaw.Norms.Lei12715_2012.art41_A, path := "", idx := none }, phrase := "art. 41-A" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art42, path := "par5", idx := some 10 }, target := { art := BrLaw.Norms.Lei12715_2012.art41_A, path := "", idx := none }, phrase := "art. 41-A" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art44, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12715_2012.art41, path := "", idx := none }, phrase := "art. 41" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art44, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9826_1999.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art44, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9440_1997.art11_A, path := "", idx := none }, phrase := "arts. 11-A e 11-B" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art44, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9440_1997.art11_B, path := "", idx := none }, phrase := "arts. 11-A e 11-B" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art46, path := "par7/incII", idx := some 8 }, target := { art := BrLaw.Norms.Lei12715_2012.art46, path := "par7/incI", idx := some 7 }, phrase := "inciso I deste parágrafo" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art46, path := "par7/incIII/ali_b", idx := some 11 }, target := { art := BrLaw.Norms.Lei12715_2012.art46, path := "par7/incI", idx := some 7 }, phrase := "inciso I deste parágrafo" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art52, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12715_2012.art48, path := "", idx := none }, phrase := "arts. 48 e 50" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art52, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei12715_2012.art48, path := "", idx := none }, phrase := "arts. 48 e 50" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art78, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei12715_2012.art15, path := "", idx := none }, phrase := "arts. 15 a 23" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art78, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei12715_2012.art16, path := "", idx := none }, phrase := "arts. 15 a 23" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art78, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei12715_2012.art17, path := "", idx := none }, phrase := "arts. 15 a 23" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art78, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei12715_2012.art18, path := "", idx := none }, phrase := "arts. 15 a 23" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art78, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei12715_2012.art19, path := "", idx := none }, phrase := "arts. 15 a 23" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art78, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei12715_2012.art20, path := "", idx := none }, phrase := "arts. 15 a 23" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art78, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei12715_2012.art21, path := "", idx := none }, phrase := "arts. 15 a 23" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art78, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei12715_2012.art22, path := "", idx := none }, phrase := "arts. 15 a 23" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art78, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei12715_2012.art23, path := "", idx := none }, phrase := "arts. 15 a 23" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art78, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei12715_2012.art40, path := "", idx := none }, phrase := "arts. 40 a 44" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art78, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei12715_2012.art41, path := "", idx := none }, phrase := "arts. 40 a 44" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art78, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei12715_2012.art42, path := "", idx := none }, phrase := "arts. 40 a 44" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art78, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei12715_2012.art43, path := "", idx := none }, phrase := "arts. 40 a 44" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art78, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei12715_2012.art44, path := "", idx := none }, phrase := "arts. 40 a 44" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art78, path := "par1", idx := some 2 }, target := { art := BrLaw.Norms.Lei12715_2012.art48, path := "", idx := none }, phrase := "arts. 48 e 50" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art78, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Lei12715_2012.art53, path := "", idx := none }, phrase := "arts. 53 a 56" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art78, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Lei12715_2012.art54, path := "", idx := none }, phrase := "arts. 53 a 56" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art78, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Lei12715_2012.art55, path := "", idx := none }, phrase := "arts. 53 a 56" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art78, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Lei12715_2012.art56, path := "", idx := none }, phrase := "arts. 53 a 56" },
  { citing := { art := BrLaw.Norms.Lei12715_2012.art78, path := "par2/incII", idx := some 5 }, target := { art := BrLaw.Norms.Lei12546_2011.art7, path := "incIII", idx := some 2 }, phrase := "inciso III do caput do art. 7º" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei12715_2012Refs
