import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.LC64_1990
import BrLaw.Norms.Lei8429_1992

/-! Cross-references from Inelegibilidades (LC 64/1990), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.LC64_1990Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.LC64_1990.art1, path := "incI/ali_b", idx := some 2 }, target := { art := BrLaw.Norms.CF88.art55, path := "", idx := none }, phrase := "caput do art. 55" },
  { citing := { art := BrLaw.Norms.LC64_1990.art1, path := "incI/ali_g", idx := some 17 }, target := { art := BrLaw.Norms.CF88.art71, path := "incII", idx := some 1 }, phrase := "inciso II do art. 71" },
  { citing := { art := BrLaw.Norms.LC64_1990.art1, path := "incI/ali_p", idx := some 26 }, target := { art := BrLaw.Norms.LC64_1990.art22, path := "", idx := none }, phrase := "art. 22" },
  { citing := { art := BrLaw.Norms.LC64_1990.art1, path := "incIII/ali_a", idx := some 56 }, target := { art := BrLaw.Norms.LC64_1990.art1, path := "incII/ali_a", idx := some 29 }, phrase := "alínea a do inciso II deste artigo" },
  { citing := { art := BrLaw.Norms.LC64_1990.art1, path := "incV/ali_a", idx := some 67 }, target := { art := BrLaw.Norms.LC64_1990.art1, path := "incII/ali_a", idx := some 29 }, phrase := "alínea a do inciso II deste artigo" },
  { citing := { art := BrLaw.Norms.LC64_1990.art1, path := "par4", idx := some 76 }, target := { art := BrLaw.Norms.LC64_1990.art1, path := "incI/ali_e", idx := some 5 }, phrase := "alínea e do inciso I deste artigo" },
  { citing := { art := BrLaw.Norms.LC64_1990.art1, path := "par4-A", idx := some 77 }, target := { art := BrLaw.Norms.LC64_1990.art1, path := "incI/ali_g", idx := some 17 }, phrase := "alínea \"g\" do inciso I do caput deste artigo" },
  { citing := { art := BrLaw.Norms.LC64_1990.art1, path := "par4-B", idx := some 78 }, target := { art := BrLaw.Norms.Lei8429_1992.art9, path := "", idx := none }, phrase := "arts. 9º e 10" },
  { citing := { art := BrLaw.Norms.LC64_1990.art1, path := "par4-B", idx := some 78 }, target := { art := BrLaw.Norms.Lei8429_1992.art10, path := "", idx := none }, phrase := "arts. 9º e 10" },
  { citing := { art := BrLaw.Norms.LC64_1990.art1, path := "par4-B", idx := some 78 }, target := { art := BrLaw.Norms.LC64_1990.art1, path := "incI", idx := some 0 }, phrase := "inciso I do caput deste artigo" },
  { citing := { art := BrLaw.Norms.LC64_1990.art1, path := "par4-C", idx := some 79 }, target := { art := BrLaw.Norms.LC64_1990.art1, path := "incI", idx := some 0 }, phrase := "inciso I do caput deste artigo" },
  { citing := { art := BrLaw.Norms.LC64_1990.art1, path := "par4-D", idx := some 80 }, target := { art := BrLaw.Norms.LC64_1990.art1, path := "incI", idx := some 0 }, phrase := "inciso I do caput deste artigo" },
  { citing := { art := BrLaw.Norms.LC64_1990.art1, path := "par4-E", idx := some 81 }, target := { art := BrLaw.Norms.LC64_1990.art1, path := "incI/ali_l", idx := some 22 }, phrase := "alínea \"l\" do inciso I do caput deste artigo" },
  { citing := { art := BrLaw.Norms.LC64_1990.art13, path := "", idx := none }, target := { art := BrLaw.Norms.LC64_1990.art6, path := "", idx := none }, phrase := "art. 6°" },
  { citing := { art := BrLaw.Norms.LC64_1990.art13, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.LC64_1990.art11, path := "", idx := none }, phrase := "art. 11" },
  { citing := { art := BrLaw.Norms.LC64_1990.art14, path := "", idx := none }, target := { art := BrLaw.Norms.LC64_1990.art10, path := "", idx := none }, phrase := "arts. 10 e 11" },
  { citing := { art := BrLaw.Norms.LC64_1990.art14, path := "", idx := none }, target := { art := BrLaw.Norms.LC64_1990.art11, path := "", idx := none }, phrase := "arts. 10 e 11" },
  { citing := { art := BrLaw.Norms.LC64_1990.art16, path := "", idx := none }, target := { art := BrLaw.Norms.LC64_1990.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.LC64_1990.art21, path := "", idx := none }, target := { art := BrLaw.Norms.LC64_1990.art19, path := "", idx := none }, phrase := "art. 19" },
  { citing := { art := BrLaw.Norms.LC64_1990.art24, path := "", idx := none }, target := { art := BrLaw.Norms.LC64_1990.art22, path := "", idx := none }, phrase := "art. 22" },
  { citing := { art := BrLaw.Norms.LC64_1990.art26_C, path := "", idx := none }, target := { art := BrLaw.Norms.LC64_1990.art1, path := "incI", idx := some 0 }, phrase := "inciso I do art. 1°" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.LC64_1990Refs
