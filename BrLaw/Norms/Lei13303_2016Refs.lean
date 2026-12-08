import BrLaw.Kernel.Basic
import BrLaw.Norms.CF88
import BrLaw.Norms.LC101_2000
import BrLaw.Norms.LC123_2006
import BrLaw.Norms.LC64_1990
import BrLaw.Norms.Lei10973_2004
import BrLaw.Norms.Lei12846_2013
import BrLaw.Norms.Lei13303_2016
import BrLaw.Norms.Lei6404_1976
import BrLaw.Norms.Lei8248_1991

/-! Cross-references from Estatais (13.303/2016), each proved `.vigente` by Lean's kernel. -/

namespace BrLaw.Norms.Lei13303_2016Refs

def refs_0 : List Ref := [
  { citing := { art := BrLaw.Norms.Lei13303_2016.art1, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei13303_2016.art2, path := "", idx := none }, phrase := "arts. 2º, 3º, 4º, 5º, 6º, 7º, 8º, 11, 12 e 27" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art1, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei13303_2016.art3, path := "", idx := none }, phrase := "arts. 2º, 3º, 4º, 5º, 6º, 7º, 8º, 11, 12 e 27" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art1, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei13303_2016.art4, path := "", idx := none }, phrase := "arts. 2º, 3º, 4º, 5º, 6º, 7º, 8º, 11, 12 e 27" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art1, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei13303_2016.art5, path := "", idx := none }, phrase := "arts. 2º, 3º, 4º, 5º, 6º, 7º, 8º, 11, 12 e 27" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art1, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei13303_2016.art6, path := "", idx := none }, phrase := "arts. 2º, 3º, 4º, 5º, 6º, 7º, 8º, 11, 12 e 27" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art1, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei13303_2016.art7, path := "", idx := none }, phrase := "arts. 2º, 3º, 4º, 5º, 6º, 7º, 8º, 11, 12 e 27" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art1, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei13303_2016.art8, path := "", idx := none }, phrase := "arts. 2º, 3º, 4º, 5º, 6º, 7º, 8º, 11, 12 e 27" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art1, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei13303_2016.art11, path := "", idx := none }, phrase := "arts. 2º, 3º, 4º, 5º, 6º, 7º, 8º, 11, 12 e 27" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art1, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei13303_2016.art12, path := "", idx := none }, phrase := "arts. 2º, 3º, 4º, 5º, 6º, 7º, 8º, 11, 12 e 27" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art1, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei13303_2016.art27, path := "", idx := none }, phrase := "arts. 2º, 3º, 4º, 5º, 6º, 7º, 8º, 11, 12 e 27" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art1, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.LC101_2000.art2, path := "incIII", idx := some 2 }, phrase := "inciso III do art. 2º" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art1, path := "par5", idx := some 4 }, target := { art := BrLaw.Norms.Lei6404_1976.art279, path := "", idx := none }, phrase := "art. 279" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art2, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.CF88.art173, path := "", idx := none }, phrase := "caput do art. 173" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art2, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.CF88.art37, path := "incXX", idx := some 22 }, phrase := "inciso XX do art. 37" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art15, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei6404_1976.art246, path := "", idx := none }, phrase := "art. 246" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art17, path := "incIII", idx := some 8 }, target := { art := BrLaw.Norms.LC64_1990.art1, path := "incI", idx := some 0 }, phrase := "inciso I do caput do art. 1º" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art18, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6404_1976.art142, path := "", idx := none }, phrase := "art. 142" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art18, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei13303_2016.art13, path := "incIII", idx := some 2 }, phrase := "inciso III do art. 13" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art18, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei13303_2016.art10, path := "", idx := none }, phrase := "art. 10" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art22, path := "", idx := none }, target := { art := BrLaw.Norms.Lei6404_1976.art141, path := "", idx := none }, phrase := "art. 141" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art22, path := "par3", idx := some 11 }, target := { art := BrLaw.Norms.Lei13303_2016.art19, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 19" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art22, path := "par4", idx := some 12 }, target := { art := BrLaw.Norms.Lei13303_2016.art19, path := "par2", idx := some 1 }, phrase := "§ 2º do art. 19" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art28, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13303_2016.art29, path := "", idx := none }, phrase := "arts. 29 e 30" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art28, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13303_2016.art30, path := "", idx := none }, phrase := "arts. 29 e 30" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art28, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.LC123_2006.art42, path := "", idx := none }, phrase := "arts. 42 a 49" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art28, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.LC123_2006.art43, path := "", idx := none }, phrase := "arts. 42 a 49" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art28, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.LC123_2006.art44, path := "", idx := none }, phrase := "arts. 42 a 49" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art28, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.LC123_2006.art45, path := "", idx := none }, phrase := "arts. 42 a 49" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art28, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.LC123_2006.art46, path := "", idx := none }, phrase := "arts. 42 a 49" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art28, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.LC123_2006.art47, path := "", idx := none }, phrase := "arts. 42 a 49" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art28, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.LC123_2006.art48, path := "", idx := none }, phrase := "arts. 42 a 49" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art28, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.LC123_2006.art49, path := "", idx := none }, phrase := "arts. 42 a 49" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art28, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei13303_2016.art27, path := "par3", idx := some 4 }, phrase := "§ 3º do art. 27" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art29, path := "incXIV", idx := some 13 }, target := { art := BrLaw.Norms.Lei10973_2004.art3, path := "", idx := none }, phrase := "arts. 3º, 4º, 5º e 20" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art29, path := "incXIV", idx := some 13 }, target := { art := BrLaw.Norms.Lei10973_2004.art4, path := "", idx := none }, phrase := "arts. 3º, 4º, 5º e 20" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art29, path := "incXIV", idx := some 13 }, target := { art := BrLaw.Norms.Lei10973_2004.art5, path := "", idx := none }, phrase := "arts. 3º, 4º, 5º e 20" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art29, path := "incXIV", idx := some 13 }, target := { art := BrLaw.Norms.Lei10973_2004.art20, path := "", idx := none }, phrase := "arts. 3º, 4º, 5º e 20" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art31, path := "par5", idx := some 10 }, target := { art := BrLaw.Norms.Lei13303_2016.art80, path := "", idx := none }, phrase := "art. 80" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art32, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei13303_2016.art29, path := "", idx := none }, phrase := "art. 29" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art34, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13303_2016.art51, path := "incI", idx := some 0 }, phrase := "inciso I do art. 51" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art35, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13303_2016.art34, path := "", idx := none }, phrase := "art. 34" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art36, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13303_2016.art64, path := "", idx := none }, phrase := "art. 64" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art37, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13303_2016.art83, path := "", idx := none }, phrase := "art. 83" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art37, path := "", idx := none }, target := { art := BrLaw.Norms.Lei12846_2013.art23, path := "", idx := none }, phrase := "art. 23" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art42, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei13303_2016.art42, path := "par1", idx := some 28 }, phrase := "§§ 1º e 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art42, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei13303_2016.art42, path := "par3", idx := some 40 }, phrase := "§§ 1º e 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art42, path := "incVI", idx := some 5 }, target := { art := BrLaw.Norms.Lei13303_2016.art42, path := "par1", idx := some 28 }, phrase := "§§ 1º, 2º e 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art42, path := "incVI", idx := some 5 }, target := { art := BrLaw.Norms.Lei13303_2016.art42, path := "par2", idx := some 37 }, phrase := "§§ 1º, 2º e 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art42, path := "incVI", idx := some 5 }, target := { art := BrLaw.Norms.Lei13303_2016.art42, path := "par3", idx := some 40 }, phrase := "§§ 1º, 2º e 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art42, path := "par1", idx := some 28 }, target := { art := BrLaw.Norms.Lei13303_2016.art42, path := "incV", idx := some 4 }, phrase := "incisos V e VI do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art42, path := "par1", idx := some 28 }, target := { art := BrLaw.Norms.Lei13303_2016.art42, path := "incVI", idx := some 5 }, phrase := "incisos V e VI do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art43, path := "par1", idx := some 6 }, target := { art := BrLaw.Norms.Lei13303_2016.art43, path := "incVI", idx := some 5 }, phrase := "inciso VI do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art44, path := "par2", idx := some 4 }, target := { art := BrLaw.Norms.Lei13303_2016.art44, path := "incII", idx := some 1 }, phrase := "incisos II e III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art44, path := "par2", idx := some 4 }, target := { art := BrLaw.Norms.Lei13303_2016.art44, path := "incIII", idx := some 2 }, phrase := "incisos II e III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art44, path := "par4", idx := some 6 }, target := { art := BrLaw.Norms.Lei13303_2016.art44, path := "par3", idx := some 5 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art49, path := "incI", idx := some 0 }, target := { art := BrLaw.Norms.Lei13303_2016.art29, path := "", idx := none }, phrase := "art. 29" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art49, path := "incII", idx := some 1 }, target := { art := BrLaw.Norms.Lei13303_2016.art28, path := "par3", idx := some 2 }, phrase := "§ 3º do art. 28" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art52, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13303_2016.art32, path := "incIII", idx := some 2 }, phrase := "inciso III do art. 32" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art54, path := "par1", idx := some 8 }, target := { art := BrLaw.Norms.Lei13303_2016.art32, path := "incIII", idx := some 2 }, phrase := "inciso III do art. 32" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art54, path := "par2", idx := some 9 }, target := { art := BrLaw.Norms.Lei13303_2016.art54, path := "incIII", idx := some 2 }, phrase := "incisos III, IV, V e VII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art54, path := "par2", idx := some 9 }, target := { art := BrLaw.Norms.Lei13303_2016.art54, path := "incIV", idx := some 3 }, phrase := "incisos III, IV, V e VII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art54, path := "par2", idx := some 9 }, target := { art := BrLaw.Norms.Lei13303_2016.art54, path := "incV", idx := some 4 }, phrase := "incisos III, IV, V e VII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art54, path := "par2", idx := some 9 }, target := { art := BrLaw.Norms.Lei13303_2016.art54, path := "incVII", idx := some 6 }, phrase := "incisos III, IV, V e VII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art54, path := "par7", idx := some 16 }, target := { art := BrLaw.Norms.Lei13303_2016.art54, path := "incVIII", idx := some 7 }, phrase := "inciso VIII do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art54, path := "par8", idx := some 17 }, target := { art := BrLaw.Norms.Lei13303_2016.art54, path := "par7", idx := some 16 }, phrase := "§ 7º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art55, path := "incIII", idx := some 2 }, target := { art := BrLaw.Norms.Lei8248_1991.art3, path := "", idx := none }, phrase := "art. 3º" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art56, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei13303_2016.art57, path := "par1", idx := some 0 }, phrase := "§ 1º do art. 57" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art56, path := "incIV", idx := some 3 }, target := { art := BrLaw.Norms.Lei13303_2016.art34, path := "", idx := none }, phrase := "caput do art. 34" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art57, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei13303_2016.art57, path := "par1", idx := some 0 }, phrase := "§ 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art59, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei13303_2016.art51, path := "", idx := none }, phrase := "caput do art. 51" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art59, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei13303_2016.art51, path := "incV", idx := some 4 }, phrase := "inciso V do caput do art. 51" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art59, path := "par2", idx := some 1 }, target := { art := BrLaw.Norms.Lei13303_2016.art51, path := "incIV", idx := some 3 }, phrase := "inciso IV do caput do art. 51" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art62, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13303_2016.art57, path := "par3", idx := some 2 }, phrase := "§ 3º do art. 57" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art62, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13303_2016.art75, path := "par2/incII", idx := some 3 }, phrase := "inciso II do § 2º do art. 75" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art62, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei13303_2016.art62, path := "par2", idx := some 1 }, phrase := "§ 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art62, path := "par3", idx := some 2 }, target := { art := BrLaw.Norms.Lei13303_2016.art51, path := "incIII", idx := some 2 }, phrase := "inciso III do caput do art. 51" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art62, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei13303_2016.art62, path := "par1", idx := some 0 }, phrase := "§§ 1º e 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art62, path := "par4", idx := some 3 }, target := { art := BrLaw.Norms.Lei13303_2016.art62, path := "par2", idx := some 1 }, phrase := "§§ 1º e 2º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art66, path := "par1", idx := some 0 }, target := { art := BrLaw.Norms.Lei13303_2016.art1, path := "", idx := none }, phrase := "art. 1º" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art69, path := "incV", idx := some 4 }, target := { art := BrLaw.Norms.Lei13303_2016.art68, path := "", idx := none }, phrase := "art. 68" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art69, path := "par2", idx := some 11 }, target := { art := BrLaw.Norms.Lei13303_2016.art69, path := "incIII", idx := some 2 }, phrase := "inciso III do caput deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art70, path := "par2", idx := some 4 }, target := { art := BrLaw.Norms.Lei13303_2016.art70, path := "par3", idx := some 5 }, phrase := "§ 3º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art70, path := "par4", idx := some 6 }, target := { art := BrLaw.Norms.Lei13303_2016.art70, path := "par1/incI", idx := some 1 }, phrase := "inciso I do § 1º deste artigo" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art79, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13303_2016.art54, path := "par6", idx := some 15 }, phrase := "§ 6º do art. 54" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art79, path := "paru", idx := some 0 }, target := { art := BrLaw.Norms.Lei13303_2016.art69, path := "incVI", idx := some 5 }, phrase := "inciso VI do caput do art. 69" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art81, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13303_2016.art43, path := "", idx := none }, phrase := "art. 43" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art84, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13303_2016.art83, path := "incIII", idx := some 2 }, phrase := "inciso III do art. 83" },
  { citing := { art := BrLaw.Norms.Lei13303_2016.art95, path := "", idx := none }, target := { art := BrLaw.Norms.Lei13303_2016.art23, path := "", idx := none }, phrase := "art. 23" }
]

theorem refs_0_ok : refs_0.all Ref.ok = true := by decide

end BrLaw.Norms.Lei13303_2016Refs
