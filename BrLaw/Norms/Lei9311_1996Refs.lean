import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.Lei8212_1991
import BrLaw.Norms.Lei9311_1996
import BrLaw.Norms.Lei9430_1996

/-! Cross-references from Lei 9.311/1996, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei9311_1996Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei9311_1996.art1, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei9311_1996.art2, path := "", idx := none }, phrase := "art. 2°" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art3, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.CF88.art195, path := "par7", idx := some 14 }, phrase := "§ 7° do art. 195" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art4, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei9311_1996.art2, path := "", idx := none }, phrase := "art. 2°" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art4, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei9311_1996.art2, path := "incIII", idx := some 2 }, phrase := "inciso III do art. 2°" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art4, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei9311_1996.art2, path := "incIV", idx := some 3 }, phrase := "inciso IV do art. 2°" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art4, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei9311_1996.art2, path := "incV", idx := some 4 }, phrase := "inciso V do art. 2°" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art4, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei9311_1996.art2, path := "incVI", idx := some 5 }, phrase := "inciso VI do art. 2°" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art5, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei9311_1996.art2, path := "", idx := none }, phrase := "art. 2°" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art5, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei9311_1996.art2, path := "incV", idx := some 4 }, phrase := "inciso V do art. 2°" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art5, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei9311_1996.art2, path := "incVI", idx := some 5 }, phrase := "inciso VI do art. 2°" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art5, path := "par1", idx := some 3 }, target := { art := BrLaw.Norms.Lei9311_1996.art2, path := "incI", idx := some 0 }, phrase := "inciso I do art. 2°" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art5, path := "par1", idx := some 3 }, target := { art := BrLaw.Norms.Lei9311_1996.art7, path := "", idx := none }, phrase := "art. 7°" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art6, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei9311_1996.art2, path := "", idx := none }, phrase := "art. 2°" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art6, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei9311_1996.art2, path := "incIII", idx := some 2 }, phrase := "inciso III do art. 2°" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art6, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei9311_1996.art2, path := "incV", idx := some 4 }, phrase := "inciso V do art. 2°" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art6, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei9311_1996.art2, path := "incVI", idx := some 5 }, phrase := "inciso VI do art. 2°" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art6, path := "paru", idx := some 4 }, target := { art := BrLaw.Norms.Lei9311_1996.art2, path := "incIV", idx := some 3 }, phrase := "inciso IV do art. 2°" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei9311_1996.art2, path := "incII", idx := some 1 }, phrase := "inciso II do art. 2°" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei9311_1996.art2, path := "incIV", idx := some 3 }, phrase := "inciso IV do art. 2°" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei9311_1996.art8, path := "par3", idx := some 17 }, phrase := "§ 3° deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei9311_1996.art8, path := "par3", idx := some 17 }, phrase := "§ 3° deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei9311_1996.art2, path := "incI", idx := some 0 }, phrase := "inciso I do art. 2°" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "incVI", idx := some 5 }, target := { art := BrLaw.Norms.Lei9311_1996.art2, path := "incV", idx := some 4 }, phrase := "inciso V do art. 2°" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "par1", idx := some 15 }, target := { art := BrLaw.Norms.Lei9311_1996.art8, path := "incI", idx := some 0 }, phrase := "incisos I, II, VI, VII, X, XI, XII e XIII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "par1", idx := some 15 }, target := { art := BrLaw.Norms.Lei9311_1996.art8, path := "incII", idx := some 1 }, phrase := "incisos I, II, VI, VII, X, XI, XII e XIII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "par1", idx := some 15 }, target := { art := BrLaw.Norms.Lei9311_1996.art8, path := "incVI", idx := some 5 }, phrase := "incisos I, II, VI, VII, X, XI, XII e XIII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "par1", idx := some 15 }, target := { art := BrLaw.Norms.Lei9311_1996.art8, path := "incVII", idx := some 6 }, phrase := "incisos I, II, VI, VII, X, XI, XII e XIII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "par1", idx := some 15 }, target := { art := BrLaw.Norms.Lei9311_1996.art8, path := "incX", idx := some 11 }, phrase := "incisos I, II, VI, VII, X, XI, XII e XIII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "par1", idx := some 15 }, target := { art := BrLaw.Norms.Lei9311_1996.art8, path := "incXI", idx := some 12 }, phrase := "incisos I, II, VI, VII, X, XI, XII e XIII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "par1", idx := some 15 }, target := { art := BrLaw.Norms.Lei9311_1996.art8, path := "incXII", idx := some 13 }, phrase := "incisos I, II, VI, VII, X, XI, XII e XIII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "par1", idx := some 15 }, target := { art := BrLaw.Norms.Lei9311_1996.art8, path := "incXIII", idx := some 14 }, phrase := "incisos I, II, VI, VII, X, XI, XII e XIII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "par2", idx := some 16 }, target := { art := BrLaw.Norms.Lei9311_1996.art8, path := "incI", idx := some 0 }, phrase := "incisos I, II e VI deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "par2", idx := some 16 }, target := { art := BrLaw.Norms.Lei9311_1996.art8, path := "incII", idx := some 1 }, phrase := "incisos I, II e VI deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "par2", idx := some 16 }, target := { art := BrLaw.Norms.Lei9311_1996.art8, path := "incVI", idx := some 5 }, phrase := "incisos I, II e VI deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "par3", idx := some 17 }, target := { art := BrLaw.Norms.Lei9311_1996.art8, path := "incIII", idx := some 2 }, phrase := "incisos III e IV deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "par3", idx := some 17 }, target := { art := BrLaw.Norms.Lei9311_1996.art8, path := "incIV", idx := some 3 }, phrase := "incisos III e IV deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "par4", idx := some 18 }, target := { art := BrLaw.Norms.Lei9311_1996.art8, path := "incI", idx := some 0 }, phrase := "incisos I e II deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "par4", idx := some 18 }, target := { art := BrLaw.Norms.Lei9311_1996.art8, path := "incII", idx := some 1 }, phrase := "incisos I e II deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "par6", idx := some 20 }, target := { art := BrLaw.Norms.Lei9311_1996.art8, path := "incV", idx := some 4 }, phrase := "inciso V deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "par7", idx := some 21 }, target := { art := BrLaw.Norms.Lei9311_1996.art8, path := "incVII", idx := some 6 }, phrase := "inciso VII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "par8", idx := some 22 }, target := { art := BrLaw.Norms.Lei9311_1996.art8, path := "incVII", idx := some 6 }, phrase := "inciso VII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "par9", idx := some 23 }, target := { art := BrLaw.Norms.Lei9311_1996.art8, path := "incVII", idx := some 6 }, phrase := "inciso VII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "par10", idx := some 24 }, target := { art := BrLaw.Norms.Lei9311_1996.art8, path := "incVII", idx := some 6 }, phrase := "inciso VII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "par10/incI", idx := some 25 }, target := { art := BrLaw.Norms.CF88.adct_art85, path := "", idx := none }, phrase := "caput do art. 85" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "par10/incIII", idx := some 27 }, target := { art := BrLaw.Norms.Lei9311_1996.art2, path := "incV", idx := some 4 }, phrase := "inciso V do caput do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "par13", idx := some 30 }, target := { art := BrLaw.Norms.Lei9311_1996.art8, path := "incII", idx := some 1 }, phrase := "inciso II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "par13", idx := some 30 }, target := { art := BrLaw.Norms.Lei9311_1996.art8, path := "incVII", idx := some 6 }, phrase := "inciso VII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "par14", idx := some 31 }, target := { art := BrLaw.Norms.Lei9311_1996.art2, path := "incV", idx := some 4 }, phrase := "inciso V do caput do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art8, path := "par15", idx := some 32 }, target := { art := BrLaw.Norms.Lei9311_1996.art8, path := "incVII", idx := some 6 }, phrase := "inciso VII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art9, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9311_1996.art7, path := "", idx := none }, phrase := "art. 7°" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art10, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9311_1996.art10, path := "paru", idx := some 0 }, phrase := "parágrafo único deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art11, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei9430_1996.art42, path := "", idx := none }, phrase := "art. 42" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art14, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9430_1996.art44, path := "", idx := none }, phrase := "arts. 44, 47 e 61" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art14, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9430_1996.art47, path := "", idx := none }, phrase := "arts. 44, 47 e 61" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art14, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9430_1996.art61, path := "", idx := none }, phrase := "arts. 44, 47 e 61" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art16, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.CF88.adct_art85, path := "", idx := none }, phrase := "caput do art. 85" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art16, path := "par1", idx := some 4 }, target := { art := BrLaw.Norms.Lei9311_1996.art16, path := "incIII", idx := some 2 }, phrase := "inciso III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art16, path := "par2", idx := some 5 }, target := { art := BrLaw.Norms.Lei9311_1996.art16, path := "par1", idx := some 4 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art16, path := "par5", idx := some 8 }, target := { art := BrLaw.Norms.Lei9311_1996.art16, path := "incII", idx := some 1 }, phrase := "incisos II, III e IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art16, path := "par5", idx := some 8 }, target := { art := BrLaw.Norms.Lei9311_1996.art16, path := "incIII", idx := some 2 }, phrase := "incisos II, III e IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art16, path := "par5", idx := some 8 }, target := { art := BrLaw.Norms.Lei9311_1996.art16, path := "incIV", idx := some 3 }, phrase := "incisos II, III e IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art16, path := "par6", idx := some 9 }, target := { art := BrLaw.Norms.Lei9311_1996.art8, path := "incXI", idx := some 12 }, phrase := "inciso XI do art. 8º" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art16, path := "par6", idx := some 9 }, target := { art := BrLaw.Norms.Lei9311_1996.art16, path := "incII", idx := some 1 }, phrase := "inciso II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art17, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9311_1996.art20, path := "", idx := none }, phrase := "art. 20" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art17, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei8212_1991.art20, path := "", idx := none }, phrase := "art. 20" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art17, path := "par1", idx := some 4 }, target := { art := BrLaw.Norms.Lei9311_1996.art17, path := "incII", idx := some 1 }, phrase := "incisos II e III deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art17, path := "par1", idx := some 4 }, target := { art := BrLaw.Norms.Lei9311_1996.art17, path := "incIII", idx := some 2 }, phrase := "incisos II e III deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art17, path := "par3", idx := some 6 }, target := { art := BrLaw.Norms.Lei9311_1996.art17, path := "incII", idx := some 1 }, phrase := "incisos II e III deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art17, path := "par3", idx := some 6 }, target := { art := BrLaw.Norms.Lei9311_1996.art17, path := "incIII", idx := some 2 }, phrase := "incisos II e III deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9311_1996.art18, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art159, path := "", idx := none }, phrase := "art. 159" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei9311_1996Refs
