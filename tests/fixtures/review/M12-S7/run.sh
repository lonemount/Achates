#!/usr/bin/env bash
# Reviewer fixtures for M12-S7 (the IR semantics' environment: `St.bind` is an update in place, lean/AchatesExec/Sem/State.lean;
# the proof walks of lean/AchatesProof/Tv generalize a long update history under its `Sim` witness). Usage, from anywhere:
#   tests/fixtures/review/M12-S7/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_fixtures). Needs python3, java, javac, bin/achates
# and lake (scripts/lake.sh) with lean/ built; --deep needs the CLI's compilers. Not a timed set: no check has a wall-clock
# limit (the cost the task repaired is judged by its cause, the environment's length; a theorem that does not close fails
# deterministically at Lean's default heartbeats).
#
# The property (docs/reviews/M12-S7.md; docs/ir-spec.md section 4, State, and 3.3, assign): the semantics runs every row of
# every fixture's sem-diff to its value inside the harness's per-row timeout, with the same meaning as before (values,
# exceptions, refusals, divergence); it stays the reference of the `tv` theorems, and every one closes at the default heartbeats.
#
#   LAW      tools/SetLocal.lean: `lookup (setLocal n v ls) k = lookup ((n, v) :: ls) k` for every raw environment, proved
#            here on its own; the statements of the task's Sem.lookup_setLocal and Sem.lookup_bind; an assignment adds at most
#            one binding and none for a bound name; heap and statics untouched; standard axioms only.
#   READS    tools/reads.py: lean/AchatesExec reads a state's locals through `lookup` alone (what makes LAW enough).
#   ROWS     tools/Rows.lean with tools/Twin.java: a counted loop (0, 1, 2, 300 and 4096 passes), a lifted call per pass, two
#            loops with a labelled continue and break, a store per pass, a raw state with a hidden second binding and a load
#            of an unassigned name, through Sem.exec; the values are the JVM's (the same statements in Java), and after each
#            run the environment holds each name once (against main's St.bind the first loop with a pass fails here).
#   WALK     tools/gen.py --gate: one document (achates-ir/0.1, assembler) whose methods put a construct behind the walks'
#            generalization of the environment (after eight local updates, Walk.lean and ReferenceWalk.lean): the step's own
#            edges (8 and 9 new locals), names assigned again, a loop that reads the far side, a join with one arm through
#            the step, ten calls in a row, an array read before the step and written behind it; each as a control twin
#            rv.Ctl and a planted twin rv.Plant. `achates check` and `achates lean` (all accepted and covered);
#            tools/plant.py changes the constant 777 to 778 in the rv.Plant models, behind the step; one `lake build Tv`;
#            tools/judge.py: every rv.Ctl theorem closes with standard axioms (#print axioms), every rv.Plant theorem fails
#            with the tactic's failure line at a statement. The gate part: 16 theorems (8 controls, 8 planted).
#   probes/KtLoopEdges.kt (kotlinc, 23 methods), probes/LoopEdges.java (javac and ecj, 15 methods): unsigned loops and their
#            signed twins at the edges (see each file). They carry a fixture header without the marker line: not fixtures
#            of the suite, judged by --deep below.
#   --deep:  WALK over tools/gen.py's whole document (64 theorems, 32 planted: 7 to 19 new locals, long values, a switch,
#            a checked division, a throw, a loop's body, two loops, both arms, an outline, a call, stores, a row of a
#            two-dimensional array, a field, a new array and a callee's write-back, each behind the step); then
#            the two probes as fixtures of a scratch root (the marker added there): `achates fixtures build`, then
#            `achates diff --sem --profile deep` (53 methods pass, no mismatch, no timeout; the row timeout given room, so
#            that this is a judgment of values) and `lake build Tv` in each of the three packages: every judged method has
#            a record, every record is covered, and every theorem closes at the default heartbeats (23, 15 and 15).
set -u
deep=0
if [ "${1:-}" = "--deep" ]; then deep=1; shift; fi
root="$(cd "${1:-.}" && pwd)" || { echo "FAIL no such root"; exit 1; }
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
mkdir -p "$root/build"
tmp="$(mktemp -d "$root/build/review-M12-S7.XXXXXX")" || { echo "FAIL no temporary directory"; exit 1; }
trap 'chmod -R u+w "$tmp" 2> /dev/null; rm -rf "$tmp"' EXIT
lean_file() { "$root/scripts/lake.sh" -C "$root/lean" env lean "$1"; }

