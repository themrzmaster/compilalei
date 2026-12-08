import BrLaw.Kernel.Basic

/-! Official compiled per-article structure of Lei 7.689/1988 (urn:lex:br:federal:lei:1988-12-15;7689).
    Articles/Annexes: 13, total provisions: 40. -/

namespace BrLaw.Norms.Lei7689_1988

def art1 : Art :=
  { norma := "lei7689_1988", urn := "urn:lex:br:federal:lei:1988-12-15;7689", kind := .lei, id := "art1", status := .vigente,
    subs := [] }

def art2 : Art :=
  { norma := "lei7689_1988", urn := "urn:lex:br:federal:lei:1988-12-15;7689", kind := .lei, id := "art2", status := .vigente,
    subs := [
      ("par1", .vigente),
      ("par1/ali_a", .vigente),
      ("par1/ali_b", .vigente),
      ("par1/ali_c", .vigente),
      ("par2", .vigente)
    ] }

def art3 : Art :=
  { norma := "lei7689_1988", urn := "urn:lex:br:federal:lei:1988-12-15;7689", kind := .lei, id := "art3", status := .vigente,
    subs := [
      ("incI", .vigente),
      ("incII", .revogado),
      ("incII-A", .vigente),
      ("incII-B", .vigente),
      ("incII-B/ali_a", .vigente),
      ("incII-B/ali_b", .vigente),
      ("incII-C", .vigente),
      ("incII-C/ali_a", .vigente),
      ("incII-C/ali_b", .vigente),
      ("incIII", .vigente),
      ("incIV", .vigente),
      ("incV", .vigente),
      ("paru", .vigente)
    ] }

def art4 : Art :=
  { norma := "lei7689_1988", urn := "urn:lex:br:federal:lei:1988-12-15;7689", kind := .lei, id := "art4", status := .vigente,
    subs := [
      ("paru", .vigente)
    ] }

def art5 : Art :=
  { norma := "lei7689_1988", urn := "urn:lex:br:federal:lei:1988-12-15;7689", kind := .lei, id := "art5", status := .vigente,
    subs := [
      ("par1", .vigente),
      ("par2", .vigente),
      ("par3", .vigente),
      ("par4", .vigente),
      ("par5", .vigente)
    ] }

def art6 : Art :=
  { norma := "lei7689_1988", urn := "urn:lex:br:federal:lei:1988-12-15;7689", kind := .lei, id := "art6", status := .vigente,
    subs := [
      ("paru", .vigente)
    ] }

def art7 : Art :=
  { norma := "lei7689_1988", urn := "urn:lex:br:federal:lei:1988-12-15;7689", kind := .lei, id := "art7", status := .vigente,
    subs := [
      ("par1", .vigente),
      ("par2", .vigente)
    ] }

def art8 : Art :=
  { norma := "lei7689_1988", urn := "urn:lex:br:federal:lei:1988-12-15;7689", kind := .lei, id := "art8", status := .inconstitucional,
    subs := [] }

def art9 : Art :=
  { norma := "lei7689_1988", urn := "urn:lex:br:federal:lei:1988-12-15;7689", kind := .lei, id := "art9", status := .inconstitucional,
    subs := [] }

def art10 : Art :=
  { norma := "lei7689_1988", urn := "urn:lex:br:federal:lei:1988-12-15;7689", kind := .lei, id := "art10", status := .vigente,
    subs := [] }

def art11 : Art :=
  { norma := "lei7689_1988", urn := "urn:lex:br:federal:lei:1988-12-15;7689", kind := .lei, id := "art11", status := .vigente,
    subs := [] }

def art12 : Art :=
  { norma := "lei7689_1988", urn := "urn:lex:br:federal:lei:1988-12-15;7689", kind := .lei, id := "art12", status := .vigente,
    subs := [] }

def art13 : Art :=
  { norma := "lei7689_1988", urn := "urn:lex:br:federal:lei:1988-12-15;7689", kind := .lei, id := "art13", status := .vigente,
    subs := [] }

end BrLaw.Norms.Lei7689_1988
