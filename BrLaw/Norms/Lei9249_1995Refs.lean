import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.Lei12973_2014
import BrLaw.Norms.Lei5172_1966
import BrLaw.Norms.Lei6404_1976
import BrLaw.Norms.Lei8212_1991
import BrLaw.Norms.Lei9249_1995
import BrLaw.Norms.Lei9250_1995
import BrLaw.Norms.Lei9430_1996

/-! Cross-references from IRPJ / CSLL (9.249/1995), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei9249_1995Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei9249_1995.art7, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei9249_1995.art6, path := "paru", idx := some 0 }, phrase := "parágrafo único do art. 6º" },
  { citing := { art := BrLaw.Norms.Lei9249_1995.art7, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei9249_1995.art6, path := "paru", idx := some 0 }, phrase := "parágrafo único do art. 6º" },
  { citing := { art := BrLaw.Norms.Lei9249_1995.art9, path := "par7", idx := some 8 }, target := { art := BrLaw.Norms.Lei6404_1976.art202, path := "", idx := none }, phrase := "art. 202" },
  { citing := { art := BrLaw.Norms.Lei9249_1995.art9, path := "par8/incII", idx := some 11 }, target := { art := BrLaw.Norms.Lei6404_1976.art13, path := "par2", idx := some 1 }, phrase := "§ 2º do art. 13" },
  { citing := { art := BrLaw.Norms.Lei9249_1995.art9, path := "par8/incII", idx := some 11 }, target := { art := BrLaw.Norms.Lei6404_1976.art14, path := "paru", idx := some 0 }, phrase := "parágrafo único do art. 14" },
  { citing := { art := BrLaw.Norms.Lei9249_1995.art9, path := "par8/incIII", idx := some 12 }, target := { art := BrLaw.Norms.Lei6404_1976.art195_A, path := "", idx := none }, phrase := "art. 195-A" },
  { citing := { art := BrLaw.Norms.Lei9249_1995.art9, path := "par8-A/incII", idx := some 17 }, target := { art := BrLaw.Norms.Lei9249_1995.art9, path := "par8-A/incI", idx := some 16 }, phrase := "inciso I deste parágrafo" },
  { citing := { art := BrLaw.Norms.Lei9249_1995.art9, path := "par8-A/incII/ali_a", idx := some 18 }, target := { art := BrLaw.Norms.Lei9249_1995.art9, path := "par8", idx := some 9 }, phrase := "§ 8º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9249_1995.art9, path := "par8-B", idx := some 20 }, target := { art := BrLaw.Norms.Lei12973_2014.art25, path := "", idx := none }, phrase := "caput do art. 25" },
  { citing := { art := BrLaw.Norms.Lei9249_1995.art9, path := "par8-B", idx := some 20 }, target := { art := BrLaw.Norms.Lei9249_1995.art9, path := "par8-A", idx := some 15 }, phrase := "§ 8º-A deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9249_1995.art9, path := "par12", idx := some 25 }, target := { art := BrLaw.Norms.Lei6404_1976.art15, path := "", idx := none }, phrase := "art. 15" },
  { citing := { art := BrLaw.Norms.Lei9249_1995.art9, path := "par12", idx := some 25 }, target := { art := BrLaw.Norms.Lei9249_1995.art9, path := "par8/incI", idx := some 10 }, phrase := "inciso I do § 8º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9249_1995.art10, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9250_1995.art6_A, path := "", idx := none }, phrase := "arts. 6º-A e 16-A" },
  { citing := { art := BrLaw.Norms.Lei9249_1995.art10, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "", idx := none }, phrase := "arts. 6º-A e 16-A" },
  { citing := { art := BrLaw.Norms.Lei9249_1995.art10, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei6404_1976.art15, path := "", idx := none }, phrase := "art. 15" },
  { citing := { art := BrLaw.Norms.Lei9249_1995.art10, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei6404_1976.art15, path := "", idx := none }, phrase := "art. 15" },
  { citing := { art := BrLaw.Norms.Lei9249_1995.art10_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9249_1995.art10, path := "par4", idx := some 3 }, phrase := "§ 4º do art. 10" },
  { citing := { art := BrLaw.Norms.Lei9249_1995.art10_A, path := "par1/incI", idx := some 1 }, target := { art := BrLaw.Norms.Lei9250_1995.art16_B, path := "", idx := none }, phrase := "art. 16-B" },
  { citing := { art := BrLaw.Norms.Lei9249_1995.art10_A, path := "par1/incII", idx := some 2 }, target := { art := BrLaw.Norms.Lei9250_1995.art16_B, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 16-B" },
  { citing := { art := BrLaw.Norms.Lei9249_1995.art13, path := "par2/incII", idx := some 11 }, target := { art := BrLaw.Norms.CF88.art213, path := "", idx := none }, phrase := "art. 213" },
  { citing := { art := BrLaw.Norms.Lei9249_1995.art13, path := "par3", idx := some 16 }, target := { art := BrLaw.Norms.Lei5172_1966.art106, path := "incI", idx := some 0 }, phrase := "inciso I do caput do art. 106" },
  { citing := { art := BrLaw.Norms.Lei9249_1995.art16, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9249_1995.art15, path := "", idx := none }, phrase := "art. 15" },
  { citing := { art := BrLaw.Norms.Lei9249_1995.art19, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei8212_1991.art22, path := "par1", idx := some 7 }, phrase := "§ 1º do art. 22" },
  { citing := { art := BrLaw.Norms.Lei9249_1995.art20, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9430_1996.art2, path := "", idx := none }, phrase := "arts. 2º, 25 e 27" },
  { citing := { art := BrLaw.Norms.Lei9249_1995.art20, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9430_1996.art25, path := "", idx := none }, phrase := "arts. 2º, 25 e 27" },
  { citing := { art := BrLaw.Norms.Lei9249_1995.art20, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9430_1996.art27, path := "", idx := none }, phrase := "arts. 2º, 25 e 27" },
  { citing := { art := BrLaw.Norms.Lei9249_1995.art20, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei9249_1995.art15, path := "par1/incIII", idx := some 5 }, phrase := "inciso III do § 1º do art. 15" },
  { citing := { art := BrLaw.Norms.Lei9249_1995.art20, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei9249_1995.art15, path := "par1/incIV", idx := some 11 }, phrase := "inciso IV do § 1º do art. 15" },
  { citing := { art := BrLaw.Norms.Lei9249_1995.art20, path := "par2", idx := some 4 }, target := { art := BrLaw.Norms.Lei9249_1995.art15, path := "par4", idx := some 14 }, phrase := "§ 4º do art. 15" },
  { citing := { art := BrLaw.Norms.Lei9249_1995.art24, path := "par6/incI", idx := some 6 }, target := { art := BrLaw.Norms.Lei9249_1995.art24, path := "par4", idx := some 3 }, phrase := "§§ 4º e 5º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9249_1995.art24, path := "par6/incI", idx := some 6 }, target := { art := BrLaw.Norms.Lei9249_1995.art24, path := "par5", idx := some 4 }, phrase := "§§ 4º e 5º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9249_1995.art24, path := "par6/incII", idx := some 7 }, target := { art := BrLaw.Norms.Lei9249_1995.art24, path := "par5", idx := some 4 }, phrase := "§ 5º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9249_1995.art25, path := "par2/incIV", idx := some 7 }, target := { art := BrLaw.Norms.Lei5172_1966.art173, path := "", idx := none }, phrase := "art. 173" },
  { citing := { art := BrLaw.Norms.Lei9249_1995.art34, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei9249_1995.art34, path := "par3", idx := some 2 }, phrase := "§ 3º deste artigo" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei9249_1995Refs
