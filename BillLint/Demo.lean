import BillLint.Engine

/-!
# BillLint.Demo

Three real-world Brazilian legislative linting proofs verified by Lean 4's kernel (`decide`):

1. **PLP 108/2024 -> LC 227/2026 (Reforma Tributária):**
   Replays the actual repeal of `Art. 149, § 3º` and `Art. 57, § 4º` in LC 214/2025
   (plus duplicate `Art. 444, § 4º, II`). Catches all 3 bugs before enactment; revised bill returns `[]`.

2. **Lei 14.770/2023 -> Lei 14.133/2021 (Presidential Veto Override Simulator):**
   Replays Congress's July 2025 partial veto override of `Art. 184, § 4º` while leaving `Art. 184, § 1º`
   vetoed. Catches `.collateralRefToVetado`; coherent override returns `[]`.

3. **EC 132/2023 -> CF/88 Art. 146 (`Parágrafo único -> § 1º` Renumbering):**
   Replays EC 132/2023 renumbering `Art. 146, Parágrafo único` to `§ 1º` without updating
   `ADCT, Art. 107, § 6º, I`. Catches `.collateralParUnicoBroken`; revised PEC returns `[]`.
-/

namespace BillLint.Demo

open BrLaw BillLint

/-! ## Demo 1: LC 214/2025 pre-LC 227/2026 baseline -/

def lc214Baseline : NormSnap :=
  { slug := "lc214_2025"
    subs := [
      ("art57", .vigente),
      ("art57/par4", .vigente),
      ("art149", .vigente),
      ("art149/par2", .vigente),
      ("art149/par2/incII", .vigente),
      ("art149/par3", .vigente),
      ("art252", .vigente),
      ("art252/par7", .vigente),
      ("art444/par4/incI", .vigente),
      ("art444/par4/incII", .vigente)
    ]
  }

def lc214Edges : List Edge := [
  { citing := "art149/par2/incII", target := "art149/par3", phrase := "§ 3º deste artigo" },
  { citing := "art252/par7", target := "art57/par4", phrase := "§ 4º do art. 57" }
]

def lc227AsEnacted : List AmendOp := [
  .revogar "art149/par3",
  .revogar "art57/par4",
  .inserir "art444/par4/incII"
]

theorem lc227_enacted_has_3_findings :
    (lintPatch lc214Baseline lc214Edges lc227AsEnacted).map LintFinding.kind =
      [.duplicateDesignation, .collateralRefToRevogado, .collateralRefToRevogado] := by decide

def lc227Revised : List AmendOp := [
  .revogar "art149/par3",
  .revogar "art57/par4",
  .inserir "art444/par4/incIII",
  .atualizarRef "art149/par2/incII" "art149/par3" "art149/par2",
  .atualizarRef "art252/par7" "art57/par4" "art57"
]

theorem lc227_revised_passes :
    lintPatch lc214Baseline lc214Edges lc227Revised = [] := by decide


/-! ## Demo 2: Lei 14.133/2021 Art. 184 — Congressional Veto Override Simulator -/

def lei14133Art184AfterVeto : NormSnap :=
  { slug := "lei14133_2021"
    subs := [
      ("art184", .vigente),
      ("art184/par1", .vetado),
      ("art184/par2", .vigente),
      ("art184/par3", .vigente),
      ("art184/par4", .vetado)
    ]
  }

def lei14133Art184Edges : List Edge := [
  { citing := "art184/par4", target := "art184/par1", phrase := "§ 1º deste artigo" }
]

def partialOverrideBroken : List AmendOp := [
  .derrubarVeto "art184/par4"
]

theorem partial_override_catches_veto_bug :
    (lintPatch lei14133Art184AfterVeto lei14133Art184Edges partialOverrideBroken).map LintFinding.kind
      = [.collateralRefToVetado] := by decide

def coherentOverride : List AmendOp := [
  .derrubarVeto "art184/par1",
  .derrubarVeto "art184/par4"
]

theorem coherent_override_passes :
    lintPatch lei14133Art184AfterVeto lei14133Art184Edges coherentOverride = [] := by decide


/-! ## Demo 3: Constitutional `Parágrafo único -> § 1º` Renumbering (EC 132/2023 on CF/88 Art. 146) -/

def cf88Art146PreEC132 : NormSnap :=
  { slug := "cf88"
    subs := [
      ("art146", .vigente),
      ("art146/paru", .vigente),
      ("art146/paru/incIII", .vigente),
      ("adct/art107/par6/incI", .vigente)
    ]
  }

def cf88Art146Edges : List Edge := [
  { citing := "adct/art107/par6/incI",
    target := "art146/paru/incIII",
    phrase := "inciso III do parágrafo único do art. 146",
    par1Counter := some "art146/par1/incIII" }
]

def ec132RenumberOp : AmendOp :=
  .renumerar [
    ("art146/paru", "art146/par1"),
    ("art146/paru/incIII", "art146/par1/incIII")
  ] "art146/par2"

theorem ec132_catches_par_unico_orphan :
    (lintPatch cf88Art146PreEC132 cf88Art146Edges [ec132RenumberOp]).map LintFinding.kind
      = [.collateralParUnicoBroken] := by decide

theorem ec132_fixed_passes :
    lintPatch cf88Art146PreEC132 cf88Art146Edges [
      ec132RenumberOp,
      .atualizarRef "adct/art107/par6/incI" "art146/paru/incIII" "art146/par1/incIII"
    ] = [] := by decide

end BillLint.Demo
