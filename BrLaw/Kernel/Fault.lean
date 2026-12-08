import BrLaw.Kernel.Basic

/-!
# BrLaw.Kernel.Fault

Typed fault certificates proved by Lean's kernel (`decide`) against the official per-article
structure of Brazilian federal legislation and STF constitutional control holdings.
-/

namespace BrLaw

inductive FaultKind where
  /-- Target subdivision does not exist in `targetArt`. -/
  | danglingRef
  /-- Target article, subdivision, or external statute exists, but is NOT `.vigente`
      (`revogado`, `vetado`, `inconstitucional`, `caduco`, `suspenso`). -/
  | refToInactive
  /-- Cites `parágrafo único` (`paru...`) where the article now has numbered `§ 1º` (`par1...`), or vice versa. -/
  | parUnicoVsPar1
  /-- Two or more entries share the exact same designation. -/
  | duplicateDesignation
  /-- Held wholly unconstitutional by the STF (ADI / ADC / ADPF / Tema RG) while still printed live. -/
  | heldUnconstitutional
  /-- Held partially unconstitutional (specific expression struck down) by the STF while still printed live. -/
  | heldUnconstitutionalPartial
  deriving DecidableEq, Repr, Inhabited

structure Fault where
  cid         : String
  kind        : FaultKind
  citing      : Loc
  targetArt   : Art
  targetSub   : String
  witnessIdx  : Option Nat := none
  witnessSub  : String := ""
  dupCount    : Option Nat := none
  phrase      : String
  detail      : String
  quote       : String
  deriving DecidableEq, Repr, Inhabited

namespace Fault

/-- Kernel-decidable certificate checker for each structural & STF fault kind. -/
def holds (f : Fault) : Bool :=
  match f.kind with
  | .danglingRef =>
    f.citing.inForce && !(f.targetArt.has f.targetSub)
  | .refToInactive =>
    f.citing.inForce &&
    match f.witnessIdx with
    | some i =>
      match nth f.targetArt.subs i with
      | some (p, st) => p == f.targetSub && !st.isLive && !(f.targetArt.live f.targetSub)
      | none => false
    | none =>
      f.targetSub == "" && !f.targetArt.status.isLive
  | .parUnicoVsPar1 =>
    f.citing.inForce &&
    !(f.targetArt.has f.targetSub) &&
    match f.witnessIdx with
    | some i =>
      match nth f.targetArt.subs i with
      | some (p, _) => p == f.witnessSub && f.witnessSub != f.targetSub
      | none => false
    | none => false
  | .duplicateDesignation =>
    if f.targetSub == "" then
      match f.dupCount with
      | some n => decide (n ≥ 2)
      | none => false
    else
      decide (f.targetArt.countSub f.targetSub ≥ 2)
  | .heldUnconstitutional =>
    match f.witnessIdx with
    | some i =>
      match nth f.targetArt.subs i with
      | some (p, st) => p == f.targetSub && st == .inconstitucional
      | none => false
    | none =>
      f.targetSub == "" && f.targetArt.status == .inconstitucional
  | .heldUnconstitutionalPartial =>
    match f.witnessIdx with
    | some i =>
      match nth f.targetArt.subs i with
      | some (p, st) => p == f.targetSub && st == .inconstitucionalParcial
      | none => false
    | none =>
      f.targetSub == "" && f.targetArt.status == .inconstitucionalParcial

end Fault

end BrLaw
