#!/usr/bin/env bash
# Reviewer fixtures for M4-T1c: the lifter for objects (frontend/lift in the dialect of M4: L30 to L38 of docs/ir-spec.md, 2.6, 7, 7.1;
# frontend/structure's `throw`), docs/reviews/M4-T1c.md. Usage:
#   tests/fixtures/review/M4-T1c/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` does not judge the dialect of M4 before M4-T2a, so this script is the evidence runner: the judge is
# tools/Review1c.java, which runs the product's lifter (Lifter.liftDocument with the structurer, Dialect.M4) over the set's fixtures (javac and
# ECJ in process, the product's assembler for the listings), the helper programs under programs/ (two packages, a class file patched after the
# compile) and hand-made class files (a lone surrogate, a control character), runs the static methods without parameters on the JVM, and
# applies four rules (the tool's class comment): a failure of the tool on a class the JVM runs; a lifted method that the JVM ends with an Error;
# a `throw` body against the class the JVM throws; the document against expected/<compiler>/<Name>.ir.json byte for byte; and (round 2)
# a lifted method that the JVM ends with an exception has a model that can throw that class. The findings of the current round are the
# `FAIL FINDING` lines (round 1: eight, fixed; round 2: the hand-made sets Itf and IfaceCast of the tool's section 5, fixed; round 3: the
# hand-made sets Load, LoadDup and LoadVerify of section 5, a `new` of a class the JVM cannot load, fixed in round 4); a fixed finding is
# pinned by writing its expected document (`--write`, the reviewer's step). Round 4 added `OPEN FINDING` lines for a finding outside the
# round's scope (the person sets each round's scope): the script reports them and does not fail on them, and they become `FAIL FINDING`
# lines when the person routes the finding to a round of this review. Finding 12 (round 4: the sets NullField and NullFieldDup, a getfield or
# putfield of a null whose class the JVM cannot load) was routed to round 5 and is fixed and pinned, with round 5's NullField5, NullPutDup,
# NullSuperDup and NullCirc. Round 5's open finding is 13 (the sets TypeDup and TwoX: a class whose record names one field twice); M4-T2a
# fixed it (2.6: such a class cannot be written) and its reviewer step pinned both sets, and NullField5's call of VirtF5.m at the M4 text.
# M5-T1-f2's reviewer step: the six sets whose class path holds a class that declares a member twice (LoadDup, Load4Dup, NullFieldDup,
# NullPutDup, NullSuperDup, TypeDup) stop the whole run under CF2 and CF3 of 2.6; each pins the failure's message
# (expected/assembler/<Name>.stop.txt) and the JVM's ClassFormatError for the named class. Load4Dup is round 4's DupMethod, out of Load4.
#
# About 6 CPU s (javac and ECJ in process, 40 lifts with the JVM's verifier). Needs java and javac (the pinned JDK 21) and the CLI's install
# (frontend/cli/build/install/achates/lib: lift, ir, structure, fixture, ecj, jackson-core, asm and what they load), which
# bin/achates --version builds when stale. What this set reads of the tree is in `reads` and README.md. --deep changes nothing yet.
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

for t in java javac; do
  command -v "$t" > /dev/null || { echo "M4-T1c review: FAIL $t is not on PATH" >&2; exit 1; }
done
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M4-T1c review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
# M5-T10b: not own and emit: the tool neither compiles against nor loads them (its trace), so a cut world (`cli loaded`) has neither.
for j in lift ir structure fixture ecj jackson-core asm asm-tree; do
  ls "$lib"/$j-*.jar > /dev/null 2>&1 || { echo "M4-T1c review: FAIL no $j jar in $lib" >&2; exit 1; }
done
cp="$lib/*"

jvm=(-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -proc:none -cp "$cp" -d "$tmp/cls" "$here"/tools/*.java > "$tmp/javac.txt" 2>&1 \
  || { echo "M4-T1c review: FAIL the tools do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }
args=("$root" "$tmp/work")
if [ "$deep" = 1 ]; then args+=(--deep); fi
mkdir -p "$tmp/work"
java "${jvm[@]}" -Xmx1500m -Xss16m -cp "$tmp/cls:$cp" review.Review1c "${args[@]}" 2>&1 | tee "$tmp/review.txt"
status="${PIPESTATUS[0]}"
oks="$(grep -c '^ok ' "$tmp/review.txt")"; fails="$(grep -c '^FAIL ' "$tmp/review.txt")"; opens="$(grep -c '^OPEN ' "$tmp/review.txt")"
want=131
if [ "$opens" != 0 ]; then echo "M4-T1c review fixtures: $opens OPEN FINDING line(s), an open finding outside the round's scope (docs/reviews/M4-T1c.md)"; fi
if [ "$status" = 0 ] && [ "$fails" = 0 ] && [ "$oks" -ge "$want" ]; then echo "M4-T1c review fixtures: all ok ($oks checks)"; exit 0; fi
echo "M4-T1c review fixtures: FAILED ($fails FAIL line(s), $oks ok of at least $want, exit $status)" >&2
exit 1
