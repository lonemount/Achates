#!/usr/bin/env bash
# Runs every M1-T2 review fixture against a checkout. Usage, from anywhere:
#   tests/fixtures/review/M1-T2/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates extract` and `achates evidence` do not exist before M1-T2b and M3, so this script is
# the evidence runner (about 30 s, less when the jars are built): it builds frontend/lift and frontend/ir with Gradle,
# puts them and their pinned dependencies (gradle/libs.versions.toml, from the Gradle cache) on a class path, and runs
# tools/Drive.java, the reviewer's driver, in four modes:
#   1. `expected`: Shared.java compiled in process (javac -g --release 21) and lifted with its static methods as entries
#      must give expected/Shared.ir.json byte for byte; the file must pass the validator; the interpreter of section 4
#      and the JVM must agree on the edge product of the parameters.
#   2. `deep`: every static method of Deep.java lifts to a valid document in which no statement is deeper than 64
#      (3.4, V-SYN-4), equal to the driver's model of the rules (L13's stores where the spec puts them: sum<n> gets
#      floor((n - 2) / 63) temporaries of depth exactly 64 and a return that is the sum of n loads once they are
#      inlined; both64 stores both operands, the left first; divDeep stores the divisor before L4's check), and
#      agrees with the JVM.
#   3. `copybound`: at255, at256, at257 of CopyBound.java (balanced trees, so L13 stores nothing) have the shape L3's
#      bound on copies gives (copied at 256 nodes, stored to a temporary at 257); left129 (a left-nested sum) gets
#      L13's two stores and then a copy of 5 nodes; all equal the model and agree with the JVM.
#   4. `asm`: assembled shapes (line 0, iinc on a boolean parameter, an int in a long's second slot, stack instructions
#      over stored slots, refusal offsets, determinism, no debug attributes). FrameTop is deferred to M2 (a
#      StackMapTable frame in straight-line code): it is printed as `deferred` until STATUS.md says M2 or later (on
#      PLAN section 14's road, read through review/C2-S1-r/tools/road.sh), as docs/fixture-format.md section 3.1 prescribes for a
#      part of a later milestone.
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fail=0

milestone="$(sed -n 's/^\*\*Milestone:\*\* M\([0-9][0-9]*\).*/\1/p' "$root/STATUS.md" | head -1)"
[ -n "$milestone" ] || { echo "run: cannot read the milestone from $root/STATUS.md" >&2; exit 1; }
# C2-S1-r: "M2 or later" is read on PLAN section 14's road, never by number (docs/fixture-format.md section 3.1). The road is the
# tool's one list, read through the helper the sets share; a token off the road is refused, as achates.fixture.Milestone refuses it.
. "$here/../C2-S1-r/tools/road.sh"
road_load "$root" || { echo "run: cannot read the road of milestone tokens" >&2; exit 1; }
road_on "$milestone" || { echo "run: STATUS.md's milestone M$milestone is not a token on the road (${ROAD[*]})" >&2; exit 1; }
if road_before "$milestone" 2; then before_m2=yes; else before_m2=no; fi

echo "== building frontend/lift and frontend/ir"
( cd "$root" && ./gradlew -q :frontend:lift:jar :frontend:ir:jar ) || { echo "run: gradle build failed" >&2; exit 1; }

version() { sed -n "s/^$1 = \"\([^\"]*\)\".*/\1/p" "$root/gradle/libs.versions.toml" | head -1; }
asm="$(version asm)"; jackson="$(version jackson)"
# The pinned jars are in a Gradle dependency cache (modules-2/files-2.1). Which one depends on how Gradle was started:
# the gate and ./gradlew give each checkout a private home (scripts/gradle-env.sh) that holds no jars and reads them
# from GRADLE_RO_DEP_CACHE (the shared home's caches); run alone, the default home holds them. Search every one.
caches=""
for c in "${GRADLE_USER_HOME:-}/caches" "${GRADLE_RO_DEP_CACHE:-}" "${ACHATES_GRADLE_SHARED_HOME:-}/caches" "$root/.gradle-user/caches" "$HOME/.gradle/caches"; do
  case "$c" in /caches|"") continue ;; esac
  [ -d "$c/modules-2/files-2.1" ] && caches="$caches $c/modules-2/files-2.1"
done
jar() { for c in $caches; do f="$(find "$c/$1" -name "$2-$3.jar" 2>/dev/null | head -1)"; [ -n "$f" ] && { echo "$f"; return; }; done; }
cp="$root/frontend/lift/build/libs/lift-0.1.0.jar:$root/frontend/ir/build/libs/ir-0.1.0.jar"
for m in asm asm-tree asm-analysis asm-util; do
  j="$(jar org.ow2.asm "$m" "$asm")"; [ -n "$j" ] || { echo "run: $m-$asm.jar not in any of:$caches" >&2; exit 1; }; cp="$cp:$j"
done
j="$(jar com.fasterxml.jackson.core jackson-core "$jackson")"; [ -n "$j" ] || { echo "run: jackson-core-$jackson.jar not in any of:$caches" >&2; exit 1; }; cp="$cp:$j"

javac -cp "$cp" -d "$tmp/tools" "$here"/tools/*.java || { echo "run: tools do not compile" >&2; exit 1; }
drive() { java -cp "$cp:$tmp/tools" Drive "$@"; }

echo "== Shared.java against expected/Shared.ir.json"
drive expected "$here/Shared.java" "$here/expected/Shared.ir.json" || fail=1

echo "== Deep.java: L13 on sums of 500 and 1000 terms, two operands of depth 64, a deep divisor"
drive deep "$here/Deep.java" || fail=1

echo "== CopyBound.java: L3's bound on copies at 255, 256 and 257 nodes under L13; L13's stores before a copy"
drive copybound "$here/CopyBound.java" || fail=1

echo "== assembled shapes (milestone M$milestone)"
drive asm "$before_m2" || fail=1

if [ "$fail" = 0 ]; then echo "M1-T2 review fixtures: all ok"; else echo "M1-T2 review fixtures: FAILED" >&2; fi
exit "$fail"
