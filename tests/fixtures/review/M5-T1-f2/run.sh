#!/usr/bin/env bash
# Reviewer fixtures for M5-T1-f2: the class-file reader's checks CF1 to CF4 (docs/ir-spec.md 2.6; plan/M5-tasks.md on branch M5-T1a,
# M5-T1-f2), docs/reviews/M5-T1-f2.md. Usage:
#   tests/fixtures/review/M5-T1-f2/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The judge is tools/Probe1f2.java: the product's reader (Lifter.methods, every entrance of the lifter) against
# HotSpot's own checks (defineClass: CF1 from version 48, CF2 at every version), against tools/Reader2.java (a second reading of CF1 as
# a grammar, CF2 by raw bytes and CF4 by its own copy of Table 4.7-B) and against ASM alone, on class files written byte by byte by
# tools/Raw.java, on mutations of javac's, the JDK's and the Kotlin standard library's class files, and through every entrance and class
# path kind (CF3), and by name against a plain `java -cp` JVM's application loader (tools/AppLoad.java; section 5b, round 2). Its `sum`
# lines are pinned in expected/summary.txt (expected/summary-deep.txt for --deep). Then the CLI: `achates extract` over a directory
# that holds an entry and an unrelated class with an overlong name at 47 stops with exit 2, names the class and writes no document;
# `achates scan` over a directory with a field declared twice stops the unit and names the class.
#
# About 13 CPU s (one JVM of the probes, about 9, and the application loader's; two CLI runs). --deep: every two-byte string, the
# three-byte forms of every lead and second byte, 40000 random strings, a jar class path for CF3, 600 mutants a base and ten times the
# bases (a few minutes), the thirteen plants (since M6-G3: the twelfth and the reader without UD1) and the extract's control. Needs java and javac (the pinned JDK 21) and the CLI's install (frontend/cli/build/install/achates/lib: lift, ir,
# structure, asm, asm-tree and what they load), which bin/achates --version builds when stale. What this set reads is in `reads`.
set -u
deep=0
if [ "${1:-}" = --deep ]; then deep=1; shift; fi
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

for t in java javac; do
  command -v "$t" > /dev/null || { echo "M5-T1-f2 review: FAIL $t is not on PATH" >&2; exit 1; }
done
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M5-T1-f2 review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
for j in lift ir structure asm asm-tree; do
  ls "$lib"/$j-*.jar > /dev/null 2>&1 || { echo "M5-T1-f2 review: FAIL no $j jar in $lib" >&2; exit 1; }
done

