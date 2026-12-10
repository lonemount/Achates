#!/usr/bin/env bash
# Reviewer fixtures for C2-T1x: frontend/own's GoldenDocumentsTest (the trusted checker over the golden IR documents) after
# the rule of decision "C2-T1v", item (b): a method with a function in a mutual block above the bound is REJECTED with its
# own FIXPOINT_BLOCK reason, and its callers leave through it. The record is the task's review file.
# Usage, from anywhere:
#   tests/fixtures/review/C2-T1x/run.sh [--deep] [<repo root>]     (default: the current directory; --deep adds nothing)
# Exit 0 when every check below holds.
#
# The property: on a scalar method of a golden document, and for the bound's own reason on every method, the test passes
# only the verdict the texts give (the ownership rules' section 7, "Mutual-block bound", and section 8, "Callees"; the
# fixture format's section 3.2):
#   - a method of a block above the bound has exactly its FIXPOINT_BLOCK reason, whose detail names the block's first
#     function and gives the counts, without a line;
#   - a caller has exactly UNKNOWN_EXTERNAL:<callee id> at the line of each call of a method outside S*; a marker method
#     in S* (section 5.1) is no such callee, and S* is the largest set whatever the types of a cycle's members; the calls
#     are those of the document's own text (section 8, "Callees"), not what the checker's scan says they are (round 3);
#     an ordinary method with a reason of its own has exactly its own reasons, and an UNKNOWN_EXTERNAL of a lifted method
#     names a method of the document that it calls (section 8); a marker method's entry is REJECTED and has its
#     entry-only reason once (sections 5.1 and 7); the checker's callable map holds the methods of the last S* (round 4);
#   - every other scalar method is ACCEPTED: a call cycle within the bound too, beside a refused block too.
#
# The checks:
#   SHAPE   the set's document: the test writer's fixture MutualBoundLocalsChgPast (one method, `run`, whose loop block is
#           above the bound) with eleven one-line methods more (tools/shape.py): `caller` calls `run`; `ev` and `od` call
#           each other; `parity` calls `ev`; `evr` and `odr` call each other, `evr` with an array local (round 2); `sum`
#           calls `run` and has an array parameter; `back` calls `run` and `back2` calls `back`, and each returns its
#           array parameter, a reason of its own (round 4); `both` calls `back` and `run`, and `low` calls the JDK row
#           Math.min (round 5). The install's checker gives the texts' verdicts on it.
#   PLANTS  one JVM (tools/Plants.java): the branch's GoldenDocumentsTest runs over the golden documents of the bound's
#           fixtures (tests/fixtures/expected/ir, every ownership/MutualBound* document of javac and kotlinc, and javac's
#           first twenty Own* documents and one with constructors: the test wants more than 100 documents and a
#           constructor; from round 2 kotlinc's tricky/KtDefaultArgs, whose scalar methods call marker methods of S*;
#           from round 3 kotlinc's ownership/OwnKtDataCopyArray, whose marker record has a reason of its own and a
#           closure reason, and kotlinc's review/M4/KRejects, where one method calls two methods outside S*),
#           the set's document in the place of javac's MutualBoundLocalsChgPast, on the
#           install's checker (the control: it passes) and on each plant of tools/plants.tsv (it fails on each). A plant is
#           one wrong verdict, made by one replaced text in the checker.
# Round 1's findings are the plants the branch's test passed: extra (F1a), nofirst, ncount, withline (F1b), wrongcallee,
# noline (F1c), lfp (F2), keepcaller (F3). repair/GoldenDocumentsTest.patch is the repair as it was filed, and the branch
# has it since 8a0d109d8. Round 2's findings are the plants that repaired test passed: markerout (F4a), dropmixed (F4b),
# refabove and refwithin (F5). repair/GoldenDocumentsTest.round2.patch is their repair, on top of the first, and the
# branch has it since d1affa17b. Round 3's finding is the five plants that test passed: calladd, callmiss, onereason,
# lineplus, markerclosure (F6). repair/GoldenDocumentsTest.round3.patch is their repair, on top of the second, and the
# branch has it since 764206b4e. Round 4's findings are the seven plants that test passed: ownclosure, ownclosure2 (F7),
# nomethod, jdkout (F8), markernoentry, markeraccepted (F9), keepcallable (F10).
# repair/GoldenDocumentsTest.round4.patch is their repair, on top of the third, and the branch has it since 2154a33a3.
# Round 5 found no way past the test. Its three plants (firstkept, secondjdk, keepresolutions) fail the test as it is;
# with `both` and `low` in the set's document they hold two shapes of the second S* that no golden document has.
# Every input is a fixture of the test writer or that fixture with eleven one-line methods: nothing is above the size
# envelope. No file carries the fixture marker: the driver, the shape and the plants are tools.
set -u
if [ "${1:-}" = "--deep" ]; then shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
no() { echo "C2-T1x review: FAIL $*" >&2; echo "C2-T1x review: FAILED (0 PASS, 1 FAIL)"; exit 1; }

