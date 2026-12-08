import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.Lei10522_2002
import BrLaw.Norms.Lei11096_2005
import BrLaw.Norms.Lei8112_1990
import BrLaw.Norms.Lei9394_1996
import BrLaw.Norms.Lei9430_1996

/-! Cross-references from Lei 11.096/2005, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei11096_2005Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei11096_2005.art1, path := "par5", idx := some 4 }, target := { art := BrLaw.Norms.Lei11096_2005.art1, path := "par1", idx := some 0 }, phrase := "§§ 1º e 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art1, path := "par5", idx := some 4 }, target := { art := BrLaw.Norms.Lei11096_2005.art1, path := "par2", idx := some 1 }, phrase := "§§ 1º e 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art2, path := "incIII", idx := some 8 }, target := { art := BrLaw.Norms.Lei11096_2005.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art2, path := "par1", idx := some 10 }, target := { art := BrLaw.Norms.Lei11096_2005.art2, path := "incI", idx := some 0 }, phrase := "incisos I e III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art2, path := "par1", idx := some 10 }, target := { art := BrLaw.Norms.Lei11096_2005.art2, path := "incIII", idx := some 8 }, phrase := "incisos I e III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art2, path := "par1/incI", idx := some 11 }, target := { art := BrLaw.Norms.Lei11096_2005.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art2, path := "par3/incI", idx := some 19 }, target := { art := BrLaw.Norms.Lei9394_1996.art49, path := "", idx := none }, phrase := "art. 49" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art2, path := "par3/incII", idx := some 20 }, target := { art := BrLaw.Norms.Lei8112_1990.art99, path := "", idx := none }, phrase := "art. 99" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art3, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11096_2005.art2, path := "par1", idx := some 10 }, phrase := "§ 1º do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art3, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei11096_2005.art3, path := "par2", idx := some 1 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art5, path := "par1-C", idx := some 3 }, target := { art := BrLaw.Norms.Lei11096_2005.art5, path := "par1-B", idx := some 2 }, phrase := "§ 1º-B deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art5, path := "par3", idx := some 5 }, target := { art := BrLaw.Norms.Lei11096_2005.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art5, path := "par5/incII", idx := some 9 }, target := { art := BrLaw.Norms.Lei11096_2005.art5, path := "par5/incI", idx := some 8 }, phrase := "inciso I deste parágrafo" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art5, path := "par6", idx := some 10 }, target := { art := BrLaw.Norms.Lei11096_2005.art5, path := "par5", idx := some 7 }, phrase := "§ 5º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art5, path := "par6", idx := some 10 }, target := { art := BrLaw.Norms.Lei11096_2005.art5, path := "par4", idx := some 6 }, phrase := "§ 4º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art5, path := "par8", idx := some 12 }, target := { art := BrLaw.Norms.Lei11096_2005.art8, path := "", idx := none }, phrase := "art. 8º" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art5, path := "par8", idx := some 12 }, target := { art := BrLaw.Norms.Lei11096_2005.art5, path := "par7", idx := some 11 }, phrase := "§ 7º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art5, path := "par8", idx := some 12 }, target := { art := BrLaw.Norms.Lei11096_2005.art5, path := "par4", idx := some 6 }, phrase := "§ 4º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art6, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11096_2005.art5, path := "par6", idx := some 10 }, phrase := "§ 6º do art. 5º" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art7, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei11096_2005.art5, path := "", idx := none }, phrase := "art. 5º" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art7, path := "par1", idx := some 5 }, target := { art := BrLaw.Norms.Lei11096_2005.art7, path := "incII", idx := some 1 }, phrase := "inciso II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art7, path := "par1-A", idx := some 6 }, target := { art := BrLaw.Norms.Lei11096_2005.art7, path := "par1", idx := some 5 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art7, path := "par1-B", idx := some 7 }, target := { art := BrLaw.Norms.Lei11096_2005.art7, path := "incII/ali_c", idx := some 4 }, phrase := "alínea c do inciso II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art7, path := "par1-C", idx := some 8 }, target := { art := BrLaw.Norms.Lei11096_2005.art7, path := "par1", idx := some 5 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art7, path := "par2", idx := some 9 }, target := { art := BrLaw.Norms.Lei11096_2005.art7, path := "par1", idx := some 5 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art7, path := "par2/incI", idx := some 10 }, target := { art := BrLaw.Norms.Lei11096_2005.art1, path := "", idx := none }, phrase := "arts. 1º e 2º" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art7, path := "par2/incI", idx := some 10 }, target := { art := BrLaw.Norms.Lei11096_2005.art2, path := "", idx := none }, phrase := "arts. 1º e 2º" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art7, path := "par2/incII", idx := some 11 }, target := { art := BrLaw.Norms.Lei11096_2005.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art7, path := "par4", idx := some 13 }, target := { art := BrLaw.Norms.Lei11096_2005.art5, path := "", idx := none }, phrase := "art. 5º" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art7, path := "par5", idx := some 14 }, target := { art := BrLaw.Norms.Lei11096_2005.art7, path := "par4", idx := some 13 }, phrase := "§ 4º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art8, path := "par1", idx := some 4 }, target := { art := BrLaw.Norms.Lei11096_2005.art8, path := "incI", idx := some 0 }, phrase := "incisos I e II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art8, path := "par1", idx := some 4 }, target := { art := BrLaw.Norms.Lei11096_2005.art8, path := "incII", idx := some 1 }, phrase := "incisos I e II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art8, path := "par1", idx := some 4 }, target := { art := BrLaw.Norms.Lei11096_2005.art8, path := "incIII", idx := some 2 }, phrase := "incisos III e IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art8, path := "par1", idx := some 4 }, target := { art := BrLaw.Norms.Lei11096_2005.art8, path := "incIV", idx := some 3 }, phrase := "incisos III e IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art9, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei11096_2005.art5, path := "", idx := none }, phrase := "art. 5º" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art9, path := "par2", idx := some 4 }, target := { art := BrLaw.Norms.Lei11096_2005.art8, path := "", idx := none }, phrase := "art. 8º" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art9, path := "par2", idx := some 4 }, target := { art := BrLaw.Norms.Lei9430_1996.art32, path := "", idx := none }, phrase := "arts. 32 e 44" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art9, path := "par2", idx := some 4 }, target := { art := BrLaw.Norms.Lei9430_1996.art44, path := "", idx := none }, phrase := "arts. 32 e 44" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art9, path := "par2", idx := some 4 }, target := { art := BrLaw.Norms.Lei11096_2005.art9, path := "incII", idx := some 2 }, phrase := "inciso II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art9, path := "par4", idx := some 6 }, target := { art := BrLaw.Norms.Lei11096_2005.art9, path := "incII", idx := some 2 }, phrase := "inciso II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art10, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11096_2005.art1, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art10_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11096_2005.art7, path := "par3", idx := some 12 }, phrase := "§ 3º do art. 7º" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art11_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11096_2005.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art11_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11096_2005.art7, path := "", idx := none }, phrase := "art. 7º" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art11_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11096_2005.art5, path := "", idx := none }, phrase := "arts. 3º, 5º, 7º e 10-A" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art11_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11096_2005.art10_A, path := "", idx := none }, phrase := "arts. 3º, 5º, 7º e 10-A" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art12, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11096_2005.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art13, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art195, path := "par7", idx := some 14 }, phrase := "§ 7º do art. 195" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art14, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11096_2005.art5, path := "", idx := none }, phrase := "art. 5º" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art15, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10522_2002.art6, path := "", idx := none }, phrase := "art. 6º" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art16, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11096_2005.art5, path := "", idx := none }, phrase := "art. 5º" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art16, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11096_2005.art9, path := "", idx := none }, phrase := "art. 9º" },
  { citing := { art := BrLaw.Norms.Lei11096_2005.art19, path := "", idx := none }, target := { art := BrLaw.Norms.Lei11096_2005.art5, path := "", idx := none }, phrase := "caput do art. 5º" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei11096_2005Refs
