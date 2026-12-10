#!/usr/bin/env bash
# Reviewer fixtures for M5-F3b-f3 (the reviewer step on the diff: plan/M5-tasks.md, M5-F3b-f3, step 2 and "Amended: the value
# sites", read with `git show M5-F3b-f2:plan/M5-tasks.md`; decisions "M5-F3b-f3" and "M5-F3b-f3, the value sites"; the census,
# M5-F3b-f2:docs/notes/m5-f3b-f3.md, sections 2 and 6). The record is docs/reviews/M5-F3b-f3.md. Round 2 (plan, "Round 1's repair",
# step 2r; decision "M5-F3b-f3, round 1's F1"; the note's section 7): L13 by where the throwable is thrown, OnlyD without overrides.
# Usage, from anywhere:
#   tests/fixtures/review/M5-F3b-f3/run.sh [--update] [<repo root>]     (default: the current directory)
# Exit 0 when every check below holds; --update rewrites the four pins of expected/ (read their diffs).
#
# The property: a failure of a trusted component says by its type whether the component decided it. At every catch of class K
# (L1 to L21, S1 to S3, O1, O2, E1, E2) a failure decided by a test of the component, a type only such tests throw, or an answer
# of the JVM's or the JDK's API that a text names keeps internal() == false and its object; anything else the catch receives gives
# the crash form, internal() == true, the same message, the throwable as its cause. At the three value sites a throwable is never a
# value on the path to accepting a method (V1, V2) and the pin is never "none" (V3). And nothing else moves: L38.4 as the branch
# words it makes the JVM's or the JDK's answer that defining, linking, initializing or reading D failed CLINIT_SIDE_EFFECT.
#
# The checks, one JVM each, one at a time:
#   1. tools/review/Judge.java: the four drivers (tools/<component>/ReviewF3.java, in the components' packages for their
#      package-private seams) on the install's components in a child-first loader per check (tools/review/Child.java), 110 checks:
#      each site both ways where an input reaches it, crashes injected at a callee's entry (tools/review/Hooks.java); every line
#      "ok" and equal to expected/checks.txt. Then tools/plants.txt, 90 broken versions here (two or more per site: one forgets the
#      crash form, one marks a check internal; the constants worker's CLINIT_SIDE_EFFECT for a bare RuntimeException; E2's dropped
#      internal(); for V1 to V3 each old value and each wrong failure form; round 2: F1 again, an answer try that encloses a second
#      call, an OnlyD that overrides loadClass and throws there, the answer read before a VM error, L11 through the new loader,
#      Scratch defining a java/ name; M6-T2g's reviewer step: L18 on the class-path index, CF3's form),
#      compiled once into one copy behind a switch each: the copy with no switch on gives the product's lines, and each plant moves
#      at least one line (expected/caught.txt).
#   2. The same Judge in a JVM given -Dreview.g0=on, an argument outside L38.4's list: G0's decided problem stays decided through
#      Link(T) and the constants' measurement (expected/g0.txt), and its three plants are caught (expected/g0-caught.txt).
#   3. tools/review/Census.java: each module's own census test (R7) on a copy of its src/main/java passes, and fails when a catch is
#      added or a caught type changed (the census plant); round 2: the lift module's where-check fails on each of 11 changes of
#      L13's answer tries or of OnlyD (W1 to W11).
#   4. Finding F1 through the CLI: `achates extract` of p.R#f()I reading java.foo.K.F (javac, package java.foo) writes the document
#      with CLINIT_SIDE_EFFECT at the read, as main does and as L38.4 says (round 1's branch stopped with a tool failure).
# No file carries the fixture marker: the drivers and plants are tools, the classes are written by ASM or javac at run time.
# About 40 CPU s.
set -u
update=()
if [ "${1:-}" = "--update" ]; then update=(--update); shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
ok() { echo "ok   $1"; }

for t in java javac python3; do command -v "$t" > /dev/null || { echo "M5-F3b-f3 review: FAIL $t is not on PATH" >&2; exit 1; }; done
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M5-F3b-f3 review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
for j in ir lift structure own emit asm asm-tree asm-analysis kotlin-stdlib; do
  ls "$lib"/$j-[0-9]*.jar > /dev/null 2>&1 || { echo "M5-F3b-f3 review: FAIL no $j jar in $lib" >&2; exit 1; }
done
# The pinned JUnit API for the census tests (gradle/libs.versions.toml), from the Gradle caches the gate gives a checkout.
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
jcp=""
for spec in "org.junit.jupiter junit-jupiter-api $junit" "org.junit.platform junit-platform-commons $platform" "org.opentest4j opentest4j 1.3.0" \
    "org.apiguardian apiguardian-api 1.1.2"; do
  # shellcheck disable=SC2086
  j="$(jar_of $spec)"
  [ -n "$j" ] || { echo "M5-F3b-f3 review: FAIL no jar for $spec in the Gradle caches" >&2; exit 1; }
  jcp="$jcp:$j"