for t in java javac python3; do command -v "$t" > /dev/null || no "$t is not on PATH"; done
A="$root/bin/achates"
export ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}"
export JAVA_OPTS="-XX:TieredStopAtLevel=1 -XX:+UseSerialGC"
"$A" --version > /dev/null 2>&1 || no "bin/achates does not run"
lib="$root/frontend/cli/build/install/achates/lib"
cp=""
for j in ir own jackson-core jackson-databind jackson-annotations; do
  f="$(ls "$lib"/$j-[0-9]*.jar 2> /dev/null | head -1)"
  [ -n "$f" ] || no "no $j jar in $lib"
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
  [ -n "$j" ] || no "no jar for $spec in the Gradle caches"
  cp="$cp:$j"
done
cp="${cp#:}"
jvm=(-XX:+UseSerialGC -XX:-UsePerfData -XX:TieredStopAtLevel=1)
pass=0; fail=0

# SHAPE
owner=ownership.MutualBoundLocalsChgPast
fixture="$root/tests/fixtures/java/ownership/MutualBoundLocalsChgPast.java"
mkdir -p "$tmp/shape/src/ownership" "$tmp/shape/cls"
if python3 -I "$here/tools/shape.py" "$fixture" "$tmp/shape/src/ownership/MutualBoundLocalsChgPast.java" &&
    javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -g -d "$tmp/shape/cls" "$tmp/shape/src/ownership/MutualBoundLocalsChgPast.java" &&
    "$A" extract --compiler javac --classpath "$tmp/shape/cls" --entry "$owner#run(II)I" --entry "$owner#caller(II)I" --entry "$owner#ev(I)I" \
      --entry "$owner#od(I)I" --entry "$owner#parity(I)I" --entry "$owner#evr(I)I" --entry "$owner#odr(I)I" --entry "$owner#sum([II)I" \
      --entry "$owner#back([II)[I" --entry "$owner#back2([II)[I" --entry "$owner#both([II)I" --entry "$owner#low([I)I" --out "$tmp/shape/ir.json" > "$tmp/shape/extract.out" 2>&1 &&
    "$A" check --out "$tmp/shape/mf.json" "$tmp/shape/ir.json" > "$tmp/shape/check.out" 2>&1 &&
    python3 -I "$here/tools/shape.py" --judge "$tmp/shape/mf.json"; then
  echo "PASS SHAPE: run REJECTED (FIXPOINT_BLOCK), caller and sum REJECTED (UNKNOWN_EXTERNAL: run), back and back2 REJECTED (ALIAS_RETURN alone), both REJECTED (UNKNOWN_EXTERNAL: back, run), ev, od, parity, evr, odr and low ACCEPTED on the install's checker"
  pass=$((pass + 1))
