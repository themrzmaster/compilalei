import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.Lei9394_1996

/-! Cross-references from LDB — Educação (9.394/1996), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei9394_1996Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei9394_1996.art4, path := "paru", idx := some 16 }, target := { art := BrLaw.Norms.Lei9394_1996.art4, path := "incXII", idx := some 14 }, phrase := "inciso XII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art5, path := "par3", idx := some 7 }, target := { art := BrLaw.Norms.CF88.art208, path := "par2", idx := some 8 }, phrase := "§ 2º do art. 208" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art5_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9394_1996.art5, path := "", idx := none }, phrase := "art. 5º" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art7, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.CF88.art213, path := "", idx := none }, phrase := "art. 213" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art7_A, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art5, path := "incVIII", idx := some 7 }, phrase := "inciso VIII do caput do art. 5º" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art7_A, path := "par4", idx := some 5 }, target := { art := BrLaw.Norms.Lei9394_1996.art83, path := "", idx := none }, phrase := "art. 83" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art10, path := "incVI", idx := some 5 }, target := { art := BrLaw.Norms.Lei9394_1996.art38, path := "", idx := none }, phrase := "art. 38" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art10, path := "incVIII", idx := some 7 }, target := { art := BrLaw.Norms.Lei9394_1996.art14, path := "", idx := none }, phrase := "art. 14" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art10, path := "incIX", idx := some 8 }, target := { art := BrLaw.Norms.Lei9394_1996.art11, path := "incVI", idx := some 5 }, phrase := "inciso VI do caput do art. 11" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art11, path := "incVII", idx := some 6 }, target := { art := BrLaw.Norms.Lei9394_1996.art14, path := "", idx := none }, phrase := "art. 14" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art12, path := "incXII", idx := some 13 }, target := { art := BrLaw.Norms.Lei9394_1996.art14, path := "", idx := none }, phrase := "art. 14" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art19, path := "par1", idx := some 3 }, target := { art := BrLaw.Norms.Lei9394_1996.art19, path := "incII", idx := some 1 }, phrase := "incisos II e III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art19, path := "par1", idx := some 3 }, target := { art := BrLaw.Norms.Lei9394_1996.art19, path := "incIII", idx := some 2 }, phrase := "incisos II e III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art19, path := "par2", idx := some 4 }, target := { art := BrLaw.Norms.Lei9394_1996.art19, path := "incII", idx := some 1 }, phrase := "incisos II e III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art19, path := "par2", idx := some 4 }, target := { art := BrLaw.Norms.Lei9394_1996.art19, path := "incIII", idx := some 2 }, phrase := "incisos II e III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art24, path := "par1", idx := some 15 }, target := { art := BrLaw.Norms.Lei9394_1996.art24, path := "incI", idx := some 0 }, phrase := "inciso I do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art24, path := "par2", idx := some 16 }, target := { art := BrLaw.Norms.Lei9394_1996.art4, path := "incVI", idx := some 8 }, phrase := "inciso VI do art. 4º" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art26, path := "par6", idx := some 11 }, target := { art := BrLaw.Norms.Lei9394_1996.art26, path := "par2", idx := some 1 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art26, path := "par9-B", idx := some 16 }, target := { art := BrLaw.Norms.Lei9394_1996.art26, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art35_C, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9394_1996.art26, path := "", idx := none }, phrase := "caput do art. 26" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art35_C, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei9394_1996.art36, path := "incV", idx := some 4 }, phrase := "inciso V do caput do art. 36" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art36, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9394_1996.art26, path := "", idx := none }, phrase := "caput do art. 26" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art36, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei9394_1996.art42_A, path := "par3", idx := some 2 }, phrase := "§ 3º do art. 42-A" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art36, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei9394_1996.art36_A, path := "", idx := none }, phrase := "arts. 36-A, 36-B, 36-C e 36-D" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art36, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei9394_1996.art36_B, path := "", idx := none }, phrase := "arts. 36-A, 36-B, 36-C e 36-D" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art36, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei9394_1996.art36_C, path := "", idx := none }, phrase := "arts. 36-A, 36-B, 36-C e 36-D" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art36, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei9394_1996.art36_D, path := "", idx := none }, phrase := "arts. 36-A, 36-B, 36-C e 36-D" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art36, path := "par1-A", idx := some 9 }, target := { art := BrLaw.Norms.Lei9394_1996.art36, path := "incV", idx := some 4 }, phrase := "inciso V do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art36, path := "par2-A", idx := some 11 }, target := { art := BrLaw.Norms.Lei9394_1996.art36, path := "incI", idx := some 0 }, phrase := "incisos I, II, III e IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art36, path := "par2-A", idx := some 11 }, target := { art := BrLaw.Norms.Lei9394_1996.art36, path := "incII", idx := some 1 }, phrase := "incisos I, II, III e IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art36, path := "par2-A", idx := some 11 }, target := { art := BrLaw.Norms.Lei9394_1996.art36, path := "incIII", idx := some 2 }, phrase := "incisos I, II, III e IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art36, path := "par2-A", idx := some 11 }, target := { art := BrLaw.Norms.Lei9394_1996.art36, path := "incIV", idx := some 3 }, phrase := "incisos I, II, III e IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art36, path := "par2-B", idx := some 12 }, target := { art := BrLaw.Norms.Lei9394_1996.art36, path := "incI", idx := some 0 }, phrase := "incisos I, II, III e IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art36, path := "par2-B", idx := some 12 }, target := { art := BrLaw.Norms.Lei9394_1996.art36, path := "incII", idx := some 1 }, phrase := "incisos I, II, III e IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art36, path := "par2-B", idx := some 12 }, target := { art := BrLaw.Norms.Lei9394_1996.art36, path := "incIII", idx := some 2 }, phrase := "incisos I, II, III e IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art36, path := "par2-B", idx := some 12 }, target := { art := BrLaw.Norms.Lei9394_1996.art36, path := "incIV", idx := some 3 }, phrase := "incisos I, II, III e IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art36, path := "par2-C", idx := some 13 }, target := { art := BrLaw.Norms.Lei9394_1996.art35_D, path := "", idx := none }, phrase := "caput do art. 35-D" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art36, path := "par2-C", idx := some 13 }, target := { art := BrLaw.Norms.Lei9394_1996.art36, path := "par2-B", idx := some 12 }, phrase := "§ 2º-B deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art36_B, path := "par2", idx := some 6 }, target := { art := BrLaw.Norms.Lei9394_1996.art36_B, path := "incI", idx := some 0 }, phrase := "incisos I e II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art36_B, path := "par2", idx := some 6 }, target := { art := BrLaw.Norms.Lei9394_1996.art36_B, path := "incII", idx := some 1 }, phrase := "incisos I e II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art36_C, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9394_1996.art36_B, path := "incI", idx := some 0 }, phrase := "inciso I do caput do art. 36-B" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art42_A, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei9394_1996.art42_A, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art42_A, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei9394_1996.art42_A, path := "par3", idx := some 2 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art42_B, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9394_1996.art9, path := "incVII-A", idx := some 8 }, phrase := "inciso VII-A do caput do art. 9º" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art44, path := "par1", idx := some 4 }, target := { art := BrLaw.Norms.Lei9394_1996.art44, path := "incII", idx := some 1 }, phrase := "inciso II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art46, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei9394_1996.art46, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art46, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei9394_1996.art46, path := "par1", idx := some 0 }, phrase := "§§ 1º e 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art46, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei9394_1996.art46, path := "par3", idx := some 2 }, phrase := "§§ 1º e 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art58, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei9394_1996.art4, path := "incIII", idx := some 5 }, phrase := "inciso III do art. 4º" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art58, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei9394_1996.art60, path := "paru", idx := some 0 }, phrase := "parágrafo único do art. 60" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art60_B, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9394_1996.art59, path := "", idx := none }, phrase := "art. 59" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art61, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei9394_1996.art36, path := "incV", idx := some 4 }, phrase := "inciso V do caput do art. 36" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art62_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9394_1996.art61, path := "incIII", idx := some 2 }, phrase := "inciso III do art. 61" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art67, path := "par2", idx := some 7 }, target := { art := BrLaw.Norms.CF88.art40, path := "par5", idx := some 10 }, phrase := "§ 5º do art. 40" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art67, path := "par2", idx := some 7 }, target := { art := BrLaw.Norms.CF88.art201, path := "par8", idx := some 16 }, phrase := "§ 8º do art. 201" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art72, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.CF88.art165, path := "par3", idx := some 5 }, phrase := "§ 3º do art. 165" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art73, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art212, path := "", idx := none }, phrase := "art. 212" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art73, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.adct_art60, path := "", idx := none }, phrase := "art. 60" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art75, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei9394_1996.art10, path := "incVI", idx := some 5 }, phrase := "inciso VI do art. 10" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art75, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei9394_1996.art11, path := "incV", idx := some 4 }, phrase := "inciso V do art. 11" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art81_A, path := "par2", idx := some 4 }, target := { art := BrLaw.Norms.Lei9394_1996.art81_A, path := "incI", idx := some 0 }, phrase := "incisos I, II e III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art81_A, path := "par2", idx := some 4 }, target := { art := BrLaw.Norms.Lei9394_1996.art81_A, path := "incII", idx := some 1 }, phrase := "incisos I, II e III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art87, path := "par6", idx := some 12 }, target := { art := BrLaw.Norms.CF88.art212, path := "", idx := none }, phrase := "art. 212" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art88, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei9394_1996.art52, path := "", idx := none }, phrase := "art. 52" },
  { citing := { art := BrLaw.Norms.Lei9394_1996.art90_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9394_1996.art14, path := "", idx := none }, phrase := "art. 14" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei9394_1996Refs
