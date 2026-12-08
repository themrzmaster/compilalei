/-!
# BrLaw.Kernel.Basic

Core data model and kernel-checked soundness theorems for formal verification of Brazilian law.
Design mirrors `lean-us-law`:
- One `Art` per Artigo (or Anexo), holding only its own subdivisions (`List (String × Status)`),
  so every lookup, `has`, `live`, and `count` reduces in O(article size) and scales to millions
  of Brazilian provisions without recursion-depth or memory blowups.
- Pure Lean 4 core: zero `sorry`, zero `native_decide`, zero custom axioms.
-/

namespace BrLaw

/-- Constitutional / statutory norm kind under Brazil's legal hierarchy (CF/88 art. 59 + sub-statutory). -/
inductive NormKind where
  | cf
  | ec
  | lc
  | lei
  | dl
  | mp
  | decreto
  | resolucao
  | inRfb
  deriving DecidableEq, Repr, Inhabited

/-- Lifecycle status of a norm, article, or subdivision. -/
inductive Status where
  | vigente
  | revogado
  | vetado
  | caduco
  | inconstitucional
  | inconstitucionalParcial
  | naoRecepcionado
  | suspenso
  | vacatioLegis
  | desconhecido
  deriving DecidableEq, Repr, Inhabited

/-- Is `st` still legally operative for cross-references?
    Both `.vigente` and `.inconstitucionalParcial` (where only one expression was struck down) remain operative. -/
def Status.isLive (st : Status) : Bool :=
  st == .vigente || st == .inconstitucionalParcial

/-- One Artigo (or Anexo) of a Brazilian legal norm, with every subdivision below it
    as a relative path (`""` is the caput/article itself; `"par2/incII"` is `§ 2º, II`). -/
structure Art where
  norma  : String
  urn    : String
  kind   : NormKind
  id     : String
  status : Status
  subs   : List (String × Status)
  deriving DecidableEq, Repr, Inhabited

/-- Structurally recursive list indexing (reduces cleanly in Lean's kernel via `decide`). -/
def nth : List (String × Status) → Nat → Option (String × Status)
  | [], _ => none
  | x :: _, 0 => some x
  | _ :: xs, n + 1 => nth xs n

theorem nth_mem : ∀ (l : List (String × Status)) (i : Nat) (x : String × Status),
    nth l i = some x → x ∈ l
  | [], _, _, h => by simp [nth] at h
  | y :: ys, 0, x, h => by
    simp only [nth, Option.some.injEq] at h
    subst h
    exact List.mem_cons.2 (Or.inl rfl)
  | _ :: ys, i + 1, x, h => by
    simp only [nth] at h
    exact List.mem_cons.2 (Or.inr (nth_mem ys i x h))

namespace Art

/-- Does subdivision `path` exist in `a`? (`""` is the article itself.) -/
def has (a : Art) (path : String) : Bool :=
  path == "" || a.subs.any (fun x => x.1 == path)

/-- Does subdivision `path` exist and hold live status (with `a` itself live)? -/
def live (a : Art) (path : String) : Bool :=
  a.status.isLive && (path == "" || a.subs.any (fun x => x.1 == path && x.2.isLive))

/-- How many entries in `a.subs` carry exact relative path `path`? (> 1 means duplicate designation.) -/
def countSub (a : Art) (path : String) : Nat :=
  (a.subs.filter (fun x => x.1 == path)).length

theorem live_has {a : Art} {p : String} (h : a.live p = true) : a.has p = true := by
  unfold live at h
  unfold has
  simp only [Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq, List.any_eq_true] at h ⊢
  obtain ⟨_, h | ⟨x, hx, hx2⟩⟩ := h
  · exact Or.inl h
  · exact Or.inr ⟨x, hx, hx2.1⟩

end Art

/-- An indexed place in a Brazilian norm: an `Art`, a relative subdivision `path`, and its
    position `idx` in `art.subs` (`none` for the article/caput itself). -/
structure Loc where
  art  : Art
  path : String
  idx  : Option Nat
  deriving DecidableEq, Repr, Inhabited

namespace Loc

/-- Check that `l` points to an existing subdivision at `l.idx`. -/
def valid (l : Loc) : Bool :=
  match l.idx with
  | none => l.path == ""
  | some i =>
    match nth l.art.subs i with
    | some (p, _) => p == l.path
    | none => false

/-- Check that `l` points to an existing live provision inside a live article. -/
def inForce (l : Loc) : Bool :=
  l.art.status.isLive &&
  match l.idx with
  | none => l.path == ""
  | some i =>
    match nth l.art.subs i with
    | some (p, st) => p == l.path && st.isLive
    | none => false

theorem valid_sound {l : Loc} (h : l.valid = true) : l.art.has l.path = true := by
  unfold valid at h
  unfold Art.has
  cases hidx : l.idx with
  | none =>
    simp [hidx] at h
    simp [h]
  | some i =>
    simp only [hidx] at h
    cases hget : nth l.art.subs i with
    | none => simp [hget] at h
    | some entry =>
      simp only [hget] at h
      have hmem := nth_mem l.art.subs i entry hget
      simp only [Bool.or_eq_true, List.any_eq_true]
      exact Or.inr ⟨entry, hmem, h⟩

theorem inForce_sound {l : Loc} (h : l.inForce = true) : l.art.live l.path = true := by
  unfold inForce at h
  unfold Art.live
  simp only [Bool.and_eq_true] at h ⊢
  refine ⟨h.1, ?_⟩
  have h2 := h.2
  cases hidx : l.idx with
  | none =>
    simp [hidx] at h2
    simp [h2]
  | some i =>
    simp only [hidx] at h2
    cases hget : nth l.art.subs i with
    | none => simp [hget] at h2
    | some entry =>
      simp only [hget] at h2
      have hmem := nth_mem l.art.subs i entry hget
      simp only [Bool.or_eq_true, List.any_eq_true]
      exact Or.inr ⟨entry, hmem, h2⟩

end Loc

/-- A cross-reference extracted from a citing provision to a target provision (same or different norm). -/
structure Ref where
  citing : Loc
  target : Loc
  phrase : String
  deriving DecidableEq, Repr, Inhabited

namespace Ref

/-- Both the citing provision and the target provision exist and are `.vigente`. -/
def ok (r : Ref) : Bool :=
  r.citing.inForce && r.target.inForce

theorem ok_sound {r : Ref} (h : r.ok = true) :
    r.citing.art.live r.citing.path = true ∧ r.target.art.live r.target.path = true := by
  unfold ok at h
  simp only [Bool.and_eq_true] at h
  exact ⟨Loc.inForce_sound h.1, Loc.inForce_sound h.2⟩

end Ref

end BrLaw
