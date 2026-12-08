import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.LC123_2006
import BrLaw.Norms.Lei13146_2015
import BrLaw.Norms.Lei8078_1990
import BrLaw.Norms.Lei9503_1997

/-! Cross-references from Estatuto da Pessoa com Deficiência (13.146/2015), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei13146_2015Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei13146_2015.art1, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.CF88.art5, path := "par3", idx := some 115 }, phrase := "§ 3º do art. 5º" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art2, path := "par3", idx := some 6 }, target := { art := BrLaw.Norms.Lei13146_2015.art2, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art9, path := "par1", idx := some 7 }, target := { art := BrLaw.Norms.Lei13146_2015.art9, path := "incVI", idx := some 5 }, phrase := "incisos VI e VII deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art9, path := "par1", idx := some 7 }, target := { art := BrLaw.Norms.Lei13146_2015.art9, path := "incVII", idx := some 6 }, phrase := "incisos VI e VII deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art15, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13146_2015.art14, path := "", idx := none }, phrase := "art. 14" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art22, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei13146_2015.art22, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art24, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13146_2015.art3, path := "incV", idx := some 10 }, phrase := "inciso V do art. 3º" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art28, path := "par1", idx := some 19 }, target := { art := BrLaw.Norms.Lei13146_2015.art28, path := "incI", idx := some 0 }, phrase := "incisos I, II, III, V, VII, VIII, IX, X, XI, XII, XIII, XIV, XV, XVI, XVII e XVIII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art28, path := "par1", idx := some 19 }, target := { art := BrLaw.Norms.Lei13146_2015.art28, path := "incII", idx := some 1 }, phrase := "incisos I, II, III, V, VII, VIII, IX, X, XI, XII, XIII, XIV, XV, XVI, XVII e XVIII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art28, path := "par1", idx := some 19 }, target := { art := BrLaw.Norms.Lei13146_2015.art28, path := "incIII", idx := some 2 }, phrase := "incisos I, II, III, V, VII, VIII, IX, X, XI, XII, XIII, XIV, XV, XVI, XVII e XVIII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art28, path := "par1", idx := some 19 }, target := { art := BrLaw.Norms.Lei13146_2015.art28, path := "incV", idx := some 4 }, phrase := "incisos I, II, III, V, VII, VIII, IX, X, XI, XII, XIII, XIV, XV, XVI, XVII e XVIII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art28, path := "par1", idx := some 19 }, target := { art := BrLaw.Norms.Lei13146_2015.art28, path := "incVII", idx := some 6 }, phrase := "incisos I, II, III, V, VII, VIII, IX, X, XI, XII, XIII, XIV, XV, XVI, XVII e XVIII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art28, path := "par1", idx := some 19 }, target := { art := BrLaw.Norms.Lei13146_2015.art28, path := "incVIII", idx := some 7 }, phrase := "incisos I, II, III, V, VII, VIII, IX, X, XI, XII, XIII, XIV, XV, XVI, XVII e XVIII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art28, path := "par1", idx := some 19 }, target := { art := BrLaw.Norms.Lei13146_2015.art28, path := "incIX", idx := some 8 }, phrase := "incisos I, II, III, V, VII, VIII, IX, X, XI, XII, XIII, XIV, XV, XVI, XVII e XVIII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art28, path := "par1", idx := some 19 }, target := { art := BrLaw.Norms.Lei13146_2015.art28, path := "incX", idx := some 9 }, phrase := "incisos I, II, III, V, VII, VIII, IX, X, XI, XII, XIII, XIV, XV, XVI, XVII e XVIII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art28, path := "par1", idx := some 19 }, target := { art := BrLaw.Norms.Lei13146_2015.art28, path := "incXI", idx := some 10 }, phrase := "incisos I, II, III, V, VII, VIII, IX, X, XI, XII, XIII, XIV, XV, XVI, XVII e XVIII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art28, path := "par1", idx := some 19 }, target := { art := BrLaw.Norms.Lei13146_2015.art28, path := "incXII", idx := some 11 }, phrase := "incisos I, II, III, V, VII, VIII, IX, X, XI, XII, XIII, XIV, XV, XVI, XVII e XVIII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art28, path := "par1", idx := some 19 }, target := { art := BrLaw.Norms.Lei13146_2015.art28, path := "incXIII", idx := some 12 }, phrase := "incisos I, II, III, V, VII, VIII, IX, X, XI, XII, XIII, XIV, XV, XVI, XVII e XVIII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art28, path := "par1", idx := some 19 }, target := { art := BrLaw.Norms.Lei13146_2015.art28, path := "incXIV", idx := some 13 }, phrase := "incisos I, II, III, V, VII, VIII, IX, X, XI, XII, XIII, XIV, XV, XVI, XVII e XVIII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art28, path := "par1", idx := some 19 }, target := { art := BrLaw.Norms.Lei13146_2015.art28, path := "incXV", idx := some 14 }, phrase := "incisos I, II, III, V, VII, VIII, IX, X, XI, XII, XIII, XIV, XV, XVI, XVII e XVIII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art28, path := "par1", idx := some 19 }, target := { art := BrLaw.Norms.Lei13146_2015.art28, path := "incXVI", idx := some 15 }, phrase := "incisos I, II, III, V, VII, VIII, IX, X, XI, XII, XIII, XIV, XV, XVI, XVII e XVIII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art28, path := "par1", idx := some 19 }, target := { art := BrLaw.Norms.Lei13146_2015.art28, path := "incXVII", idx := some 16 }, phrase := "incisos I, II, III, V, VII, VIII, IX, X, XI, XII, XIII, XIV, XV, XVI, XVII e XVIII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art28, path := "par1", idx := some 19 }, target := { art := BrLaw.Norms.Lei13146_2015.art28, path := "incXVIII", idx := some 17 }, phrase := "incisos I, II, III, V, VII, VIII, IX, X, XI, XII, XIII, XIV, XV, XVI, XVII e XVIII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art28, path := "par2", idx := some 20 }, target := { art := BrLaw.Norms.Lei13146_2015.art28, path := "incXI", idx := some 10 }, phrase := "inciso XI do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art32, path := "par3", idx := some 7 }, target := { art := BrLaw.Norms.Lei13146_2015.art32, path := "incI", idx := some 0 }, phrase := "inciso I do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art33, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei13146_2015.art31, path := "", idx := none }, phrase := "arts. 31 e 32" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art33, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei13146_2015.art32, path := "", idx := none }, phrase := "arts. 31 e 32" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art36, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei13146_2015.art2, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art45, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei13146_2015.art45, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art45, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei13146_2015.art45, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art47, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei9503_1997.art181, path := "incXX", idx := some 19 }, phrase := "inciso XX do art. 181" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art47, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei13146_2015.art47, path := "par2", idx := some 1 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art49, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13146_2015.art46, path := "", idx := none }, phrase := "arts. 46 e 48" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art49, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13146_2015.art48, path := "", idx := none }, phrase := "arts. 46 e 48" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art58, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei13146_2015.art58, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art63, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei13146_2015.art63, path := "par2", idx := some 1 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art64, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13146_2015.art63, path := "", idx := none }, phrase := "art. 63" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art64, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13146_2015.art54, path := "incIII", idx := some 2 }, phrase := "inciso III do art. 54" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art69, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8078_1990.art30, path := "", idx := none }, phrase := "arts. 30 a 41" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art69, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8078_1990.art31, path := "", idx := none }, phrase := "arts. 30 a 41" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art69, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8078_1990.art32, path := "", idx := none }, phrase := "arts. 30 a 41" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art69, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8078_1990.art33, path := "", idx := none }, phrase := "arts. 30 a 41" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art69, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8078_1990.art34, path := "", idx := none }, phrase := "arts. 30 a 41" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art69, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8078_1990.art35, path := "", idx := none }, phrase := "arts. 30 a 41" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art69, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8078_1990.art36, path := "", idx := none }, phrase := "arts. 30 a 41" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art69, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8078_1990.art37, path := "", idx := none }, phrase := "arts. 30 a 41" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art69, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8078_1990.art38, path := "", idx := none }, phrase := "arts. 30 a 41" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art69, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8078_1990.art39, path := "", idx := none }, phrase := "arts. 30 a 41" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art69, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8078_1990.art40, path := "", idx := none }, phrase := "arts. 30 a 41" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art69, path := "", idx := none }, target := { art := BrLaw.Norms.Lei8078_1990.art41, path := "", idx := none }, phrase := "arts. 30 a 41" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art69, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei13146_2015.art67, path := "", idx := none }, phrase := "art. 67" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art69, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei8078_1990.art36, path := "", idx := none }, phrase := "arts. 36 a 38" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art69, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei8078_1990.art37, path := "", idx := none }, phrase := "arts. 36 a 38" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art69, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei8078_1990.art38, path := "", idx := none }, phrase := "arts. 36 a 38" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art70, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13146_2015.art67, path := "", idx := none }, phrase := "art. 67" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art76, path := "par1/incIII", idx := some 3 }, target := { art := BrLaw.Norms.Lei13146_2015.art67, path := "", idx := none }, phrase := "art. 67" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art88, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei13146_2015.art88, path := "par2", idx := some 1 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art88, path := "par4", idx := some 5 }, target := { art := BrLaw.Norms.Lei13146_2015.art88, path := "par2", idx := some 1 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art122, path := "", idx := none }, target := { art := BrLaw.Norms.LC123_2006.art1, path := "par3", idx := some 6 }, phrase := "§ 3º do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art124, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13146_2015.art2, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art125, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei13146_2015.art28, path := "par2", idx := some 20 }, phrase := "§ 2º do art. 28" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art125, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei13146_2015.art44, path := "par6", idx := some 5 }, phrase := "§ 6º do art. 44" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art125, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei13146_2015.art45, path := "", idx := none }, phrase := "art. 45" },
  { citing := { art := BrLaw.Norms.Lei13146_2015.art125, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei13146_2015.art49, path := "", idx := none }, phrase := "art. 49" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei13146_2015Refs
