#!/usr/bin/env bash
# Reviewer fixtures for M2-S1 (the milestone switch, with the ECJ goldens of M1's fixtures: tests/fixtures/expected/{ir,lean}/ecj/**).
# Usage, from anywhere:
#   tests/fixtures/review/M2-S1/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` does not exist before M3; the gate runs this script (scripts/gate.sh,
# review_fixtures). Needs java and javac (the pinned JDK 21), bin/achates (extract, check, lean), the pinned ASM jars and the pinned
# ECJ jar (gradle/libs.versions.toml) in a Gradle dependency cache or in the CLI's install. About 10 s (four JVMs side by side).
#
# The gate part and --deep (M2-R2): the five checks below are the same in both. In the gate every JVM of the set (javac of the
# tools, the judges, the live runs and the CLI they start) runs with the C1 compiler alone and the serial collector, the flags
# the gate gives the CLI (scripts/gate.sh, short_jvm): about 14 CPU s alone against 26 with the JVM's defaults, with no check
# changed. With --deep (`make deep`) the JVMs keep their defaults (the tiered JIT the JVM of docs/fixture-format.md section 4
# runs with), as before M2-R2. The set read 60.8 and 59.3 CPU s in M2-T6a's loaded gates against the cap of 60 (README).
#
# The M1-S1 reviewer's judge (../M1-S1/tools: Relift from docs/ir-spec.md, the M1-T1a reviewer's Canon, Reemit from
# docs/naming.md) now takes a compiler (-Dgoldens.compiler=ecj): the fixture is compiled with ECJ's BatchCompiler under the flags
# of docs/fixture-format.md section 5, the document names that compiler, and the JVM of section 4 runs ECJ's class files.
#   1. The M1 fixtures that list `ecj` (51) have ECJ goldens, and each is what the documents give for ECJ's class file:
#      "51 fixtures judged, 0 of them without an M1 record (heads only), 0 without goldens, 0 methods of M2 outside this reader, 0 failures".
#   2. Every ECJ golden belongs to a fixture that exists and lists `ecj`.
#   3. The relation to javac's goldens is the one docs/notes/compilers.md states: 46 IR documents equal javac's but for the
#      `compiler` field, five differ (spec/ArithNested, BoolLogic, ConstInlined, LocalsWide, StackDup); the Lean of the 46 differs
#      only by the compiler in the comment line of each function, the five differ in Funs.lean and nowhere else.
#   4. The judge is not vacuous on ECJ goldens: in a scratch copy, one planted error per fixture (the `compiler` field written
#      `javac` in ConstInlined, ECJ's folded `toBool(0)` written `toBool(1)` in BoolLogic, an imul written iadd in StackDup, an
#      iadd written isub in LocalsWide's Funs.lean) must make it fail that fixture.
#   5. EcjShapes.java (this directory, an M2 fixture, goldens to be written by M2-T6a) is judged live under javac and under ecj:
#      what `achates extract`, `achates check` and `achates lean --manifest` write today must be what the documents give (tools/Live.java).
set -u
deep=0
if [ "${1:-}" = "--deep" ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
# The JVM flags of the gate part (none with --deep): for java, for javac (-J) and, through JAVA_OPTS, for the CLI the live runs start.
jvm=(); jc=()
if [ "$deep" = 0 ]; then
  jvm=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
  for o in "${jvm[@]}"; do jc+=("-J$o"); done
  JAVA_OPTS="${jvm[*]}${JAVA_OPTS:+ $JAVA_OPTS}"; export JAVA_OPTS
fi
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
# M5-T10b (R3): the JVMs this set starts write the gate's class-loading log as well, the trace that cuts its install (`cli loaded`):
# a `java` first on PATH that adds JAVA_OPTS' -Xlog:class+load option and no other.
mkdir -p "$tmp/jvm" && printf '#!/bin/sh\nlog=""; for o in ${JAVA_OPTS:-}; do case "$o" in -Xlog:class+load*) log="$log $o" ;; esac; done\nexec "%s" $log "$@"\n' \
  "$(command -v java)" > "$tmp/jvm/java" && chmod +x "$tmp/jvm/java" && PATH="$tmp/jvm:$PATH"
s1="$here/../M1-S1"

for t in java javac; do
  command -v "$t" > /dev/null || { echo "M2-S1 review: FAIL $t is not on PATH" >&2; exit 1; }
done
canon="$here/../M1-T1a/tools/Canon.java"
[ -f "$canon" ] || { echo "M2-S1 review: FAIL the M1-T1a reviewer's Canon.java is missing ($canon)" >&2; exit 1; }
[ -f "$s1/tools/Goldens.java" ] || { echo "M2-S1 review: FAIL the M1-S1 reviewer's judge is missing ($s1/tools)" >&2; exit 1; }
reserved="$root/frontend/emit/src/main/resources/achates/emit/lean-reserved.txt"
[ -f "$reserved" ] || { echo "M2-S1 review: FAIL the emitter's token list is missing ($reserved)" >&2; exit 1; }
achates="$root/bin/achates"
[ -x "$achates" ] || { echo "M2-S1 review: FAIL $achates is missing" >&2; exit 1; }

# The pinned ASM and ECJ jars, found as the M1-S1 script finds ASM's.
version() { sed -n "s/^$1 = \"\([^\"]*\)\".*/\1/p" "$root/gradle/libs.versions.toml" | head -1; }
asm="$(version asm)"; ecj="$(version ecj)"
[ -n "$asm" ] && [ -n "$ecj" ] || { echo "M2-S1 review: FAIL no asm or ecj version in gradle/libs.versions.toml" >&2; exit 1; }
caches=""
for c in "${GRADLE_USER_HOME:-}/caches" "${GRADLE_RO_DEP_CACHE:-}" "${ACHATES_GRADLE_SHARED_HOME:-}/caches" "$root/.gradle-user/caches" "$HOME/.gradle/caches"; do
  case "$c" in /caches|"") continue ;; esac
  [ -d "$c/modules-2/files-2.1" ] && caches="$caches $c/modules-2/files-2.1"
