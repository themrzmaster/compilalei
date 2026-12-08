import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.Lei13105_2015
import BrLaw.Norms.Lei4591_1964
import BrLaw.Norms.Lei8245_1991

/-! Cross-references from Lei do Inquilinato (8.245/1991), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei8245_1991Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei8245_1991.art4, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8245_1991.art54_A, path := "par2", idx := some 1 }, phrase := "§ 2º do art. 54-A" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art12, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei8245_1991.art11, path := "", idx := none }, phrase := "art. 11" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art20, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8245_1991.art42, path := "", idx := none }, phrase := "art. 42" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art23, path := "incIX", idx := some 8 }, target := { art := BrLaw.Norms.Lei8245_1991.art27, path := "", idx := none }, phrase := "art. 27" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art23, path := "par3", idx := some 23 }, target := { art := BrLaw.Norms.Lei8245_1991.art23, path := "par1", idx := some 12 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art40, path := "incIX", idx := some 8 }, target := { art := BrLaw.Norms.Lei8245_1991.art37, path := "incIV", idx := some 3 }, phrase := "inciso IV do art. 37" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art43, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei8245_1991.art42, path := "", idx := none }, phrase := "art. 42" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art44, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei8245_1991.art47, path := "incIII", idx := some 2 }, phrase := "inciso III do art. 47" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art44, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei8245_1991.art9, path := "incIV", idx := some 3 }, phrase := "inciso IV do art. 9º" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art44, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei8245_1991.art47, path := "incIV", idx := some 3 }, phrase := "inciso IV do art. 47" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art44, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei8245_1991.art52, path := "incI", idx := some 0 }, phrase := "inciso I do art. 52" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art44, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei8245_1991.art53, path := "incII", idx := some 1 }, phrase := "inciso II do art. 53" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art44, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei8245_1991.art65, path := "par2", idx := some 1 }, phrase := "§ 2º do art. 65" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art45, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8245_1991.art47, path := "", idx := none }, phrase := "art. 47" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art45, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8245_1991.art51, path := "", idx := none }, phrase := "art. 51" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art47, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei8245_1991.art9, path := "", idx := none }, phrase := "art. 9º" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art49, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8245_1991.art37, path := "", idx := none }, phrase := "art. 37" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art50, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei8245_1991.art47, path := "", idx := none }, phrase := "art. 47" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art52, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Lei8245_1991.art52, path := "incII", idx := some 1 }, phrase := "inciso II deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art53, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei8245_1991.art9, path := "", idx := none }, phrase := "art. 9º" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art54, path := "par1/ali_a", idx := some 1 }, target := { art := BrLaw.Norms.Lei8245_1991.art22, path := "paru", idx := some 10 }, phrase := "parágrafo único do art. 22" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art58, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8245_1991.art1, path := "paru", idx := some 0 }, phrase := "parágrafo único do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art58, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei8245_1991.art47, path := "incII", idx := some 1 }, phrase := "inciso II do art. 47" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art59, path := "par1/incI", idx := some 1 }, target := { art := BrLaw.Norms.Lei8245_1991.art9, path := "incI", idx := some 0 }, phrase := "art. 9º, inciso I" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art59, path := "par1/incII", idx := some 2 }, target := { art := BrLaw.Norms.Lei8245_1991.art47, path := "incII", idx := some 1 }, phrase := "inciso II do art. 47" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art59, path := "par1/incIV", idx := some 4 }, target := { art := BrLaw.Norms.Lei8245_1991.art11, path := "incI", idx := some 0 }, phrase := "inciso I do art. 11" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art59, path := "par1/incVI", idx := some 6 }, target := { art := BrLaw.Norms.Lei8245_1991.art9, path := "incIV", idx := some 3 }, phrase := "inciso IV do art. 9º" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art59, path := "par1/incVII", idx := some 7 }, target := { art := BrLaw.Norms.Lei8245_1991.art40, path := "paru", idx := some 10 }, phrase := "parágrafo único do art. 40" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art59, path := "par1/incIX", idx := some 9 }, target := { art := BrLaw.Norms.Lei8245_1991.art37, path := "", idx := none }, phrase := "art. 37" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art59, path := "par3", idx := some 11 }, target := { art := BrLaw.Norms.Lei8245_1991.art62, path := "incII", idx := some 1 }, phrase := "inciso II do art. 62" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art59, path := "par3", idx := some 11 }, target := { art := BrLaw.Norms.Lei8245_1991.art59, path := "par1/incIX", idx := some 9 }, phrase := "inciso IX do § 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art60, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8245_1991.art9, path := "incIV", idx := some 3 }, phrase := "inciso IV do art. 9º" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art60, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8245_1991.art47, path := "incIV", idx := some 3 }, phrase := "inciso IV do art. 47" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art60, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8245_1991.art53, path := "incII", idx := some 1 }, phrase := "inciso II do art. 53" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art61, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8245_1991.art46, path := "par2", idx := some 1 }, phrase := "§ 2º do art. 46" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art61, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8245_1991.art47, path := "", idx := none }, phrase := "art. 47" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art63, path := "par1/ali_b", idx := some 2 }, target := { art := BrLaw.Norms.Lei8245_1991.art9, path := "", idx := none }, phrase := "art. 9º" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art63, path := "par1/ali_b", idx := some 2 }, target := { art := BrLaw.Norms.Lei8245_1991.art46, path := "par2", idx := some 1 }, phrase := "§ 2º do art. 46" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art63, path := "par3", idx := some 4 }, target := { art := BrLaw.Norms.Lei8245_1991.art9, path := "incIV", idx := some 3 }, phrase := "inciso IV do art. 9º" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art63, path := "par3", idx := some 4 }, target := { art := BrLaw.Norms.Lei8245_1991.art53, path := "incII", idx := some 1 }, phrase := "inciso II do art. 53" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art64, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8245_1991.art9, path := "", idx := none }, phrase := "art. 9º" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art67, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei13105_2015.art282, path := "", idx := none }, phrase := "art. 282" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art68, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei13105_2015.art276, path := "", idx := none }, phrase := "arts. 276 e 282" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art68, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei13105_2015.art282, path := "", idx := none }, phrase := "arts. 276 e 282" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art68, path := "incV", idx := some 6 }, target := { art := BrLaw.Norms.Lei8245_1991.art68, path := "incIII", idx := some 4 }, phrase := "inciso III deste artigo" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art71, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13105_2015.art282, path := "", idx := none }, phrase := "art. 282" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art71, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei8245_1991.art51, path := "", idx := none }, phrase := "art. 51" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art72, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei8245_1991.art52, path := "", idx := none }, phrase := "art. 52" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art72, path := "par3", idx := some 6 }, target := { art := BrLaw.Norms.Lei8245_1991.art52, path := "incI", idx := some 0 }, phrase := "inciso I do art. 52" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art75, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8245_1991.art72, path := "incIII", idx := some 2 }, phrase := "inciso III do art. 72" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art80, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art98, path := "incI", idx := some 0 }, phrase := "inciso I do art. 98" },
  { citing := { art := BrLaw.Norms.Lei8245_1991.art83, path := "", idx := none }, target := { art := BrLaw.Norms.Lei4591_1964.art24, path := "", idx := none }, phrase := "art. 24" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei8245_1991Refs
