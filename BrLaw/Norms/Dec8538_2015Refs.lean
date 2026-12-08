import BrLaw.Kernel.Basic
import BrLaw.Norms.Dec8538_2015
import BrLaw.Norms.LC123_2006
import BrLaw.Norms.Lei11488_2007
import BrLaw.Norms.Lei5764_1971

/-! Cross-references from Decreto 8.538/2015 (Tratamento Favorecido ME/EPP), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Dec8538_2015Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Dec8538_2015.art1, path := "par2/incIII", idx := some 7 }, target := { art := BrLaw.Norms.Dec8538_2015.art13, path := "incI", idx := some 0 }, phrase := "inciso I do caput do art. 13" },
  { citing := { art := BrLaw.Norms.Dec8538_2015.art1, path := "par3", idx := some 8 }, target := { art := BrLaw.Norms.Dec8538_2015.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Dec8538_2015.art1, path := "par4", idx := some 9 }, target := { art := BrLaw.Norms.LC123_2006.art3, path := "incII", idx := some 1 }, phrase := "inciso II do caput do art. 3º" },
  { citing := { art := BrLaw.Norms.Dec8538_2015.art7, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Dec8538_2015.art4, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 4º" },
  { citing := { art := BrLaw.Norms.Dec8538_2015.art8, path := "par5", idx := some 4 }, target := { art := BrLaw.Norms.Dec8538_2015.art6, path := "", idx := none }, phrase := "art. 6º" },
  { citing := { art := BrLaw.Norms.Dec8538_2015.art9, path := "", idx := none }, target := { art := BrLaw.Norms.Dec8538_2015.art6, path := "", idx := none }, phrase := "arts. 6º a 8º" },
  { citing := { art := BrLaw.Norms.Dec8538_2015.art9, path := "", idx := none }, target := { art := BrLaw.Norms.Dec8538_2015.art7, path := "", idx := none }, phrase := "arts. 6º a 8º" },
  { citing := { art := BrLaw.Norms.Dec8538_2015.art9, path := "", idx := none }, target := { art := BrLaw.Norms.Dec8538_2015.art8, path := "", idx := none }, phrase := "arts. 6º a 8º" },
  { citing := { art := BrLaw.Norms.Dec8538_2015.art9, path := "incII/ali_e", idx := some 6 }, target := { art := BrLaw.Norms.Dec8538_2015.art8, path := "", idx := none }, phrase := "art. 8º" },
  { citing := { art := BrLaw.Norms.Dec8538_2015.art9, path := "incII/ali_h", idx := some 9 }, target := { art := BrLaw.Norms.LC123_2006.art47, path := "", idx := none }, phrase := "arts. 47 e 48" },
  { citing := { art := BrLaw.Norms.Dec8538_2015.art9, path := "incII/ali_h", idx := some 9 }, target := { art := BrLaw.Norms.LC123_2006.art48, path := "", idx := none }, phrase := "arts. 47 e 48" },
  { citing := { art := BrLaw.Norms.Dec8538_2015.art10, path := "", idx := none }, target := { art := BrLaw.Norms.Dec8538_2015.art6, path := "", idx := none }, phrase := "art. 6º" },
  { citing := { art := BrLaw.Norms.Dec8538_2015.art10, path := "", idx := none }, target := { art := BrLaw.Norms.Dec8538_2015.art8, path := "", idx := none }, phrase := "art. 8º" },
  { citing := { art := BrLaw.Norms.Dec8538_2015.art10, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Dec8538_2015.art10, path := "incI", idx := some 0 }, phrase := "incisos I, II e IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Dec8538_2015.art10, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Dec8538_2015.art10, path := "incII", idx := some 1 }, phrase := "incisos I, II e IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Dec8538_2015.art10, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Dec8538_2015.art10, path := "incIV", idx := some 3 }, phrase := "incisos I, II e IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Dec8538_2015.art10, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Dec8538_2015.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Dec8538_2015.art13, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.LC123_2006.art3, path := "", idx := none }, phrase := "art. 3º, caput" },
  { citing := { art := BrLaw.Norms.Dec8538_2015.art13, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.LC123_2006.art18_A, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 18-A" },
  { citing := { art := BrLaw.Norms.Dec8538_2015.art13, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei11488_2007.art34, path := "", idx := none }, phrase := "art. 34" },
  { citing := { art := BrLaw.Norms.Dec8538_2015.art13, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei5764_1971.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Dec8538_2015.art13, path := "par1", idx := some 5 }, target := { art := BrLaw.Norms.LC123_2006.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Dec8538_2015.art13, path := "par2", idx := some 6 }, target := { art := BrLaw.Norms.LC123_2006.art42, path := "", idx := none }, phrase := "art. 42" },
  { citing := { art := BrLaw.Norms.Dec8538_2015.art13, path := "par2", idx := some 6 }, target := { art := BrLaw.Norms.LC123_2006.art49, path := "", idx := none }, phrase := "art. 49" },
  { citing := { art := BrLaw.Norms.Dec8538_2015.art13_A, path := "", idx := none }, target := { art := BrLaw.Norms.LC123_2006.art3, path := "incII", idx := some 1 }, phrase := "inciso II do caput do art. 3º" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Dec8538_2015Refs