jvm=(-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
echo "== 0. the tools compile against the install's jars"
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -proc:none -cp "$lib/*" -d "$tmp/cls" "$here"/tools/*.java > "$tmp/javac.txt" 2>&1 \
  || { echo "M5-T1-f2 review: FAIL the tools do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }

echo "== 1-7. the probes (tools/Probe1f2.java)"
mkdir -p "$tmp/work"
args=("$root" "$tmp/work"); pin="$here/expected/summary.txt"
if [ "$deep" = 1 ]; then args+=(--deep); pin="$here/expected/summary-deep.txt"; fi
java "${jvm[@]}" -Xmx1g -Xss16m -cp "$tmp/cls:$lib/*" review.Probe1f2 "${args[@]}" > "$tmp/probe.txt" 2>&1
status=$?
sed 's/^/   /' "$tmp/probe.txt"
[ "$status" = 0 ] || fail "the probes (exit $status, see above)"
oks="$(grep -c '^ok ' "$tmp/probe.txt")"
want=63
[ "$oks" -ge "$want" ] || fail "the probes: $oks ok lines of at least $want"
if [ ! -f "$tmp/work/summary.txt" ]; then fail "the probes wrote no summary"
elif ! diff -u "$pin" "$tmp/work/summary.txt" > "$tmp/summary.diff"; then sed 's/^/   /' "$tmp/summary.diff"; fail "the summary is not ${pin#"$here"/} (above)"
else echo "   ok   the summary is ${pin#"$here"/} line for line"; fi

if [ "$deep" = 1 ]; then
  echo "== 7b. the plants: the probes fail on each of thirteen copies of the reader with one rule changed (tools/plants.py; the thirteenth, UD1 off, moves the summary)"
  command -v python3 > /dev/null || fail "python3 is not on PATH (the plants)"
  mkdir -p "$tmp/plants"
  if PYTHONDONTWRITEBYTECODE=1 python3 "$here/tools/plants.py" "$root" "$tmp/plants" "$tmp/cls" "$lib" > "$tmp/plants.txt" 2>&1; then sed 's/^/   /' "$tmp/plants.txt"
  else sed 's/^/   /' "$tmp/plants.txt"; fail "the plants (see above)"; fi
fi

echo "== 8. the CLI (CF3): extract stops the run, scan stops the unit"
export ACHATES_NO_REBUILD=1
w="$tmp/work/cf3"
if [ -f "$w/ovl47/p/Bad.class" ] && [ -f "$w/dup/p/Bad.class" ]; then
  "$root/bin/achates" extract --classpath "$w/ovl47" --compiler javac --entry 'p.Entry#f()I' --out "$tmp/x.json" > "$tmp/x.out" 2> "$tmp/x.err"
  x=$?
  if [ "$x" = 2 ] && [ ! -e "$tmp/x.json" ] && grep -q '^achates extract: p\.Bad: the class file cannot be read: CF1' "$tmp/x.err"; then
    echo "   ok   extract over an entry and an unrelated class with an overlong name at 47: exit 2, no document, $(head -1 "$tmp/x.err")"
  else
    fail "extract over an unrelated overlong class: exit $x, document $([ -e "$tmp/x.json" ] && echo written || echo none), stderr: $(head -3 "$tmp/x.err")"
  fi
  "$root/bin/achates" scan --classpath "$w/dup" --compiler javac --all --json "$tmp/scan.json" > "$tmp/s.out" 2> "$tmp/s.err"
  s=$?
  # Since M6-T2g's merge of main (M6-T2h): the class-path index parses p.Bad when the unit's class path is made (2.6 CF3, "One
  # reading"), so the unit stops at the index (docs/scan.md 2: subject "" for the unit), before any class is counted.
  if [ "$s" = 2 ] && grep -qF '"subject":"","message":"unit stopped: cannot read the class-path index: p.Bad: the class file cannot be read: CF2: duplicate field x:I"' "$tmp/scan.json" \
      && grep -qF '"compiler":"javac","classes":0}' "$tmp/scan.json" && grep -qF '"summary": {"methods":0,' "$tmp/scan.json" \
      && grep -qF '"failures":1},' "$tmp/scan.json" && grep -qE '^  "methods": \[\]$' "$tmp/scan.json"; then
    echo "   ok   scan over a class with a field declared twice: exit 2, the unit stops at the class-path index naming p.Bad (CF2), one failure, no class counted, no method has a verdict"
  else
    fail "scan over a class with a field declared twice: exit $s, $(head -c 600 "$tmp/scan.json" 2> /dev/null)"
  fi
  if [ "$deep" = 1 ]; then
    "$root/bin/achates" extract --classpath "$w/good" --compiler javac --entry 'p.Entry#f()I' --out "$tmp/g.json" > /dev/null 2> "$tmp/g.err"
    g=$?
    if [ "$g" = 0 ] && [ -s "$tmp/g.json" ]; then echo "   ok   extract's control (a standard p.Bad): exit 0, the document written"
    else fail "extract's control: exit $g, $(head -3 "$tmp/g.err")"; fi
  fi
else
  fail "the probes left no class files for the CLI under $w"
fi

if [ "$fails" = 0 ]; then echo "M5-T1-f2 review fixtures: all ok ($oks probe checks)"; exit 0; fi
echo "M5-T1-f2 review fixtures: FAILED ($fails)" >&2
exit 1
