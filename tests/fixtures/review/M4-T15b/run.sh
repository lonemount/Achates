#!/usr/bin/env bash
# Reviewer fixtures for M4-T15b: the public classification API (frontend/own: OwnChecker.classify, TypeClasses.kind; trusted) and the
# object harness that consumes it (frontend/jvmrun, frontend/diff, frontend/cli: inputs, receivers, constructors, the monitor over
# footprints, check (5)). docs/reviews/M4-T15b.md has the request and the verdict; README.md says what each check reads. Usage:
#   tests/fixtures/review/M4-T15b/run.sh [--deep | --plants] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The judge is tools/Probe15b.java (package achates.cli, compiled against the CLI's install), whose expectations
# are read off the text; the classes it runs are java/rv (the monitor), java/rg (the input builder) and java/rb (findings F1 to F3).
#
#   1. api: OwnChecker.classify against the M4-T16c set's second reading of docs/ownership.md section 3 (tools/leaf16.py there), on
#      hand cases and on 2,000 random class sets (20,000 under --deep), in other orders and with the list changed after the call; the
#      public surface of TypeClasses.
#   2. run: through JvmRunner and HarnessShapes, as achates diff runs them: the four rules of the monitor over arrays, owned objects
#      (leaf ones too) and value objects, receivers, constructors, post-states, materialization, the shapes and written indices, the
#      input builder of docs/fixture-format.md 9.1 and its hook rule; jvm-run --ir through the CLI; F1 (rb.Big), F2 (rb.BigRefs), F3 (rb.Rows),
#      F4 (rb.RowsArg).
#   3. overlap: check (5) at a call (HeapMonitor.callEntry), the cases of plan/M4-tasks.md M4-T15b and more.
# --plants: the power of the checks: twelve copies of the product with one rule broken (two of the API, ten of the harness), each must
#    fail a check of 1, 2 or 3 (README.md, "Plants").
# --deep: check 1 at 20,000 sets, then the plants.
#
# About 10 CPU s in the gate once F1 to F4 are repaired (each call of rb.Big, rb.BigRefs, rb.Rows or rb.RowsArg that times out adds 2 s of wall and of a
# worker's CPU). Needs java, javac, base64 and python3 (the pinned JDK 21), the CLI's install (frontend/cli/build/install/achates/lib;
# bin/achates --version builds it when stale) and the M4-T16c set's tools/leaf16.py. What it reads is in `reads`.
set -u
export PYTHONDONTWRITEBYTECODE=1   # tools/classsets.py imports M4-T16c/tools/leaf16.py: no __pycache__ there
mode=gate
case "${1:-}" in --deep) mode=deep; shift ;; --plants) mode=plants; shift ;; esac
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
# M5-T10b (R3): the JVMs this set starts write the gate's class-loading log as well, the trace that cuts its install (`cli loaded`):
# a `java` first on PATH that adds JAVA_OPTS' -Xlog:class+load option and no other.
mkdir -p "$tmp/jvm" && printf '#!/bin/sh\nlog=""; for o in ${JAVA_OPTS:-}; do case "$o" in -Xlog:class+load*) log="$log $o" ;; esac; done\nexec "%s" $log "$@"\n' \
  "$(command -v java)" > "$tmp/jvm/java" && chmod +x "$tmp/jvm/java" && PATH="$tmp/jvm:$PATH"
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }

for t in java javac base64 python3; do command -v "$t" > /dev/null || { echo "M4-T15b review: FAIL $t is not on PATH" >&2; exit 1; }; done
[ -f "$root/tests/fixtures/review/M4-T16c/tools/leaf16.py" ] || { echo "M4-T15b review: FAIL no tests/fixtures/review/M4-T16c/tools/leaf16.py" >&2; exit 1; }
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M4-T15b review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
for j in cli own ir jvmrun value verify diff; do
  ls "$lib"/$j-*.jar > /dev/null 2>&1 || { echo "M4-T15b review: FAIL no $j jar in $lib" >&2; exit 1; }
done

# One JVM at a time, C1 only (the container's CPU accounting: docs of the M2-R1 and M3-T4b reviews); the workers keep the product's flags.
jvm=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:ActiveProcessorCount=1)
jc=(); for o in "${jvm[@]}"; do jc+=("-J$o"); done

