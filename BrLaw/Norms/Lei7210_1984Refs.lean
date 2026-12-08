import BrLaw.Kernel.Basic
import BrLaw.Norms.DL2848_1940
import BrLaw.Norms.Lei11340_2006
import BrLaw.Norms.Lei11343_2006
import BrLaw.Norms.Lei7210_1984

/-! Cross-references from Lei de Execução Penal (7.210/1984), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei7210_1984Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei7210_1984.art41, path := "par2", idx := some 17 }, target := { art := BrLaw.Norms.DL2848_1940.art121_A, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 121-A" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art41_B, path := "", idx := none }, target := { art := BrLaw.Norms.Lei7210_1984.art41_A, path := "par2", idx := some 1 }, phrase := "§ 2º do art. 41-A" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art50, path := "incVI", idx := some 5 }, target := { art := BrLaw.Norms.Lei7210_1984.art39, path := "", idx := none }, phrase := "art. 39" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art50, path := "incIX", idx := some 8 }, target := { art := BrLaw.Norms.Lei11340_2006.art22, path := "", idx := none }, phrase := "caput do art. 22" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art51, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei7210_1984.art39, path := "", idx := none }, phrase := "art. 39" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art52, path := "par5", idx := some 17 }, target := { art := BrLaw.Norms.Lei7210_1984.art52, path := "par3", idx := some 13 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art52, path := "par6", idx := some 18 }, target := { art := BrLaw.Norms.Lei7210_1984.art52, path := "incIII", idx := some 2 }, phrase := "inciso III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art52, path := "par7", idx := some 19 }, target := { art := BrLaw.Norms.Lei7210_1984.art52, path := "incIII", idx := some 2 }, phrase := "inciso III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art53, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei7210_1984.art8, path := "", idx := none }, phrase := "art. 8º" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art54, path := "", idx := none }, target := { art := BrLaw.Norms.Lei7210_1984.art53, path := "", idx := none }, phrase := "art. 53" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art54, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei7210_1984.art54, path := "par2", idx := some 1 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art57, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei7210_1984.art53, path := "", idx := none }, phrase := "art. 53" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art66, path := "incV/ali_h", idx := some 18 }, target := { art := BrLaw.Norms.Lei7210_1984.art86, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 86" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art72, path := "incVII", idx := some 6 }, target := { art := BrLaw.Norms.Lei7210_1984.art112, path := "par3", idx := some 17 }, phrase := "§ 3º do art. 112" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art72, path := "par2", idx := some 8 }, target := { art := BrLaw.Norms.Lei7210_1984.art112, path := "par3", idx := some 17 }, phrase := "§ 3º do art. 112" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art72, path := "par2", idx := some 8 }, target := { art := BrLaw.Norms.Lei7210_1984.art72, path := "incVII", idx := some 6 }, phrase := "inciso VII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art74, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei7210_1984.art72, path := "incVII", idx := some 6 }, phrase := "inciso VII do caput do art. 72" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art78, path := "", idx := none }, target := { art := BrLaw.Norms.Lei7210_1984.art26, path := "", idx := none }, phrase := "art. 26" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art81_B, path := "incI/ali_l", idx := some 12 }, target := { art := BrLaw.Norms.Lei7210_1984.art86, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 86" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art83, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei7210_1984.art83, path := "par2", idx := some 1 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art87, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei7210_1984.art52, path := "", idx := none }, phrase := "art. 52" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art89, path := "", idx := none }, target := { art := BrLaw.Norms.Lei7210_1984.art88, path := "", idx := none }, phrase := "art. 88" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art92, path := "", idx := none }, target := { art := BrLaw.Norms.Lei7210_1984.art88, path := "paru", idx := some 0 }, phrase := "parágrafo único do art. 88" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art99, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art26, path := "", idx := none }, phrase := "art. 26" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art99, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei7210_1984.art88, path := "paru", idx := some 0 }, phrase := "parágrafo único do art. 88" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art101, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art97, path := "", idx := none }, phrase := "art. 97" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art104, path := "", idx := none }, target := { art := BrLaw.Norms.Lei7210_1984.art88, path := "", idx := none }, phrase := "art. 88" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art106, path := "par3", idx := some 8 }, target := { art := BrLaw.Norms.Lei7210_1984.art84, path := "par2", idx := some 4 }, phrase := "§ 2º do art. 84" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art110, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art33, path := "", idx := none }, phrase := "art. 33" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art112, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei7210_1984.art112, path := "incI", idx := some 0 }, phrase := "incisos I e II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art112, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei7210_1984.art112, path := "incII", idx := some 1 }, phrase := "incisos I e II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art112, path := "par4", idx := some 23 }, target := { art := BrLaw.Norms.Lei7210_1984.art112, path := "par3", idx := some 17 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art112, path := "par5", idx := some 24 }, target := { art := BrLaw.Norms.Lei11343_2006.art33, path := "par4", idx := some 7 }, phrase := "§ 4º do art. 33" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art114, path := "paru", idx := some 2 }, target := { art := BrLaw.Norms.Lei7210_1984.art117, path := "", idx := none }, phrase := "art. 117" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art118, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei7210_1984.art111, path := "", idx := none }, phrase := "art. 111" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art119, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art36, path := "par1", idx := some 0 }, phrase := "art. 36, § 1º" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art126, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Lei7210_1984.art126, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art126, path := "par6", idx := some 7 }, target := { art := BrLaw.Norms.Lei7210_1984.art126, path := "par1/incI", idx := some 1 }, phrase := "inciso I do § 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art127, path := "", idx := none }, target := { art := BrLaw.Norms.Lei7210_1984.art57, path := "", idx := none }, phrase := "art. 57" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art130, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art299, path := "", idx := none }, phrase := "art. 299" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art131, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art83, path := "", idx := none }, phrase := "art. 83" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art138, path := "par3", idx := some 5 }, target := { art := BrLaw.Norms.Lei7210_1984.art132, path := "", idx := none }, phrase := "art. 132" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art139, path := "paru", idx := some 2 }, target := { art := BrLaw.Norms.Lei7210_1984.art143, path := "", idx := none }, phrase := "arts. 143 e 144" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art139, path := "paru", idx := some 2 }, target := { art := BrLaw.Norms.Lei7210_1984.art144, path := "", idx := none }, phrase := "arts. 143 e 144" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art140, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art86, path := "", idx := none }, phrase := "arts. 86 e 87" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art140, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art87, path := "", idx := none }, phrase := "arts. 86 e 87" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art144, path := "", idx := none }, target := { art := BrLaw.Norms.Lei7210_1984.art137, path := "incI", idx := some 0 }, phrase := "inciso I do caput do art. 137" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art146_E, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art121_A, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 121-A" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art154, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.DL2848_1940.art47, path := "incI", idx := some 0 }, phrase := "art. 47, inciso I" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art154, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.DL2848_1940.art47, path := "", idx := none }, phrase := "art. 47" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art156, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art77, path := "", idx := none }, phrase := "arts. 77 a 82" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art156, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art78, path := "", idx := none }, phrase := "arts. 77 a 82" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art156, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art79, path := "", idx := none }, phrase := "arts. 77 a 82" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art156, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art80, path := "", idx := none }, phrase := "arts. 77 a 82" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art156, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art81, path := "", idx := none }, phrase := "arts. 77 a 82" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art156, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art82, path := "", idx := none }, phrase := "arts. 77 a 82" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art158, path := "", idx := none }, target := { art := BrLaw.Norms.Lei7210_1984.art160, path := "", idx := none }, phrase := "art. 160" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art158, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.DL2848_1940.art78, path := "par2", idx := some 1 }, phrase := "art. 78, § 2º" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art162, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art81, path := "", idx := none }, phrase := "art. 81" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art166, path := "", idx := none }, target := { art := BrLaw.Norms.Lei7210_1984.art164, path := "", idx := none }, phrase := "art. 164" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art167, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art52, path := "", idx := none }, phrase := "art. 52" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art168, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art50, path := "par1", idx := some 0 }, phrase := "art. 50, § 1º" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art169, path := "", idx := none }, target := { art := BrLaw.Norms.Lei7210_1984.art164, path := "", idx := none }, phrase := "art. 164" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art170, path := "", idx := none }, target := { art := BrLaw.Norms.Lei7210_1984.art168, path := "", idx := none }, phrase := "art. 168" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art174, path := "", idx := none }, target := { art := BrLaw.Norms.Lei7210_1984.art8, path := "", idx := none }, phrase := "arts. 8º e 9º" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art174, path := "", idx := none }, target := { art := BrLaw.Norms.Lei7210_1984.art9, path := "", idx := none }, phrase := "arts. 8º e 9º" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art178, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art97, path := "par3", idx := some 2 }, phrase := "art. 97, § 3º" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art178, path := "", idx := none }, target := { art := BrLaw.Norms.Lei7210_1984.art132, path := "", idx := none }, phrase := "arts. 132 e 133" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art178, path := "", idx := none }, target := { art := BrLaw.Norms.Lei7210_1984.art133, path := "", idx := none }, phrase := "arts. 132 e 133" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art181, path := "", idx := none }, target := { art := BrLaw.Norms.DL2848_1940.art45, path := "", idx := none }, phrase := "art. 45" },
  { citing := { art := BrLaw.Norms.Lei7210_1984.art181, path := "par3", idx := some 7 }, target := { art := BrLaw.Norms.Lei7210_1984.art181, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei7210_1984Refs
