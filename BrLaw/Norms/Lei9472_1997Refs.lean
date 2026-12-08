import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.Lei9472_1997

/-! Cross-references from Telecomunicações / ANATEL (9.472/1997), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei9472_1997Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei9472_1997.art3, path := "paru", idx := some 12 }, target := { art := BrLaw.Norms.Lei9472_1997.art3, path := "incIV", idx := some 3 }, phrase := "inciso IV do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art23, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art52, path := "incIII/ali_f", idx := some 8 }, phrase := "alínea \"f\" do inciso III do art. 52" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art35, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei9472_1997.art22, path := "", idx := none }, phrase := "art. 22" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art48, path := "par2", idx := some 5 }, target := { art := BrLaw.Norms.Lei9472_1997.art81, path := "incII", idx := some 1 }, phrase := "inciso II do art. 81" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art49, path := "", idx := none }, target := { art := BrLaw.Norms.CF88.art165, path := "par5", idx := some 7 }, phrase := "§ 5º do art. 165" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art49, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei9472_1997.art81, path := "incII", idx := some 1 }, phrase := "inciso II do art. 81" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art52, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9472_1997.anexo_III, path := "", idx := none }, phrase := "Anexo III" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art58, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9472_1997.art56, path := "", idx := none }, phrase := "arts. 56 e 57" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art58, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9472_1997.art57, path := "", idx := none }, phrase := "arts. 56 e 57" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art80, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei9472_1997.art81, path := "incII", idx := some 1 }, phrase := "inciso II do art. 81" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art86, path := "paru/incI", idx := some 1 }, target := { art := BrLaw.Norms.Lei9472_1997.art108, path := "", idx := none }, phrase := "art. 108" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art86, path := "paru/incII", idx := some 2 }, target := { art := BrLaw.Norms.Lei9472_1997.art6, path := "", idx := none }, phrase := "art. 6º" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art94, path := "par2", idx := some 3 }, target := { art := BrLaw.Norms.Lei9472_1997.art117, path := "", idx := none }, phrase := "art. 117" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art96, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei9472_1997.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art96, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei9472_1997.art213, path := "", idx := none }, phrase := "art. 213" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art97, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei9472_1997.art7, path := "", idx := none }, phrase := "art. 7º" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art98, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei9472_1997.art7, path := "", idx := none }, phrase := "art. 7º" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art114, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei9472_1997.art97, path := "", idx := none }, phrase := "art. 97" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art114, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei9472_1997.art87, path := "", idx := none }, phrase := "art. 87" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art117, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei9472_1997.art94, path := "", idx := none }, phrase := "art. 94" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art117, path := "paru", idx := some 2 }, target := { art := BrLaw.Norms.Lei9472_1997.art117, path := "incII", idx := some 1 }, phrase := "inciso II deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art119, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9472_1997.art91, path := "", idx := none }, phrase := "art. 91" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art119, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9472_1997.art92, path := "", idx := none }, phrase := "art. 92" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art122, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9472_1997.art124, path := "", idx := none }, phrase := "art. 124" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art129, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9472_1997.art136, path := "par2", idx := some 1 }, phrase := "§ 2º do art. 136" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art130_A, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei9472_1997.art129, path := "", idx := none }, phrase := "art. 129" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art136, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei9472_1997.art98, path := "", idx := none }, phrase := "art. 98" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art136, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei9472_1997.art88, path := "", idx := none }, phrase := "arts. 88 a 92" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art136, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei9472_1997.art89, path := "", idx := none }, phrase := "arts. 88 a 92" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art136, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei9472_1997.art90, path := "", idx := none }, phrase := "arts. 88 a 92" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art136, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei9472_1997.art91, path := "", idx := none }, phrase := "arts. 88 a 92" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art136, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei9472_1997.art92, path := "", idx := none }, phrase := "arts. 88 a 92" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art144_A, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei9472_1997.art144_B, path := "", idx := none }, phrase := "art. 144-B" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art144_B, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9472_1997.art144_A, path := "", idx := none }, phrase := "art. 144-A" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art144_B, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei9472_1997.art144_A, path := "incIV", idx := some 3 }, phrase := "inciso IV do art. 144-A" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art144_C, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9472_1997.art144_B, path := "", idx := none }, phrase := "art. 144-B" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art147, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9472_1997.art145, path := "", idx := none }, phrase := "art. 145" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art156, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9472_1997.art145, path := "", idx := none }, phrase := "art. 145" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art164, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei9472_1997.art88, path := "", idx := none }, phrase := "arts. 88 a 90" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art164, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei9472_1997.art89, path := "", idx := none }, phrase := "arts. 88 a 90" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art164, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei9472_1997.art90, path := "", idx := none }, phrase := "arts. 88 a 90" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art165, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9472_1997.art91, path := "", idx := none }, phrase := "arts. 91 e 92" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art165, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9472_1997.art92, path := "", idx := none }, phrase := "arts. 91 e 92" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art186, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9472_1997.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art188, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9472_1997.art84, path := "", idx := none }, phrase := "art. 84" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art188, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9472_1997.art71, path := "", idx := none }, phrase := "art. 71" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art189, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9472_1997.art187, path := "", idx := none }, phrase := "art. 187" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art192, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9472_1997.art187, path := "", idx := none }, phrase := "art. 187" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art193, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9472_1997.art187, path := "", idx := none }, phrase := "art. 187" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art195, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9472_1997.art187, path := "", idx := none }, phrase := "art. 187" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art198, path := "par2", idx := some 9 }, target := { art := BrLaw.Norms.Lei9472_1997.art198, path := "incI", idx := some 0 }, phrase := "incisos I a III deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art198, path := "par2", idx := some 9 }, target := { art := BrLaw.Norms.Lei9472_1997.art198, path := "incII", idx := some 1 }, phrase := "incisos I a III deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art198, path := "par2", idx := some 9 }, target := { art := BrLaw.Norms.Lei9472_1997.art198, path := "incIII", idx := some 2 }, phrase := "incisos I a III deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art199, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9472_1997.art80, path := "", idx := none }, phrase := "art. 80" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art202, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9472_1997.art98, path := "", idx := none }, phrase := "art. 98" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art207, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9472_1997.art187, path := "", idx := none }, phrase := "art. 187" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art207, path := "par3", idx := some 4 }, target := { art := BrLaw.Norms.Lei9472_1997.art208, path := "", idx := none }, phrase := "art. 208" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art213, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei9472_1997.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art214, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei9472_1997.art207, path := "", idx := none }, phrase := "art. 207" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art214, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei9472_1997.art214, path := "incIII", idx := some 2 }, phrase := "incisos III e IV deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art214, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei9472_1997.art214, path := "incIV", idx := some 3 }, phrase := "incisos III e IV deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art214, path := "incVI", idx := some 5 }, target := { art := BrLaw.Norms.Lei9472_1997.art214, path := "incIII", idx := some 2 }, phrase := "incisos III e IV deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9472_1997.art214, path := "incVI", idx := some 5 }, target := { art := BrLaw.Norms.Lei9472_1997.art214, path := "incIV", idx := some 3 }, phrase := "incisos III e IV deste artigo" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei9472_1997Refs
