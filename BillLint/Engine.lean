import BrLaw.Kernel.Basic

/-!
# BillLint.Engine

Pure Lean 4 legislative patch engine for Brazilian Bills (PL, PLP, PEC, MP), Amendments,
and Presidential Vetoes (Vetos Parciais / Derrubada de Veto).

Uses pure `List`-based operations so every lint theorem is kernel-verified via `decide`
(zero `sorry`, zero `native_decide`, zero opaque string-slice calls).
-/

namespace BillLint

open BrLaw

/-- A lightweight snapshot of a norm's provisions as `(fullPath, Status)` for bill linting. -/
structure NormSnap where
  slug : String
  subs : List (String × Status)
  deriving DecidableEq, Repr

def NormSnap.has (n : NormSnap) (path : String) : Bool :=
  n.subs.any (fun x => x.1 == path)

def NormSnap.statusOf (n : NormSnap) (path : String) : Option Status :=
  match n.subs.find? (fun x => x.1 == path) with
  | some (_, st) => some st
  | none => none

/-- A cross-reference edge `(citingPath, targetPath, phrase, swappedPar1Hint)`. -/
structure Edge where
  citing      : String
  target      : String
  phrase      : String
  par1Counter : Option String := none
  deriving DecidableEq, Repr

inductive AmendOp where
  /-- Repeal an existing provision (`Fica revogado ...`). -/
  | revogar (path : String)
  /-- Presidential partial veto (`VETADO`). -/
  | vetar (path : String)
  /-- Congressional veto override (`Veto rejeitado / mantido pelo Congresso`). -/
  | derrubarVeto (path : String)
  /-- Insert a new provision (`Fica acrescido ...`). -/
  | inserir (path : String)
  /-- Renumber `oldPath` -> `newPath` (e.g. `art146/paru` -> `art146/par1`) and insert `addedPath` (`art146/par2`). -/
  | renumerar (renames : List (String × String)) (addedPath : String)
  /-- Update a citing provision's reference target when the bill fixes it properly. -/
  | atualizarRef (citingPath : String) (oldTargetPath : String) (newTargetPath : String)
  deriving DecidableEq, Repr

inductive LintKind where
  | duplicateDesignation
  | missingAmendTarget
  | collateralRefToRevogado
  | collateralRefToVetado
  | collateralParUnicoBroken
  | collateralDanglingRef
  deriving DecidableEq, Repr

structure LintFinding where
  kind       : LintKind
  site       : String
  targetPath : String
  message    : String
  deriving DecidableEq, Repr

def setStatus (subs : List (String × Status)) (path : String) (st : Status) : List (String × Status) :=
  subs.map (fun (p, oldSt) => if p == path then (p, st) else (p, oldSt))

def lookupRename (renames : List (String × String)) (p : String) : String :=
  match renames.find? (fun x => x.1 == p) with
  | some (_, q) => q
  | none => p

def applyOp (state : NormSnap × List Edge × List LintFinding) (op : AmendOp) :
    NormSnap × List Edge × List LintFinding :=
  let (curN, curRefs, findings) := state
  match op with
  | .revogar p =>
    if !curN.has p then
      (curN, curRefs, findings ++ [LintFinding.mk .missingAmendTarget p p
        ("Revoga '" ++ p ++ "', mas o dispositivo não existe.")])
    else
      ({ curN with subs := setStatus curN.subs p .revogado }, curRefs, findings)
  | .vetar p =>
    if !curN.has p then
      (curN, curRefs, findings ++ [LintFinding.mk .missingAmendTarget p p
        ("Veta '" ++ p ++ "', mas o dispositivo não existe.")])
    else
      ({ curN with subs := setStatus curN.subs p .vetado }, curRefs, findings)
  | .derrubarVeto p =>
    if !curN.has p then
      (curN, curRefs, findings ++ [LintFinding.mk .missingAmendTarget p p
        ("Derruba veto de '" ++ p ++ "', mas o dispositivo não existe.")])
    else
      ({ curN with subs := setStatus curN.subs p .vigente }, curRefs, findings)
  | .inserir p =>
    if curN.has p then
      (curN, curRefs, findings ++ [LintFinding.mk .duplicateDesignation p p
        ("Insere '" ++ p ++ "', mas já existe (duplicidade LC 95).")])
    else
      ({ curN with subs := curN.subs ++ [(p, .vigente)] }, curRefs, findings)
  | .renumerar renames addedPath =>
    let renamed := curN.subs.map (fun (p, st) => (lookupRename renames p, st))
    ({ curN with subs := renamed ++ [(addedPath, .vigente)] }, curRefs, findings)
  | .atualizarRef citingPath oldTarget newTarget =>
    let updated := curRefs.map (fun e =>
      if e.citing == citingPath && e.target == oldTarget then { e with target := newTarget } else e)
    (curN, updated, findings)

def checkEdge (patched : NormSnap) (e : Edge) : Option LintFinding :=
  if patched.statusOf e.citing != some .vigente then none
  else
    match patched.statusOf e.target with
    | some .vigente => none
    | some .revogado =>
      some (LintFinding.mk .collateralRefToRevogado e.citing e.target
        ("'" ++ e.citing ++ "' cita '" ++ e.phrase ++ "' (" ++ e.target ++ "), que ficou REVOGADO."))
    | some .vetado =>
      some (LintFinding.mk .collateralRefToVetado e.citing e.target
        ("'" ++ e.citing ++ "' cita '" ++ e.phrase ++ "' (" ++ e.target ++ "), que está VETADO."))
    | some _ =>
      some (LintFinding.mk .collateralRefToRevogado e.citing e.target
        ("'" ++ e.citing ++ "' cita '" ++ e.phrase ++ "' (" ++ e.target ++ "), que está inativo."))
    | none =>
      match e.par1Counter with
      | some swapped =>
        if patched.has swapped then
          some (LintFinding.mk .collateralParUnicoBroken e.citing e.target
            ("'" ++ e.citing ++ "' cita '" ++ e.phrase ++ "' (" ++ e.target ++ "), renumerado para '" ++ swapped ++ "'."))
        else
          some (LintFinding.mk .collateralDanglingRef e.citing e.target
            ("'" ++ e.citing ++ "' cita '" ++ e.phrase ++ "' (" ++ e.target ++ "), que não existe."))
      | none =>
        some (LintFinding.mk .collateralDanglingRef e.citing e.target
          ("'" ++ e.citing ++ "' cita '" ++ e.phrase ++ "' (" ++ e.target ++ "), que não existe."))

/-- Lint a legislative patch (`ops`) against a norm snapshot and its reference edges. -/
def lintPatch (n : NormSnap) (edges : List Edge) (ops : List AmendOp) : List LintFinding :=
  let (patched, patchedEdges, directFindings) := ops.foldl applyOp (n, edges, [])
  let refFindings := patchedEdges.filterMap (checkEdge patched)
  directFindings ++ refFindings

end BillLint
