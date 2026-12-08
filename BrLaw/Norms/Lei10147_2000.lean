import BrLaw.Kernel.Basic

/-! Official compiled per-article structure of Lei 10.147/2000 (urn:lex:br:federal:lei:2000-12-21;10147).
    Articles/Annexes: 7, total provisions: 27. -/

namespace BrLaw.Norms.Lei10147_2000

def art1 : Art :=
  { norma := "lei10147_2000", urn := "urn:lex:br:federal:lei:2000-12-21;10147", kind := .lei, id := "art1", status := .vigente,
    subs := [
      ("incI", .vigente),
      ("incI/ali_a", .vigente),
      ("incI/ali_b", .vigente),
      ("incII", .vigente),
      ("par1", .vigente),
      ("par2", .vigente),
      ("par3", .vigente),
      ("par4", .revogado)
    ] }

def art2 : Art :=
  { norma := "lei10147_2000", urn := "urn:lex:br:federal:lei:2000-12-21;10147", kind := .lei, id := "art2", status := .vigente,
    subs := [
      ("paru", .vigente)
    ] }

def art3 : Art :=
  { norma := "lei10147_2000", urn := "urn:lex:br:federal:lei:2000-12-21;10147", kind := .lei, id := "art3", status := .vigente,
    subs := [
      ("incI", .vigente),
      ("incII", .vigente),
      ("par1", .vigente),
      ("par1/incI", .vigente),
      ("par1/incII", .vigente),
      ("par2", .vigente),
      ("par3", .vigente),
      ("par4", .vigente),
      ("par4/incI", .vigente),
      ("par4/incII", .vigente)
    ] }

def art4 : Art :=
  { norma := "lei10147_2000", urn := "urn:lex:br:federal:lei:2000-12-21;10147", kind := .lei, id := "art4", status := .vigente,
    subs := [] }

def art5 : Art :=
  { norma := "lei10147_2000", urn := "urn:lex:br:federal:lei:2000-12-21;10147", kind := .lei, id := "art5", status := .vigente,
    subs := [] }

def art6 : Art :=
  { norma := "lei10147_2000", urn := "urn:lex:br:federal:lei:2000-12-21;10147", kind := .lei, id := "art6", status := .vigente,
    subs := [
      ("paru", .vigente)
    ] }

def art7 : Art :=
  { norma := "lei10147_2000", urn := "urn:lex:br:federal:lei:2000-12-21;10147", kind := .lei, id := "art7", status := .vigente,
    subs := [] }

end BrLaw.Norms.Lei10147_2000
