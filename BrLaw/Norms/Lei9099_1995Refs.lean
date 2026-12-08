import BrLaw.Kernel.Basic
import BrLaw.Norms.DL2848_1940
import BrLaw.Norms.Lei9099_1995

/-! Cross-references from Juizados Especiais (9.099/1995), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei9099_1995Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei9099_1995.art3, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei9099_1995.art3, path := "incI", idx := some 0 }, phrase := "inciso I deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9099_1995.art3, path := "par1/incII", idx := some 6 }, target := { art := BrLaw.Norms.Lei9099_1995.art8, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 8º" },
  { citing := { art := BrLaw.Norms.Lei9099_1995.art4, path := "paru", idx := some 3 }, target := { art := BrLaw.Norms.Lei9099_1995.art4, path := "incI", idx := some 0 }, phrase := "inciso I deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9099_1995.art13, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9099_1995.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei9099_1995.art15, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9099_1995.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei9099_1995.art21, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9099_1995.art3, path := "par3", idx := some 8 }, phrase := "§ 3º do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei9099_1995.art25, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9099_1995.art5, path := "", idx := none }, phrase := "arts. 5º e 6º" },
  { citing := { art := BrLaw.Norms.Lei9099_1995.art25, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9099_1995.art6, path := "", idx := none }, phrase := "arts. 5º e 6º" },
  { citing := { art := BrLaw.Norms.Lei9099_1995.art31, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9099_1995.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei9099_1995.art44, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9099_1995.art13, path := "par3", idx := some 2 }, phrase := "§ 3º do art. 13" },
  { citing := { art := BrLaw.Norms.Lei9099_1995.art51, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei9099_1995.art8, path := "", idx := none }, phrase := "art. 8º" },
  { citing := { art := BrLaw.Norms.Lei9099_1995.art51, path := "par2", idx := some 7 }, target := { art := BrLaw.Norms.Lei9099_1995.art51, path := "incI", idx := some 0 }, phrase := "inciso I deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9099_1995.art54, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei9099_1995.art42, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 42" },
  { citing := { art := BrLaw.Norms.Lei9099_1995.art58, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9099_1995.art22, path := "", idx := none }, phrase := "arts. 22 e 23" },
  { citing := { art := BrLaw.Norms.Lei9099_1995.art58, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9099_1995.art23, path := "", idx := none }, phrase := "arts. 22 e 23" },
  { citing := { art := BrLaw.Norms.Lei9099_1995.art65, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9099_1995.art62, path := "", idx := none }, phrase := "art. 62" },
  { citing := { art := BrLaw.Norms.Lei9099_1995.art71, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9099_1995.art67, path := "", idx := none }, phrase := "arts. 67 e 68" },
  { citing := { art := BrLaw.Norms.Lei9099_1995.art71, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9099_1995.art68, path := "", idx := none }, phrase := "arts. 67 e 68" },
  { citing := { art := BrLaw.Norms.Lei9099_1995.art76, path := "par5", idx := some 7 }, target := { art := BrLaw.Norms.Lei9099_1995.art82, path := "", idx := none }, phrase := "art. 82" },
  { citing := { art := BrLaw.Norms.Lei9099_1995.art76, path := "par6", idx := some 8 }, target := { art := BrLaw.Norms.Lei9099_1995.art76, path := "par4", idx := some 6 }, phrase := "§ 4º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9099_1995.art77, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9099_1995.art76, path := "", idx := none }, phrase := "art. 76" },
  { citing := { art := BrLaw.Norms.Lei9099_1995.art77, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei9099_1995.art69, path := "", idx := none }, phrase := "art. 69" },
  { citing := { art := BrLaw.Norms.Lei9099_1995.art77, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei9099_1995.art66, path := "paru", idx := some 0 }, phrase := "parágrafo único do art. 66" },
  { citing := { art := BrLaw.Norms.Lei9099_1995.art77, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei9099_1995.art66, path := "paru", idx := some 0 }, phrase := "parágrafo único do art. 66" },
  { citing := { art := BrLaw.Norms.Lei9099_1995.art78, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei9099_1995.art66, path := "", idx := none }, phrase := "arts. 66 e 68" },
  { citing := { art := BrLaw.Norms.Lei9099_1995.art78, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei9099_1995.art68, path := "", idx := none }, phrase := "arts. 66 e 68" },
  { citing := { art := BrLaw.Norms.Lei9099_1995.art78, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei9099_1995.art67, path := "", idx := none }, phrase := "art. 67" },
  { citing := { art := BrLaw.Norms.Lei9099_1995.art78, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei9099_1995.art67, path := "", idx := none }, phrase := "art. 67" },
  { citing := { art := BrLaw.Norms.Lei9099_1995.art79, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9099_1995.art72, path := "", idx := none }, phrase := "arts. 72, 73, 74 e 75" },
  { citing := { art := BrLaw.Norms.Lei9099_1995.art79, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9099_1995.art73, path := "", idx := none }, phrase := "arts. 72, 73, 74 e 75" },
  { citing := { art := BrLaw.Norms.Lei9099_1995.art79, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9099_1995.art74, path := "", idx := none }, phrase := "arts. 72, 73, 74 e 75" },
  { citing := { art := BrLaw.Norms.Lei9099_1995.art79, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9099_1995.art75, path := "", idx := none }, phrase := "arts. 72, 73, 74 e 75" },
  { citing := { art := BrLaw.Norms.Lei9099_1995.art82, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei9099_1995.art65, path := "par3", idx := some 2 }, phrase := "§ 3º do art. 65" },
  { citing := { art := BrLaw.Norms.Lei9099_1995.art87, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9099_1995.art74, path := "", idx := none }, phrase := "arts. 74 e 76" },
  { citing := { art := BrLaw.Norms.Lei9099_1995.art87, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9099_1995.art76, path := "", idx := none }, phrase := "arts. 74 e 76" },
  { citing := { art := BrLaw.Norms.Lei9099_1995.art89, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art77, path := "", idx := none }, phrase := "art. 77" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei9099_1995Refs
