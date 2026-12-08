import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.LC101_2000
import BrLaw.Norms.Lei13586_2017
import BrLaw.Norms.Lei9430_1996
import BrLaw.Norms.Lei9478_1997

/-! Cross-references from Lei 13.586/2017, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei13586_2017Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei13586_2017.art1, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9478_1997.art6, path := "", idx := none }, phrase := "art. 6º" },
  { citing := { art := BrLaw.Norms.Lei13586_2017.art1, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13586_2017.art1, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13586_2017.art1, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei13586_2017.art1, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13586_2017.art1, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei13586_2017.art1, path := "par2", idx := some 1 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13586_2017.art1, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei13586_2017.art1, path := "par3", idx := some 2 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13586_2017.art1, path := "par6", idx := some 5 }, target := { art := BrLaw.Norms.Lei13586_2017.art1, path := "par5", idx := some 4 }, phrase := "§ 5º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13586_2017.art3, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei13586_2017.art3, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13586_2017.art3, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei13586_2017.art3, path := "par3", idx := some 2 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13586_2017.art3, path := "par6", idx := some 7 }, target := { art := BrLaw.Norms.Lei13586_2017.art3, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13586_2017.art5, path := "par6", idx := some 9 }, target := { art := BrLaw.Norms.Lei13586_2017.art5, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13586_2017.art6, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13586_2017.art5, path := "", idx := none }, phrase := "caput do art. 5º" },
  { citing := { art := BrLaw.Norms.Lei13586_2017.art6, path := "par2/incI", idx := some 8 }, target := { art := BrLaw.Norms.Lei13586_2017.art6, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13586_2017.art6, path := "par2/incII", idx := some 9 }, target := { art := BrLaw.Norms.Lei13586_2017.art6, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13586_2017.art6, path := "par3", idx := some 10 }, target := { art := BrLaw.Norms.Lei13586_2017.art6, path := "par2", idx := some 7 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13586_2017.art6, path := "par5", idx := some 14 }, target := { art := BrLaw.Norms.Lei13586_2017.art6, path := "par4", idx := some 13 }, phrase := "§ 4º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13586_2017.art6, path := "par7", idx := some 20 }, target := { art := BrLaw.Norms.Lei9430_1996.art44, path := "", idx := none }, phrase := "art. 44" },
  { citing := { art := BrLaw.Norms.Lei13586_2017.art6, path := "par7", idx := some 20 }, target := { art := BrLaw.Norms.Lei13586_2017.art6, path := "par6/incIV", idx := some 19 }, phrase := "inciso IV do § 6º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13586_2017.art6, path := "par9", idx := some 22 }, target := { art := BrLaw.Norms.Lei13586_2017.art6, path := "par8", idx := some 21 }, phrase := "§ 8º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13586_2017.art6, path := "par10", idx := some 25 }, target := { art := BrLaw.Norms.Lei13586_2017.art5, path := "", idx := none }, phrase := "caput do art. 5º" },
  { citing := { art := BrLaw.Norms.Lei13586_2017.art6, path := "par10", idx := some 25 }, target := { art := BrLaw.Norms.Lei13586_2017.art6, path := "par8", idx := some 21 }, phrase := "§ 8º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13586_2017.art6, path := "par11", idx := some 26 }, target := { art := BrLaw.Norms.Lei13586_2017.art6, path := "par10", idx := some 25 }, phrase := "§ 10 deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13586_2017.art7, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13586_2017.art5, path := "", idx := none }, phrase := "arts. 5º e 6º" },
  { citing := { art := BrLaw.Norms.Lei13586_2017.art7, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13586_2017.art6, path := "", idx := none }, phrase := "arts. 5º e 6º" },
  { citing := { art := BrLaw.Norms.Lei13586_2017.art8, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13586_2017.art3, path := "par3", idx := some 2 }, phrase := "§ 3º do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei13586_2017.art9, path := "", idx := none }, target := { art := BrLaw.Norms.LC101_2000.art14, path := "", idx := none }, phrase := "art. 14" },
  { citing := { art := BrLaw.Norms.Lei13586_2017.art9, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13586_2017.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei13586_2017.art9, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art165, path := "par6", idx := some 11 }, phrase := "§ 6º do art. 165" },
  { citing := { art := BrLaw.Norms.Lei13586_2017.art9, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13586_2017.art3, path := "", idx := none }, phrase := "arts. 3º, 5º e 6º" },
  { citing := { art := BrLaw.Norms.Lei13586_2017.art9, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13586_2017.art5, path := "", idx := none }, phrase := "arts. 3º, 5º e 6º" },
  { citing := { art := BrLaw.Norms.Lei13586_2017.art9, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13586_2017.art6, path := "", idx := none }, phrase := "arts. 3º, 5º e 6º" },
  { citing := { art := BrLaw.Norms.Lei13586_2017.art10, path := "incI/ali_a", idx := some 1 }, target := { art := BrLaw.Norms.Lei13586_2017.art1, path := "", idx := none }, phrase := "arts. 1º e 2º" },
  { citing := { art := BrLaw.Norms.Lei13586_2017.art10, path := "incI/ali_a", idx := some 1 }, target := { art := BrLaw.Norms.Lei13586_2017.art2, path := "", idx := none }, phrase := "arts. 1º e 2º" },
  { citing := { art := BrLaw.Norms.Lei13586_2017.art10, path := "incI/ali_b", idx := some 2 }, target := { art := BrLaw.Norms.Lei13586_2017.art5, path := "", idx := none }, phrase := "art. 5º" },
  { citing := { art := BrLaw.Norms.Lei13586_2017.art10, path := "incI/ali_c", idx := some 3 }, target := { art := BrLaw.Norms.Lei13586_2017.art6, path := "", idx := none }, phrase := "art. 6º" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei13586_2017Refs
