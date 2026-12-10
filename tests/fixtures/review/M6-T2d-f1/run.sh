#!/usr/bin/env bash
# Reviewer fixtures for M6-T2d-f1: the listing's trusted roots read from the texts (KS4's constructors through the lifter's function
# on the jar alone) and N9, the caller's objects (plan/M6-tasks.md, "M6-T2d-f1"; docs/ir-spec.md 2.6.1 (KS4), L29, L35, 7.2;
# decision "M6-T2a-wording", items 2 and 4; docs/reviews/M6-T2d-f1.md). Usage:
#   tests/fixtures/review/M6-T2d-f1/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. tools/Probe2df1.java calls the branch's LibraryRoots, ModelRoots, KotlinReach and ClosureListing (package
# achates.jdkclosure, from the CLI's install) over the running JDK's jrt:/ and the install's kotlin-stdlib jar, and over planted
# copies of that jar: (1) the pinned jar's roots against the text, the lifter's function on its own index and the reviewer's reading
# of the sentence, and N9 at the pin; (2) planted KS4 classes; (3) names that an image module outside the boot layer also holds (F1),
# with the pinned JVM's own behaviour (tools/Witness2df1.java in a child JVM); (4) N9 on forms the builder did not plant; (5) N9 on
# L29's own checkNotNull(Object)V, with the pinned JVM running the program's toString inside it; (6) the CLI's own jdk-closure on (3)'s
# jar under four boot layers of its JVM (F2, round 2), and round 2's O4 and O5 under the layer that changed them; (7) the CLI's jdk-closure on two jars whose row 46 calls a jar class that the
# pinned JVM cannot link, under renderer options that change its boot layer's exports or classes (F3, round 3); (8) the CLI's jdk-closure
# on (7)'s first jar launched from a main jar (java -jar) whose manifest exports, opens or starts an agent, which no input argument of
# the JVM shows (F4, round 4); (9) the link child of F4's repair (round 5): the person's rule naming an argument, the child's java
# against a java first on PATH and a java.home set by -XXaltjvm, the child's form from /proc (tools/Form2df1.java), and its protocol
# on hostile names. README.md has the checks.
#
# About 38 CPU s (javac, one probe JVM, eight child JVMs of Witness2df1, eighteen of the CLI with -cp and six with -jar, two of
# Form2df1, and the link children these start). Needs java and javac (the pinned JDK 21) and the CLI's install
# (frontend/cli/build/install/achates/lib), which bin/achates --version builds.
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
# M5-T10b (R3): the JVMs this set starts write the gate's class-loading log as well (a `java` first on PATH that adds JAVA_OPTS'
# -Xlog:class+load option and no other).
mkdir -p "$tmp/jvm" && printf '#!/bin/sh\nlog=""; for o in ${JAVA_OPTS:-}; do case "$o" in -Xlog:class+load*) log="$log $o" ;; esac; done\nexec "%s" $log "$@"\n' \
  "$(command -v java)" > "$tmp/jvm/java" && chmod +x "$tmp/jvm/java" && PATH="$tmp/jvm:$PATH"

for t in java javac; do
  command -v "$t" > /dev/null || { echo "M6-T2d-f1 review: FAIL $t is not on PATH" >&2; exit 1; }
done
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M6-T2d-f1 review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
# The jar the CLI reads (where its class loader found kotlin.Unit), the install's one kotlin-stdlib jar; the lifter's KotlinPin
# finds it on this probe's class path too, so ClassPath.of reads it as the pinned library.
mapfile -t std < <(ls "$lib"/kotlin-stdlib-[0-9]*.jar 2> /dev/null)
[ "${#std[@]}" = 1 ] || { echo "M6-T2d-f1 review: FAIL not one kotlin-stdlib jar in $lib: ${std[*]}" >&2; exit 1; }
cp=""
for j in jdkclosure lift ir kotlin kotlin-metadata-jvm asm asm-analysis asm-tree asm-util; do
  f="$(ls "$lib"/$j-[0-9]*.jar 2> /dev/null | head -1)"
  [ -n "$f" ] || { echo "M6-T2d-f1 review: FAIL no $j jar in $lib" >&2; exit 1; }
  cp="$cp${cp:+:}$f"
done
cp="$cp:${std[0]}"

mkdir -p "$tmp/tools" "$tmp/work"
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -cp "$cp" -d "$tmp/tools" "$here"/tools/*.java \
  > "$tmp/javac.txt" 2>&1 || { echo "M6-T2d-f1 review: FAIL the tools do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }
# No -XX:TieredStopAtLevel=1 for the probe JVM: JdkImage hashes the image's lib/modules once (C2's SHA-256 intrinsic), and the
# lifter's function is asked about every class of the jar on each planted copy.
java -XX:ActiveProcessorCount=1 -XX:+UseSerialGC -XX:-UsePerfData -Xss8m -Xmx768m ${ACHATES_REVIEW_JVM:-} -cp "$tmp/tools:$cp" \
  achates.jdkclosure.Probe2df1 "$tmp/work" "$root/docs/ir-spec.md" "${std[0]}" "$root/docs/jdk-model-closure.txt" "$tmp/tools" 2>&1 \
  | tee "$tmp/review.txt"
status="${PIPESTATUS[0]}"
oks="$(grep -c '^ok ' "$tmp/review.txt")"; fails="$(grep -c '^FAIL ' "$tmp/review.txt")"
want=97
if [ "$status" = 0 ] && [ "$fails" = 0 ] && [ "$oks" -ge "$want" ]; then echo "M6-T2d-f1 review fixtures: all ok ($oks checks)"; exit 0; fi
echo "M6-T2d-f1 review fixtures: FAILED ($fails FAIL line(s), $oks ok of at least $want, exit $status)" >&2
exit 1