done
jar() {   # <group> <module> <version>
  for c in $caches; do f="$(find "$c/$1/$2" -name "$2-$3.jar" 2>/dev/null | head -1)"; [ -n "$f" ] && { echo "$f"; return; }; done
  f="$root/frontend/cli/build/install/achates/lib/$2-$3.jar"; [ -f "$f" ] && echo "$f"
}
cp=""
for m in asm asm-tree asm-util; do
  j="$(jar org.ow2.asm "$m" "$asm")"; [ -n "$j" ] || { echo "M2-S1 review: FAIL $m-$asm.jar is in no Gradle cache ($caches) and not in the CLI's install" >&2; exit 1; }
  cp="$cp${cp:+:}$j"
done
j="$(jar org.eclipse.jdt ecj "$ecj")"; [ -n "$j" ] || { echo "M2-S1 review: FAIL ecj-$ecj.jar is in no Gradle cache ($caches) and not in the CLI's install" >&2; exit 1; }
cp="$cp:$j"

javac "${jc[@]}" -cp "$cp" -d "$tmp/tools" "$s1"/tools/*.java "$canon" "$here"/tools/*.java > "$tmp/javac.txt" 2>&1 \
  || { echo "M2-S1 review: FAIL the tools do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }
judge() { java "${jvm[@]}" -Dgoldens.compiler=ecj -cp "$cp:$tmp/tools" Goldens "$@"; }

fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }

# 1. the M1 fixtures that list ecj, and their goldens
list=""
for f in $(grep -rl '^// achates-fixture' "$root/tests/fixtures/java" --include='*.java' | sort); do
  grep -q '^// milestone: M1$' "$f" && grep -Eq '^// compilers:.*(^|[ ,])ecj($|[ ,])' "$f" && list="$list $f"
done
n="$(echo $list | wc -w)"
[ "$n" = 51 ] && echo "ok   51 M1 fixtures list ecj" || fail "$n M1 fixtures list ecj (wanted 51)"
# The four JVM runs of 1, 4 and 5 are independent (own scratch directories); they run side by side and are judged after `wait`.
judge "$root" "$tmp/work" "$reserved" $list > "$tmp/real.txt" 2>&1 &
pid1=$!

# 2. no ECJ golden without a fixture that lists ecj
stray=0
for g in $(find "$root/tests/fixtures/expected/ir/ecj" -name '*.ir.json' | sort); do
  stem="${g#"$root/tests/fixtures/expected/ir/ecj/"}"; stem="${stem%.ir.json}"
  src="$root/tests/fixtures/$stem.java"
  if [ ! -f "$src" ] || ! grep -Eq '^// compilers:.*(^|[ ,])ecj($|[ ,])' "$src"; then fail "ECJ golden $stem has no fixture that lists ecj"; stray=$((stray + 1)); fi
  [ -d "$root/tests/fixtures/expected/lean/ecj/$stem" ] || { fail "ECJ golden $stem has no Lean package"; stray=$((stray + 1)); }
done
[ "$stray" = 0 ] && echo "ok   every ECJ golden belongs to a fixture that lists ecj and has its Lean package"

# 3. the relation to javac's goldens (docs/notes/compilers.md)
five=" spec/ArithNested spec/BoolLogic spec/ConstInlined spec/LocalsWide spec/StackDup "
same=0; differ=""
for f in $list; do
  stem="${f#"$root/tests/fixtures/"}"; stem="${stem%.java}"; short="${stem#java/}"
  e="$root/tests/fixtures/expected/ir/ecj/$stem.ir.json"; j="$root/tests/fixtures/expected/ir/javac/$stem.ir.json"
  if cmp -s <(sed 's/"compiler": "ecj"/"compiler": "javac"/g' "$e") "$j"; then same=$((same + 1))
  else differ="$differ $short"; fi
  for m in Types Consts Bridge Main; do
    cmp -s "$root/tests/fixtures/expected/lean/ecj/$stem/$m.lean" "$root/tests/fixtures/expected/lean/javac/$stem/$m.lean" \
      || fail "$short: $m.lean differs between ecj and javac (only Funs.lean may, by the compiler in its comments)"
  done
  fe="$root/tests/fixtures/expected/lean/ecj/$stem/Funs.lean"; fj="$root/tests/fixtures/expected/lean/javac/$stem/Funs.lean"
  if cmp -s <(sed 's/ (ecj)$/ (javac)/' "$fe") "$fj"; then
    case "$five" in *" $short "*) fail "$short: Funs.lean equals javac's but the IR differs" ;; esac
  else
    case "$five" in *" $short "*) ;; *) fail "$short: Funs.lean differs from javac's beyond the compiler in its comments" ;; esac
  fi
done
if [ "$same" = 46 ] && [ "$(echo $differ | tr ' ' '\n' | sort | tr '\n' ' ')" = "$(echo $five | tr ' ' '\n' | sort | tr '\n' ' ')" ]; then
  echo "ok   46 ECJ IR documents equal javac's but for the compiler field; the five of docs/notes/compilers.md differ"
else
  fail "ECJ IR against javac's: $same equal, differing:$differ (wanted 46 and$five)"
fi

# 4. one planted error per golden, in a copy
copy="$tmp/planted"
planted="ConstInlined BoolLogic StackDup LocalsWide"
mkdir -p "$copy/tests/fixtures/java/spec" "$copy/tests/fixtures/expected/ir/ecj/java/spec" "$copy/tests/fixtures/expected/lean/ecj/java/spec"
for f in $planted; do
  cp "$root/tests/fixtures/java/spec/$f.java" "$copy/tests/fixtures/java/spec/"
  cp "$root/tests/fixtures/expected/ir/ecj/java/spec/$f.ir.json" "$copy/tests/fixtures/expected/ir/ecj/java/spec/"
  cp -r "$root/tests/fixtures/expected/lean/ecj/java/spec/$f" "$copy/tests/fixtures/expected/lean/ecj/java/spec/"
done
ir="$copy/tests/fixtures/expected/ir/ecj/java/spec"; lean="$copy/tests/fixtures/expected/lean/ecj/java/spec"
plant() {   # <file> <sed script> <what>: apply, and require that the file changed
  before="$(cksum < "$1")"; sed -i "$2" "$1"
  [ "$before" != "$(cksum < "$1")" ] || fail "could not plant $3 in ${1##*/}: the pattern is gone"
}
plant "$ir/ConstInlined.ir.json"  '0,/"compiler": "ecj"/s/"compiler": "ecj"/"compiler": "javac"/'   "the compiler field written javac"
plant "$ir/BoolLogic.ir.json"     '0,/"op":"toBool","arg":{"k":"const","type":"I","value":"0"}/s/"op":"toBool","arg":{"k":"const","type":"I","value":"0"}/"op":"toBool","arg":{"k":"const","type":"I","value":"1"}/' "toBool(0) written toBool(1)"
plant "$ir/StackDup.ir.json"      '0,/"imul"/s/"imul"/"iadd"/'                                        "imul as iadd"
plant "$lean/LocalsWide/Funs.lean" '0,/Java\.iadd/s/Java\.iadd/Java.isub/'                            "iadd as isub"
args=""
for f in $planted; do args="$args $copy/tests/fixtures/java/spec/$f.java"; done
judge "$copy" "$tmp/work2" "$reserved" $args > "$tmp/planted.txt" 2>&1 &
pid4=$!