echo "== 0. the probe classes and the driver compile"
mkdir -p "$tmp/src/rv" "$tmp/src/rg" "$tmp/src/rb" "$tmp/classes" "$tmp/tools"
cp "$here"/java/rv/*.java "$tmp/src/rv/"; cp "$here"/java/rg/*.java "$tmp/src/rg/"; cp "$here"/java/rb/*.java "$tmp/src/rb/"
javac "${jc[@]}" -d "$tmp/classes" "$tmp"/src/rv/*.java "$tmp"/src/rg/*.java "$tmp"/src/rb/*.java > "$tmp/javac.txt" 2>&1 \
  || { cat "$tmp/javac.txt"; echo "M4-T15b review: FAIL the probe classes do not compile" >&2; exit 1; }
# GH's hook defines the bytes of GHSub as a hidden class: they go into GHBytes, and GHSub's class file leaves the class path
printf 'package rg;\n\n/** Written by run.sh: the bytes of GHSub (base64). */\nfinal class GHBytes {\n    static String sub() { return "%s"; }\n}\n' \
  "$(base64 -w0 "$tmp/classes/rg/GHSub.class")" > "$tmp/src/rg/GHBytes.java"
javac "${jc[@]}" -cp "$tmp/classes" -d "$tmp/classes" "$tmp/src/rg/GHBytes.java" > "$tmp/javac.txt" 2>&1 \
  || { cat "$tmp/javac.txt"; echo "M4-T15b review: FAIL GHBytes does not compile" >&2; exit 1; }
rm "$tmp/classes/rg/GHSub.class"
javac "${jc[@]}" -nowarn -cp "$lib/*" -d "$tmp/tools" "$here/tools/Probe15b.java" > "$tmp/javac.txt" 2>&1 \
  || { cat "$tmp/javac.txt"; echo "M4-T15b review: FAIL tools/Probe15b.java does not compile" >&2; exit 1; }

# probe <label> <classes ahead of the install> <mode> [args]: runs the driver; its lines indented
probe() {
  local label="$1" ahead="$2"; shift 2
  if java "${jvm[@]}" -cp "$tmp/tools:$ahead$tmp/classes:$lib/*" achates.cli.Probe15b "$@" > "$tmp/out.txt" 2>&1; then sed 's/^/   /' "$tmp/out.txt"
  else sed 's/^/   /' "$tmp/out.txt"; fail "$label (see above)"; fi
}

count=2000; [ "$mode" = deep ] && count=20000
python3 "$here/tools/classsets.py" 20261006 "$count" "$tmp/sets.jsonl" "$root/tests/fixtures/review/M4-T16c/tools" || fail "tools/classsets.py"
if [ "$mode" != plants ]; then
  echo "== 1. api: OwnChecker.classify against the second reading (M4-T16c/tools/leaf16.py), $count random class sets"
  probe "api" "" api "$tmp/sets.jsonl"
  echo "== 2. run: the harness through JvmRunner, HarnessShapes and jvm-run --ir"
  probe "run" "" run "$tmp/classes"
  echo "== 3. overlap: check (5) at a call"
  probe "overlap" "" overlap
fi

# ---- plants: a copy of the harness with one rule broken; checks 2 and 3 must see each -------------------------------------------------
# plant <name> <file under frontend/> <exact text> <replacement>: prints the class directory to put ahead of the install, or fails
plant() {
  local name="$1" file="$2" from="$3" to="$4" d="$tmp/plant-$1"
  mkdir -p "$d/src" "$d/classes"
  case "$file" in
    jvmrun/*) cp -r "$root/frontend/jvmrun/src/main/java/achates" "$d/src/" ;;
    cli/*) mkdir -p "$d/src/achates/cli"; cp "$root/frontend/cli/src/main/java/achates/cli/HarnessShapes.java" "$d/src/achates/cli/" ;;
    own/*) cp -r "$root/frontend/own/src/main/java/achates" "$d/src/" ;;
  esac
  local target="$d/src/${file#*/src/main/java/}"
  python3 - "$target" "$from" "$to" <<'EOF' || return 1
import sys
path, old, new = sys.argv[1:4]
text = open(path).read()
if text.count(old) != 1:
    sys.exit("plant: the text occurs %d times in %s" % (text.count(old), path))
open(path, 'w').write(text.replace(old, new))
EOF
  javac "${jc[@]}" -nowarn -cp "$lib/*" -d "$d/classes" $(find "$d/src" -name '*.java') > "$d/javac.txt" 2>&1 || { cat "$d/javac.txt"; return 1; }
  echo "$d/classes"
}

