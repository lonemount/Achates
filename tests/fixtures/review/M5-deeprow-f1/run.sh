#!/usr/bin/env bash
# Reviewer fixtures for M5-deeprow-f1 (a header bound on an array parameter's elements, `elem(p)`: docs/fixture-format.md 9.2 and
# section 12's `build` row; docs/testing.md 2.2 "Bounds"; plan/M5-tasks.md "M5-deeprow-f1", E1 to E3; decision "M5-deeprow"). Usage:
#   tests/fixtures/review/M5-deeprow-f1/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_runs). Needs java, javac and bin/achates (fixtures lint,
# fixtures build); tools/Rows5.java is compiled against the CLI's install (frontend/cli/build/install/achates/lib).
#
# The property: a header's `elem(p) in lo..hi` names an array parameter p (by name or `#<i>`) whose innermost element type is byte, short,
# char, int or long, with lo..hi inside that type and at least two values; every other target is `bound-target` and every other range
# `bound-range` (build), a bad spelling `bad-bound` and any bound of a REJECT part `bound-on-reject` (lint). Every element of every
# innermost array of p in every generated row of the differential lies in lo..hi, at smoke, quick and deep; the type's edges inside the
# range, lo, hi and the values next to them are drawn; two parts that select one method take the hull, or nothing when one leaves p
# unbounded; pins stay first and unbounded; nothing else of the inputs changes (E3).
#
#   0. tools/headers.txt: the syntax, one header-only listing per case in a scratch root, through `achates fixtures lint`.
#   1. tools/targets.txt: targets and ranges, one fixture per case (javac, kotlinc, the assembler) in a scratch root, through
#      `achates fixtures build`: each case's first error code, or built.
#   2. probes/ (with the marker put on line 1) and probes/pins/ (as corpora/regression) in a scratch root: lint and build clean; then
#      tools/Rows5.java asks the product for the units of the differential (DiffUnits.fixtures, as `achates diff` and `achates evidence`)
#      and for each method's input lines at smoke, quick and deep (DiffInputs.lines, as Diff.inputs), and judges every row against
#      tools/ranges.txt, the reviewer's reading of each header (R1 to R5 in Rows5.java). Finding F1 (docs/reviews/M5-deeprow-f1.md) is
#      Elems#longNonNeg, Elems#longNeg and Elems#longScalar here; probes/Wide.java (round 2) adds the other long ranges of more than 2^63
#      values (crossing zero, all but one value, three quarters; scalars, two and three dimensions) and the widest that does not overflow.
#   3. review/M3-T4b's Checks.java (copied into a scratch root): sizeFromElem's part holds `bound: elem(a) in -2..40`, it builds, and
#      Rows5 with tools/checks.txt judges its rows and those of the file's other bounded methods; sizeFromElem's rows reach an index out of
#      range before the count is read, a negative count, zero and a positive count at quick and deep (smoke: all that it reaches without
#      the range), and no count above 1,000,000.
#   --deep: (4) plants: copies of the product's DiffUnits, Resolver, HeaderParser and InputGenerator with one slip each, compiled ahead of
#      the install (never the tree), each of which a check above must report (round1-fold: InputGenerator.fold as it was before the repair
#      of F1, a signed remainder by a width that overflows).
# About 30 CPU s in the gate part (alone, at a 1-minute load of 10 to 30), 90 with --deep. No check has a wall-clock limit.
set -u
deep=0; root=.
for a in "$@"; do
  case "$a" in
    --deep) deep=1 ;;
    *) root=$a ;;
  esac
done
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "$root" && pwd)"
jvm=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:ActiveProcessorCount=1)
JAVA_OPTS="${jvm[*]}${JAVA_OPTS:+ $JAVA_OPTS}"; export JAVA_OPTS
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
ok() { echo "ok   $1"; }

for t in java javac; do
  command -v "$t" > /dev/null || { echo "M5-deeprow-f1 review: FAIL $t is not on PATH" >&2; exit 1; }
