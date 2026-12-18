import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.LC214_2025
import BrLaw.Norms.Lei10931_2004
import BrLaw.Norms.Lei11033_2004
import BrLaw.Norms.Lei12546_2011
import BrLaw.Norms.Lei13097_2015
import BrLaw.Norms.Lei15588_2026
import BrLaw.Norms.Lei9430_1996
import BrLaw.Norms.Lei9514_1997

/-! Cross-references from Lei 15.588/2026, each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei15588_2026Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei15588_2026.art1, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art149, path := "", idx := none }, phrase := "art. 149, caput" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art4, path := "", idx := none }, target := { art := BrLaw.Norms.Lei15588_2026.art2, path := "", idx := none }, phrase := "caput do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art4, path := "", idx := none }, target := { art := BrLaw.Norms.Lei15588_2026.art5, path := "", idx := none }, phrase := "art. 5º" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art5, path := "par1", idx := some 3 }, target := { art := BrLaw.Norms.Lei15588_2026.art2, path := "incVI", idx := some 5 }, phrase := "inciso VI do caput do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art5, path := "par2", idx := some 4 }, target := { art := BrLaw.Norms.Lei15588_2026.art2, path := "incVI", idx := some 5 }, phrase := "inciso VI do caput do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art7, path := "", idx := none }, target := { art := BrLaw.Norms.Lei15588_2026.art5, path := "", idx := none }, phrase := "caput do art. 5º" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art7, path := "par1/incIV", idx := some 4 }, target := { art := BrLaw.Norms.Lei15588_2026.art5, path := "incII", idx := some 1 }, phrase := "inciso II do caput do art. 5º" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art7, path := "par2", idx := some 5 }, target := { art := BrLaw.Norms.Lei15588_2026.art2, path := "", idx := none }, phrase := "caput do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art9, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.CF88.art149, path := "par5", idx := some 12 }, phrase := "§ 5º do art. 149" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art9, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.CF88.art150, path := "incIII/ali_c", idx := some 5 }, phrase := "alínea \"c\" do inciso III do art. 150" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art12, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei15588_2026.art11, path := "par2", idx := some 1 }, phrase := "§ 2º do art. 11" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art12, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Lei15588_2026.art2, path := "", idx := none }, phrase := "caput do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art12, path := "par3", idx := some 4 }, target := { art := BrLaw.Norms.Lei9430_1996.art44, path := "", idx := none }, phrase := "art. 44" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art12, path := "par3", idx := some 4 }, target := { art := BrLaw.Norms.Lei9430_1996.art61, path := "", idx := none }, phrase := "art. 61" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art13, path := "par3", idx := some 9 }, target := { art := BrLaw.Norms.Lei15588_2026.art13, path := "par2", idx := some 8 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art17, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art153, path := "incVIII", idx := some 7 }, phrase := "art. 153, caput, inciso VIII" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art19, path := "par1/incI", idx := some 1 }, target := { art := BrLaw.Norms.Lei15588_2026.anexo_I, path := "", idx := none }, phrase := "Anexo I" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art19, path := "par2/incII/ali_a", idx := some 7 }, target := { art := BrLaw.Norms.Lei15588_2026.anexo_II, path := "", idx := none }, phrase := "Anexo II" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art19, path := "par2/incII/ali_c", idx := some 9 }, target := { art := BrLaw.Norms.Lei15588_2026.anexo_III, path := "", idx := none }, phrase := "Anexo III" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art19, path := "par4/incI/ali_d", idx := some 16 }, target := { art := BrLaw.Norms.Lei15588_2026.art19, path := "par4/incIV", idx := some 24 }, phrase := "inciso IV deste parágrafo" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art19, path := "par4/incIV", idx := some 24 }, target := { art := BrLaw.Norms.Lei15588_2026.art22, path := "incI", idx := some 0 }, phrase := "art. 22, caput, inciso I" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art19, path := "par4/incV/ali_a", idx := some 26 }, target := { art := BrLaw.Norms.Lei13097_2015.art15, path := "par1/incII", idx := some 4 }, phrase := "art. 15, § 1º, inciso II" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art19, path := "par6", idx := some 29 }, target := { art := BrLaw.Norms.CF88.art24, path := "par3", idx := some 22 }, phrase := "art. 24, § 3º" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art19, path := "par6", idx := some 29 }, target := { art := BrLaw.Norms.CF88.art156_A, path := "par9", idx := some 55 }, phrase := "art. 156-A, § 9º" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art19, path := "par7", idx := some 30 }, target := { art := BrLaw.Norms.Lei15588_2026.art24, path := "par3", idx := some 8 }, phrase := "art. 24, § 3º" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art20, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.LC214_2025.art149, path := "", idx := none }, phrase := "art. 149" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art20, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei15588_2026.anexo_II, path := "", idx := none }, phrase := "Anexo II" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art20, path := "paru", idx := some 8 }, target := { art := BrLaw.Norms.Lei15588_2026.art4, path := "", idx := none }, phrase := "art. 4º" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art22, path := "incI/ali_b", idx := some 2 }, target := { art := BrLaw.Norms.LC214_2025.art5, path := "par2", idx := some 16 }, phrase := "art. 5º, § 2º" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art22, path := "incII", idx := some 3 }, target := { art := BrLaw.Norms.Lei15588_2026.art19, path := "par1/incII", idx := some 2 }, phrase := "art. 19, § 1º, inciso II" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art22, path := "incIV", idx := some 7 }, target := { art := BrLaw.Norms.Lei15588_2026.anexo_VI, path := "", idx := none }, phrase := "Anexo VI" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art22, path := "par1/incII/ali_b", idx := some 12 }, target := { art := BrLaw.Norms.LC214_2025.art5, path := "par2", idx := some 16 }, phrase := "art. 5º, § 2º" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art23, path := "", idx := none }, target := { art := BrLaw.Norms.LC214_2025.art244, path := "", idx := none }, phrase := "art. 244" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art24, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei15588_2026.art19, path := "", idx := none }, phrase := "art. 19" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art24, path := "par1/incI", idx := some 3 }, target := { art := BrLaw.Norms.LC214_2025.art434, path := "par2", idx := some 5 }, phrase := "art. 434, § 2º" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art24, path := "par2", idx := some 7 }, target := { art := BrLaw.Norms.Lei15588_2026.art19, path := "", idx := none }, phrase := "art. 19" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art24, path := "par4/incIV", idx := some 17 }, target := { art := BrLaw.Norms.LC214_2025.art434, path := "par2-A", idx := some 6 }, phrase := "art. 434, § 2º-A" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art25, path := "", idx := none }, target := { art := BrLaw.Norms.LC214_2025.art76, path := "par3", idx := some 2 }, phrase := "art. 76, § 3º" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art26, path := "", idx := none }, target := { art := BrLaw.Norms.LC214_2025.art434, path := "par4", idx := some 8 }, phrase := "art. 434, § 4º" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art28, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.LC214_2025.art414, path := "", idx := none }, phrase := "art. 414" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art28, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.LC214_2025.art423, path := "", idx := none }, phrase := "art. 423" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art28, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.LC214_2025.art430, path := "", idx := none }, phrase := "art. 430" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art28, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.LC214_2025.art431, path := "", idx := none }, phrase := "art. 431" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art28, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.LC214_2025.art434, path := "", idx := none }, phrase := "art. 434" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art28, path := "par1/incII", idx := some 2 }, target := { art := BrLaw.Norms.Lei15588_2026.art30, path := "", idx := none }, phrase := "art. 30" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art28, path := "par4", idx := some 6 }, target := { art := BrLaw.Norms.LC214_2025.art430, path := "incI", idx := some 0 }, phrase := "art. 430, caput, inciso I" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art30, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.LC214_2025.art433, path := "", idx := none }, phrase := "art. 433" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art30, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.LC214_2025.art418, path := "", idx := none }, phrase := "art. 418" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art30, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei9430_1996.art73, path := "", idx := none }, phrase := "art. 73" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art30, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei9430_1996.art74, path := "", idx := none }, phrase := "art. 74" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art32, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.adct_art130, path := "", idx := none }, phrase := "art. 130, caput" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art32, path := "", idx := none }, target := { art := BrLaw.Norms.LC214_2025.art350, path := "", idx := none }, phrase := "art. 350" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art33, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei12546_2011.art20, path := "", idx := none }, phrase := "art. 20" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art36, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei10931_2004.art12, path := "", idx := none }, phrase := "arts. 12 a 17" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art36, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei10931_2004.art13, path := "", idx := none }, phrase := "arts. 12 a 17" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art36, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei10931_2004.art14, path := "", idx := none }, phrase := "arts. 12 a 17" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art36, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei10931_2004.art15, path := "", idx := none }, phrase := "arts. 12 a 17" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art36, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei10931_2004.art16, path := "", idx := none }, phrase := "arts. 12 a 17" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art36, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei10931_2004.art17, path := "", idx := none }, phrase := "arts. 12 a 17" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art36, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei9514_1997.art6, path := "", idx := none }, phrase := "art. 6º" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art36, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei13097_2015.art63, path := "", idx := none }, phrase := "art. 63" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art36, path := "paru", idx := some 4 }, target := { art := BrLaw.Norms.Lei11033_2004.art3, path := "incIII", idx := some 2 }, phrase := "inciso III do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art38, path := "", idx := none }, target := { art := BrLaw.Norms.Lei15588_2026.art36, path := "", idx := none }, phrase := "arts. 36 e 37" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art38, path := "", idx := none }, target := { art := BrLaw.Norms.Lei15588_2026.art37, path := "", idx := none }, phrase := "arts. 36 e 37" },
  { citing := { art := BrLaw.Norms.Lei15588_2026.art40, path := "paru", idx := some 5 }, target := { art := BrLaw.Norms.Lei15588_2026.art31, path := "", idx := none }, phrase := "art. 31" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei15588_2026Refs
