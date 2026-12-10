#!/usr/bin/env bash
# Reviewer fixtures for M6-T2d: the closure listing with KU1's J rows and the pinned kotlin-stdlib jar as a second root set with
# the K rows, and its Kotlin facts for review (plan/M6-tasks.md, "Task 2: the design", KU1 to KU3 and N12, and M6-T2d;
# docs/ir-spec.md 7.2 on branch M6-T2a and L29 on this branch; docs/reviews/M6-T2d.md). Usage:
#   tests/fixtures/review/M6-T2d/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. tools/Probe6d.java checks the branch's tables against the texts' rows and trusted calls; renders the 49
# roots over the installed jar with the branch's ClosureListing and compares them with the reviewer's second reading (tools/Raw6d.java:
# G over the image, then the jar, raw class files; tools/Facts6d.java: the jar's facts from its central directory, the initializers'
# counts, the reach); runs the reach's roots and the K rows on the pinned JVM under JDI; and renders and reads 34 planted copies of
# the jar, of which the pinned JVM also runs four, and (round 2) 13 more and (round 3) 3 more through a call site of its own.
# README.md has the checks and the findings they hold.
#
# About 28 CPU s (javac, one probe JVM, one debuggee JVM, 20 child JVMs since round 3). --deep (make deep) also compares the two readings on
# every static method of the jar and compiles probes/Cast6d.kt with the pinned kotlinc to show the fourth L29 call it writes.
# Needs java and javac (the pinned JDK 21, with jdk.jdi) and the CLI's install (frontend/cli/build/install/achates/lib: jdkclosure,
# lift, ir, kotlin, kotlin-metadata-jvm, asm, asm-analysis, asm-tree, asm-util (since M6-T2d-f1 a render over a jar calls the
# lifter's KS4 function), the kotlin-stdlib jar the CLI reads), which bin/achates --version builds.
set -u
deep=""
if [ "${1:-}" = "--deep" ]; then deep="--deep"; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
# M5-T10b (R3): the JVMs this set starts write the gate's class-loading log as well (a `java` first on PATH that adds JAVA_OPTS'
# -Xlog:class+load option and no other).
mkdir -p "$tmp/jvm" && printf '#!/bin/sh\nlog=""; for o in ${JAVA_OPTS:-}; do case "$o" in -Xlog:class+load*) log="$log $o" ;; esac; done\nexec "%s" $log "$@"\n' \
  "$(command -v java)" > "$tmp/jvm/java" && chmod +x "$tmp/jvm/java" && PATH="$tmp/jvm:$PATH"

for t in java javac; do
  command -v "$t" > /dev/null || { echo "M6-T2d review: FAIL $t is not on PATH" >&2; exit 1; }
done
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M6-T2d review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
cp=""
for j in jdkclosure lift ir kotlin kotlin-metadata-jvm asm asm-analysis asm-tree asm-util; do
  f="$(ls "$lib"/$j-[0-9]*.jar 2> /dev/null | head -1)"
  [ -n "$f" ] || { echo "M6-T2d review: FAIL no $j jar in $lib" >&2; exit 1; }
  cp="$cp${cp:+:}$f"
done
# The jar the CLI reads (Compilers.kotlinStdlib(): where its class loader found kotlin.Unit), the install's one kotlin-stdlib jar.
mapfile -t std < <(ls "$lib"/kotlin-stdlib-[0-9]*.jar 2> /dev/null)
[ "${#std[@]}" = 1 ] || { echo "M6-T2d review: FAIL not one kotlin-stdlib jar in $lib: ${std[*]}" >&2; exit 1; }

jflags=(-J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn)
mkdir -p "$tmp/tools" "$tmp/app" "$tmp/work"
javac "${jflags[@]}" -cp "$cp" -d "$tmp/tools" "$here"/tools/*.java > "$tmp/javac.txt" 2>&1 \
  && javac "${jflags[@]}" -d "$tmp/app" "$here"/probes/review6d/*.java >> "$tmp/javac.txt" 2>&1 \
  || { echo "M6-T2d review: FAIL the tools or the probes do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }
# No -XX:TieredStopAtLevel=1 for the probe JVM: each render of the branch hashes the image's 142 MB lib/modules (JdkImage), about
# 1.1 CPU s under C1 against 0.17 s with C2's SHA-256 intrinsic, and the probe renders 17 times. (Since M12-S3a the renders of
# Probe6d.branch share one hash, computed once; the two other images the probe makes still hash it, and the flags are as they were.)
PROBE6D_LISTING="$root/docs/jdk-model-closure.txt" java -XX:ActiveProcessorCount=1 -XX:+UseSerialGC -XX:-UsePerfData -Xss8m -Xmx768m \
  ${ACHATES_REVIEW_JVM:-} -cp "$tmp/tools:$cp" achates.jdkclosure.Probe6d "$tmp/work" "$tmp/app" \
  "$root/docs/ir-spec.md" "${std[0]}" $deep 2>&1 | tee "$tmp/review.txt"
status="${PIPESTATUS[0]}"
if [ -n "$deep" ]; then
  # The pinned kotlinc (the install's compiler jars, the fixtures' flags) on probes/Cast6d.kt: the four L29 calls it writes.
  mkdir -p "$tmp/kt"
  if java -XX:ActiveProcessorCount=1 -cp "$lib/*" org.jetbrains.kotlin.cli.jvm.K2JVMCompiler -jvm-target 21 -no-stdlib -no-reflect -nowarn \
       -module-name fixture -cp "${std[0]}" -d "$tmp/kt" "$here/probes/Cast6d.kt" > "$tmp/kotlinc.txt" 2>&1; then
    calls="$(javap -c -p "$tmp/kt/review6d/Cast6dKt.class" | grep -o 'kotlin/jvm/internal/Intrinsics\.checkNotNull[A-Za-z]*:([^)]*)V' | sort -u)"
    for want in 'checkNotNull:(Ljava/lang/Object;Ljava/lang/String;)V' 'checkNotNull:(Ljava/lang/Object;)V' \
                'checkNotNullParameter:(Ljava/lang/Object;Ljava/lang/String;)V' 'checkNotNullExpressionValue:(Ljava/lang/Object;Ljava/lang/String;)V'; do
      if grep -qF "Intrinsics.$want" <<< "$calls"; then echo "ok deep kotlinc: probes/Cast6d.kt calls Intrinsics.$want" | tee -a "$tmp/review.txt"
      else echo "FAIL deep kotlinc: probes/Cast6d.kt does not call Intrinsics.$want ($calls)" | tee -a "$tmp/review.txt"; fi
    done
  else
    echo "FAIL deep kotlinc: probes/Cast6d.kt does not compile: $(tail -3 "$tmp/kotlinc.txt")" | tee -a "$tmp/review.txt"
  fi
fi
oks="$(grep -c '^ok ' "$tmp/review.txt")"; fails="$(grep -c '^FAIL ' "$tmp/review.txt")"
want=70
if [ "$status" = 0 ] && [ "$fails" = 0 ] && [ "$oks" -ge "$want" ]; then echo "M6-T2d review fixtures: all ok ($oks checks)"; exit 0; fi
echo "M6-T2d review fixtures: FAILED ($fails FAIL line(s), $oks ok of at least $want, exit $status)" >&2
exit 1
