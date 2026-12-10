#!/usr/bin/env bash
# Reviewer fixtures for M5-T2d, step 2: the redesigned E3 of frontend/jdkclosure (plan/M5-tasks.md on branch M5-T2a, "Task 2: the
# design": the closure by invokestatic alone, the grammar G, the two natives; M5-T2d, "Step 2") against the reviewer's second
# reading and the pinned JVM (docs/reviews/M5-T2d.md, "Step 2"). Usage:
#   tests/fixtures/review/M5-T2d/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. tools/Probe2d.java renders the 35 rows of E1 and, since M6-T2d, KU1's seven J rows from jrt:/, and one
# synthetic image per clause of G, of the
# resolution of an invokestatic and of the classes a call initializes, with the branch's ClosureListing (from the CLI's install)
# and with tools/Raw2d.java (raw class files, no ASM): the two must be equal byte for byte, or both stop, and hold each case's
# facts from the text. The pinned JVM runs every admitted synthetic root and every row under JDI: each method it enters from the
# driver or from a method in G must be in the row's closure, a listed clone's Object.clone, or the <clinit> of a listed class.
# README.md has the cases.
#
# About 8 CPU s (javac, one probe JVM, one debuggee JVM). --deep (make deep) also renders every static method of every module of
# the image with both readers, in batches of 63 roots. Needs java and javac (the pinned JDK 21, with jdk.jdi) and the CLI's
# install (frontend/cli/build/install/achates/lib: jdkclosure, asm, asm-tree, asm-util), which bin/achates --version builds.
set -u
deep=""
if [ "${1:-}" = "--deep" ]; then deep="--deep"; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
# M5-T10b (R3): the JVMs this set starts write the gate's class-loading log as well, the trace that cuts its install (`cli loaded`):
# a `java` first on PATH that adds JAVA_OPTS' -Xlog:class+load option and no other.
mkdir -p "$tmp/jvm" && printf '#!/bin/sh\nlog=""; for o in ${JAVA_OPTS:-}; do case "$o" in -Xlog:class+load*) log="$log $o" ;; esac; done\nexec "%s" $log "$@"\n' \
  "$(command -v java)" > "$tmp/jvm/java" && chmod +x "$tmp/jvm/java" && PATH="$tmp/jvm:$PATH"

for t in java javac; do
  command -v "$t" > /dev/null || { echo "M5-T2d review: FAIL $t is not on PATH" >&2; exit 1; }
done
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M5-T2d review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
cp=""
for j in jdkclosure asm asm-tree asm-util; do
  f="$(ls "$lib"/$j-[0-9]*.jar 2> /dev/null | head -1)"
  [ -n "$f" ] || { echo "M5-T2d review: FAIL no $j jar in $lib" >&2; exit 1; }
  cp="$cp${cp:+:}$f"
done

jflags=(-J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn)
# The synthetic images go to the boot dir (the boot class path of the debuggee, as the E1 classes are the boot loader's); the
# drivers, the window (review2d.Gate) and the debuggee's main to the app dir.
mkdir -p "$tmp/tools" "$tmp/boot" "$tmp/app"
javac "${jflags[@]}" -cp "$cp" -d "$tmp/tools" "$here"/tools/*.java > "$tmp/javac.txt" 2>&1 \
  && javac "${jflags[@]}" -d "$tmp/app" "$here"/probes/review2d/*.java >> "$tmp/javac.txt" 2>&1 \
  || { echo "M5-T2d review: FAIL the tools or the probes do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }
modules=()
[ -n "$deep" ] && modules=(--add-modules ALL-SYSTEM)
java -XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData -Xss8m -Xmx768m ${ACHATES_REVIEW_JVM:-} \
  "${modules[@]}" -cp "$tmp/tools:$cp" achates.jdkclosure.Probe2d "$tmp/boot" "$tmp/app" $deep 2>&1 | tee "$tmp/review.txt"
status="${PIPESTATUS[0]}"
oks="$(grep -c '^ok ' "$tmp/review.txt")"; fails="$(grep -c '^FAIL ' "$tmp/review.txt")"
want=568
if [ "$status" = 0 ] && [ "$fails" = 0 ] && [ "$oks" -ge "$want" ]; then echo "M5-T2d review fixtures: all ok ($oks checks)"; exit 0; fi
echo "M5-T2d review fixtures: FAILED ($fails FAIL line(s), $oks ok of at least $want, exit $status)" >&2
exit 1
