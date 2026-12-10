#!/usr/bin/env bash
# The determinism check keyed per fixture, against the unit it compares (M3-T13a review, finding 2).
#   tools/det-pack.sh <repo root> <scratch dir>
# scripts/determinism.sh records a pass per fixture under its source, class files, listing and the CLI's build, and runs only the
# fixtures with no record, naming them on the command line. What it compares is the output of `achates fixtures ir|lean`, and a
# fixture's Lean package is a pack of up to sixteen fixtures of its directory (PackagePlan, M2-T9): the bytes written for a fixture
# depend on the other members of its pack, which its key does not hold, and a fixture that ran alone was checked as a package of
# its own, not as the member of the pack the full tree writes.
# The scenario, with a CLI that is a script (the form of the self-test of scripts/determinism.sh): a latent nondeterminism that shows
# only in the pack of fixtures A and B together. A alone: recorded. B added: the pack of A and B must be what is checked (it fails,
# as it should, and nothing is recorded); a key per fixture checks B alone, records it, and a run of the tree then says "all with a
# recorded pass" while GATE_FRESH=1 (the same tree, no records) fails. The check fails when the run that adds B does not check the
# pack, or when the memoized run passes where the fresh run of the same tree fails. (Round 2: the step for "B added" asserted the
# per-fixture behaviour as a precondition; it now asserts the property.) Each run names its mode on its command line (M4-T2a step 5,
# A14): under `make deep` (GATE_FRESH=1, inherited) the memoized run read no record and the last check held whatever the key.
set -u
root="$1"; t="$2"
mkdir -p "$t/root/tests/fixtures/java/x" "$t/root/build/fixtures/javac/java/x/A/x"
echo "class A" > "$t/root/tests/fixtures/java/x/A.java"; echo "classfile A" > "$t/root/build/fixtures/javac/java/x/A/x/A.class"
cat > "$t/cli" <<'SH'
#!/usr/bin/env bash
root="$DET_ROOT"
if [ "$1 $2" = "fixtures list" ]; then
  printf '{"fixtures":['; sep=""
  for f in "$root"/tests/fixtures/java/x/*.java; do
    n="$(basename "$f" .java)"
    printf '%s{"key":"java/x/%s.java","path":"tests/fixtures/java/x/%s.java","active":true}' "$sep" "$n" "$n"; sep=","
  done
  printf ']}\n'; exit 0
fi
kind="$2"; out="$4"; shift 4
files=("$@"); named=$#; [ "${#files[@]}" -gt 0 ] || files=("$root"/tests/fixtures/java/x/*.java)
members="$(for f in "${files[@]}"; do basename "$f" .java; done | sort | tr '\n' ' ')"
echo "$kind named=$named $members" >> "$root/calls"
if [ "$kind" = ir ]; then
  for f in "${files[@]}"; do n="$(basename "$f" .java)"; echo "ir of $(cat "$f")" > "$out/$n.ir"; done
else
  # one package for the pack of the fixtures named (all when none): its bytes depend on every member; the latent fault shows for the pack of A and B
  { echo "lean of the pack: $members"; [ "$members" = "A B " ] && echo "$RANDOM$RANDOM"; } > "$out/_pack.lean"
fi
exit 0
SH
chmod +x "$t/cli"
export DET_ROOT="$t/root" ACHATES_CLI="$t/cli" ACHATES_CACHE="$t/cache" DET_CLI_ID="cli-1"
run() { GATE_FRESH=0 bash "$root/scripts/determinism.sh" > "$t/log" 2>&1; }
run_fresh() { GATE_FRESH=1 bash "$root/scripts/determinism.sh" > "$t/log" 2>&1; }
bad=0
say() { if [ "$2" = 0 ]; then echo "ok   $1"; else echo "FAIL $1"; bad=1; fi; }
run; rc=$?
say "fixture A alone: checked and recorded (exit $rc)" "$([ "$rc" = 0 ] && grep -q 'for 1 of 1 fixture' "$t/log" && echo 0 || echo 1)"
echo "class B" > "$t/root/tests/fixtures/java/x/B.java"; mkdir -p "$t/root/build/fixtures/javac/java/x/B/x"; echo "classfile B" > "$t/root/build/fixtures/javac/java/x/B/x/B.class"
run; rc=$?
# Under a key that holds the pack, adding B stales A too: the run names A and B together, writes the pack of A and B, finds the two runs differ and fails
# (and records nothing). Under a key per fixture, B alone is checked as a package of its own, exit 0, and A's stale pass is kept: that is the finding.
say "fixture B added: the pack B joins (A and B together) is what is checked, and its two runs differ (exit $rc)" "$([ "$rc" != 0 ] && grep -q 'the two runs differ' "$t/log" && tail -n 2 "$t/root/calls" | grep -q ' A B $' && echo 0 || echo 1)"
run; memo=$?
grep -q 'all with a recorded pass' "$t/log"; said=$?
run_fresh; fresh=$?
grep -q 'the two runs differ' "$t/log"; differ=$?
say "the fresh run of the same tree (GATE_FRESH=1) fails: the pack of A and B is not the same twice (exit $fresh)" "$([ "$fresh" != 0 ] && [ "$differ" = 0 ] && echo 0 || echo 1)"
if [ "$memo" = 0 ] && [ "$said" = 0 ] && [ "$fresh" != 0 ]; then
  echo "FAIL the memoized run passes ('all with a recorded pass') where the fresh run of the same tree fails: a fixture's key does not hold the pack it is written in"
  bad=1
else
  echo "ok   the memoized run does not pass where the fresh run fails (memoized exit $memo, fresh exit $fresh)"
fi
exit "$bad"
