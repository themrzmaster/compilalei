import BrLaw.Kernel.Basic
import BrLaw.Norms.Lei9432_1997

/-! Cross-references from Lei 9.432/1997, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei9432_1997Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei9432_1997.art7, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9432_1997.art9, path := "", idx := none }, phrase := "arts. 9º e 10" },
  { citing := { art := BrLaw.Norms.Lei9432_1997.art7, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9432_1997.art10, path := "", idx := none }, phrase := "arts. 9º e 10" },
  { citing := { art := BrLaw.Norms.Lei9432_1997.art9, path := "par1", idx := some 5 }, target := { art := BrLaw.Norms.Lei9432_1997.art5, path := "par3", idx := some 2 }, phrase := "art. 5º, § 3º" },
  { citing := { art := BrLaw.Norms.Lei9432_1997.art9, path := "par2", idx := some 6 }, target := { art := BrLaw.Norms.Lei9432_1997.art9, path := "incI", idx := some 0 }, phrase := "inciso I do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9432_1997.art10, path := "par1", idx := some 4 }, target := { art := BrLaw.Norms.Lei9432_1997.art10, path := "incIII", idx := some 2 }, phrase := "inciso III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9432_1997.art10, path := "par2", idx := some 5 }, target := { art := BrLaw.Norms.Lei9432_1997.art10, path := "par1", idx := some 4 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9432_1997.art10, path := "par4", idx := some 10 }, target := { art := BrLaw.Norms.Lei9432_1997.art10, path := "par1", idx := some 4 }, phrase := "§§ 1º, 2º e 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9432_1997.art10, path := "par4", idx := some 10 }, target := { art := BrLaw.Norms.Lei9432_1997.art10, path := "par2", idx := some 5 }, phrase := "§§ 1º, 2º e 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9432_1997.art10, path := "par4", idx := some 10 }, target := { art := BrLaw.Norms.Lei9432_1997.art10, path := "par3", idx := some 9 }, phrase := "§§ 1º, 2º e 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9432_1997.art10, path := "par5", idx := some 11 }, target := { art := BrLaw.Norms.Lei9432_1997.art9, path := "incI", idx := some 0 }, phrase := "inciso I do caput do art. 9º" },
  { citing := { art := BrLaw.Norms.Lei9432_1997.art10, path := "par5", idx := some 11 }, target := { art := BrLaw.Norms.Lei9432_1997.art10, path := "par1", idx := some 4 }, phrase := "§§ 1º, 2º e 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9432_1997.art10, path := "par5", idx := some 11 }, target := { art := BrLaw.Norms.Lei9432_1997.art10, path := "par2", idx := some 5 }, phrase := "§§ 1º, 2º e 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9432_1997.art10, path := "par5", idx := some 11 }, target := { art := BrLaw.Norms.Lei9432_1997.art10, path := "par3", idx := some 9 }, phrase := "§§ 1º, 2º e 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9432_1997.art10, path := "par7", idx := some 13 }, target := { art := BrLaw.Norms.Lei9432_1997.art10, path := "par1", idx := some 4 }, phrase := "§§ 1º e 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9432_1997.art10, path := "par7", idx := some 13 }, target := { art := BrLaw.Norms.Lei9432_1997.art10, path := "par2", idx := some 5 }, phrase := "§§ 1º e 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9432_1997.art13, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9432_1997.art11, path := "par8", idx := some 7 }, phrase := "art. 11, § 8º" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei9432_1997Refs
