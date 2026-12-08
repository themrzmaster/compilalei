import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.Lei10973_2004
import BrLaw.Norms.Lei5172_1966
import BrLaw.Norms.Lei8112_1990
import BrLaw.Norms.Lei8212_1991
import BrLaw.Norms.Lei9250_1995
import BrLaw.Norms.Lei9279_1996

/-! Cross-references from Lei 10.973/2004, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei10973_2004Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei10973_2004.art1, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art23, path := "", idx := none }, phrase := "arts. 23, 24, 167, 200, 213, 218, 219 e 219-A" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art1, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art24, path := "", idx := none }, phrase := "arts. 23, 24, 167, 200, 213, 218, 219 e 219-A" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art1, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art167, path := "", idx := none }, phrase := "arts. 23, 24, 167, 200, 213, 218, 219 e 219-A" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art1, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art200, path := "", idx := none }, phrase := "arts. 23, 24, 167, 200, 213, 218, 219 e 219-A" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art1, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art213, path := "", idx := none }, phrase := "arts. 23, 24, 167, 200, 213, 218, 219 e 219-A" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art1, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art218, path := "", idx := none }, phrase := "arts. 23, 24, 167, 200, 213, 218, 219 e 219-A" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art1, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art219, path := "", idx := none }, phrase := "arts. 23, 24, 167, 200, 213, 218, 219 e 219-A" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art1, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art219_A, path := "", idx := none }, phrase := "arts. 23, 24, 167, 200, 213, 218, 219 e 219-A" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art6, path := "par4", idx := some 4 }, target := { art := BrLaw.Norms.Lei9279_1996.art75, path := "par3", idx := some 2 }, phrase := "§ 3º do art. 75" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art6, path := "par6", idx := some 6 }, target := { art := BrLaw.Norms.Lei10973_2004.art12, path := "", idx := none }, phrase := "art. 12" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art6, path := "par7", idx := some 7 }, target := { art := BrLaw.Norms.Lei10973_2004.art5, path := "par6", idx := some 5 }, phrase := "§ 6º do art. 5º" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art8, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei10973_2004.art8, path := "par2", idx := some 1 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art8, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei8212_1991.art28, path := "", idx := none }, phrase := "art. 28" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art9, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei10973_2004.art6, path := "", idx := none }, phrase := "art. 6º" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art9, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei9250_1995.art26, path := "", idx := none }, phrase := "art. 26" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art9, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei5172_1966.art106, path := "incI", idx := some 0 }, phrase := "inciso I do art. 106" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art13, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9279_1996.art93, path := "paru", idx := some 0 }, phrase := "parágrafo único do art. 93" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art13, path := "par3", idx := some 4 }, target := { art := BrLaw.Norms.Lei10973_2004.art8, path := "", idx := none }, phrase := "art. 8º" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art14, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8112_1990.art93, path := "incII", idx := some 1 }, phrase := "inciso II do art. 93" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art14, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei10973_2004.art14, path := "par2", idx := some 1 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art15, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei8112_1990.art117, path := "incX", idx := some 9 }, phrase := "inciso X do art. 117" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art16, path := "par1/incIII", idx := some 3 }, target := { art := BrLaw.Norms.Lei10973_2004.art22, path := "", idx := none }, phrase := "art. 22" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art16, path := "par1/incIX", idx := some 9 }, target := { art := BrLaw.Norms.Lei10973_2004.art6, path := "", idx := none }, phrase := "arts. 6º a 9º" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art16, path := "par1/incIX", idx := some 9 }, target := { art := BrLaw.Norms.Lei10973_2004.art7, path := "", idx := none }, phrase := "arts. 6º a 9º" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art16, path := "par1/incIX", idx := some 9 }, target := { art := BrLaw.Norms.Lei10973_2004.art8, path := "", idx := none }, phrase := "arts. 6º a 9º" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art16, path := "par1/incIX", idx := some 9 }, target := { art := BrLaw.Norms.Lei10973_2004.art9, path := "", idx := none }, phrase := "arts. 6º a 9º" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art18, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10973_2004.art4, path := "", idx := none }, phrase := "arts. 4º a 9º" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art18, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10973_2004.art5, path := "", idx := none }, phrase := "arts. 4º a 9º" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art18, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10973_2004.art6, path := "", idx := none }, phrase := "arts. 4º a 9º" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art18, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10973_2004.art7, path := "", idx := none }, phrase := "arts. 4º a 9º" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art18, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10973_2004.art8, path := "", idx := none }, phrase := "arts. 4º a 9º" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art18, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10973_2004.art9, path := "", idx := none }, phrase := "arts. 4º a 9º" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art18, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei10973_2004.art4, path := "", idx := none }, phrase := "arts. 4º a 8º" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art18, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei10973_2004.art5, path := "", idx := none }, phrase := "arts. 4º a 8º" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art18, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei10973_2004.art6, path := "", idx := none }, phrase := "arts. 4º a 8º" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art18, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei10973_2004.art7, path := "", idx := none }, phrase := "arts. 4º a 8º" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art18, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei10973_2004.art8, path := "", idx := none }, phrase := "arts. 4º a 8º" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art19, path := "par3", idx := some 15 }, target := { art := BrLaw.Norms.Lei10973_2004.art19, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art19, path := "par5", idx := some 17 }, target := { art := BrLaw.Norms.Lei10973_2004.art19, path := "par4", idx := some 16 }, phrase := "§ 4º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art20, path := "par6/incII", idx := some 9 }, target := { art := BrLaw.Norms.Lei10973_2004.art20, path := "par6/incI", idx := some 8 }, phrase := "inciso I deste parágrafo" },
  { citing := { art := BrLaw.Norms.Lei10973_2004.art20, path := "par6/incIII", idx := some 10 }, target := { art := BrLaw.Norms.Lei10973_2004.art20, path := "par6/incI", idx := some 8 }, phrase := "inciso I deste parágrafo" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei10973_2004Refs
