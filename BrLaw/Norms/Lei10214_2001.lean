import BrLaw.Kernel.Basic

/-! Official compiled per-article structure of Lei 10.214/2001 (urn:lex:br:federal:lei:2001-03-27;10214).
    Articles/Annexes: 12, total provisions: 31. -/

namespace BrLaw.Norms.Lei10214_2001

def art1 : Art :=
  { norma := "lei10214_2001", urn := "urn:lex:br:federal:lei:2001-03-27;10214", kind := .lei, id := "art1", status := .vigente,
    subs := [] }

def art2 : Art :=
  { norma := "lei10214_2001", urn := "urn:lex:br:federal:lei:2001-03-27;10214", kind := .lei, id := "art2", status := .vigente,
    subs := [
      ("paru", .vigente),
      ("paru/incI", .vigente),
      ("paru/incII", .vigente),
      ("paru/incIII", .vigente),
      ("paru/incIV", .vigente),
      ("paru/incV", .vigente)
    ] }

def art3 : Art :=
  { norma := "lei10214_2001", urn := "urn:lex:br:federal:lei:2001-03-27;10214", kind := .lei, id := "art3", status := .vigente,
    subs := [
      ("paru", .vigente)
    ] }

def art4 : Art :=
  { norma := "lei10214_2001", urn := "urn:lex:br:federal:lei:2001-03-27;10214", kind := .lei, id := "art4", status := .vigente,
    subs := [
      ("par1", .vigente),
      ("par2", .vigente),
      ("par3", .vigente)
    ] }

def art5 : Art :=
  { norma := "lei10214_2001", urn := "urn:lex:br:federal:lei:2001-03-27;10214", kind := .lei, id := "art5", status := .vigente,
    subs := [
      ("par1", .vigente),
      ("par2", .vigente)
    ] }

def art6 : Art :=
  { norma := "lei10214_2001", urn := "urn:lex:br:federal:lei:2001-03-27;10214", kind := .lei, id := "art6", status := .vigente,
    subs := [] }

def art7 : Art :=
  { norma := "lei10214_2001", urn := "urn:lex:br:federal:lei:2001-03-27;10214", kind := .lei, id := "art7", status := .vigente,
    subs := [
      ("paru", .vigente)
    ] }

def art8 : Art :=
  { norma := "lei10214_2001", urn := "urn:lex:br:federal:lei:2001-03-27;10214", kind := .lei, id := "art8", status := .vigente,
    subs := [
      ("incI", .vigente),
      ("incII", .vigente),
      ("paru", .vigente)
    ] }

def art9 : Art :=
  { norma := "lei10214_2001", urn := "urn:lex:br:federal:lei:2001-03-27;10214", kind := .lei, id := "art9", status := .vigente,
    subs := [
      ("incI", .revogado),
      ("incII", .revogado),
      ("paru", .vigente)
    ] }

def art10 : Art :=
  { norma := "lei10214_2001", urn := "urn:lex:br:federal:lei:2001-03-27;10214", kind := .lei, id := "art10", status := .vigente,
    subs := [] }

def art11 : Art :=
  { norma := "lei10214_2001", urn := "urn:lex:br:federal:lei:2001-03-27;10214", kind := .lei, id := "art11", status := .vigente,
    subs := [] }

def art12 : Art :=
  { norma := "lei10214_2001", urn := "urn:lex:br:federal:lei:2001-03-27;10214", kind := .lei, id := "art12", status := .vigente,
    subs := [] }

end BrLaw.Norms.Lei10214_2001
