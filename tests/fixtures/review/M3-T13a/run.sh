#!/usr/bin/env bash
# Reviewer fixtures for M3-T13a, round 4 against M3-T13d (results keyed by what they read: the runtime part of every key is the one
# function frontend/verify RuntimeKey, the whole runtime hashed; the keys of build-generated.sh and determinism.sh; the Gradle lock and
# the gate's memo keys of the incident fix). The property: a change after which a fresh result differs changes the key. Each check
# here is a change after which a fresh result differs, and it passes when the key moves; a key that stays is a stale result that hides a
# failure. No check asserts that a key stays the same, so a coarser key passes every one of them.
# Usage, from anywhere:
#   tests/fixtures/review/M3-T13a/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` does not exist yet; the gate runs this script (scripts/gate.sh, review_fixtures). Needs
# java, javac, jq, zip, unzip, flock and lake, the CLI's install (frontend/cli/build/install/achates/lib) and a built lean/ (`lake build
# AchatesExec AchatesProof conformance`, run here when stale). The gate part runs C1-only JVMs with the serial collector; --deep keeps
# the JVM's defaults and adds the checks that copy and rebuild lean/ and the copy of the checkout for the race.
#
# The checks:
#   1. Lean reads each probe pair differently: for each of the nineteen probes under probes/ (a runtime module in two versions, A and B,
#      that differ in one definition's body), `lake env lean` of the module with its #eval line prints two different values.
#   2. The key reads them differently: tools/Keys.java gives the runtime key (the product's own `achates.verify.RuntimeKey.of`, the
#      runtime of this checkout with the probe as a module the root imports) under A and under B. Nineteen roads from a piece of
#      generated Lean to the changed definition that a reader of the text missed in rounds 1 to 3 (a `notation`, an instance, a macro,
#      a `where` function, `sealed def`'s `.real`, `def f.{u}`, `def «f»`, an indented `def` or `instance`, a command macro of the
#      runtime's own at any column or with an upper-case or `#` atom, `elab_rules`, a column-0 body under `open ... in`, a raw string, a
#      string over two lines, a `variable` with a default, `def f⦃α⦄`); under the whole-runtime hash every one moves by construction,
#      and the probes stay for M4-T10, whose function from Lean's environment must follow each.
#   3. The determinism check (tools/det-pack.sh): a fixture's key must hold the other members of the pack its package is written
#      in; the run that adds a fixture to a directory checks the pack it joins, and the memoized run must not pass where GATE_FRESH=1
#      fails on the same tree.
#   5. Lean's reading of each key's perimeter (tools/perimeter.sh): `lake env lean --deps` of every runtime module, of the conformance
#      runner and of the fixpoint check (with what it reaches in AchatesProof) names only Lean core and the files its key hashes.
#   6. A key that cannot be computed is a miss, for the determinism check (tools/det-tools.sh): with `unzip` failing, a pass recorded
#      in one run must not stand in the next after the CLI's jar changed.
#   7. One Gradle build at a time per checkout (tools/lock.sh, the self-test's stand-in for the wrapper): the lock holds when its file
#      is removed under a running build; two builds started together take turns.
#   8. The gate's memo keys hold what the build reads (tools/memo-inputs.sh): a script that a build file names (scripts/jar-complete.sh,
#      run by build-logic's VerifyClasses) is in the key of the Gradle steps and of the CLI's install.
#   --deep adds 4 (tools/deep-package.sh): a copy of lean/ with a probe as a real module, a package shaped like a generated one that
#      mentions the probe's outer definition, the runtime key from `achates affected --runtime-key --lean-dir <copy>` under A and B: the
#      executable's answer differs (notation), or the package stops building (indentedDef), or the module sits under a directory that is
#      a symbolic link (symlinkedDir), and the key must move;
#   and 9 (tools/race-power.sh): the rounds of two builds together without the lock, in a scratch copy of the checkout (gate.sh's own
#      gradle_race_rounds), must show the race at least once, else `gate.sh --prove-gradle-lock`'s pass with the lock proves nothing.
set -u
deep=0
if [ "${1:-}" = "--deep" ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
jvm=(); jc=()
if [ "$deep" = 0 ]; then
  jvm=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
  for o in "${jvm[@]}"; do jc+=("-J$o"); done
  JAVA_OPTS="${jvm[*]}${JAVA_OPTS:+ $JAVA_OPTS}"; export JAVA_OPTS
fi
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }

for t in java javac jq zip unzip flock lake; do
  command -v "$t" > /dev/null || { echo "M3-T13a review: FAIL $t is not on PATH" >&2; exit 1; }
