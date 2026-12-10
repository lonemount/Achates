#!/usr/bin/env bash
# A statement named `_nd` (or `nd`) whose proof has one `native_decide` step, planted PAST the scan (M8-T5m, plan/M8-tasks.md on branch M8-T5, item 5):
# the scan refuses the file by kind (`Lean.Parser.Tactic.nativeDecide`) before any build, so the reviewer's tools/audit-internal-name.sh of M8-T5j, which runs
# `make proofs`, never reaches the audit (exit 2, "the run did not reach the audit"). Here the file is built with Lake directly, and the steps of
# scripts/proofs.sh after the build are run by hand on it: the listing of scripts/check_statements.lean (one enumeration, no test of a name) and the axiom audit.
#   docs/notes/m8-t5m/past-the-scan.sh <snapshot root> <fresh dir> <theorem name>     (<snapshot root>: docs/notes/m8-t5m/snapshot.sh's tree)
# The file is the reviewer's ProbeNd of tests/fixtures/review/M8-T5j/tools/audit-internal-name.sh, taken from that script's heredoc, not retyped.
# Prints the audit's verdict and the lines of the listing about the plant; exit 0 when the audit refuses the plant by its axiom, 1 when it does not.
set -uo pipefail
snap="$(cd "$1" && pwd)"; [ ! -e "$2" ] || { echo "past-the-scan: $2 exists" >&2; exit 2; }
name="$3"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
# The check of this checkout before Lake or Lean starts here (scripts/lake.sh --check; decision "M8-T5b", round 11): the first command of the file.
bash "$here/scripts/lake.sh" --root "$here" --check || exit 1
. "$here/scripts/proof-suite.sh"
cp -a "$snap" "$2" && t="$(cd "$2" && pwd)"
sed -n "/<<'LEAN'\$/,/^LEAN\$/p" "$here/tests/fixtures/review/M8-T5j/tools/audit-internal-name.sh" | sed '1d;$d' | sed "s/@NAME@/$name/g" > "$t/lean/ProofRegression/ProbeNd.lean"
echo "== the scan refuses it (nothing is built):"
bash "$here/scripts/check-proof-statements.sh" --scan --root "$t"; echo "scan exit $?"
echo "== built with Lake directly:"
( cd "$t/lean" && lake build ProofRegression ) > "$t/build/past-lake.log" 2>&1; echo "lake build exit $?"
suite="$(suite_modules "$t")"; library="$(lean_modules "$t" AchatesProof)"
# shellcheck disable=SC2086
( cd "$t/lean" && lake env lean --run "$here/scripts/check_statements.lean" $suite --library $library ) > "$t/build/past-listing.txt" 2> "$t/build/past-listing.err" || { echo "listing failed" >&2; exit 2; }
echo "== the listing's lines about the plant:"
grep -P "\tProofRegression\.ProbeNd\.$name\t|ProbeNd\.$name\._native" "$t/build/past-listing.txt" | cut -c1-220 | head -8
echo "== the audit:"
bash "$here/scripts/audit-axioms.sh" "$t/build/past-listing.txt" > "$t/build/past-audit.out" 2> "$t/build/past-audit.err"; rc=$?
echo "audit exit $rc"; head -4 "$t/build/past-audit.err" | cut -c1-260
[ "$rc" = 1 ] && grep -q "REFUSED, ProofRegression.ProbeNd.$name uses the axiom" "$t/build/past-audit.err"
