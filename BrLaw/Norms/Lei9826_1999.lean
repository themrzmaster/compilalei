import BrLaw.Kernel.Basic

/-! Official compiled per-article structure of Lei 9.826/1999 (urn:lex:br:federal:lei:1999-08-23;9826).
    Articles/Annexes: 9, total provisions: 33. -/

namespace BrLaw.Norms.Lei9826_1999

def art1 : Art :=
  { norma := "lei9826_1999", urn := "urn:lex:br:federal:lei:1999-08-23;9826", kind := .lei, id := "art1", status := .vigente,
    subs := [
      ("par1", .vigente),
      ("par2", .vigente),
      ("par3", .vigente),
      ("par4", .vigente),
      ("par5", .vigente)
    ] }

def art1_A : Art :=
  { norma := "lei9826_1999", urn := "urn:lex:br:federal:lei:1999-08-23;9826", kind := .lei, id := "art1-A", status := .vetado,
    subs := [] }

def art2 : Art :=
  { norma := "lei9826_1999", urn := "urn:lex:br:federal:lei:1999-08-23;9826", kind := .lei, id := "art2", status := .vigente,
    subs := [
      ("par1", .vigente),
      ("par2", .vigente),
      ("par3", .vigente),
      ("par4", .vigente),
      ("par5", .vigente)
    ] }

def art3 : Art :=
  { norma := "lei9826_1999", urn := "urn:lex:br:federal:lei:1999-08-23;9826", kind := .lei, id := "art3", status := .vigente,
    subs := [
      ("paru", .vigente)
    ] }

def art4 : Art :=
  { norma := "lei9826_1999", urn := "urn:lex:br:federal:lei:1999-08-23;9826", kind := .lei, id := "art4", status := .vigente,
    subs := [] }

def art5 : Art :=
  { norma := "lei9826_1999", urn := "urn:lex:br:federal:lei:1999-08-23;9826", kind := .lei, id := "art5", status := .vigente,
    subs := [
      ("par1", .vigente),
      ("par2", .vigente),
      ("par2/incI", .vigente),
      ("par2/incII", .vigente),
      ("par3", .vigente),
      ("par4", .vigente),
      ("par5", .vigente),
      ("par6", .vigente)
    ] }

def art6 : Art :=
  { norma := "lei9826_1999", urn := "urn:lex:br:federal:lei:1999-08-23;9826", kind := .lei, id := "art6", status := .vigente,
    subs := [
      ("incI", .vigente),
      ("incII", .vigente),
      ("incIII", .vigente),
      ("incIV", .vigente),
      ("paru", .vigente)
    ] }

def art7 : Art :=
  { norma := "lei9826_1999", urn := "urn:lex:br:federal:lei:1999-08-23;9826", kind := .lei, id := "art7", status := .vigente,
    subs := [] }

def art8 : Art :=
  { norma := "lei9826_1999", urn := "urn:lex:br:federal:lei:1999-08-23;9826", kind := .lei, id := "art8", status := .vigente,
    subs := [] }

end BrLaw.Norms.Lei9826_1999