done
achates="$root/bin/achates"
[ -x "$achates" ] || { echo "M5-deeprow-f1 review: FAIL $achates is missing" >&2; exit 1; }
"$achates" --version > /dev/null || { echo "M5-deeprow-f1 review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1   # --version above built it when stale; nothing below may start Gradle beside the gate
lib="$root/frontend/cli/build/install/achates/lib"
[ -f "$lib/cli-0.1.0.jar" ] || { echo "M5-deeprow-f1 review: FAIL the CLI's install has no cli jar under $lib" >&2; exit 1; }
mkdir -p "$tmp/tools"
javac -J-XX:ActiveProcessorCount=1 -proc:none -nowarn -cp "$lib/*" -d "$tmp/tools" "$here/tools/Rows5.java" > "$tmp/javac.txt" 2>&1 \
  || { cat "$tmp/javac.txt"; echo "M5-deeprow-f1 review: FAIL tools/Rows5.java does not compile against $lib" >&2; exit 1; }
rows() { java "${jvm[@]}" -cp "$1:$lib/*" achates.cli.Rows5 rows "${@:2}"; }
cli() { java "${jvm[@]}" -cp "$1:$lib/*" achates.cli.Main "${@:2}"; }   # the CLI with a plant ahead of its install

# scratch <dir>: a root of milestone M5 with no waiting fixture (versions.toml, lean/lean-toolchain, STATUS.md).
scratch() {
  mkdir -p "$1/tests/fixtures/review/probe" "$1/lean"
  cp "$root/versions.toml" "$1/"; cp "$root/lean/lean-toolchain" "$1/lean/"
  printf '# STATUS\n\n**Milestone:** M5\n\n## Done this milestone\n\n## Waiting fixtures\n\n## Needs a human\n' > "$1/STATUS.md"
}
trim() { sed 's/^ *//; s/ *$//' <<< "$1"; }
head_of() {   # head_of <feature> <compilers> <verdict>
  printf '// achates-fixture\n// source: promoted:review-M5-deeprow-f1\n// feature: %s\n// compilers: %s\n// milestone: M5\n// verdict: %s\n' "$1" "$2" "$3"
  if [ "$3" = REJECT ]; then printf '// reason: FLOAT\n// evidence: none\n'; else printf '// evidence: diff+monitor\n'; fi
}
# outcome <tool output> <want file> <got file>: for each "<file> <want>" line, the first code the tool printed for the file, or ok.
outcome() {
  while read -r file want; do
    got="$(grep -m1 "^tests/fixtures/review/probe/$file:" "$1" | awk -F': ' '{print $2}')"
    printf '%s %s\n' "$file" "${got:-ok}"
  done < "$2" > "$3"
}

echo "== 0. the syntax of elem: tools/headers.txt through achates fixtures lint"
H="$tmp/h"; scratch "$H"
n=0; nvalid=0; : > "$tmp/hwant.txt"
while IFS='|' read -r name verdict bound want; do
  name="$(trim "$name")"; verdict="$(trim "$verdict")"; bound="$(trim "$bound")"; want="$(trim "$want")"
  n=$((n + 1)); [ "$want" = ok ] && nvalid=$((nvalid + 1))
  cls="H$(tr -d -- '-' <<< "$name")"
  { head_of "$cls" javac "$verdict"; printf '// bound: %s\n\npackage review;\n\n// tools/headers.txt, case %s (lint only: never built)\npublic class %s {}\n' "$bound" "$name" "$cls"; } \
    > "$H/tests/fixtures/review/probe/$cls.java"
  printf '%s.java %s\n' "$cls" "$want" >> "$tmp/hwant.txt"
done < <(grep -v '^#' "$here/tools/headers.txt" | grep -v '^ *$')
"$achates" fixtures lint --root "$H" > "$tmp/hlint.txt" 2>&1
outcome "$tmp/hlint.txt" "$tmp/hwant.txt" "$tmp/hgot.txt"
if diff "$tmp/hwant.txt" "$tmp/hgot.txt" > "$tmp/hdiff.txt" && grep -q "^$n fixture file(s), $nvalid valid, $((n - nvalid)) error(s)" "$tmp/hlint.txt"; then
  ok "the $n spellings: $nvalid valid, the others refused with the code tools/headers.txt names"
else cat "$tmp/hdiff.txt"; grep 'fixture file(s)' "$tmp/hlint.txt"; fail "the spellings (want < > lint)"; fi

echo "== 1. targets and ranges: tools/targets.txt through achates fixtures build"
B="$tmp/b"; scratch "$B"
n=0; nok=0; : > "$tmp/bwant.txt"
while IFS='|' read -r name lang sig bound want; do
  name="$(trim "$name")"; lang="$(trim "$lang")"; sig="$(trim "$sig")"; bound="$(trim "$bound")"; want="$(trim "$want")"
  n=$((n + 1)); [ "$want" = ok ] && nok=$((nok + 1))
  cls="T$(tr -d -- '-' <<< "$name")"
  case "$lang" in
    java) file="$cls.java"
      { head_of "$cls" javac ACCEPT; printf '// bound: %s\n\npackage review;\n\n// tools/targets.txt, case %s\npublic class %s { %s { return 0; } }\n' "$bound" "$name" "$cls" "$sig"; } > "$B/tests/fixtures/review/probe/$file" ;;
    kotlin) file="$cls.kt"
      { head_of "$cls" kotlinc ACCEPT; printf '// bound: %s\n\npackage review\n\n// tools/targets.txt, case %s\n%s = 0\n' "$bound" "$name" "$sig"; } > "$B/tests/fixtures/review/probe/$file" ;;
    asm) file="$cls.asm"
      { head_of "$cls" assembler ACCEPT; printf '// bound: %s\n\n; tools/targets.txt, case %s\n.class review/%s 52\n.method public static f %s\n  iconst_0\n  ireturn\n.end\n' "$bound" "$name" "$cls" "$sig"; } > "$B/tests/fixtures/review/probe/$file" ;;
    *) echo "M5-deeprow-f1 review: FAIL tools/targets.txt: unknown language $lang" >&2; exit 1 ;;
  esac
  printf '%s %s\n' "$file" "$want" >> "$tmp/bwant.txt"
