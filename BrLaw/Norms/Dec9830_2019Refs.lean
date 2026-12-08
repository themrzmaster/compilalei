import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.DL4657_1942
import BrLaw.Norms.Dec9830_2019

/-! Cross-references from Decreto 9.830/2019 (Regulamento da LINDB), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Dec9830_2019Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Dec9830_2019.art1, path := "", idx := none }, target := { art := BrLaw.Norms.DL4657_1942.art20, path := "", idx := none }, phrase := "art. 20" },
  { citing := { art := BrLaw.Norms.Dec9830_2019.art1, path := "", idx := none }, target := { art := BrLaw.Norms.DL4657_1942.art30, path := "", idx := none }, phrase := "art. 30" },
  { citing := { art := BrLaw.Norms.Dec9830_2019.art3, path := "", idx := none }, target := { art := BrLaw.Norms.Dec9830_2019.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Dec9830_2019.art4, path := "", idx := none }, target := { art := BrLaw.Norms.Dec9830_2019.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Dec9830_2019.art5, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Dec9830_2019.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Dec9830_2019.art5, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Dec9830_2019.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Dec9830_2019.art5, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Dec9830_2019.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Dec9830_2019.art6, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Dec9830_2019.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Dec9830_2019.art6, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Dec9830_2019.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Dec9830_2019.art6, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Dec9830_2019.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Dec9830_2019.art8, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Dec9830_2019.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Dec9830_2019.art8, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Dec9830_2019.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Dec9830_2019.art8, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Dec9830_2019.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Dec9830_2019.art9, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Dec9830_2019.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Dec9830_2019.art9, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Dec9830_2019.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Dec9830_2019.art9, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Dec9830_2019.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Dec9830_2019.art9, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Dec9830_2019.art10, path := "", idx := none }, phrase := "art. 10" },
  { citing := { art := BrLaw.Norms.Dec9830_2019.art10, path := "par1", idx := some 3 }, target := { art := BrLaw.Norms.Dec9830_2019.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Dec9830_2019.art11, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Dec9830_2019.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Dec9830_2019.art14, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art37, path := "par6", idx := some 33 }, phrase := "§ 6º do art. 37" },
  { citing := { art := BrLaw.Norms.Dec9830_2019.art14, path := "", idx := none }, target := { art := BrLaw.Norms.DL4657_1942.art28, path := "", idx := none }, phrase := "art. 28" },
  { citing := { art := BrLaw.Norms.Dec9830_2019.art17, path := "", idx := none }, target := { art := BrLaw.Norms.Dec9830_2019.art12, path := "", idx := none }, phrase := "art. 12" },
  { citing := { art := BrLaw.Norms.Dec9830_2019.art24, path := "", idx := none }, target := { art := BrLaw.Norms.Dec9830_2019.art19, path := "", idx := none }, phrase := "art. 19" },
  { citing := { art := BrLaw.Norms.Dec9830_2019.art24, path := "", idx := none }, target := { art := BrLaw.Norms.Dec9830_2019.art23, path := "", idx := none }, phrase := "art. 23" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Dec9830_2019Refs