done
lib="$root/frontend/cli/build/install/achates/lib"
[ -d "$lib" ] || { echo "M3-T13a review: FAIL the CLI's install has no lib directory ($lib)" >&2; exit 1; }
[ -x "$root/bin/achates" ] || { echo "M3-T13a review: FAIL no $root/bin/achates" >&2; exit 1; }
cp=""
for j in "$lib"/*.jar; do cp="$cp${cp:+:}$j"; done
export ACHATES_NO_REBUILD=1
probes="$here/probes"
names=(notation instance macro where sealedReal universe guillemets indentedDef indentedInstance commandMacro elabRules
       indentedCommand upperCommand hashCommand openIn rawString multilineString variableDefault strictBinder)

# the runtime these probes import (AchatesExec.Java.Prim and what it imports), the runner and the proofs' check must be built (check 5 reads their .olean)
if ! { [ -f "$root/lean/.lake/build/lib/lean/AchatesExec/Java/Prim.olean" ] && [ -f "$root/lean/.lake/build/lib/lean/Conformance/Main.olean" ] \
       && [ -f "$root/lean/.lake/build/lib/lean/AchatesProof/FixpointCheck.olean" ]; }; then
  ( cd "$root/lean" && lake build AchatesExec AchatesProof.FixpointCheck conformance > "$tmp/lake.txt" 2>&1 ) || { cat "$tmp/lake.txt"; echo "M3-T13a review: FAIL lake build" >&2; exit 1; }
fi

echo "== 1. Lean computes a different value from version A and version B of each probe"
for n in "${names[@]}"; do
  [ -f "$probes/$n.A.lean" ] && [ -f "$probes/$n.B.lean" ] && [ -f "$probes/$n.eval.lean" ] || { fail "probe $n is incomplete"; continue; }
  cmp -s "$probes/$n.A.lean" "$probes/$n.B.lean" && { fail "probe $n: A and B are the same text"; continue; }
  out=()
  for v in A B; do
    cat "$probes/$n.$v.lean" "$probes/$n.eval.lean" > "$tmp/$n.$v.lean"
    o="$(cd "$root/lean" && lake env lean "$tmp/$n.$v.lean" 2>&1)"; rc=$?
    if [ "$rc" != 0 ] || grep -qE 'error|warning' <<<"$o"; then fail "probe $n version $v does not elaborate clean: $(head -c 300 <<<"$o")"; fi
    out+=("$o")
  done
  if [ "${out[0]}" != "${out[1]}" ]; then echo "ok   $n: A gives ${out[0]} and B gives ${out[1]}"; else fail "$n: A and B give the same value (${out[0]}): the probe has no power"; fi
done

echo "== 2. the runtime key moves with each probe's change (tools/Keys.java over the product's RuntimeKey)"
javac "${jc[@]}" -proc:none -cp "$cp" -d "$tmp/tools" "$here/tools/Keys.java" > "$tmp/javac.txt" 2>&1 \
  || { cat "$tmp/javac.txt"; echo "M3-T13a review: FAIL tools/Keys.java does not compile" >&2; exit 1; }
if java "${jvm[@]}" -cp "$tmp/tools:$cp" review.Keys "$root/lean" "$probes" > "$tmp/keys.txt" 2>&1; then
  cat "$tmp/keys.txt"
else
  cat "$tmp/keys.txt"
  n="$(grep -c '^FAIL' "$tmp/keys.txt")"
  fail "Keys: $n probe(s) whose key is the same under A and B while Lean reads them differently"
fi

echo "== 3. the determinism check: a fixture's key against the pack its package is written in (tools/det-pack.sh)"
mkdir -p "$tmp/det"
if bash "$here/tools/det-pack.sh" "$root" "$tmp/det" > "$tmp/det.txt" 2>&1; then cat "$tmp/det.txt"; else cat "$tmp/det.txt"; fail "determinism: a memoized pass where the fresh run of the same tree fails"; fi

echo "== 5. Lean's reading of each key's perimeter (tools/perimeter.sh)"
if bash "$here/tools/perimeter.sh" "$root" > "$tmp/perimeter.txt" 2>&1; then cat "$tmp/perimeter.txt"; else cat "$tmp/perimeter.txt"; fail "perimeter: a module imports a file its key does not hash"; fi

echo "== 6. a key that cannot be computed is a miss: the determinism check when unzip fails (tools/det-tools.sh)"
mkdir -p "$tmp/dett"
if bash "$here/tools/det-tools.sh" "$root" "$tmp/dett" > "$tmp/dett.txt" 2>&1; then cat "$tmp/dett.txt"; else cat "$tmp/dett.txt"; fail "determinism with unzip failing (tools/det-tools.sh): a FAIL line above, a pass that stands after the CLI changed (runs 1, 2) or the control (runs 3 to 6)"; fi

echo "== 7. one Gradle build at a time per checkout: the lock under a removed lock file (tools/lock.sh)"
mkdir -p "$tmp/lock"
if bash "$here/tools/lock.sh" "$root" "$tmp/lock" > "$tmp/lock.txt" 2>&1; then cat "$tmp/lock.txt"; else cat "$tmp/lock.txt"; fail "lock: two builds of one checkout ran at once"; fi

echo "== 8. the gate's memo keys hold the script the build runs (tools/memo-inputs.sh)"
if bash "$here/tools/memo-inputs.sh" "$root" > "$tmp/memo.txt" 2>&1; then cat "$tmp/memo.txt"; else cat "$tmp/memo.txt"; fail "memo: a file the build reads is in no key of a memoized Gradle step"; fi

if [ "$deep" = 1 ]; then
  echo "== 4. --deep: the runtime key on a real package against a real runtime with a probe as a module (tools/deep-package.sh)"
  mkdir -p "$tmp/deep"
  if bash "$here/tools/deep-package.sh" "$root" "$tmp/deep" "$probes" > "$tmp/deep.txt" 2>&1; then cat "$tmp/deep.txt"; else cat "$tmp/deep.txt"; fail "deep: the runtime key is the same while the package's fresh result differs"; fi
  echo "== 9. --deep: the race without the lock shows on this host, so the proof with the lock has power (tools/race-power.sh)"
  if bash "$here/tools/race-power.sh" "$root" > "$tmp/race.txt" 2>&1; then cat "$tmp/race.txt"; else cat "$tmp/race.txt"; fail "race: no round without the lock showed the race; the proof's pass with the lock is no evidence here"; fi
fi

if [ "$fails" = 0 ]; then echo "M3-T13a review: all ok"; else echo "M3-T13a review: $fails failure(s)"; fi
[ "$fails" = 0 ]
