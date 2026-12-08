import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.Lei10826_2003

/-! Cross-references from Lei 10.826/2003, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei10826_2003Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei10826_2003.art4, path := "par7", idx := some 9 }, target := { art := BrLaw.Norms.Lei10826_2003.art4, path := "incI", idx := some 0 }, phrase := "incisos I, II e III deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art4, path := "par7", idx := some 9 }, target := { art := BrLaw.Norms.Lei10826_2003.art4, path := "incII", idx := some 1 }, phrase := "incisos I, II e III deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art4, path := "par7", idx := some 9 }, target := { art := BrLaw.Norms.Lei10826_2003.art4, path := "incIII", idx := some 2 }, phrase := "incisos I, II e III deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art4, path := "par8", idx := some 10 }, target := { art := BrLaw.Norms.Lei10826_2003.art4, path := "incIII", idx := some 2 }, phrase := "inciso III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art5, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei10826_2003.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art5, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei10826_2003.art32, path := "", idx := none }, phrase := "art. 32" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art5, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei10826_2003.art4, path := "", idx := none }, phrase := "caput do art. 4º" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art5, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei10826_2003.art5, path := "par3", idx := some 2 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art6, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.CF88.art144, path := "", idx := none }, phrase := "caput do art. 144" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art6, path := "incVI", idx := some 5 }, target := { art := BrLaw.Norms.CF88.art27, path := "par3", idx := some 2 }, phrase := "art. 27, § 3º" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art6, path := "incVI", idx := some 5 }, target := { art := BrLaw.Norms.CF88.art51, path := "incIV", idx := some 3 }, phrase := "art. 51, inciso IV" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art6, path := "incVI", idx := some 5 }, target := { art := BrLaw.Norms.CF88.art52, path := "incXIII", idx := some 18 }, phrase := "art. 52, inciso XIII" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art6, path := "incXI", idx := some 10 }, target := { art := BrLaw.Norms.CF88.art92, path := "", idx := none }, phrase := "art. 92" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art6, path := "par1", idx := some 11 }, target := { art := BrLaw.Norms.Lei10826_2003.art6, path := "incI", idx := some 0 }, phrase := "incisos I, II, III, V e VI do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art6, path := "par1", idx := some 11 }, target := { art := BrLaw.Norms.Lei10826_2003.art6, path := "incII", idx := some 1 }, phrase := "incisos I, II, III, V e VI do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art6, path := "par1", idx := some 11 }, target := { art := BrLaw.Norms.Lei10826_2003.art6, path := "incIII", idx := some 2 }, phrase := "incisos I, II, III, V e VI do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art6, path := "par1", idx := some 11 }, target := { art := BrLaw.Norms.Lei10826_2003.art6, path := "incV", idx := some 4 }, phrase := "incisos I, II, III, V e VI do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art6, path := "par1", idx := some 11 }, target := { art := BrLaw.Norms.Lei10826_2003.art6, path := "incVI", idx := some 5 }, phrase := "incisos I, II, III, V e VI do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art6, path := "par2", idx := some 18 }, target := { art := BrLaw.Norms.Lei10826_2003.art4, path := "incIII", idx := some 2 }, phrase := "inciso III do caput do art. 4º" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art6, path := "par2", idx := some 18 }, target := { art := BrLaw.Norms.Lei10826_2003.art6, path := "incV", idx := some 4 }, phrase := "incisos V, VI, VII e X do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art6, path := "par2", idx := some 18 }, target := { art := BrLaw.Norms.Lei10826_2003.art6, path := "incVI", idx := some 5 }, phrase := "incisos V, VI, VII e X do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art6, path := "par2", idx := some 18 }, target := { art := BrLaw.Norms.Lei10826_2003.art6, path := "incVII", idx := some 6 }, phrase := "incisos V, VI, VII e X do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art6, path := "par2", idx := some 18 }, target := { art := BrLaw.Norms.Lei10826_2003.art6, path := "incX", idx := some 9 }, phrase := "incisos V, VI, VII e X do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art6, path := "par4", idx := some 20 }, target := { art := BrLaw.Norms.Lei10826_2003.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art7, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei10826_2003.art13, path := "paru", idx := some 0 }, phrase := "parágrafo único do art. 13" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art7, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei10826_2003.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art7_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10826_2003.art6, path := "incXI", idx := some 10 }, phrase := "inciso XI do art. 6º" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art7_A, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei10826_2003.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art10, path := "par1/incII", idx := some 2 }, target := { art := BrLaw.Norms.Lei10826_2003.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art11, path := "par2", idx := some 7 }, target := { art := BrLaw.Norms.Lei10826_2003.art6, path := "par5", idx := some 21 }, phrase := "§ 5º do art. 6º" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art11_A, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei10826_2003.art11_A, path := "par1", idx := some 0 }, phrase := "§§ 1º e 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art11_A, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei10826_2003.art11_A, path := "par2", idx := some 1 }, phrase := "§§ 1º e 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art16, path := "par2", idx := some 7 }, target := { art := BrLaw.Norms.Lei10826_2003.art16, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art19, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10826_2003.art17, path := "", idx := none }, phrase := "arts. 17 e 18" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art19, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10826_2003.art18, path := "", idx := none }, phrase := "arts. 17 e 18" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art20, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10826_2003.art14, path := "", idx := none }, phrase := "arts. 14, 15, 16, 17 e 18" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art20, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10826_2003.art15, path := "", idx := none }, phrase := "arts. 14, 15, 16, 17 e 18" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art20, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10826_2003.art16, path := "", idx := none }, phrase := "arts. 14, 15, 16, 17 e 18" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art20, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10826_2003.art17, path := "", idx := none }, phrase := "arts. 14, 15, 16, 17 e 18" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art20, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10826_2003.art18, path := "", idx := none }, phrase := "arts. 14, 15, 16, 17 e 18" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art20, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei10826_2003.art6, path := "", idx := none }, phrase := "arts. 6º, 7º e 8º" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art20, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei10826_2003.art7, path := "", idx := none }, phrase := "arts. 6º, 7º e 8º" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art20, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei10826_2003.art8, path := "", idx := none }, phrase := "arts. 6º, 7º e 8º" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art21_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10826_2003.art12, path := "", idx := none }, phrase := "arts. 12, 14 e 16" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art21_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10826_2003.art14, path := "", idx := none }, phrase := "arts. 12, 14 e 16" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art21_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10826_2003.art16, path := "", idx := none }, phrase := "arts. 12, 14 e 16" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art23, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei10826_2003.art6, path := "", idx := none }, phrase := "art. 6º" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art23, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei10826_2003.art6, path := "", idx := none }, phrase := "art. 6º" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art23, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei10826_2003.art6, path := "incIII", idx := some 2 }, phrase := "inciso III do caput do art. 6º" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art24, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10826_2003.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art28, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10826_2003.art6, path := "", idx := none }, phrase := "caput do art. 6º" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art29, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei10826_2003.art4, path := "", idx := none }, phrase := "arts. 4º, 6º e 10" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art29, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei10826_2003.art6, path := "", idx := none }, phrase := "arts. 4º, 6º e 10" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art29, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei10826_2003.art10, path := "", idx := none }, phrase := "arts. 4º, 6º e 10" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art30, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10826_2003.art4, path := "", idx := none }, phrase := "caput do art. 4º" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art30, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei10826_2003.art5, path := "par4", idx := some 3 }, phrase := "§ 4º do art. 5º" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art34, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art5, path := "incVI", idx := some 5 }, phrase := "inciso VI do art. 5º" },
  { citing := { art := BrLaw.Norms.Lei10826_2003.art35, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10826_2003.art6, path := "", idx := none }, phrase := "art. 6º" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei10826_2003Refs
