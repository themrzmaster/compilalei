import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.LC105_2001
import BrLaw.Norms.Lei10741_2003
import BrLaw.Norms.Lei10931_2004
import BrLaw.Norms.Lei12431_2011
import BrLaw.Norms.Lei13097_2015
import BrLaw.Norms.Lei14754_2023
import BrLaw.Norms.Lei9250_1995
import BrLaw.Norms.Lei9514_1997

/-! Cross-references from Lei 9.250/1995, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei9250_1995Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei9250_1995.art3_A, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei9250_1995.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art3_A, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.CF88.art7, path := "incVIII", idx := some 7 }, phrase := "inciso VIII do caput do art. 7º" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art4, path := "incVII", idx := some 24 }, target := { art := BrLaw.Norms.CF88.art40, path := "par15", idx := some 21 }, phrase := "§ 15 do art. 40" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art4, path := "par1", idx := some 25 }, target := { art := BrLaw.Norms.Lei9250_1995.art8, path := "incII/ali_e", idx := some 25 }, phrase := "alínea e do inciso II do art. 8º" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art5, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9250_1995.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art5, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9250_1995.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art5, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei9250_1995.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art5, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei9250_1995.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art8, path := "incII/ali_i", idx := some 29 }, target := { art := BrLaw.Norms.CF88.art40, path := "par15", idx := some 21 }, phrase := "§ 15 do art. 40" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art8, path := "par3", idx := some 38 }, target := { art := BrLaw.Norms.Lei9250_1995.art8, path := "incII/ali_b", idx := some 3 }, phrase := "alínea b do inciso II do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art12, path := "par3", idx := some 12 }, target := { art := BrLaw.Norms.Lei9250_1995.art12, path := "incVII", idx := some 6 }, phrase := "inciso VII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art12, path := "par3/incIII/ali_b", idx := some 19 }, target := { art := BrLaw.Norms.Lei9250_1995.art12, path := "incI", idx := some 0 }, phrase := "incisos I a III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art12, path := "par3/incIII/ali_b", idx := some 19 }, target := { art := BrLaw.Norms.Lei9250_1995.art12, path := "incII", idx := some 1 }, phrase := "incisos I a III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art12, path := "par3/incIII/ali_b", idx := some 19 }, target := { art := BrLaw.Norms.Lei9250_1995.art12, path := "incIII", idx := some 2 }, phrase := "incisos I a III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art13, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9250_1995.art12, path := "", idx := none }, phrase := "arts. 12 e 16-A" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art13, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "", idx := none }, phrase := "arts. 12 e 16-A" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16, path := "paru/incI", idx := some 1 }, target := { art := BrLaw.Norms.Lei10741_2003.art3, path := "par1/incIX", idx := some 9 }, phrase := "inciso IX do § 1º do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par1/incV/ali_b", idx := some 7 }, target := { art := BrLaw.Norms.Lei10931_2004.art12, path := "", idx := none }, phrase := "arts. 12 a 17" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par1/incV/ali_b", idx := some 7 }, target := { art := BrLaw.Norms.Lei10931_2004.art13, path := "", idx := none }, phrase := "arts. 12 a 17" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par1/incV/ali_b", idx := some 7 }, target := { art := BrLaw.Norms.Lei10931_2004.art14, path := "", idx := none }, phrase := "arts. 12 a 17" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par1/incV/ali_b", idx := some 7 }, target := { art := BrLaw.Norms.Lei10931_2004.art15, path := "", idx := none }, phrase := "arts. 12 a 17" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par1/incV/ali_b", idx := some 7 }, target := { art := BrLaw.Norms.Lei10931_2004.art16, path := "", idx := none }, phrase := "arts. 12 a 17" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par1/incV/ali_b", idx := some 7 }, target := { art := BrLaw.Norms.Lei10931_2004.art17, path := "", idx := none }, phrase := "arts. 12 a 17" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par1/incV/ali_c", idx := some 8 }, target := { art := BrLaw.Norms.Lei9514_1997.art6, path := "", idx := none }, phrase := "art. 6º" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par1/incV/ali_d", idx := some 9 }, target := { art := BrLaw.Norms.Lei13097_2015.art63, path := "", idx := none }, phrase := "art. 63" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par1/incV/ali_f", idx := some 11 }, target := { art := BrLaw.Norms.Lei12431_2011.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par1/incV/ali_g", idx := some 12 }, target := { art := BrLaw.Norms.Lei12431_2011.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par2", idx := some 33 }, target := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par3/incI", idx := some 37 }, target := { art := BrLaw.Norms.Lei9250_1995.art12, path := "", idx := none }, phrase := "art. 12" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par3/incIII", idx := some 39 }, target := { art := BrLaw.Norms.Lei14754_2023.art1, path := "", idx := none }, phrase := "arts. 1º a 13" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par3/incIII", idx := some 39 }, target := { art := BrLaw.Norms.Lei14754_2023.art2, path := "", idx := none }, phrase := "arts. 1º a 13" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par3/incIII", idx := some 39 }, target := { art := BrLaw.Norms.Lei14754_2023.art3, path := "", idx := none }, phrase := "arts. 1º a 13" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par3/incIII", idx := some 39 }, target := { art := BrLaw.Norms.Lei14754_2023.art4, path := "", idx := none }, phrase := "arts. 1º a 13" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par3/incIII", idx := some 39 }, target := { art := BrLaw.Norms.Lei14754_2023.art5, path := "", idx := none }, phrase := "arts. 1º a 13" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par3/incIII", idx := some 39 }, target := { art := BrLaw.Norms.Lei14754_2023.art6, path := "", idx := none }, phrase := "arts. 1º a 13" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par3/incIII", idx := some 39 }, target := { art := BrLaw.Norms.Lei14754_2023.art7, path := "", idx := none }, phrase := "arts. 1º a 13" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par3/incIII", idx := some 39 }, target := { art := BrLaw.Norms.Lei14754_2023.art8, path := "", idx := none }, phrase := "arts. 1º a 13" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par3/incIII", idx := some 39 }, target := { art := BrLaw.Norms.Lei14754_2023.art9, path := "", idx := none }, phrase := "arts. 1º a 13" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par3/incIII", idx := some 39 }, target := { art := BrLaw.Norms.Lei14754_2023.art10, path := "", idx := none }, phrase := "arts. 1º a 13" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par3/incIII", idx := some 39 }, target := { art := BrLaw.Norms.Lei14754_2023.art11, path := "", idx := none }, phrase := "arts. 1º a 13" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par3/incIII", idx := some 39 }, target := { art := BrLaw.Norms.Lei14754_2023.art12, path := "", idx := none }, phrase := "arts. 1º a 13" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par3/incIII", idx := some 39 }, target := { art := BrLaw.Norms.Lei14754_2023.art13, path := "", idx := none }, phrase := "arts. 1º a 13" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par3/incIV", idx := some 40 }, target := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par3/incI", idx := some 37 }, phrase := "incisos I, II e III deste parágrafo" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par3/incIV", idx := some 40 }, target := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par3/incII", idx := some 38 }, phrase := "incisos I, II e III deste parágrafo" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par3/incIV", idx := some 40 }, target := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par3/incIII", idx := some 39 }, phrase := "incisos I, II e III deste parágrafo" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par3/incV", idx := some 41 }, target := { art := BrLaw.Norms.Lei9250_1995.art16_B, path := "", idx := none }, phrase := "art. 16-B" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par4", idx := some 42 }, target := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par3", idx := some 36 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par5", idx := some 43 }, target := { art := BrLaw.Norms.Lei9250_1995.art6_A, path := "", idx := none }, phrase := "art. 6º-A" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par5", idx := some 43 }, target := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par3", idx := some 36 }, phrase := "§§ 3º e 4º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par5", idx := some 43 }, target := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par4", idx := some 42 }, phrase := "§§ 3º e 4º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par6", idx := some 44 }, target := { art := BrLaw.Norms.Lei9250_1995.art12, path := "", idx := none }, phrase := "art. 12" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par6", idx := some 44 }, target := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par5", idx := some 43 }, phrase := "§ 5º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "par7", idx := some 45 }, target := { art := BrLaw.Norms.CF88.art236, path := "", idx := none }, phrase := "art. 236" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_B, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9250_1995.art16_A, path := "", idx := none }, phrase := "art. 16-A" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_B, path := "par1/incI", idx := some 1 }, target := { art := BrLaw.Norms.Lei9250_1995.art16_B, path := "par1/incII", idx := some 2 }, phrase := "incisos II e III deste parágrafo" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_B, path := "par1/incI", idx := some 1 }, target := { art := BrLaw.Norms.Lei9250_1995.art16_B, path := "par1/incIII", idx := some 3 }, phrase := "incisos II e III deste parágrafo" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_B, path := "par1/incII", idx := some 2 }, target := { art := BrLaw.Norms.LC105_2001.art1, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_B, path := "par1/incIII", idx := some 3 }, target := { art := BrLaw.Norms.LC105_2001.art1, path := "par1/incI", idx := some 1 }, phrase := "inciso I do § 1º do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art16_B, path := "par2/incII", idx := some 6 }, target := { art := BrLaw.Norms.Lei9250_1995.art16_B, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art21, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9250_1995.art9, path := "", idx := none }, phrase := "art. 9º" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art35, path := "par1", idx := some 7 }, target := { art := BrLaw.Norms.Lei9250_1995.art35, path := "incIII", idx := some 2 }, phrase := "incisos III e V deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art35, path := "par1", idx := some 7 }, target := { art := BrLaw.Norms.Lei9250_1995.art35, path := "incV", idx := some 4 }, phrase := "incisos III e V deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art35, path := "par5", idx := some 11 }, target := { art := BrLaw.Norms.Lei9250_1995.art4, path := "incIII", idx := some 2 }, phrase := "inciso III do art. 4º" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art35, path := "par5", idx := some 11 }, target := { art := BrLaw.Norms.Lei9250_1995.art8, path := "incII/ali_c", idx := some 14 }, phrase := "alínea \"c\" do inciso II do art. 8º" },
  { citing := { art := BrLaw.Norms.Lei9250_1995.art36, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9250_1995.art10, path := "", idx := none }, phrase := "art. 10" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei9250_1995Refs
