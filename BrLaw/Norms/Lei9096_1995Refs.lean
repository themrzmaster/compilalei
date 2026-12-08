import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.Lei9096_1995
import BrLaw.Norms.Lei9504_1997

/-! Cross-references from Partidos Políticos (9.096/1995), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei9096_1995Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei9096_1995.art8, path := "par3", idx := some 5 }, target := { art := BrLaw.Norms.Lei9096_1995.art7, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 7º" },
  { citing := { art := BrLaw.Norms.Lei9096_1995.art9, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei9096_1995.art7, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 7º" },
  { citing := { art := BrLaw.Norms.Lei9096_1995.art11_A, path := "par4", idx := some 7 }, target := { art := BrLaw.Norms.Lei9096_1995.art11_A, path := "par3/incII", idx := some 4 }, phrase := "inciso II do § 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9096_1995.art11_A, path := "par7", idx := some 13 }, target := { art := BrLaw.Norms.Lei9096_1995.art11_A, path := "par6/incII", idx := some 11 }, phrase := "inciso II do § 6º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9096_1995.art31, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei9096_1995.art38, path := "", idx := none }, phrase := "art. 38" },
  { citing := { art := BrLaw.Norms.Lei9096_1995.art32, path := "par6", idx := some 5 }, target := { art := BrLaw.Norms.Lei9096_1995.art32, path := "par4", idx := some 3 }, phrase := "§ 4º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9096_1995.art32, path := "par7", idx := some 6 }, target := { art := BrLaw.Norms.Lei9096_1995.art32, path := "par6", idx := some 5 }, phrase := "§ 6º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9096_1995.art36, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei9096_1995.art31, path := "", idx := none }, phrase := "art. 31" },
  { citing := { art := BrLaw.Norms.Lei9096_1995.art39, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9096_1995.art31, path := "", idx := none }, phrase := "art. 31" },
  { citing := { art := BrLaw.Norms.Lei9096_1995.art39, path := "par5", idx := some 9 }, target := { art := BrLaw.Norms.Lei9504_1997.art23, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 23" },
  { citing := { art := BrLaw.Norms.Lei9096_1995.art39, path := "par5", idx := some 9 }, target := { art := BrLaw.Norms.Lei9504_1997.art24, path := "", idx := none }, phrase := "art. 24" },
  { citing := { art := BrLaw.Norms.Lei9096_1995.art42, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei9096_1995.art44, path := "incV", idx := some 6 }, phrase := "inciso V do caput do art. 44" },
  { citing := { art := BrLaw.Norms.Lei9096_1995.art42, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei9096_1995.art32, path := "", idx := none }, phrase := "art. 32" },
  { citing := { art := BrLaw.Norms.Lei9096_1995.art42, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei9096_1995.art35, path := "", idx := none }, phrase := "art. 35" },
  { citing := { art := BrLaw.Norms.Lei9096_1995.art44, path := "par1", idx := some 13 }, target := { art := BrLaw.Norms.Lei9096_1995.art44, path := "incI", idx := some 0 }, phrase := "incisos I e IV deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9096_1995.art44, path := "par1", idx := some 13 }, target := { art := BrLaw.Norms.Lei9096_1995.art44, path := "incIV", idx := some 5 }, phrase := "incisos I e IV deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9096_1995.art44, path := "par4", idx := some 16 }, target := { art := BrLaw.Norms.Lei9096_1995.art44, path := "incI", idx := some 0 }, phrase := "inciso I deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9096_1995.art44_A, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei9096_1995.art44, path := "incI", idx := some 0 }, phrase := "inciso I do caput do art. 44" },
  { citing := { art := BrLaw.Norms.Lei9096_1995.art50_B, path := "par1", idx := some 5 }, target := { art := BrLaw.Norms.CF88.art17, path := "par3", idx := some 6 }, phrase := "§ 3º do art. 17" },
  { citing := { art := BrLaw.Norms.Lei9096_1995.art50_B, path := "par7", idx := some 20 }, target := { art := BrLaw.Norms.Lei9096_1995.art50_B, path := "par6", idx := some 19 }, phrase := "§ 6º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9096_1995.art50_E, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9504_1997.art99, path := "", idx := none }, phrase := "art. 99" },
  { citing := { art := BrLaw.Norms.Lei9096_1995.art53, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei9096_1995.art44, path := "incIV", idx := some 5 }, phrase := "inciso IV do art. 44" },
  { citing := { art := BrLaw.Norms.Lei9096_1995.art53, path := "par3", idx := some 4 }, target := { art := BrLaw.Norms.Lei9096_1995.art53, path := "par2", idx := some 1 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9096_1995.art55, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9096_1995.art7, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 7º" },
  { citing := { art := BrLaw.Norms.Lei9096_1995.art55_A, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9096_1995.art44, path := "incV", idx := some 6 }, phrase := "inciso V do caput do art. 44" },
  { citing := { art := BrLaw.Norms.Lei9096_1995.art55_C, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9096_1995.art44, path := "incV", idx := some 6 }, phrase := "inciso V do caput do art. 44" },
  { citing := { art := BrLaw.Norms.Lei9096_1995.art55_E, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9096_1995.art30, path := "", idx := none }, phrase := "art. 30" },
  { citing := { art := BrLaw.Norms.Lei9096_1995.art58, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9096_1995.art19, path := "", idx := none }, phrase := "art. 19" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei9096_1995Refs
