import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.Lei10522_2002
import BrLaw.Norms.Lei13303_2016
import BrLaw.Norms.Lei13874_2019

/-! Cross-references from Lei da Liberdade Econômica (13.874/2019), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei13874_2019Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei13874_2019.art1, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art1, path := "incIV", idx := some 3 }, phrase := "inciso IV do caput do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei13874_2019.art1, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art170, path := "paru", idx := some 9 }, phrase := "parágrafo único do art. 170" },
  { citing := { art := BrLaw.Norms.Lei13874_2019.art1, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art174, path := "", idx := none }, phrase := "caput do art. 174" },
  { citing := { art := BrLaw.Norms.Lei13874_2019.art1, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei13874_2019.art3, path := "incX", idx := some 12 }, phrase := "inciso X do caput do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei13874_2019.art1, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.CF88.art24, path := "", idx := none }, phrase := "art. 24" },
  { citing := { art := BrLaw.Norms.Lei13874_2019.art1, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei13874_2019.art1, path := "", idx := none }, phrase := "arts. 1º, 2º, 3º e 4º" },
  { citing := { art := BrLaw.Norms.Lei13874_2019.art1, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei13874_2019.art2, path := "", idx := none }, phrase := "arts. 1º, 2º, 3º e 4º" },
  { citing := { art := BrLaw.Norms.Lei13874_2019.art1, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei13874_2019.art3, path := "", idx := none }, phrase := "arts. 1º, 2º, 3º e 4º" },
  { citing := { art := BrLaw.Norms.Lei13874_2019.art1, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei13874_2019.art4, path := "", idx := none }, phrase := "arts. 1º, 2º, 3º e 4º" },
  { citing := { art := BrLaw.Norms.Lei13874_2019.art1, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei13874_2019.art1, path := "par2", idx := some 1 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13874_2019.art1, path := "par5", idx := some 4 }, target := { art := BrLaw.Norms.Lei13874_2019.art3, path := "incIX", idx := some 11 }, phrase := "inciso IX do caput do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei13874_2019.art1, path := "par5/incII", idx := some 6 }, target := { art := BrLaw.Norms.Lei13874_2019.art3, path := "incIX", idx := some 11 }, phrase := "inciso IX do caput do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei13874_2019.art2, path := "paru", idx := some 4 }, target := { art := BrLaw.Norms.Lei13874_2019.art2, path := "incIV", idx := some 3 }, phrase := "inciso IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13874_2019.art3, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art170, path := "paru", idx := some 9 }, phrase := "parágrafo único do art. 170" },
  { citing := { art := BrLaw.Norms.Lei13874_2019.art3, path := "par1", idx := some 20 }, target := { art := BrLaw.Norms.Lei13874_2019.art3, path := "incI", idx := some 0 }, phrase := "inciso I do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13874_2019.art3, path := "par1/incII", idx := some 22 }, target := { art := BrLaw.Norms.Lei13874_2019.art3, path := "par1/incI", idx := some 21 }, phrase := "inciso I deste parágrafo" },
  { citing := { art := BrLaw.Norms.Lei13874_2019.art3, path := "par2", idx := some 24 }, target := { art := BrLaw.Norms.Lei13874_2019.art3, path := "incI", idx := some 0 }, phrase := "inciso I do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13874_2019.art3, path := "par3", idx := some 25 }, target := { art := BrLaw.Norms.Lei13874_2019.art3, path := "incIII", idx := some 5 }, phrase := "inciso III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13874_2019.art3, path := "par5", idx := some 29 }, target := { art := BrLaw.Norms.Lei13303_2016.art3, path := "", idx := none }, phrase := "arts. 3º e 4º" },
  { citing := { art := BrLaw.Norms.Lei13874_2019.art3, path := "par5", idx := some 29 }, target := { art := BrLaw.Norms.Lei13303_2016.art4, path := "", idx := none }, phrase := "arts. 3º e 4º" },
  { citing := { art := BrLaw.Norms.Lei13874_2019.art3, path := "par5", idx := some 29 }, target := { art := BrLaw.Norms.Lei13874_2019.art3, path := "incVIII", idx := some 10 }, phrase := "inciso VIII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13874_2019.art3, path := "par6", idx := some 30 }, target := { art := BrLaw.Norms.Lei13874_2019.art3, path := "incIX", idx := some 11 }, phrase := "inciso IX do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13874_2019.art3, path := "par7", idx := some 34 }, target := { art := BrLaw.Norms.Lei13874_2019.art3, path := "incIX", idx := some 11 }, phrase := "inciso IX do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13874_2019.art3, path := "par8", idx := some 35 }, target := { art := BrLaw.Norms.Lei13874_2019.art3, path := "incIX", idx := some 11 }, phrase := "inciso IX do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13874_2019.art3, path := "par10", idx := some 37 }, target := { art := BrLaw.Norms.Lei13874_2019.art3, path := "incXI", idx := some 13 }, phrase := "inciso XI do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13874_2019.art3, path := "par11", idx := some 38 }, target := { art := BrLaw.Norms.Lei13874_2019.art3, path := "incXII", idx := some 19 }, phrase := "inciso XII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13874_2019.art4, path := "incIX", idx := some 8 }, target := { art := BrLaw.Norms.Lei13874_2019.art3, path := "incI", idx := some 0 }, phrase := "inciso I do caput do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei13874_2019.art4_A, path := "par1", idx := some 3 }, target := { art := BrLaw.Norms.Lei13874_2019.art4_A, path := "incII", idx := some 1 }, phrase := "inciso II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13874_2019.art4_A, path := "par2", idx := some 6 }, target := { art := BrLaw.Norms.Lei13874_2019.art4_A, path := "par1", idx := some 3 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13874_2019.art4_A, path := "par2", idx := some 6 }, target := { art := BrLaw.Norms.Lei13874_2019.art4_A, path := "incII", idx := some 1 }, phrase := "inciso II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13874_2019.art4_A, path := "par3", idx := some 7 }, target := { art := BrLaw.Norms.Lei13874_2019.art4_A, path := "par1", idx := some 3 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13874_2019.art4_A, path := "par4", idx := some 8 }, target := { art := BrLaw.Norms.Lei13874_2019.art4_A, path := "incII", idx := some 1 }, phrase := "inciso II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13874_2019.art17, path := "", idx := none }, target := { art := BrLaw.Norms.Lei10522_2002.art19, path := "incII", idx := some 1 }, phrase := "inciso II do caput do art. 19" },
  { citing := { art := BrLaw.Norms.Lei13874_2019.art18, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13874_2019.art3, path := "incX", idx := some 12 }, phrase := "inciso X do caput do art. 3º" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei13874_2019Refs
