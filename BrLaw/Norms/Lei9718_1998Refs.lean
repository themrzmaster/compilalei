import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.Lei10637_2002
import BrLaw.Norms.Lei10833_2003
import BrLaw.Norms.Lei6404_1976
import BrLaw.Norms.Lei8212_1991
import BrLaw.Norms.Lei9430_1996
import BrLaw.Norms.Lei9532_1997
import BrLaw.Norms.Lei9718_1998

/-! Cross-references from PIS/COFINS Cumulativo (9.718/1998), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei9718_1998Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei9718_1998.art1, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art239, path := "", idx := none }, phrase := "art. 239" },
  { citing := { art := BrLaw.Norms.Lei9718_1998.art3, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei9718_1998.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei9718_1998.art3, path := "par2/incIV", idx := some 5 }, target := { art := BrLaw.Norms.Lei6404_1976.art187, path := "incIV", idx := some 3 }, phrase := "inciso IV do caput do art. 187" },
  { citing := { art := BrLaw.Norms.Lei9718_1998.art3, path := "par5", idx := some 10 }, target := { art := BrLaw.Norms.Lei8212_1991.art22, path := "par1", idx := some 7 }, phrase := "§ 1º do art. 22" },
  { citing := { art := BrLaw.Norms.Lei9718_1998.art3, path := "par6", idx := some 11 }, target := { art := BrLaw.Norms.Lei8212_1991.art22, path := "par1", idx := some 7 }, phrase := "§ 1º do art. 22" },
  { citing := { art := BrLaw.Norms.Lei9718_1998.art3, path := "par14", idx := some 36 }, target := { art := BrLaw.Norms.Lei9718_1998.art3, path := "par2/incIV", idx := some 5 }, phrase := "inciso IV do § 2º do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei9718_1998.art5, path := "par2", idx := some 7 }, target := { art := BrLaw.Norms.Lei9718_1998.art5, path := "par1/incIII", idx := some 5 }, phrase := "inciso III do § 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9718_1998.art5, path := "par4-B", idx := some 15 }, target := { art := BrLaw.Norms.Lei9718_1998.art5, path := "par4-A", idx := some 12 }, phrase := "§ 4º-A deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9718_1998.art5, path := "par4-D/incI", idx := some 23 }, target := { art := BrLaw.Norms.Lei9718_1998.art5, path := "", idx := none }, phrase := "caput do art. 5º" },
  { citing := { art := BrLaw.Norms.Lei9718_1998.art5, path := "par4-D/incI", idx := some 23 }, target := { art := BrLaw.Norms.Lei9718_1998.art5, path := "par4", idx := some 9 }, phrase := "§ 4º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9718_1998.art5, path := "par5", idx := some 27 }, target := { art := BrLaw.Norms.Lei9718_1998.art5, path := "par4", idx := some 9 }, phrase := "§ 4º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9718_1998.art5, path := "par6", idx := some 28 }, target := { art := BrLaw.Norms.Lei9718_1998.art5, path := "par4", idx := some 9 }, phrase := "§§ 4º e 5º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9718_1998.art5, path := "par6", idx := some 28 }, target := { art := BrLaw.Norms.Lei9718_1998.art5, path := "par5", idx := some 27 }, phrase := "§§ 4º e 5º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9718_1998.art5, path := "par8", idx := some 30 }, target := { art := BrLaw.Norms.Lei9718_1998.art5, path := "par4", idx := some 9 }, phrase := "§ 4º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9718_1998.art5, path := "par10", idx := some 32 }, target := { art := BrLaw.Norms.Lei9718_1998.art5, path := "par8", idx := some 30 }, phrase := "§ 8º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9718_1998.art5, path := "par11", idx := some 33 }, target := { art := BrLaw.Norms.Lei9718_1998.art5, path := "par10", idx := some 32 }, phrase := "§ 10 deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9718_1998.art5, path := "par11", idx := some 33 }, target := { art := BrLaw.Norms.Lei9718_1998.art5, path := "par8", idx := some 30 }, phrase := "§ 8º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9718_1998.art5, path := "par14", idx := some 37 }, target := { art := BrLaw.Norms.Lei9718_1998.art5, path := "par13", idx := some 35 }, phrase := "§ 13 deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9718_1998.art5, path := "par16", idx := some 40 }, target := { art := BrLaw.Norms.Lei10637_2002.art3, path := "incI/ali_b", idx := some 2 }, phrase := "alínea \"b\" do inciso I do caput do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei9718_1998.art5, path := "par16", idx := some 40 }, target := { art := BrLaw.Norms.Lei10833_2003.art3, path := "incI/ali_b", idx := some 2 }, phrase := "alínea \"b\" do inciso I do caput do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei9718_1998.art5, path := "par18", idx := some 42 }, target := { art := BrLaw.Norms.Lei9718_1998.art5, path := "par17", idx := some 41 }, phrase := "§ 17 deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9718_1998.art6, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9718_1998.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Lei9718_1998.art7, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9718_1998.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei9718_1998.art8_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9718_1998.art3, path := "par9", idx := some 26 }, phrase := "§ 9º do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei9718_1998.art11, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9532_1997.art7, path := "", idx := none }, phrase := "art. 7º" },
  { citing := { art := BrLaw.Norms.Lei9718_1998.art14, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei9430_1996.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei9718_1998.art16, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei9532_1997.art27, path := "", idx := none }, phrase := "art. 27" },
  { citing := { art := BrLaw.Norms.Lei9718_1998.art17, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei9718_1998.art2, path := "", idx := none }, phrase := "arts. 2º a 8º" },
  { citing := { art := BrLaw.Norms.Lei9718_1998.art17, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei9718_1998.art3, path := "", idx := none }, phrase := "arts. 2º a 8º" },
  { citing := { art := BrLaw.Norms.Lei9718_1998.art17, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei9718_1998.art4, path := "", idx := none }, phrase := "arts. 2º a 8º" },
  { citing := { art := BrLaw.Norms.Lei9718_1998.art17, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei9718_1998.art5, path := "", idx := none }, phrase := "arts. 2º a 8º" },
  { citing := { art := BrLaw.Norms.Lei9718_1998.art17, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei9718_1998.art6, path := "", idx := none }, phrase := "arts. 2º a 8º" },
  { citing := { art := BrLaw.Norms.Lei9718_1998.art17, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei9718_1998.art7, path := "", idx := none }, phrase := "arts. 2º a 8º" },
  { citing := { art := BrLaw.Norms.Lei9718_1998.art17, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei9718_1998.art8, path := "", idx := none }, phrase := "arts. 2º a 8º" },
  { citing := { art := BrLaw.Norms.Lei9718_1998.art17, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei9718_1998.art9, path := "", idx := none }, phrase := "arts. 9º e 12" },
  { citing := { art := BrLaw.Norms.Lei9718_1998.art17, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei9718_1998.art12, path := "", idx := none }, phrase := "arts. 9º e 12" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei9718_1998Refs