# 5. EcjShapes, live, under both compilers
for c in javac ecj; do
  java "${jvm[@]}" -cp "$cp:$tmp/tools" Live "$root" "$tmp/live-$c" "$reserved" "$achates" "$c" "$here/EcjShapes.java" > "$tmp/live-$c.txt" 2>&1 &
done
wait "$pid1"; rc1=$?
wait "$pid4"; rc4=$?
wait

summary="$(grep ' fixtures judged, ' "$tmp/real.txt")"
if [ "$rc1" = 0 ] && [ "$summary" = "$n fixtures judged, 0 of them without an M1 record (heads only), 0 without goldens, 0 methods of M2 outside this reader, 0 failures" ]; then
  echo "ok   the $n ECJ goldens are what the documents give for ECJ's class files ($(grep -c '^ok   ' "$tmp/real.txt") checks)"
else
  grep -v '^ok   ' "$tmp/real.txt"
  fail "the ECJ goldens: exit $rc1, '$summary' (wanted '$n fixtures judged, 0 of them without an M1 record (heads only), 0 without goldens, 0 methods of M2 outside this reader, 0 failures')"
fi

[ "$rc4" != 0 ] || fail "the judge exits 0 on the four planted ECJ goldens"
for f in $planted; do
  n="$(grep -c "^FAIL java/spec/$f.java" "$tmp/planted.txt")"
  if [ "$n" -gt 0 ]; then echo "ok   planted error in $f: the judge reports it ($n line(s))"
  else fail "planted error in $f: the judge does not report it"; grep -v '^ok   ' "$tmp/planted.txt"; fi
done

for c in javac ecj; do
  summary="$(grep ' fixtures judged live under ' "$tmp/live-$c.txt")"
  if [ "$summary" = "1 fixtures judged live under $c, 0 failures" ]; then
    echo "ok   EcjShapes under $c: extract, check and lean give what the documents give ($(grep -c '^ok   ' "$tmp/live-$c.txt") checks)"
  else
    grep -v '^ok   ' "$tmp/live-$c.txt"
    fail "EcjShapes under $c: '$summary' (wanted '1 fixtures judged live under $c, 0 failures')"
  fi
done

echo "M2-S1 review: $fails failed ($([ "$deep" = 1 ] && echo '--deep: the JVM defaults' || echo 'the gate part: C1 JVMs'))"
if [ "$fails" = 0 ]; then echo "M2-S1 review fixtures: all ok"; else echo "M2-S1 review fixtures: FAILED" >&2; exit 1; fi
