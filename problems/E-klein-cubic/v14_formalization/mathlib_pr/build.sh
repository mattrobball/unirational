#!/usr/bin/env bash
# Build and check the proposed Mathlib file
#   Mathlib/LinearAlgebra/SymmetricAlgebra/Grading.lean
# plus the two demo files, against the Mathlib oleans this project already has.
#
# Nothing here is part of the V14Formalization lake targets: this directory is
# not covered by any `lean_lib` glob in lakefile.toml, so none of it can enter
# the closure of the two published theorems.
#
# Usage:  bash mathlib_pr/build.sh      (run from the v14_formalization root)

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PR="$ROOT/mathlib_pr"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

mkdir -p "$WORK/src" "$WORK/out"

# Mathlib's own `leanOptions`, so the file is checked under the same linters CI uses.
MATHLIB_OPTS=(
  -D pp.unicode.fun=true
  -D autoImplicit=false
  -D maxSynthPendingDepth=3
  -D linter.mathlibStandardSet=true
  -D linter.style.header=true
  -D linter.style.longFile=1500
)

cd "$ROOT"

echo "== 1. the PR file, at its Mathlib path, with Mathlib's linters =="
mkdir -p "$WORK/mathlib_root/Mathlib/LinearAlgebra/SymmetricAlgebra"
cp "$PR/Mathlib/LinearAlgebra/SymmetricAlgebra/Grading.lean" \
   "$WORK/mathlib_root/Mathlib/LinearAlgebra/SymmetricAlgebra/Grading.lean"
lake env lean -R "$WORK/mathlib_root" \
  "$WORK/mathlib_root/Mathlib/LinearAlgebra/SymmetricAlgebra/Grading.lean" \
  "${MATHLIB_OPTS[@]}"
echo "   ok (no errors, no warnings)"

# The demos import the file. Give it a module name that does not collide with the
# real Mathlib module tree on LEAN_PATH.
cp "$PR/Mathlib/LinearAlgebra/SymmetricAlgebra/Grading.lean" "$WORK/src/SymGrading.lean"
cp "$PR/demo/Acceptance.lean" "$PR/demo/Payoff.lean" "$WORK/src/"

echo "== 2. emit an olean for it =="
lake env lean -R "$WORK/src" "$WORK/src/SymGrading.lean" -o "$WORK/out/SymGrading.olean"
echo "   ok"

export LEAN_PATH="$WORK/out:$(lake env printenv LEAN_PATH)"

echo "== 3. acceptance test: Proj (SymmetricAlgebra k (Module.Dual k V)) =="
lake env lean -R "$WORK/src" "$WORK/src/Acceptance.lean"
echo "   ok"

echo "== 4. payoff demo: functoriality and the structure morphism to Spec k =="
lake env lean -R "$WORK/src" "$WORK/src/Payoff.lean"
echo "   ok"

echo
echo "all four steps passed"