# run_plant <name> <file under frontend/> <exact text> <replacement> <driver mode> [args]: the plant must make the driver report a failure
run_plant() {
  local name="$1" file="$2" from="$3" to="$4" dir; shift 4
  if ! dir="$(plant "$name" "$file" "$from" "$to")"; then fail "plant $name does not apply or compile"; return; fi
  java "${jvm[@]}" -Dnocost=1 -cp "$tmp/tools:$dir:$tmp/classes:$lib/*" achates.cli.Probe15b "$@" > "$tmp/plant.txt" 2>&1
  if grep -q '^FAIL' "$tmp/plant.txt"; then echo "   plant $name: seen ($(grep -c '^FAIL' "$tmp/plant.txt") failures; first: $(grep -m1 '^FAIL' "$tmp/plant.txt" | cut -c6-120))"
  else fail "plant $name is seen by no check"; tail -2 "$tmp/plant.txt" | sed 's/^/   /'; fi
}

if [ "$mode" != gate ]; then
  echo "== 4. plants: each broken copy of the product fails a check of 1, 2 or 3"
  J=jvmrun/src/main/java/achates/jvmrun
  O=own/src/main/java/achates/own
  # the trusted API: two records of one name, one chosen; a record that names a class as its super does not make it open
  run_plant api-duplicates "$O/OwnChecker.java" 'if (!names.add(c.name())) {' 'if (!names.add(c.name()) && false) {' api "$tmp/sets.jsonl"
  run_plant api-subclass-records "$O/TypeClasses.java" 'extended.add(c.superName());' '' api "$tmp/sets.jsonl"
  C=cli/src/main/java/achates/cli
  # value objects compared with their class's equals (Q's says every Q is equal), never by fields
  # C2-T1b: this text and the next plant's are the product's since c28d86c3d (M12: the monitor's `owned` and `values` are sets of class
  # names, so that a generated class is loaded only within its allowance); the replacements are what they were: the same rule broken
  run_plant values-by-equals "$J/HeapMonitor.java" 'return tracked(o) || o != null && values.contains(o.getClass().getName());' 'return tracked(o);' run "$tmp/classes"
  # the footprint of M3: arrays only, no owned object (leaf ones included)
  run_plant arrays-only "$J/HeapMonitor.java" 'private boolean tracked(Object o) { return isArray(o) || o != null && owned.contains(o.getClass().getName()); }' \
    'private boolean tracked(Object o) { return isArray(o); }' run "$tmp/classes"
  # the hook rule: no exact-class check. M12-S4: the text is the product's since dce37c612 (M6: `exact` reads a node's variants too); the
  # coding of the object refuses an anonymous or hidden class a second time, so the four probes that see this plant ask for the
  # rule's own error (Probe15b.classError), where "an error" was all they asked
  run_plant no-class-check "$J/ObjectInputs.java" 'if (!exact(object, declared)) {' 'if (false) {' run "$tmp/classes"
  # freshness: no memory of earlier results
  run_plant no-earlier "$J/HeapMonitor.java" 'if (earlier.containsKey(e.getKey()))' 'if (false)' run "$tmp/classes"
  # materialization: a constructor that changes a value runs another input than the model's
  run_plant no-exact-value "$J/ObjectValues.java" 'if (!from(out, type).equals(datum)) throw new JvmRunException("cannot materialize' \
    'if (false) throw new JvmRunException("cannot materialize' run "$tmp/classes"
  # a hook rebuilt for the call need not give the line again
  run_plant no-determinism "$J/ObjectValues.java" 'if (!from(out, type).equals(datum)) throw new JvmRunException("object hook' \
    'if (false) throw new JvmRunException("object hook' run "$tmp/classes"
  # rule 3 off
  run_plant no-rule-3 "$J/HeapMonitor.java" 'out.add("rule 3: "' 'if (false) out.add("rule 3: "' run "$tmp/classes"
  # check (5): an object counted once per path instead of once per argument; arrays left out
  run_plant overlap-per-path "$J/HeapMonitor.java" '|| seen.put(object, true) != null) {' ') {' overlap
  run_plant overlap-no-arrays "$J/HeapMonitor.java" 'if (object == null || !(isArray(object) || owned.contains(object.getClass()))' \
    'if (object == null || !(owned.contains(object.getClass()))' overlap
  # the shape from the records that are not subclasses only: a record that extends a leaf class is lost
  run_plant shape-direct-records "$C/HarnessShapes.java" 'var kinds = OwnChecker.classify(doc.classes());' \
    'var kinds = OwnChecker.classify(doc.classes().stream().filter(c -> c.superName().startsWith("java.")).toList());' run "$tmp/classes"
fi

echo
if [ "$fails" -eq 0 ]; then echo "M4-T15b review: all checks pass"; else echo "M4-T15b review: $fails check(s) failed"; fi
[ "$fails" -eq 0 ]
