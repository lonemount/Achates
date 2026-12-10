#!/usr/bin/env bash
# The determinism check's key when the CLI's identity cannot be read (M3-T13a review, round 4, M3-T13d).
#   tools/det-tools.sh <repo root> <scratch dir>
# docs/testing.md section 8: a key that cannot be computed is a miss: the result is computed and nothing is stored. scripts/determinism.sh
# keys a fixture's pass by its source, class files, listing, directory and the CLI's build, `cli_id`: the start script and the entries
# of every jar of the install, read with `unzip -v`. The scenario, in the self-test's own form (DET_ROOT, ACHATES_CLI, ACHATES_CACHE; the
# CLI is a script, the install is a start script and one jar): `unzip` fails (a stub first on PATH) in two runs with a change to the jar
# between them. Whatever the key does when unzip fails, the second run must run the fixtures: a pass recorded under a key that holds no
# jar is a stale pass for every later build of the CLI. A control with the real unzip shows the jar is in the key when it can be read.
# Each run names its own mode, GATE_FRESH=0 or 1, on its command line (M4-T2a step 5, A14): `make deep` runs the gate under GATE_FRESH=1
# (scripts/gate.sh, tier_deep), which this script inherits, and determinism.sh reads no record under it, so the runs that ask what a record
# is kept under would have none to read (the control then counted eight calls for four, twelve for eight). The root, CLI and cache here are
# the scenario's own (section 8 is about the key; the tier's freshness is another rule, checked in run 6); the tier's own check keeps its mode.
set -u
root="$1"; t="$2"
droot="$t/root"
mkdir -p "$droot/tests/fixtures/java/x" "$droot/build/fixtures/javac/java/x/A/x" "$droot/frontend/cli/build/install/achates/bin" "$droot/frontend/cli/build/install/achates/lib" "$t/nobin" "$t/jar"
echo "class A" > "$droot/tests/fixtures/java/x/A.java"; echo "classfile A" > "$droot/build/fixtures/javac/java/x/A/x/A.class"
printf '#!/bin/sh\nexec java -jar lib/cli.jar "$@"\n' > "$droot/frontend/cli/build/install/achates/bin/achates"
jar() {   # jar <text>: lib/cli.jar with one entry holding the text
  echo "$1" > "$t/jar/Main.class"
  rm -f "$droot/frontend/cli/build/install/achates/lib/cli.jar"
  ( cd "$t/jar" && zip -q "$droot/frontend/cli/build/install/achates/lib/cli.jar" Main.class )
}
jar "build 1"
cat > "$t/cli" <<'SH'
#!/usr/bin/env bash
root="$DET_ROOT"
if [ "$1 $2" = "fixtures list" ]; then
  printf '{"fixtures":[{"key":"java/x/A.java","path":"tests/fixtures/java/x/A.java","active":true}]}\n'; exit 0
fi
kind="$2"; out="$4"
echo "$kind" >> "$root/calls"
echo "$kind of A" > "$out/A.out"
exit 0
SH
chmod +x "$t/cli"
printf '#!/bin/sh\necho "unzip: not here" >&2\nexit 127\n' > "$t/nobin/unzip"; chmod +x "$t/nobin/unzip"
export DET_ROOT="$droot" ACHATES_CLI="$t/cli" ACHATES_CACHE="$t/cache"
unset DET_CLI_ID
calls() { [ -f "$droot/calls" ] && wc -l < "$droot/calls" || echo 0; }
run() { GATE_FRESH=0 bash "$root/scripts/determinism.sh" > "$t/log" 2>&1; }
run_fresh() { GATE_FRESH=1 bash "$root/scripts/determinism.sh" > "$t/log" 2>&1; }
run_nounzip() { GATE_FRESH=0 PATH="$t/nobin:$PATH" bash "$root/scripts/determinism.sh" > "$t/log" 2>&1; }
bad=0
say() { if [ "$2" = 0 ]; then echo "ok   $1"; else echo "FAIL $1"; bad=1; fi; }

echo "-- unzip cannot run (the caller's GATE_FRESH: ${GATE_FRESH:-unset}; runs 1 to 5 have GATE_FRESH=0, run 6 GATE_FRESH=1)"
run_nounzip; rc=$?
say "run 1, unzip failing: the fixture is checked (exit $rc, $(calls) call(s))" "$([ "$rc" = 0 ] && [ "$(calls)" = 4 ] && echo 0 || echo 1)"
jar "build 2"
run_nounzip; rc=$?
if grep -q 'all with a recorded pass' "$t/log"; then
  echo "FAIL run 2, unzip still failing, the CLI's jar changed: 'all with a recorded pass' ($(calls) call(s)): the pass of run 1 was recorded under a key that holds no jar, and stands for every build of the CLI while unzip is missing"
  bad=1
else
  say "run 2, unzip still failing, the CLI's jar changed: the fixture is checked again (exit $rc, $(calls) call(s))" "$([ "$(calls)" = 8 ] && echo 0 || echo 1)"
fi

echo "-- control: unzip runs"
rm -rf "$t/cache" "$droot/calls"
run; rc=$?
say "run 3, the real unzip: the fixture is checked (exit $rc)" "$([ "$rc" = 0 ] && [ "$(calls)" = 4 ] && echo 0 || echo 1)"
run; say "run 4, the same jar: a recorded pass" "$([ "$(calls)" = 4 ] && grep -q 'all with a recorded pass' "$t/log" && echo 0 || echo 1)"
jar "build 3"
run; say "run 5, the jar changed: the fixture is checked again" "$([ "$(calls)" = 8 ] && echo 0 || echo 1)"
run_fresh; rc=$?
say "run 6, GATE_FRESH=1 (make deep's mode), the jar of run 5: its record is read by no one, the fixture is checked (exit $rc, $(calls) call(s))" \
  "$([ "$rc" = 0 ] && [ "$(calls)" = 12 ] && ! grep -q 'all with a recorded pass' "$t/log" && echo 0 || echo 1)"
exit "$bad"