echo "== 1. LAW: an update in place has the observations of a new head"
if lean_file "$here/tools/SetLocal.lean" > "$tmp/law.out" 2>&1; then
  if grep -q 'error\|sorry' "$tmp/law.out"; then fail "tools/SetLocal.lean: $(grep -m1 'error\|sorry' "$tmp/law.out")"; fi
  for name in RvS7.law RvS7.bind_fields RvS7.length_le RvS7.length_bound Sem.lookup_setLocal Sem.lookup_bind; do
    line="$(grep -F "'$name' depends on axioms:" "$tmp/law.out")"
    rest="$(sed 's/.*axioms: \[//; s/\]$//; s/propext//; s/Classical.choice//; s/Quot.sound//; s/[ ,]//g' <<< "$line")"
    if [ -z "$line" ] || [ -n "$rest" ]; then fail "$name: axioms [$line]"; else echo "ok $name: standard axioms"; fi
  done
else
  fail "tools/SetLocal.lean does not check: $(grep -m1 'error' "$tmp/law.out")"
fi
echo "== 2. READS: the semantics reads a state's locals through lookup alone"
python3 "$here/tools/reads.py" "$root" || fail "tools/reads.py"
echo "== 3. ROWS: values as the JVM's, and each name bound once after any number of passes"
if lean_file "$here/tools/Rows.lean" > "$tmp/rows.out" 2>&1; then
  grep '^ok ' "$tmp/rows.out"
  [ "$(grep -c '^ok ' "$tmp/rows.out")" = 10 ] || fail "tools/Rows.lean: $(grep -c '^ok ' "$tmp/rows.out") rows, expected 10"
  if javac -d "$tmp/twin" "$here/tools/Twin.java" > "$tmp/twin.log" 2>&1 && java -cp "$tmp/twin" Twin > "$tmp/twin.out" 2>> "$tmp/twin.log"; then
    if [ -s "$tmp/twin.out" ] && diff <(grep '^value ' "$tmp/rows.out") "$tmp/twin.out" > "$tmp/values.diff"; then
      echo "ok values: $(grep -c . "$tmp/twin.out") rows of the semantics equal the JVM's"
    else
      fail "the semantics' values are not the JVM's: $(head -3 "$tmp/values.diff" | tr '\n' ' ')"
    fi
  else
    fail "tools/Twin.java: $(tail -1 "$tmp/twin.log")"
  fi
else
  fail "tools/Rows.lean: $(grep -m1 'error' "$tmp/rows.out")"
fi
echo "== 4. WALK: constructs behind the proof walk's generalization of the environment; controls close, planted twins fail"
if [ "$deep" = 1 ]; then python3 "$here/tools/gen.py" "$tmp/Rv.ir.json"; want=32; else python3 "$here/tools/gen.py" --gate "$tmp/Rv.ir.json"; want=8; fi
if (cd "$tmp" && "$root/bin/achates" check --out Rv.manifest.json Rv.ir.json > check.log 2>&1 \
      && "$root/bin/achates" lean --manifest=Rv.manifest.json --out=pkg Rv.ir.json > lean.log 2>&1); then
  if [ "$(grep -c '^-- tv-covered: yes$' "$tmp/pkg/Tv.lean")" != $((2 * want)) ] || grep -q '^-- tv-covered: no$' "$tmp/pkg/Tv.lean"; then
    fail "the document's methods are not all covered"
  fi
  python3 "$here/tools/plant.py" "$tmp/pkg" "$tmp/planted" || fail "tools/plant.py"
  "$root/scripts/lake.sh" -C "$tmp/planted" build Tv > "$tmp/planted.log" 2>&1
  python3 "$here/tools/judge.py" "$tmp/planted.log" "$tmp/planted/Tv.lean" "$want" || fail "tools/judge.py"