done
jvm=(-XX:ActiveProcessorCount=1 -XX:+UseSerialGC -XX:-UsePerfData)

javac -J-XX:ActiveProcessorCount=1 -J-XX:+UseSerialGC -nowarn -cp "$lib/*" -d "$tmp/base" "$here"/tools/review/*.java > "$tmp/javac.txt" 2>&1 \
  && javac -J-XX:ActiveProcessorCount=1 -J-XX:+UseSerialGC -nowarn -cp "$tmp/base:$lib/*" -d "$tmp/drivers" "$here"/tools/lift/ReviewF3.java \
       "$here"/tools/structure/ReviewF3.java "$here"/tools/own/ReviewF3.java "$here"/tools/emit/ReviewF3.java >> "$tmp/javac.txt" 2>&1 \
  || { echo "M5-F3b-f3 review: FAIL a tool of tools/ does not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }

echo "== 1. the sites on the install's components, and the plants"
mkdir -p "$tmp/judge"
java "${jvm[@]}" -cp "$tmp/base:$lib/*" review.Judge "$root" "$lib" "$here/tools" "$tmp/judge" "$tmp/drivers" ${update[@]+"${update[@]}"} > "$tmp/judge.txt" 2>&1
rc=$?
cat "$tmp/judge.txt"
[ "$rc" = 0 ] || fail "tools/review/Judge.java (above)"

echo "== 2. G0's decided problem, in a JVM given an argument outside L38.4's list"
mkdir -p "$tmp/g0"
# M12-S3a (P8 of the test review): this run takes the planted copy check 1's run compiled (--planted: the same texts, byte for byte,
# compiled with the same class path and options; Judge.java says when it compiles the copy itself instead).
java "${jvm[@]}" -Dreview.g0=on -cp "$tmp/base:$lib/*" review.Judge "$root" "$lib" "$here/tools" "$tmp/g0" "$tmp/drivers" --g0 "--planted=$tmp/judge" ${update[@]+"${update[@]}"} > "$tmp/g0.txt" 2>&1
rc=$?
cat "$tmp/g0.txt"
[ "$rc" = 0 ] || fail "tools/review/Judge.java --g0 (above)"

echo "== 3. the census plant: each module's census test on a copy of its sources"
mkdir -p "$tmp/census/src"
env ACHATES_CATCH_SOURCES="$tmp/census/src" java "${jvm[@]}" -cp "$tmp/base$jcp" review.Census "$root" "$tmp/census" > "$tmp/census.txt" 2>&1
rc=$?
cat "$tmp/census.txt"
[ "$rc" = 0 ] || fail "tools/review/Census.java (above)"

echo "== 4. finding F1 through the CLI: D in a package java.foo"
mkdir -p "$tmp/f1/src/java/foo" "$tmp/f1/src/p" "$tmp/f1/cp"
cat > "$tmp/f1/src/java/foo/K.java" <<'EOF'
package java.foo;
public class K {
    public static final int F;
    static { F = 3; }
}
EOF
cat > "$tmp/f1/src/p/R.java" <<'EOF'
package p;
public class R {
    static int f() { return java.foo.K.F + 1; }
}
EOF
if javac --release 21 -d "$tmp/f1/cp" "$tmp/f1/src/java/foo/K.java" "$tmp/f1/src/p/R.java" > "$tmp/f1/javac.txt" 2>&1; then
  ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" extract --compiler javac --classpath "$tmp/f1/cp" --entry 'p.R#f()I' \
    --out "$tmp/f1/r.json" > "$tmp/f1/out.txt" 2>&1
  rc=$?
  got="exit $rc: $(tr '\n' ' ' < "$tmp/f1/out.txt")"
  if [ "$rc" = 0 ] && python3 - "$tmp/f1/r.json" <<'EOF'
import json, sys
d = json.load(open(sys.argv[1]))
m = d["methods"]
sys.exit(0 if len(m) == 1 and m[0]["id"] == "p.R#f()I" and [r["code"] for r in m[0].get("refused", [])] == ["CLINIT_SIDE_EFFECT"] else 1)
EOF
  then ok "F1: p.R#f()I refused with CLINIT_SIDE_EFFECT (L38.4: the JDK's answer that defining D failed)"
  else fail "F1: achates extract of p.R#f()I over java.foo.K: $got (L38.4 and main: the document, p.R#f()I refused with CLINIT_SIDE_EFFECT)"
  fi
else
  fail "F1: javac does not compile the package java.foo: $(head -3 "$tmp/f1/javac.txt")"
fi

echo
if [ "$fails" = 0 ]; then echo "M5-F3b-f3 review: all ok"; exit 0; fi
echo "M5-F3b-f3 review: $fails FAIL"
exit 1