done < <(grep -v '^#' "$here/tools/targets.txt" | grep -v '^ *$')
build_cases() {   # build_cases <tag> <cli command...>: build B into $tmp/<tag>, compare with the table; prints the diff
  "${@:2}" fixtures build --root "$B" --out "$tmp/$1-out" > "$tmp/$1.txt" 2>&1
  outcome "$tmp/$1.txt" "$tmp/bwant.txt" "$tmp/$1-got.txt"
  diff "$tmp/bwant.txt" "$tmp/$1-got.txt"
}
if build_cases bbuild "$achates" > "$tmp/bdiff.txt" && grep -q " $((n - nok)) error(s)" "$tmp/bbuild.txt"; then
  ok "the $n targets: $nok built, the others refused with the code tools/targets.txt names"
else cat "$tmp/bdiff.txt"; tail -2 "$tmp/bbuild.txt"; fail "the targets (want < > build)"; fi

echo "== 2. the probes: every generated row of every bounded method, against tools/ranges.txt"
R="$tmp/r"; scratch "$R"
mkdir -p "$R/corpora/regression"
for p in "$here"/probes/*.*; do { echo "// achates-fixture"; tail -n +2 "$p"; } > "$R/tests/fixtures/review/probe/$(basename "$p")"; done
cp "$here"/probes/pins/*.ndjson "$R/corpora/regression/"
nprobes=$(ls "$R/tests/fixtures/review/probe" | wc -l)
if "$achates" fixtures lint --root "$R" > "$tmp/rlint.txt" 2>&1 && grep -q "^$nprobes fixture file(s), $nprobes valid, 0 error(s)" "$tmp/rlint.txt" \
   && "$achates" fixtures build --root "$R" --out "$R/build/fixtures" > "$tmp/rbuild.txt" 2>&1 && grep -q ' 0 error(s)' "$tmp/rbuild.txt"; then
  ok "the $nprobes probes lint and build: $(grep -o '^[0-9]* built' "$tmp/rbuild.txt")"
  rows "$tmp/tools" "$R" "$R/build/fixtures" 5 "$here/tools/ranges.txt" "$tmp/cache" tests/fixtures/review/probe > "$tmp/rows.txt" 2>&1; rc=$?
  s="$(grep '^methods: ' "$tmp/rows.txt")"
  if [ "$rc" = 0 ]; then ok "every row of the probes: $s; $(grep -c 'note: ' "$tmp/rows.txt") method profile(s) with fewer random rows than wanted"
  else grep 'PROBLEM\|Exception\|^\s*at ' "$tmp/rows.txt" | head -40; fail "the probes' rows: exit $rc, $s, $(grep '^problems: ' "$tmp/rows.txt")"; fi
else
  tail -3 "$tmp/rlint.txt" "$tmp/rbuild.txt"; fail "the probes do not lint or build in the scratch root"
fi

echo "== 3. review/M3-T4b: the bound on Checks#sizeFromElem"
C="$tmp/c"; scratch "$C"
mkdir -p "$C/tests/fixtures/review/M3-T4b"
cp "$root/tests/fixtures/review/M3-T4b/Checks.java" "$C/tests/fixtures/review/M3-T4b/"
if grep -A1 -x '// method: sizeFromElem(\[II)I' "$C/tests/fixtures/review/M3-T4b/Checks.java" | grep -qx '// bound: elem(a) in -2\.\.40'; then
  ok "Checks.java: sizeFromElem's part holds 'bound: elem(a) in -2..40'"
else fail "Checks.java: sizeFromElem's part has no 'bound: elem(a) in -2..40'"; fi
if "$achates" fixtures build --root "$C" --out "$C/build/fixtures" > "$tmp/cbuild.txt" 2>&1 && grep -q '^2 built.* 0 error(s)' "$tmp/cbuild.txt"; then
  rows "$tmp/tools" "$C" "$C/build/fixtures" 5 "$here/tools/checks.txt" "$tmp/ccache" tests/fixtures/review/M3-T4b/Checks.java > "$tmp/crows.txt" 2>&1; rc=$?
  if [ "$rc" = 0 ]; then
    ok "Checks.java under javac and ECJ: $(grep '^methods: ' "$tmp/crows.txt")"
    ok "sizeFromElem: $(grep -m3 ' behaviours: ' "$tmp/crows.txt" | sed 's/^ *//; s/; without a range.*//' | tr '\n' ' ')"
  else grep 'PROBLEM' "$tmp/crows.txt" | head -20; fail "Checks.java's rows: exit $rc, $(grep '^problems: ' "$tmp/crows.txt")"; fi