else
  cat "$tmp/shape/extract.out" "$tmp/shape/check.out" 2> /dev/null | tail -5
  echo "FAIL SHAPE: the set's document was not made, or the install's checker does not give the texts' verdicts on it"
  echo "C2-T1x review: FAILED ($pass PASS, 1 FAIL)"
  exit 1
fi

# The documents the test runs over.
golden="$root/tests/fixtures/expected/ir"
for d in javac/java kotlinc/kotlin; do
  mkdir -p "$tmp/ir/$d/ownership"
  cp "$golden/$d/ownership"/MutualBound*.ir.json "$tmp/ir/$d/ownership/" 2> /dev/null || no "no MutualBound documents under $golden/$d/ownership"
done
# The test wants more than 100 documents and a constructor: javac's first twenty Own* documents and one with constructors.
# shellcheck disable=SC2012
ls "$golden/javac/java/ownership"/Own*.ir.json 2> /dev/null | LC_ALL=C sort | head -20 > "$tmp/fill"
[ "$(wc -l < "$tmp/fill")" -eq 20 ] || no "fewer than twenty Own* documents under $golden/javac/java/ownership"
while IFS= read -r f; do cp "$f" "$tmp/ir/javac/java/ownership/"; done < "$tmp/fill"
cp "$golden/javac/java/ownership/OwnCtorFreshField.ir.json" "$tmp/ir/javac/java/ownership/" || no "no document OwnCtorFreshField"
cp "$tmp/shape/ir.json" "$tmp/ir/javac/java/ownership/MutualBoundLocalsChgPast.ir.json"
# Round 2: a document whose scalar methods call marker methods of S* (Kotlin's default arguments).
mkdir -p "$tmp/ir/kotlinc/kotlin/tricky"
cp "$golden/kotlinc/kotlin/tricky/KtDefaultArgs.ir.json" "$tmp/ir/kotlinc/kotlin/tricky/" || no "no document kotlinc/kotlin/tricky/KtDefaultArgs"
# Round 3: a marker record with a reason of its own and a closure reason, at a call of an instance method; a method with
# two calls of methods outside S*.
cp "$golden/kotlinc/kotlin/ownership/OwnKtDataCopyArray.ir.json" "$tmp/ir/kotlinc/kotlin/ownership/" || no "no document kotlinc/kotlin/ownership/OwnKtDataCopyArray"
mkdir -p "$tmp/ir/kotlinc/review/M4"
cp "$golden/kotlinc/review/M4/KRejects.ir.json" "$tmp/ir/kotlinc/review/M4/" || no "no document kotlinc/review/M4/KRejects"
[ "$(find "$tmp/ir" -name '*.json' | wc -l)" -gt 100 ] || no "100 documents or fewer: the test's own floor"

# PLANTS
tests="$root/frontend/own/src/test/java"
mkdir -p "$tmp/tools" "$tmp/tests" "$tmp/plants"
javac -nowarn -proc:none -d "$tmp/tools" "$here/tools/Plants.java" || no "tools/Plants.java does not compile"
javac -nowarn -proc:none -cp "$cp" -sourcepath "$tests" -d "$tmp/tests" "$tests/achates/own/GoldenDocumentsTest.java" ||
  no "GoldenDocumentsTest does not compile against the install's jars"
java "${jvm[@]}" -cp "$tmp/tools" Plants "$root/frontend/own/src/main/java" "$tmp/tests" "$cp" "$here/tools/plants.tsv" "$tmp/plants" "$tmp/ir" > "$tmp/out" 2>&1
rc=$?
cat "$tmp/out"
pass=$((pass + $(grep -c '^PASS ' "$tmp/out"))); fail="$(grep -c '^FAIL ' "$tmp/out")"
if [ "$rc" -ne 0 ] || [ "$fail" -ne 0 ] || [ "$pass" -ne 33 ]; then
  [ "$fail" -ne 0 ] || fail=1
  echo "C2-T1x review: FAILED ($pass PASS, $fail FAIL)"
  exit 1
fi
echo "C2-T1x review: ok ($pass PASS)"
