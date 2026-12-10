#!/usr/bin/env bash
# Reviewer checks for M6-r12-f1, the route tests' historical baselines as checked-in test resources and memo_prepare outside a tier
# (frontend/{cli,jvmrun} tests and resources, scripts/gate.sh; builder, untrusted; PLAN §10.3 item 1, docs/testing.md section 7, R12 of
# plan/M6-tasks.md, decision "C1-S2-f1"). The verdict is docs/reviews/M6-r12-f1.md; README.md says what each check reads. Usage:
#   tests/fixtures/review/M6-r12-f1/run.sh [<repo root>] [--deep | --power | --derive]     (default: the current directory)
# Exit 0 when all pass. The property: each route test compares the current code with the same historical source tree as before, byte for
# byte, taken from its own test classpath and never from the repository's history; those bytes are in t0's Gradle key, so the history-free
# copy of `scripts/gate.sh --prove-t0-key` has them and a changed baseline runs the tests again; memo_prepare outside a tier hashes the
# same checkout to the same MEMO_TREE and writes no tier record, and inside a tier writes the records it wrote before.
#   1. tools/baselines.py: each baseline (expected/baselines.tsv) is the pinned historical tar inside the pinned gzip bytes; its entries
#      are the pinned paths (regular files and directories only, none outside); git's commit id in the pax header is the revision; the
#      README beside it gives the same SHA-256 and command.
#   2. tools/sources.py: each reader resolves `baselines/<name>` against its own package to the pinned resource of its module; the three
#      route tests run no git and name no pinned revision. Under --deep (the walk, R9): no Gradle test source (frontend/*, generator)
#      has a git archive command or a pinned revision as a literal.
#   3. tools/keys.sh: gradle_tree keeps each baseline and moves when one changes; a left-out note moves nothing (the control). The gate
#      portion sources copies of the scripts in a scratch root (a fixed list, R9); --deep again in the checkout, where gradle_left_out
#      walks the Java sources and build files as the gate's key does. The review sets' rule, both ways (C2-T1h): a set no Java source or
#      build file names is left out; a named one is in the key, and every one when a source names the directory as a whole (planted
#      sources in the scratch root; in the checkout by what its sources name: mutation/RunCatalog.java lists the directory since C2-T2b).
#   4. tools/memo.sh: memo_prepare standalone, inside a span and under run_tier's own CONTROL, on a planted repository.
# --deep adds the walks of 2 and 3 and 6. tools/plants.sh, 29 plants, each caught by its check (--power runs 6 alone). --derive runs 5
# alone, by hand: the pins
# derived again from the repository's history (`git archive`). No tier runs it: the property is that nothing needs history, and the
# pins were derived and compared once, at review time (README.md, "Pins"). About 1 CPU s; --deep about 11 more. Needs bash 5, python 3,
# git, mawk.
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="."; deep=0; power=0; derive=0
for a in "$@"; do case "$a" in --deep) deep=1 ;; --power) power=1 ;; --derive) derive=1 ;; *) root="$a" ;; esac; done
root="$(cd "$root" && pwd)"
pins="$here/expected/baselines.tsv"
out="$(mktemp -d)"
trap 'rm -rf "$out"' EXIT
fails=0
fail() { echo "   FAIL $1"; fails=$((fails + 1)); }

if [ "$power" = 0 ] && [ "$derive" = 0 ]; then
  echo "== 1. the baselines are the historical trees, byte for byte (expected/baselines.tsv)"
  python3 "$here/tools/baselines.py" check "$root" "$pins" || fail "check 1"
  echo "== 2. the route tests read their baselines from their own classpath; no test archives history"
  python3 "$here/tools/sources.py" "$root" "$pins" $([ "$deep" = 1 ] && echo --walk) || fail "check 2"
  echo "== 3. t0's Gradle key holds the baselines' bytes"
  bash "$here/tools/keys.sh" "$root" "$pins" fixed || fail "check 3"
  [ "$deep" = 0 ] || bash "$here/tools/keys.sh" "$root" "$pins" walk || fail "check 3 (walk)"
  echo "== 4. memo_prepare: no tier record outside a tier, the same records inside one, one MEMO_TREE"
  bash "$here/tools/memo.sh" "$root" || fail "check 4"
fi
if [ "$derive" = 1 ]; then
  echo "== 5. (by hand) the pins derived again from the repository's history"
  python3 "$here/tools/baselines.py" derive "$root" "$pins" || fail "check 5"
fi
if [ "$deep" = 1 ] || [ "$power" = 1 ]; then
  echo "== 6. (deep) plants: each weakening is caught by its check"
  bash "$here/tools/plants.sh" "$root" "$out/plants" || fail "check 6"
fi
if [ "$fails" = 0 ]; then echo "M6-r12-f1 review: all ok"; else echo "M6-r12-f1 review: $fails FAILED"; exit 1; fi