else tail -3 "$tmp/cbuild.txt"; fail "Checks.java does not build under javac and ECJ"; fi

if [ "$deep" = 1 ] && [ -d "$R/build/fixtures" ]; then
  echo "== deep 4. plants of the product (copies compiled ahead of the install): a check above reports each"
  src="$root/frontend"
  plant() {   # plant <name> <source under frontend/> <perl substitution> <check: rows|build|lint>
    local name="$1" file="$src/$2" sub="$3" check="$4" d="$tmp/plant-$1" out
    mkdir -p "$d/src" "$d/classes"
    perl -0pe "$sub" "$file" > "$d/src/$(basename "$file")"
    if cmp -s "$file" "$d/src/$(basename "$file")"; then fail "plant $name: the substitution changed nothing"; return; fi
    javac -J-XX:ActiveProcessorCount=1 -proc:none -nowarn -cp "$lib/*" -d "$d/classes" "$d/src/$(basename "$file")" > "$d/javac.txt" 2>&1 \
      || { head -3 "$d/javac.txt"; fail "plant $name does not compile"; return; }
    case "$check" in
      rows) rows "$d/classes:$tmp/tools" "$R" "$R/build/fixtures" 5 "$here/tools/ranges.txt" "$d/cache" tests/fixtures/review/probe > "$d/out.txt" 2>&1
        out="$(grep -c 'PROBLEM R[1-5]' "$d/out.txt")"; out=$((out - $(grep -c 'PROBLEM R[1-5]' "$tmp/rows.txt"))) ;;
      build) build_cases "$name" cli "$d/classes" > "$d/out.txt"; out="$(grep -c '^[<>]' "$d/out.txt")" ;;
      lint) cli "$d/classes" fixtures lint --root "$H" > "$d/lint.txt" 2>&1; outcome "$d/lint.txt" "$tmp/hwant.txt" "$d/got.txt"
        diff "$tmp/hwant.txt" "$d/got.txt" > "$d/out.txt"; out="$(grep -c '^[<>]' "$d/out.txt")" ;;
    esac
    if [ "$out" -gt 0 ]; then ok "plant $name: reported ($out line(s) more than the branch)"; else fail "plant $name: not reported"; fi
  }
  du=cli/src/main/java/achates/cli/DiffUnits.java
  rs=fixture/src/main/java/achates/fixture/Resolver.java
  hp=fixture/src/main/java/achates/fixture/HeaderParser.java
  # Since M5-deeprow-f3 one helper fills the element ranges and, apart, the length bounds (its `lengths` flag): no-unwrap leaves `len(`
  # stripped and `elem(` not, as before; len-as-elem lets a `len(p)` bound into the element ranges at p, as before, its lengths unchanged.
  plant no-unwrap "$du" 's/(String name = len \? target\.substring\(4, target\.length\(\) - 1\))\s*: target\.startsWith\("elem\("\) \? target\.substring\(5, target\.length\(\) - 1\) : target;/$1 : target;/' rows
  plant no-receiver "$du" 's/mine\.set\(k \+ receiver, /mine.set(k, /' rows
  plant last-part-wins "$du" 's/mine\.set\(k, a == null \|\| c == null \? null : a\.hull\(c\)\);/mine.set(k, c);/' rows
  plant len-as-elem "$du" 's/if \(len != lengths\) continue;/if (lengths \&\& !len) continue;/' rows
  plant ctor-receiver "$du" 's/int receiver = !e\.method\(\)\.isStatic\(\) && !e\.method\(\)\.name\(\)\.equals\("<init>"\) \? 1 : 0;/int receiver = !e.method().isStatic() ? 1 : 0;/' rows
  plant boolean-elements "$rs" 's/r = type\.startsWith\("\["\) && !base\.equals\("Z"\) \? range\(base\) : null;/r = type.startsWith("[") ? range(base) : null;/' build
  plant first-dimension "$rs" 's/String base = type\.substring\(type\.lastIndexOf\(.\[.\) \+ 1\);/String base = type.substring(1);/' build
  plant array-type-range "$rs" 's/r = type\.startsWith\("\["\) && !base\.equals\("Z"\) \? range\(base\) : null;/r = type.startsWith("[") \&\& !base.equals("Z") ? new long[] {Integer.MIN_VALUE, Integer.MAX_VALUE} : null;/' build
  plant object-elements "$rs" 's/r = type\.startsWith\("\["\) && !base\.equals\("Z"\) \? range\(base\) : null;/r = type.startsWith("[") \&\& !base.equals("Z") ? (range(base) != null ? range(base) : new long[] {Long.MIN_VALUE, Long.MAX_VALUE}) : null;/' build
  plant no-elem-syntax "$hp" 's/\(\?:len\|elem\)\\\\\(/len\\\\(/' lint
  plant elem-space "$hp" 's/\(\?:len\|elem\)\\\\\(/(?:len|elem) ?\\\\(/' lint
  ig=verify/src/main/java/achates/verify/InputGenerator.java
  plant round1-fold "$ig" 's/return width > 0 \? lo \+ Math\.floorMod\(v - lo, width\) : lo \+ Long\.remainderUnsigned\(v - lo, width\);/return lo + Math.floorMod(v - lo, width);/' rows
fi

[ "$fails" = 0 ] && echo "M5-deeprow-f1 review: all pass" || echo "M5-deeprow-f1 review: $fails failed"
[ "$fails" = 0 ]
