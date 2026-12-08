#!/usr/bin/env bash
set -euo pipefail

# Audit script verifying Lean 4 proof hygiene via the Lean kernel itself:
# - Zero `sorryAx` (no incomplete proofs)
# - Zero `Lean.ofReduceBool` / `Lean.trustCompiler` (no `native_decide`)
# - Zero custom `axiom` declarations

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
export PATH="$HOME/.elan/bin:$PATH"

echo "=== 1. Static check for custom axiom declarations ==="
if grep -rnE '^\s*axiom\b' BrLaw/ BillLint/ BrLaw.lean BillLint.lean; then
  echo "FAIL: found custom 'axiom'"
  exit 1
fi

echo "=== 2. Kernel axiom inspection (#print axioms) ==="
OUT=$(lake env lean --stdin <<'EOF'
import BrLaw
import BillLint

#print axioms BrLaw.Loc.inForce_sound
#print axioms BrLaw.Ref.ok_sound
#print axioms BrLaw.Norms.CF88Refs.refs_0_ok
#print axioms BrLaw.Norms.LC214_2025Refs.refs_0_ok
#print axioms BrLaw.Norms.Lei10406_2002Refs.refs_0_ok
#print axioms BrLaw.Norms.Lei14133_2021Refs.refs_0_ok
#print axioms BrLaw.Faults.Proved.allFaults_hold
#print axioms BrLaw.Rules.Definitions.allDefinitionCoverages_ok
#print axioms BillLint.Demo.lc227_enacted_has_3_findings
#print axioms BillLint.Demo.lc227_revised_passes
#print axioms BillLint.Demo.partial_override_catches_veto_bug
#print axioms BillLint.Demo.ec132_catches_par_unico_orphan
EOF
)
echo "$OUT"

if echo "$OUT" | grep -qE 'sorryAx|Lean\.ofReduceBool|Lean\.trustCompiler'; then
  echo "FAIL: forbidden axiom detected!"
  exit 1
fi

echo ""
echo "PASS: all inspected theorems depend on zero forbidden axioms (no sorryAx, no native_decide)."
