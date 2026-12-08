import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.Dec8945_2016
import BrLaw.Norms.LC64_1990
import BrLaw.Norms.Lei12527_2011
import BrLaw.Norms.Lei13303_2016
import BrLaw.Norms.Lei6404_1976

/-! Cross-references from Decreto 8.945/2016 (Regulamento da Lei das Estatais), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Dec8945_2016Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Dec8945_2016.art4, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art173, path := "", idx := none }, phrase := "caput do art. 173" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art5, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art173, path := "", idx := none }, phrase := "caput do art. 173" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art13, path := "incX", idx := some 9 }, target := { art := BrLaw.Norms.Lei12527_2011.art6, path := "incIII", idx := some 2 }, phrase := "art. 6º, caput, inciso III" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art21, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei13303_2016.art10, path := "", idx := none }, phrase := "art. 10" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art21, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei13303_2016.art10, path := "", idx := none }, phrase := "art. 10" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art24, path := "par1", idx := some 12 }, target := { art := BrLaw.Norms.Dec8945_2016.art31, path := "", idx := none }, phrase := "art. 31" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art29, path := "incXI", idx := some 10 }, target := { art := BrLaw.Norms.LC64_1990.art1, path := "incI", idx := some 0 }, phrase := "inciso I do caput do art. 1º" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art32, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6404_1976.art142, path := "", idx := none }, phrase := "art. 142" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art32, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Dec8945_2016.art24, path := "incIII", idx := some 2 }, phrase := "inciso III do caput do art. 24" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art32, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Dec8945_2016.art21, path := "", idx := none }, phrase := "art. 21" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art38, path := "", idx := none }, target := { art := BrLaw.Norms.Dec8945_2016.art16, path := "", idx := none }, phrase := "art. 16" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art39, path := "par1/incV", idx := some 7 }, target := { art := BrLaw.Norms.Dec8945_2016.art29, path := "", idx := none }, phrase := "caput do art. 29" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art39, path := "par2", idx := some 8 }, target := { art := BrLaw.Norms.Dec8945_2016.art29, path := "", idx := none }, phrase := "art. 29" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art39, path := "par5/incII", idx := some 13 }, target := { art := BrLaw.Norms.Dec8945_2016.art28, path := "", idx := none }, phrase := "caput do art. 28" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art41, path := "incIV", idx := some 5 }, target := { art := BrLaw.Norms.Dec8945_2016.art29, path := "", idx := none }, phrase := "caput do art. 29" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art41, path := "incV", idx := some 6 }, target := { art := BrLaw.Norms.Lei6404_1976.art147, path := "", idx := none }, phrase := "art. 147" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art53, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Dec8945_2016.art24, path := "incII", idx := some 1 }, phrase := "inciso II do caput do art. 24" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art54, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Dec8945_2016.art28, path := "", idx := none }, phrase := "art. 28" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art54, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Dec8945_2016.art29, path := "", idx := none }, phrase := "caput do art. 29" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art56, path := "incIV", idx := some 7 }, target := { art := BrLaw.Norms.Dec8945_2016.art29, path := "", idx := none }, phrase := "caput do art. 29" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art57, path := "incIII", idx := some 4 }, target := { art := BrLaw.Norms.Dec8945_2016.art29, path := "", idx := none }, phrase := "caput do art. 29" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art57, path := "incIV", idx := some 5 }, target := { art := BrLaw.Norms.Dec8945_2016.art39, path := "par6", idx := some 19 }, phrase := "§ 6º do art. 39" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art58, path := "", idx := none }, target := { art := BrLaw.Norms.Dec8945_2016.art54, path := "", idx := none }, phrase := "arts. 54 e 56" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art58, path := "", idx := none }, target := { art := BrLaw.Norms.Dec8945_2016.art56, path := "", idx := none }, phrase := "arts. 54 e 56" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art64, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Dec8945_2016.art21, path := "", idx := none }, phrase := "art. 21" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art64, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Dec8945_2016.art21, path := "incI", idx := some 0 }, phrase := "inciso I do caput do art. 21" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art64, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Dec8945_2016.art38, path := "", idx := none }, phrase := "art. 38" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art66, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Dec8945_2016.art24, path := "", idx := none }, phrase := "caput do art. 24" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art66, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Dec8945_2016.art24, path := "", idx := none }, phrase := "caput do art. 24" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art71, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei13303_2016.art63, path := "", idx := none }, phrase := "art. 63" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art71, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei13303_2016.art67, path := "", idx := none }, phrase := "art. 67" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art71, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei13303_2016.art31, path := "par4", idx := some 9 }, phrase := "§ 4º do art. 31" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art71, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei13303_2016.art32, path := "par4", idx := some 14 }, phrase := "§ 4º da art. 32" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art71, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei13303_2016.art42, path := "incX", idx := some 24 }, phrase := "inciso X do caput do art. 42" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art71, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei13303_2016.art32, path := "incV", idx := some 4 }, phrase := "inciso V do caput do art. 32" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art71, path := "incVI", idx := some 5 }, target := { art := BrLaw.Norms.Lei13303_2016.art32, path := "par3", idx := some 13 }, phrase := "art. 32, § 3º" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art71, path := "incVI", idx := some 5 }, target := { art := BrLaw.Norms.Lei13303_2016.art39, path := "", idx := none }, phrase := "art. 39" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art71, path := "incVI", idx := some 5 }, target := { art := BrLaw.Norms.Lei13303_2016.art40, path := "", idx := none }, phrase := "art. 40" },
  { citing := { art := BrLaw.Norms.Dec8945_2016.art71, path := "incVI", idx := some 5 }, target := { art := BrLaw.Norms.Lei13303_2016.art48, path := "", idx := none }, phrase := "art. 48" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Dec8945_2016Refs
