#!/usr/bin/env bash
# M8-T5r acceptance (plan/M8-tasks.md on branch M8-T5, "M8-T5r", item 3), rebuilt under build/m8-t5r/ and nowhere else:
#   docs/notes/m8-t5r/acceptance.sh        (refuses a build/m8-t5r/ that exists; run from the checkout root)
# 1. the snapshot of docs/notes/m8-t5m/snapshot.sh (this checkout's lean/ with its .lake, scripts/ and Makefile; the doc of branch M8-T5; the lean/ProofRegression/
#    files of M8-T3a, M8-T3b and M8-T3c): `make proofs`, exit 0 (nine steps, 39 files, twelve statements and witnesses, the audit under the new heading);
# 2. the reviewer's round-8 probe (O2): a copy of the snapshot with a `lean/ProofRegression/Foo-Bar.lean` that holds `import AchatesProof`;
#    `scripts/proof-models.sh --check` run alone, with `main`'s scripts/proof-suite.sh (passes) and with this checkout's (refused, with the walk's line);
#    `make proofs` on the copy stops at its `suite=` line, no step line;
# 3. the proof step's key: the two scripts are in PROOFS_PATHS (scripts/gate.sh), so their bytes move the key; `main`'s and this checkout's sha256;
# 4. the review sets that run the product's proof scripts (M8-T1b, M8-T5e, M8-T5j, M8-T5q), against this checkout.
# Prints one line per run: name, exit status, wall seconds, the lines that decide. The probes perform no file or process IO (a log message or a build error).
set -uo pipefail
here="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
cd "$here" || exit 2
work="$here/build/m8-t5r"
[ ! -e "$work" ] || { echo "acceptance: $work exists" >&2; exit 2; }
mkdir -p "$work"
export ACHATES_CLI="$here/bin/achates"
base=2b9a07bde   # Merge M8-T5p, main's head at the start of the task
bad=0
now() { date +%s%N; }
# run <name> <log> <command...>: the exit status and the wall seconds
run() { local name="$1" log="$2" t0 rc; shift 2; t0="$(now)"; "$@" > "$log" 2>&1; rc=$?; awk -v n="$name" -v rc="$rc" -v a="$t0" -v b="$(now)" 'BEGIN { printf "%-52s exit %s  %6.1f s\n", n, rc, (b - a) / 1e9 }'; return "$rc"; }
expect() { if [ "$2" = 0 ]; then echo "  ok: $1"; else echo "  FAIL: $1"; bad=1; fi; }

echo "== 1. the snapshot"
run "snapshot preparation" "$work/prepare.log" bash docs/notes/m8-t5m/snapshot.sh "$work/snap"; expect "prepared" "$?"
sed -n '/^M8-T3/p;/^snapshot:/p' "$work/prepare.log"
( cd "$work/snap" && run "snapshot: make proofs" "$work/proofs.log" make --no-print-directory proofs ); expect "make proofs exit 0" "$?"
grep -E '^== [0-8]\.|admitted|verified|^audit-axioms|^native \(|^proofs: ok' "$work/proofs.log" | cut -c1-200 | head -30
[ "$(grep -c '^== [0-8]\.' "$work/proofs.log")" = 9 ]; expect "nine steps ran" "$?"
grep -q 'scan_sources: 39 files admitted' "$work/proofs.log"; expect "the scan admitted 39 files" "$?"
grep -Eq '12 verified|12 statements' "$work/proofs.log"; expect "twelve statements verified" "$?"
grep -q '^audit-axioms: ok' "$work/proofs.log"; expect "the audit ok" "$?"
! grep -q 'Lean.ofReduceBool and the' "$work/proofs.log"; expect "the old heading is nowhere in the log" "$?"
grep -q '^proofs: ok$' "$work/proofs.log"; expect "proofs: ok" "$?"

