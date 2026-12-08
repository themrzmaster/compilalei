import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.LC123_2006
import BrLaw.Norms.Lei8080_1990
import BrLaw.Norms.Lei9782_1999

/-! Cross-references from Vigilância Sanitária / ANVISA (9.782/1999), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei9782_1999Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei9782_1999.art1, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8080_1990.art6, path := "par1", idx := some 19 }, phrase := "§ 1º do art. 6º" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art1, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8080_1990.art15, path := "", idx := none }, phrase := "arts. 15 a 18" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art1, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8080_1990.art16, path := "", idx := none }, phrase := "arts. 15 a 18" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art1, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8080_1990.art17, path := "", idx := none }, phrase := "arts. 15 a 18" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art1, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8080_1990.art18, path := "", idx := none }, phrase := "arts. 15 a 18" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art7, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9782_1999.art2, path := "", idx := none }, phrase := "art. 2º" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art7, path := "incVI", idx := some 5 }, target := { art := BrLaw.Norms.Lei9782_1999.art23, path := "", idx := none }, phrase := "art. 23" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art7, path := "incVII", idx := some 6 }, target := { art := BrLaw.Norms.Lei9782_1999.art8, path := "", idx := none }, phrase := "art. 8º" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art7, path := "incVIII", idx := some 7 }, target := { art := BrLaw.Norms.Lei9782_1999.art8, path := "", idx := none }, phrase := "art. 8º" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art7, path := "incXXII", idx := some 21 }, target := { art := BrLaw.Norms.Lei9782_1999.art8, path := "", idx := none }, phrase := "art. 8º" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art7, path := "par1", idx := some 31 }, target := { art := BrLaw.Norms.Lei9782_1999.art7, path := "incI", idx := some 0 }, phrase := "incisos I, V, VIII, IX, XV, XVI, XVII, XVIII e XIX deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art7, path := "par1", idx := some 31 }, target := { art := BrLaw.Norms.Lei9782_1999.art7, path := "incV", idx := some 4 }, phrase := "incisos I, V, VIII, IX, XV, XVI, XVII, XVIII e XIX deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art7, path := "par1", idx := some 31 }, target := { art := BrLaw.Norms.Lei9782_1999.art7, path := "incVIII", idx := some 7 }, phrase := "incisos I, V, VIII, IX, XV, XVI, XVII, XVIII e XIX deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art7, path := "par1", idx := some 31 }, target := { art := BrLaw.Norms.Lei9782_1999.art7, path := "incIX", idx := some 8 }, phrase := "incisos I, V, VIII, IX, XV, XVI, XVII, XVIII e XIX deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art7, path := "par1", idx := some 31 }, target := { art := BrLaw.Norms.Lei9782_1999.art7, path := "incXV", idx := some 14 }, phrase := "incisos I, V, VIII, IX, XV, XVI, XVII, XVIII e XIX deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art7, path := "par1", idx := some 31 }, target := { art := BrLaw.Norms.Lei9782_1999.art7, path := "incXVI", idx := some 15 }, phrase := "incisos I, V, VIII, IX, XV, XVI, XVII, XVIII e XIX deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art7, path := "par1", idx := some 31 }, target := { art := BrLaw.Norms.Lei9782_1999.art7, path := "incXVII", idx := some 16 }, phrase := "incisos I, V, VIII, IX, XV, XVI, XVII, XVIII e XIX deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art7, path := "par1", idx := some 31 }, target := { art := BrLaw.Norms.Lei9782_1999.art7, path := "incXVIII", idx := some 17 }, phrase := "incisos I, V, VIII, IX, XV, XVI, XVII, XVIII e XIX deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art7, path := "par1", idx := some 31 }, target := { art := BrLaw.Norms.Lei9782_1999.art7, path := "incXIX", idx := some 18 }, phrase := "incisos I, V, VIII, IX, XV, XVI, XVII, XVIII e XIX deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art7, path := "par4", idx := some 34 }, target := { art := BrLaw.Norms.Lei9782_1999.art8, path := "", idx := none }, phrase := "art. 8º" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art7, path := "par4", idx := some 34 }, target := { art := BrLaw.Norms.Lei9782_1999.art7, path := "par1", idx := some 31 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art7, path := "par5", idx := some 35 }, target := { art := BrLaw.Norms.Lei9782_1999.art7, path := "par1", idx := some 31 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art7, path := "par7", idx := some 37 }, target := { art := BrLaw.Norms.Lei9782_1999.art7, path := "incX", idx := some 9 }, phrase := "inciso X deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art8, path := "par3", idx := some 13 }, target := { art := BrLaw.Norms.Lei9782_1999.art8, path := "par1", idx := some 0 }, phrase := "§§ 1º e 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art8, path := "par3", idx := some 13 }, target := { art := BrLaw.Norms.Lei9782_1999.art8, path := "par2", idx := some 12 }, phrase := "§§ 1º e 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art10, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.CF88.art52, path := "incIII/ali_f", idx := some 8 }, phrase := "alínea \"f\" do inciso III do art. 52" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art13, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei9782_1999.art13, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art17, path := "", idx := none }, target := { art := BrLaw.Norms.Lei9782_1999.anexo_I, path := "", idx := none }, phrase := "Anexo I" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art22, path := "paru", idx := some 10 }, target := { art := BrLaw.Norms.Lei9782_1999.art22, path := "incI", idx := some 0 }, phrase := "incisos I, II e VII deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art22, path := "paru", idx := some 10 }, target := { art := BrLaw.Norms.Lei9782_1999.art22, path := "incII", idx := some 1 }, phrase := "incisos I, II e VII deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art22, path := "paru", idx := some 10 }, target := { art := BrLaw.Norms.Lei9782_1999.art22, path := "incVII", idx := some 6 }, phrase := "incisos I, II e VII deste artigo" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art23, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei9782_1999.anexo_II, path := "", idx := none }, phrase := "Anexo II" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art23, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei9782_1999.art8, path := "", idx := none }, phrase := "art. 8º" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art23, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei9782_1999.anexo_II, path := "", idx := none }, phrase := "Anexo II" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art23, path := "par5", idx := some 4 }, target := { art := BrLaw.Norms.Lei9782_1999.art7, path := "par1", idx := some 31 }, phrase := "§ 1º do art. 7º" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art23, path := "par8", idx := some 7 }, target := { art := BrLaw.Norms.Lei9782_1999.art41, path := "par3", idx := some 2 }, phrase := "§ 3º do art. 41" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art23, path := "par9", idx := some 8 }, target := { art := BrLaw.Norms.LC123_2006.art18_A, path := "", idx := none }, phrase := "art. 18-A" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art23, path := "par10", idx := some 9 }, target := { art := BrLaw.Norms.Lei9782_1999.anexo_II, path := "", idx := none }, phrase := "Anexo II" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art29, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei9782_1999.art10, path := "", idx := none }, phrase := "art. 10" },
  { citing := { art := BrLaw.Norms.Lei9782_1999.art29, path := "paru", idx := some 2 }, target := { art := BrLaw.Norms.Lei9782_1999.art29, path := "incI", idx := some 0 }, phrase := "inciso I deste artigo" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei9782_1999Refs
