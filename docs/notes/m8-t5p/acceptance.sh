#!/usr/bin/env bash
# M8-T5p acceptance (plan/M8-tasks.md on branch M8-T5, "M8-T5p", items 7 and 8), rebuilt under build/m8-t5p/ and nowhere else:
#   docs/notes/m8-t5p/acceptance.sh        (refuses a build/m8-t5p/ that exists; run from the checkout root)
# 1. the snapshot of docs/notes/m8-t5m/snapshot.sh (this checkout's lean/ with its .lake, scripts/ and Makefile; the doc of branch M8-T5; the lean/ProofRegression/
#    files of M8-T3a, M8-T3b and M8-T3c): `make proofs`, exit 0 (step 0 the script's line, 39 files, twelve statements and witnesses, the audit);
# 2. a fresh copy of the snapshot (no lean/.lake) with the second opinion's lean/lakefile.lean: `make proofs` refused at step 0 by the script's line, nothing
#    built, no lean/.lake written, the lakefile's marker nowhere;
# 3. the same fresh copy with the reviewer's F22 names (A.B.lean, my-file.lean, Sub/.hidden.lean): refused at the `suite=` line;
# 4. the review sets of the task's list, run against this checkout (M8-T7-r6 and M8-T7-r7 from branch M8-T5, copied under build/: they are not on main);
# 5. `make t0`'s first rows.
# Prints one line per run: name, exit status, wall seconds, the lines that decide. The probes perform no file or process IO (a log message or a build error).
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$here" || exit 2
work="$here/build/m8-t5p"
[ ! -e "$work" ] || { echo "acceptance: $work exists" >&2; exit 2; }
mkdir -p "$work"
export ACHATES_CLI="$here/bin/achates"
bad=0
now() { date +%s%N; }
# run <name> <log> <command...>: the exit status and the wall seconds
run() { local name="$1" log="$2" t0 rc; shift 2; t0="$(now)"; "$@" > "$log" 2>&1; rc=$?; awk -v n="$name" -v rc="$rc" -v a="$t0" -v b="$(now)" 'BEGIN { printf "%-46s exit %s  %6.1f s\n", n, rc, (b - a) / 1e9 }'; return $rc; }
expect() { if [ "$2" = 0 ]; then echo "  ok: $1"; else echo "  FAIL: $1"; bad=1; fi; }

echo "== snapshot"
run "snapshot preparation" "$work/prepare.log" bash docs/notes/m8-t5m/snapshot.sh "$work/snap"; expect "prepared" "$?"
sed -n '/^M8-T3/p;/^snapshot:/p' "$work/prepare.log"
( cd "$work/snap" && run "snapshot: make proofs" "$work/proofs.log" make --no-print-directory proofs ); expect "make proofs exit 0" "$?"
grep -E '^== 0\.|^\(lean/lakefile|admitted|statements|verified|audit|^proofs: ok' "$work/proofs.log" | head -20
[ "$(grep -c '^== [0-8]\.' "$work/proofs.log")" = 9 ]; expect "nine steps ran" "$?"
grep -q 'scan_sources: 39 files admitted' "$work/proofs.log"; expect "the scan admitted 39 files" "$?"
grep -q '^proofs: ok$' "$work/proofs.log"; expect "proofs: ok" "$?"

echo "== the second opinion's lakefile.lean"
fresh() { # fresh <dir>: the snapshot without lean/.lake
  mkdir -p "$1"; ( cd "$work/snap" && tar --exclude=lean/.lake -cf - . ) | tar -C "$1" -xf -
}
fresh "$work/lf"
cp "$work/review/M8-T7-r7/lakefile.lean" "$work/lf/lean/lakefile.lean" 2> /dev/null || { mkdir -p "$work/review/M8-T7-r7"; for f in lakefile.lean NoWitness.lean run.sh README.md; do git show "M8-T5:tests/fixtures/review/M8-T7-r7/$f" > "$work/review/M8-T7-r7/$f"; done; cp "$work/review/M8-T7-r7/lakefile.lean" "$work/lf/lean/lakefile.lean"; }
( cd "$work/lf" && run "snapshot + lakefile.lean: make proofs" "$work/lf.log" make --no-print-directory proofs ); rc=$?
[ "$rc" != 0 ]; expect "make proofs refused (exit != 0)" "$?"
grep -m1 'REFUSED' "$work/lf.log"
grep -q '^lake: REFUSED, lean/lakefile.lean exists' "$work/lf.log"; expect "the script's line" "$?"
grep -q '^== 0\.' "$work/lf.log" && ! grep -q '^== 1\.' "$work/lf.log"; expect "step 0 is the last step printed" "$?"
[ ! -e "$work/lf/lean/.lake" ]; expect "no lean/.lake written" "$?"
! grep -q M8_T7_R7_CONFIG_EXECUTED "$work/lf.log"; expect "the lakefile's marker is nowhere" "$?"

echo "== the reviewer's F22 names"
for name in A.B.lean my-file.lean Sub/.hidden.lean; do
  fresh "$work/f22"
  mkdir -p "$work/f22/lean/ProofRegression/$(dirname "$name")"; printf 'import AchatesProof\n' > "$work/f22/lean/ProofRegression/$name"
  ( cd "$work/f22" && run "snapshot + $name: make proofs" "$work/f22.log" make --no-print-directory proofs ); rc=$?
  [ "$rc" != 0 ] && head -3 "$work/f22.log" | grep -qF "proof-suite: lean/ProofRegression/$name"; expect "$name refused at the suite= line" "$?"
  grep -m2 'proof-suite:\|proofs: FAIL' "$work/f22.log"
  ! grep -q '^== ' "$work/f22.log"; expect "nothing ran for $name (no step line)" "$?"
  rm -r "$work/f22"
done

echo "== the review sets"
mkdir -p "$work/review/M8-T7-r6"
for f in run.sh key.sh LinkedProbe.lean ThrowOnly.lean README.md; do git show "M8-T5:tests/fixtures/review/M8-T7-r6/$f" > "$work/review/M8-T7-r6/$f"; done
for s in M8-T5n M8-T5l M8-T1b M8-T5i M8-T5j M8-T5e; do
  run "review/$s/run.sh" "$work/review-$s.log" bash "tests/fixtures/review/$s/run.sh" "$here"; expect "review/$s" "$?"; tail -2 "$work/review-$s.log" | cut -c1-200
done
for s in M8-T7-r6 M8-T7-r7; do
  run "review/$s/run.sh (branch M8-T5's copy)" "$work/review-$s.log" bash "$work/review/$s/run.sh" "$here"; expect "review/$s run.sh" "$?"; tail -3 "$work/review-$s.log" | cut -c1-200
done
run "review/M8-T7-r6/key.sh" "$work/review-M8-T7-r6-key.log" bash "$work/review/M8-T7-r6/key.sh" "$here"; expect "review/M8-T7-r6 key.sh" "$?"; tail -2 "$work/review-M8-T7-r6-key.log" | cut -c1-200

echo "== make t0 (first rows)"
run "make t0" "$work/t0.log" make --no-print-directory t0; expect "make t0" "$?"
grep -E '^(lake preflight|lake callers|content hash)' "$work/t0.log"
[ "$bad" = 0 ] && echo "acceptance: all ok" || echo "acceptance: FAILURES"
exit "$bad"
