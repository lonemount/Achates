#!/usr/bin/env bash
# Reviewer fixtures for C2-T1zc, step 1 (the plan's entry "C2-T1zc"; decision "C2-T1zb", items 1 and 3): the bound tests of
# frontend/own (FixpointBlockTest) brought to inputs within the size envelope. The record is the task's review file.
# Usage, from anywhere:
#   tests/fixtures/review/C2-T1zc/run.sh [--deep] [<repo root>]     (default: the current directory; --deep adds nothing)
# Exit 0 when every check below holds.
#
# The property: each input of FixpointBlockTest that was above the envelope is a shape within it at the face of the mutual-block
# bound and one statement past it, and the test class still notices what it noticed before: each of the five measures of
# docs/ownership.md, section 7 (J = nR, N, Q, P, A) in the judgement, the refusal of every member, the closure of callers and
# of marker records.
#
# The check, one JVM: tools/Plants.java compiles nothing of the product but one planted file a plant (tools/plants.tsv, eleven
# plants, each one sentence of section 7 broken in the checker), puts it before the install's jars in a class loader of its own,
# and runs every @Test method of the branch's FixpointBlockTest there. The control (no plant) passes at least nine tests; every
# plant fails at least one. Finding F1 (round 1): the plants jn, j0 and jw0 (J miscounted or left out of the judgement) failed
# no test of the branch at round 1; main's two ring tests failed on each. repair/F1.patch is the repair as it was filed (a ring
# of 32 members of 4 calls at the face); the branch carries it since round 2, with one more assertion (A exact), and the three
# plants fail that test. Every input is within the size envelope (decision "C2-T1zb"): the ring is the envelope's own block.
# No file carries the fixture marker: the driver and the plants are tools. About 25 CPU s.
set -u
if [ "${1:-}" = "--deep" ]; then shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

for t in java javac; do command -v "$t" > /dev/null || { echo "C2-T1zc review: FAIL $t is not on PATH" >&2; exit 1; }; done
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "C2-T1zc review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
cp=""
for j in ir own jackson-core jackson-databind jackson-annotations; do
  f="$(ls "$lib"/$j-[0-9]*.jar 2> /dev/null | head -1)"
  [ -n "$f" ] || { echo "C2-T1zc review: FAIL no $j jar in $lib" >&2; exit 1; }
  cp="$cp:$f"
done
# The pinned JUnit API (gradle/libs.versions.toml), from the Gradle caches the gate gives a checkout.
jar_of() {   # jar_of <group dir> <artifact> <version>
  local base
  for base in "${GRADLE_USER_HOME:-}/caches" "${GRADLE_RO_DEP_CACHE:-}" "${ACHATES_GRADLE_SHARED_HOME:-}/caches" "$root/.gradle-user/caches" \
      "$HOME/.gradle/caches" /cache/gradle/caches; do
    [ -d "$base/modules-2/files-2.1/$1/$2/$3" ] || continue
    find "$base/modules-2/files-2.1/$1/$2/$3" -name "$2-$3.jar" | head -1
    return 0
  done
}
junit="$(sed -n 's/^junit = "\(.*\)"/\1/p' "$root/gradle/libs.versions.toml")"
platform="1.${junit#5.}"
for spec in "org.junit.jupiter junit-jupiter-api $junit" "org.junit.platform junit-platform-commons $platform" "org.opentest4j opentest4j 1.3.0" \
    "org.apiguardian apiguardian-api 1.1.2"; do
  # shellcheck disable=SC2086
  j="$(jar_of $spec)"
  [ -n "$j" ] || { echo "C2-T1zc review: FAIL no jar for $spec in the Gradle caches" >&2; exit 1; }
  cp="$cp:$j"
done
cp="${cp#:}"
jvm=(-XX:+UseSerialGC -XX:-UsePerfData -XX:TieredStopAtLevel=1)
tests="$root/frontend/own/src/test/java"
mkdir -p "$tmp/tools" "$tmp/tests" "$tmp/plants"
javac -nowarn -proc:none -d "$tmp/tools" "$here/tools/Plants.java" || { echo "C2-T1zc review: FAIL tools/Plants.java does not compile"; exit 1; }
javac -nowarn -proc:none -cp "$cp" -sourcepath "$tests" -d "$tmp/tests" "$tests/achates/own/FixpointBlockTest.java" \
  || { echo "C2-T1zc review: FAIL FixpointBlockTest does not compile against the install's jars"; exit 1; }
java "${jvm[@]}" -cp "$tmp/tools" Plants "$root/frontend/own/src/main/java" "$tmp/tests" "$cp" "$here/tools/plants.tsv" "$tmp/plants" > "$tmp/out" 2>&1
rc=$?
cat "$tmp/out"
pass="$(grep -c '^PASS ' "$tmp/out")"; fail="$(grep -c '^FAIL ' "$tmp/out")"
if [ "$rc" -ne 0 ] || [ "$fail" -ne 0 ] || [ "$pass" -ne 12 ]; then
  [ "$fail" -ne 0 ] || fail=1
  echo "C2-T1zc review: FAILED ($pass PASS, $fail FAIL)"
  exit 1
fi
echo "C2-T1zc review: ok ($pass PASS)"
