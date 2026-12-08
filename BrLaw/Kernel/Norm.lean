import BrLaw.Kernel.Basic

/-!
# BrLaw.Kernel.Norm

Hohfeld-style typed rules (`Rule`) and per-article coverage proofs (`Coverage`), ready for
Phase 2 LLM semantic extraction.
-/

namespace BrLaw

inductive NKind where
  | obrigacao
  | proibicao
  | permissao
  | competencia
  | direito
  | isencao
  | definicao
  | sancao
  | prazo
  | efeito
  | procedimento
  | revogacao
  | outro
  deriving DecidableEq, Repr, Inhabited

structure Rule where
  kind  : NKind
  who   : String
  what  : String
  cond  : List String := []
  exc   : List String := []
  when  : String := ""
  amt   : String := ""
  scope : String := ""
  refs  : List Loc := []
  quote : String
  deriving DecidableEq, Repr, Inhabited

structure RuleItem where
  loc   : Loc
  rules : List Rule
  read  : Bool := true
  deriving DecidableEq, Repr, Inhabited

structure Coverage where
  art   : Art
  items : List RuleItem
  deriving DecidableEq, Repr, Inhabited

/-- Every item attaches to a valid subdivision of `c.art`, and every `ref` in every rule is valid. -/
def Coverage.ok (c : Coverage) : Bool :=
  c.items.all (fun it =>
    it.loc.art.norma == c.art.norma &&
    it.loc.art.id == c.art.id &&
    it.loc.valid &&
    it.rules.all (fun r => r.refs.all Loc.valid))

end BrLaw