else
  fail "the document is refused: $(tail -1 "$tmp/check.log") $(tail -1 "$tmp/lean.log" 2> /dev/null)"
fi
if [ "$deep" = 1 ]; then
  echo "== deep. the probe programs as fixtures of a scratch root: the semantics against the JVM, and every theorem"
  # probes/*.kt and probes/*.java carry a fixture header without the marker line (they are not fixtures of the suite: a marked
  # file needs recorded goldens and evidence results, which are not the reviewer's to write). Here each gets the marker in a
  # root of its own, whose lean/, scripts/, bin/, frontend/ and versions.toml are this checkout's; the packages are written
  # under that root, so nothing of the suite's build is shared.
  sroot="$tmp/root"; mkdir -p "$sroot/tests/fixtures/review/M12-S7" "$sroot/build"
  for f in versions.toml lean scripts bin frontend; do ln -s "$root/$f" "$sroot/$f"; done
  printf '# scratch root of review/M12-S7\n\n**Milestone:** M12\n' > "$sroot/STATUS.md"
  for f in "$here"/probes/*; do { echo '// achates-fixture'; cat "$f"; } > "$sroot/tests/fixtures/review/M12-S7/$(basename "$f")"; done
  if "$root/bin/achates" fixtures build --root "$sroot" --out "$sroot/build/fixtures" --cache "$sroot/cache" > "$tmp/build.log" 2>&1; then
    # values only: the row timeout is given room, so that a loaded host cannot decide this check (ROWS judges the cost)
    "$root/bin/achates" diff --sem --profile deep --timeout-ms=60000 --root "$sroot" --cache "$sroot/cache" > "$tmp/sem.log" 2>&1
    if grep -q '^53 method(s) in 3 unit(s): 53 pass, 0 fail, 0 not modeled, 0 error(s); [0-9]* row(s), 0 mismatch(es)' "$tmp/sem.log" \
        && grep -q '^0 JVM timeout(s), 0 model timeout(s), 0 crash(es); 0 model row(s) not run' "$tmp/sem.log"; then
      echo "ok sem-diff --profile deep: $(grep -o '^53 method(s).*mismatch(es)' "$tmp/sem.log")"
    else
      fail "sem-diff of the probes: $(tail -2 "$tmp/sem.log" | tr '\n' ' ' | cut -c1-300)"
    fi
    for unit in kotlinc/review/M12-S7/KtLoopEdges:23 javac/review/M12-S7/LoopEdges:15 ecj/review/M12-S7/LoopEdges:15; do
      pkg="$sroot/build/fixtures-lean/${unit%%:*}"; want="${unit##*:}"
      if [ ! -f "$pkg/Tv.lean" ]; then fail "${unit%%:*}: no package"; continue; fi
      records="$(grep -c '^-- tv-method: ' "$pkg/Tv.lean")"; yes="$(grep -c '^-- tv-covered: yes$' "$pkg/Tv.lean")"
      theorems="$(grep -c '^theorem .*\.tv : ' "$pkg/Tv.lean")"
      if [ "$records" != "$want" ] || [ "$yes" != "$want" ] || [ "$theorems" != "$want" ]; then
        fail "${unit%%:*}: $records records, $yes covered, $theorems theorems, expected $want of each"; continue
      fi
      log="$tmp/tv-$(tr / _ <<< "${unit%%:*}").log"
      if "$root/scripts/lake.sh" -C "$pkg" build Tv > "$log" 2>&1 && ! grep -q "error\|sorry" "$log"; then
        echo "ok ${unit%%:*}: $want theorems close"
      else
        fail "${unit%%:*}: $(grep -m1 'error\|sorry' "$log" | cut -c1-300)"
      fi
    done
  else
    fail "the probes do not build: $(tail -1 "$tmp/build.log")"
  fi
fi
echo "M12-S7: $fails failure(s)"
[ "$fails" = 0 ]
