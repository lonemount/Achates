#!/usr/bin/env bash
# Reviewer fixtures for M8-T5q (lean/AchatesProof/Scan.lean: the refusal line of the fourth list names the relation that
# refused). Spec: branch M8-T5's plan/M8-tasks.md, M8-T5q; docs/decisions.md on that branch, decision "M8-T5b", round 8,
# item 79; docs/promise/proof-templates.md section 1 at 90f742679.
# Usage, from anywhere:
#   tests/fixtures/review/M8-T5q/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_fixtures). Needs lake on PATH.
#
# The property: an identifier refused by the deny list reads `<file>:<line>:<col>: <identifier> in nativeReductionNames
# (the component <c>)`, <identifier> the parsed name as Lean prints it and <c> the first whole component of it, left to
# right, that is one of the four; every other refusal keeps `<subject> outside <list>`; which identifiers are refused,
# and where, does not change.
#
#   lean/ReviewM8T5q/Line.lean   whole lines from the library's scanSource, judge and importClosure: one file holding
#                                every relation; every name of one to three components over the four and other words,
#                                plain and quoted (700 names); hand-built trees; the import closure; parse/scope errors
#   (shell) scan                 the product's own route: scripts/check-proof-statements.sh --scan on a suite of three
#                                files written here; its standard error, sorted, must equal expected/scan.txt, line for
#                                line, and it must exit 1 with nothing on standard output
# Line.lean must build with plain lean and print nothing. REVIEW_M8T5Q_PLANT=<dir> (tools/plants.sh: a dir holding
# AchatesProof/*.olean with a planted Scan) is put before the package's oleans; when it is set the scan step is skipped
# (that step runs the product's driver in this checkout).
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
fail=0

if ! ( cd "$root/lean" && lake build AchatesProof ) > "$tmp/build.txt" 2>&1; then
  echo "M8-T5q review: FAIL lake build AchatesProof" >&2; sed -n '1,40p' "$tmp/build.txt" >&2; exit 1
fi
lp="$( cd "$root/lean" && lake env printenv LEAN_PATH )" || { echo "M8-T5q review: FAIL lake env" >&2; exit 1; }
[ -n "${REVIEW_M8T5Q_PLANT:-}" ] && lp="$REVIEW_M8T5Q_PLANT:$lp"

if ! ( cd "$root/lean" && LEAN_PATH="$lp" lean "$here/lean/ReviewM8T5q/Line.lean" ) > "$tmp/Line.txt" 2>&1 \
   || [ -s "$tmp/Line.txt" ]; then
  echo "M8-T5q review: FAIL Line.lean:" >&2; sed -n '1,40p' "$tmp/Line.txt" >&2; fail=1
else
  echo "M8-T5q review: Line.lean ok"
fi

# scan: the line a prover sees. The suite is written here (a tree of lean/ProofRegression/ in the set would be a suite
# of the checkout's own to any tool that looks for one).
if [ -z "${REVIEW_M8T5Q_PLANT:-}" ]; then
  s="$tmp/suite/lean/ProofRegression"; mkdir -p "$s"
  cat > "$s/Native.lean" <<'EOF'
import AchatesProof
def a := Lean.ofReduceBool
def b := reduceNat.ofReduceBool
#eval Lean.reduceBool true
set_option reduceBool true
def «β γ» := (_root_.Lean.«reduceNat» 0, "α")
set_option maxHeartbeats 1 in
def c := 1
EOF
  printf 'import Lean\n' > "$s/Root.lean"
  printf 'import AchatesProof\ndef ok := reduceBoolX\n' > "$s/Ok.lean"
  ( cd "$tmp" && bash "$root/scripts/check-proof-statements.sh" --scan --root "$tmp/suite" ) > "$tmp/scan.out" 2> "$tmp/scan.err"
  rc=$?
  if [ "$rc" != 1 ] || [ -s "$tmp/scan.out" ] || ! LC_ALL=C sort "$tmp/scan.err" | cmp -s - "$here/expected/scan.txt"; then
    echo "M8-T5q review: FAIL scan: exit $rc (want 1), standard output $(wc -c < "$tmp/scan.out") bytes (want 0);" \
      "sorted standard error against expected/scan.txt:" >&2
    LC_ALL=C sort "$tmp/scan.err" | diff "$here/expected/scan.txt" - | sed -n '1,30p' >&2; fail=1
  else
    echo "M8-T5q review: scan ok"
  fi
fi

if [ "$fail" = 0 ]; then echo "M8-T5q review: ok"; exit 0; fi
echo "M8-T5q review: FAILED" >&2; exit 1