echo "== 2. the reviewer's round-8 probe: a name that is no module name, scripts/proof-models.sh --check alone"
fresh() { # fresh <dir>: the snapshot without lean/.lake, and the plant
  mkdir -p "$1"; ( cd "$work/snap" && tar --exclude=lean/.lake -cf - . ) | tar -C "$1" -xf -
  printf 'import AchatesProof\n' > "$1/lean/ProofRegression/Foo-Bar.lean"
}
fresh "$work/main-walk"
git show "$base:scripts/proof-suite.sh" > "$work/main-walk/scripts/proof-suite.sh"
( cd "$work/main-walk" && run "main's walk + Foo-Bar.lean: proof-models --check" "$work/pm-main.log" bash scripts/proof-models.sh --check ); rc=$?
[ "$rc" = 0 ]; expect "main's walk passes the tree (exit 0), as the reviewer's probe found" "$?"
tail -2 "$work/pm-main.log" | cut -c1-200
fresh "$work/new-walk"
( cd "$work/new-walk" && run "this walk + Foo-Bar.lean: proof-models --check" "$work/pm-new.log" bash scripts/proof-models.sh --check ); rc=$?
echo "  proof-models --check exit status: $rc"
[ "$rc" != 0 ]; expect "this walk refuses the tree" "$?"
grep -qF 'proof-suite: lean/ProofRegression/Foo-Bar.lean is no module name: a component is ASCII letters, digits and underscores, first not a digit; Lake would build it under a «…» name' "$work/pm-new.log"; expect "the walk's line" "$?"
head -3 "$work/pm-new.log" | cut -c1-240
( cd "$work/new-walk" && run "this walk + Foo-Bar.lean: make proofs" "$work/pf-new.log" make --no-print-directory proofs ); rc=$?
[ "$rc" != 0 ]; expect "make proofs refused (exit != 0)" "$?"
grep -qF 'proof-suite: lean/ProofRegression/Foo-Bar.lean is no module name' "$work/pf-new.log"; expect "make proofs: the walk's line" "$?"
! grep -q '^== ' "$work/pf-new.log"; expect "make proofs: no step ran" "$?"
grep -m3 'proof-suite:\|proofs: FAIL' "$work/pf-new.log" | cut -c1-240
for name in 1A.lean Δ.lean A.B.lean; do
  fresh "$work/n"; rm "$work/n/lean/ProofRegression/Foo-Bar.lean"; printf 'import AchatesProof\n' > "$work/n/lean/ProofRegression/$name"
  ( cd "$work/n" && run "this walk + $name: proof-models --check" "$work/pm-n.log" bash scripts/proof-models.sh --check ); rc=$?
  [ "$rc" != 0 ] && grep -qF "proof-suite: lean/ProofRegression/$name is no module name" "$work/pm-n.log"; expect "$name refused by the walk's line" "$?"
  rm -r "$work/n"
done

echo "== 3. the key of the proofs step"
for f in scripts/proof-suite.sh scripts/audit-axioms.sh; do
  grep -q "$f" <(sed -n '/^PROOFS_PATHS=/,/)$/p' scripts/gate.sh); expect "$f is in PROOFS_PATHS" "$?"
  printf '  %-26s main %s  now %s\n' "$f" "$(git show "$base:$f" | sha256sum | cut -c1-16)" "$(sha256sum "$f" | cut -c1-16)"
  [ "$(git show "$base:$f" | sha256sum)" != "$(sha256sum < "$f")" ]; expect "$f differs from main's: part 3 of the key moves" "$?"
done

echo "== 4. the review sets"
for s in M8-T1b M8-T5e M8-T5j M8-T5q; do
  run "review/$s/run.sh" "$work/review-$s.log" bash "tests/fixtures/review/$s/run.sh" "$here"; expect "review/$s" "$?"; tail -2 "$work/review-$s.log" | cut -c1-200
done

[ "$bad" = 0 ] && echo "acceptance: all ok" || echo "acceptance: FAILURES"
exit "$bad"
