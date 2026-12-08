import BrLaw.Kernel.Basic

/-! Official compiled per-article structure of LC 8/1970 (urn:lex:br:federal:lei.complementar:1970-12-03;8).
    Articles/Annexes: 9, total provisions: 23. -/

namespace BrLaw.Norms.LC8_1970

def art1 : Art :=
  { norma := "lc8_1970", urn := "urn:lex:br:federal:lei.complementar:1970-12-03;8", kind := .lc, id := "art1", status := .vigente,
    subs := [] }

def art2 : Art :=
  { norma := "lc8_1970", urn := "urn:lex:br:federal:lei.complementar:1970-12-03;8", kind := .lc, id := "art2", status := .vigente,
    subs := [
      ("incI", .vigente),
      ("incII", .vigente),
      ("incII/ali_a", .vigente),
      ("incII/ali_b", .vigente),
      ("paru", .vigente)
    ] }

def art3 : Art :=
  { norma := "lc8_1970", urn := "urn:lex:br:federal:lei.complementar:1970-12-03;8", kind := .lc, id := "art3", status := .vigente,
    subs := [] }

def art4 : Art :=
  { norma := "lc8_1970", urn := "urn:lex:br:federal:lei.complementar:1970-12-03;8", kind := .lc, id := "art4", status := .vigente,
    subs := [
      ("ali_a", .vigente),
      ("ali_b", .vigente),
      ("paru", .vigente)
    ] }

def art5 : Art :=
  { norma := "lc8_1970", urn := "urn:lex:br:federal:lei.complementar:1970-12-03;8", kind := .lc, id := "art5", status := .vigente,
    subs := [
      ("par1", .vigente),
      ("par2", .revogado),
      ("par3", .revogado),
      ("par4", .revogado),
      ("par5", .revogado),
      ("par6", .vigente)
    ] }

def art6 : Art :=
  { norma := "lc8_1970", urn := "urn:lex:br:federal:lei.complementar:1970-12-03;8", kind := .lc, id := "art6", status := .revogado,
    subs := [] }

def art7 : Art :=
  { norma := "lc8_1970", urn := "urn:lex:br:federal:lei.complementar:1970-12-03;8", kind := .lc, id := "art7", status := .vigente,
    subs := [] }

def art8 : Art :=
  { norma := "lc8_1970", urn := "urn:lex:br:federal:lei.complementar:1970-12-03;8", kind := .lc, id := "art8", status := .vigente,
    subs := [] }

def art9 : Art :=
  { norma := "lc8_1970", urn := "urn:lex:br:federal:lei.complementar:1970-12-03;8", kind := .lc, id := "art9", status := .vigente,
    subs := [] }

end BrLaw.Norms.LC8_1970
