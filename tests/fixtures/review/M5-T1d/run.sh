#!/usr/bin/env bash
# Reviewer fixtures for M5-T1d: the lifter's static reads (docs/ir-spec.md L38.1 to L38.5, 2.7, 3.1, section 7; docs/reviews/M5-T1d.md,
# rounds 1 and 2). Usage:
#   tests/fixtures/review/M5-T1d/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script.
#
# The property: for every getstatic of a run, the product gives the outcome L38 gives the read, decided in L38.5's order from the class
# files (UNSUPPORTED_INSN:getstatic, MUTABLE_STATIC, FLOAT/UNSUPPORTED_TYPE:<descriptor>, CLINIT_SIDE_EFFECT, or extraction with the
# walk's NULL_ELEMENTS and CLINIT_SIDE_EFFECT), the record of 2.7 for each extracted read of a lifted method and no other, a value the JVM
# reads too, and a document: the run stops only for L38.4's tool failures.
#   1. tools/Review1d.java: the product's run (Lifter.liftDocument with the product's structurer) against review/M1-S1's Statics5 (the
#      reviewer's second reading of L38) and the JVM, on the fixed families dbg, narrow, edge, and (round 2, tools/Enc1d.java) enc and meta
#      (pinned: expected/outcomes.txt) and 300 seeded random holders (--deep 3000; their outcome classes pinned in expected/rand.txt,
#      expected/rand-deep.txt). See the tools' comments.
#   2. L38.4's measurement: the closed list of JVM arguments, on child JVMs (a read that reaches extraction stops the run with an
#      argument outside the list; a run whose read is unlinked does not measure); JAVA_TOOL_OPTIONS, _JAVA_OPTIONS, JDK_JAVA_OPTIONS and an
#      @argfile by their contents. 2b (round 2): one hash of the product's documents under four configurations the list admits. 2c (round
#      2): runs whose caller is interrupted stop at extraction's wait, never refuse.
#   3. the CLI: `achates extract` over the classes of dbg/lnt-inside/v52 (a LineNumberTable entry inside an instruction of the holder's
#      <clinit>, which HotSpot loads) writes the document with the constant, as over dbg/control/v52.
#   --deep: 4. the plants (tools/plants1d.py): twenty-five copies of a lifter class with one rule of L38 changed (six of round 2); the judge must fail on each.
#
# About 30 CPU s (one judge JVM, about 4; fifteen small child JVMs; two CLI runs). Needs java, javac and python3 (--deep), and the CLI's
# install (frontend/cli/build/install/achates/lib), which bin/achates --version builds when stale. What this set reads is in `reads`.
set -u
deep=0
if [ "${1:-}" = --deep ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }

for t in java javac; do
  command -v "$t" > /dev/null || { echo "M5-T1d review: FAIL $t is not on PATH" >&2; exit 1; }
done
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M5-T1d review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
for j in lift ir structure asm asm-tree jackson-databind; do
  ls "$lib"/$j-*.jar > /dev/null 2>&1 || { echo "M5-T1d review: FAIL no $j jar in $lib" >&2; exit 1; }
done

# Only arguments of L38.4's closed list: the product's extraction measures them.
jvm=(-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
echo "== 0. the tools compile against the install's jars (with review/M1-S1's Statics5)"
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -proc:none -cp "$lib/*" -d "$tmp/cls" \
  "$root/tests/fixtures/review/M1-S1/tools/Statics5.java" "$here"/tools/*.java > "$tmp/javac.txt" 2>&1 \
  || { echo "M5-T1d review: FAIL the tools do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }

echo "== 1. the judge: the product against Statics5 and the JVM (tools/Review1d.java)"
n=300; rpin="$here/expected/rand.txt"
if [ "$deep" = 1 ]; then n=3000; rpin="$here/expected/rand-deep.txt"; fi
java "${jvm[@]}" -Xmx1g -Xss16m -cp "$tmp/cls:$lib/*" Review1d "$tmp/out" --rand "$n" > "$tmp/judge.txt" 2>&1
status=$?
grep -v '^ok ' "$tmp/judge.txt" | sed 's/^/   /'
oks="$(grep -c '^ok ' "$tmp/judge.txt")"
echo "   ($oks ok lines)"
[ "$status" = 0 ] || fail "the judge (exit $status, see above)"
want=$((n + $(wc -l < "$here/expected/outcomes.txt")))   # every fixed case and every random one
[ "$oks" -ge "$want" ] || fail "the judge: $oks ok lines of $want"
if [ ! -f "$tmp/out/outcomes.txt" ]; then fail "the judge wrote no outcomes"
elif ! diff -u "$here/expected/outcomes.txt" "$tmp/out/outcomes.txt" > "$tmp/outcomes.diff"; then sed 's/^/   /' "$tmp/outcomes.diff"; fail "the fixed cases' outcomes are not expected/outcomes.txt (above)"
else echo "   ok   the fixed cases' outcomes are expected/outcomes.txt line for line"; fi
grep '^rand: ' "$tmp/judge.txt" > "$tmp/rand.txt"
if ! diff -u "$rpin" "$tmp/rand.txt" > "$tmp/rand.diff"; then sed 's/^/   /' "$tmp/rand.diff"; fail "the random cases' outcome classes are not ${rpin#"$here"/}"
else echo "   ok   the random cases' outcome classes are ${rpin#"$here"/}"; fi

echo "== 2. L38.4's measurement of the JVM's arguments (child JVMs)"
envrun() {   # envrun <name> <which> <expected prefix> [java arguments...]
  local name="$1" which="$2" want="$3"; shift 3
  local got
  got="$(java "$@" -cp "$tmp/cls:$lib/*" Review1d --env "$which" 2> /dev/null | tail -1)"
  case "$got" in
    "$want"*) echo "   ok   $name: $got" ;;
    *) fail "$name: '$got', want '$want...'" ;;
  esac
}
# A form outside the list stops the run: since M5-T1-f1 the measurement is L12's, shared by D4 ("D4 reads this same measurement"),
# and the text fixes what the stop says only as the reading method's id (L12, L38.4: "with the reading method's id"); decision
# "M5-T1-f1, the tool JVM's arguments", item 1, adds that the message names the argument. Its other words are the tool's (before
# M5-T1-f1 they were D4's own, "constant extraction refuses this JVM input argument", which this set pinned).
envstop() {   # envstop <name> <the argument the message names> [java arguments...]
  local name="$1" arg="$2"; shift 2
  local got
  got="$(java "$@" -cp "$tmp/cls:$lib/*" Review1d --env extract 2> /dev/null | tail -1)"
  case "$got" in
    "env extract: stopped: LiftFailure: p.R#r0()I: "*"$arg"*) echo "   ok   $name: $got" ;;
    *) fail "$name: '$got', want 'env extract: stopped: LiftFailure: p.R#r0()I: ...$arg...'" ;;
  esac
}
envrun "every form of the list" extract "env extract: document, lifted, constants 1" -XX:ActiveProcessorCount=1 -XX:+UseSerialGC -XX:-UsePerfData \
  -XX:TieredStopAtLevel=1 -ea -da -Xmx256m -Xms8m -Xss2m -Dinputs=x -Dachates.repo= -Duser.variant -Duser.variant= -Dfile.encoding=UTF-8 \
  -Duser.country=US -Duser.language=en -Dachates.emit.regenerate=true
envstop "-Dfoo=1 (a property outside the list)" "-Dfoo=1" "${jvm[@]}" -Dfoo=1
envrun "-Dfoo=1, a run whose only read is unlinked" unlinked "env unlinked: document, refused UNSUPPORTED_INSN, constants 0" "${jvm[@]}" -Dfoo=1
envstop "-Dachates.spec without = (the list says: then = and its value)" "-Dachates.spec" "${jvm[@]}" -Dachates.spec
envstop "-XX:+UseParallelGC (no general -XX)" "-XX:+UseParallelGC" -XX:ActiveProcessorCount=1 -XX:+UseParallelGC
envstop "-ea:p... (only the exact -ea)" "-ea:p..." "${jvm[@]}" -ea:p...
printf -- '-Dfrom.argfile=1\n' > "$tmp/args.txt"
envstop "an @argfile, by its contents" "-Dfrom.argfile=1" "${jvm[@]}" "@$tmp/args.txt"
JAVA_TOOL_OPTIONS=-Dfrom.tool.options=1 envstop "JAVA_TOOL_OPTIONS, by its contents" "-Dfrom.tool.options=1" "${jvm[@]}"
_JAVA_OPTIONS=-Dfrom.underscore=1 envstop "_JAVA_OPTIONS, by its contents (round 2)" "-Dfrom.underscore=1" "${jvm[@]}"
JDK_JAVA_OPTIONS=-Dfrom.jdk=1 envstop "JDK_JAVA_OPTIONS, by its contents (round 2)" "-Dfrom.jdk=1" "${jvm[@]}"

echo "== 2b. (round 2) the outcome does not depend on the JVM's state: one hash of the product's documents under configurations of L38.4's list"
# --env docs: every enc and meta case and 60 random holders, each lifted twice in one JVM (the second pass must equal the first).
docs=""
for cfg in "-XX:TieredStopAtLevel=1" "-Xint" "-XX:TieredStopAtLevel=1 -ea -Xmx96m -Xms8m" "-XX:TieredStopAtLevel=1 -da -Xss512k -Xmx512m -XX:ActiveProcessorCount=2"; do
  # shellcheck disable=SC2086
  got="$(java -XX:ActiveProcessorCount=1 -XX:+UseSerialGC -XX:-UsePerfData $cfg -cp "$tmp/cls:$lib/*" Review1d --env docs 2> /dev/null | tail -1)"
  case "$got" in
    "env docs: 121 documents, 0 stopped, sha256 "*) echo "   ok   $cfg: ${got#env docs: }" ;;
    *) fail "$cfg: '$got', want 'env docs: 121 documents, 0 stopped, sha256 ...'" ;;
  esac
  docs="$docs${got##* }"$'\n'
done
if [ "$(printf '%s' "$docs" | sort -u | grep -c .)" = 1 ]; then echo "   ok   one hash under every configuration"
else fail "the configurations give different documents: $(printf '%s' "$docs" | sort -u | tr '\n' ' ')"; fi

echo "== 2c. (round 2) an interrupted wait is a tool failure, never a refusal (L38.4)"
got="$(java "${jvm[@]}" -cp "$tmp/cls:$lib/*" Review1d --env interrupt 200 2> /dev/null | tail -1)"
case "$got" in
  "env interrupt: ok "*) echo "   ok   200 runs with the caller interrupted: ${got#env interrupt: ok }" ;;
  *) fail "interrupted runs: '$got'" ;;
esac

echo "== 3. the CLI: achates extract over a holder whose <clinit> has a LineNumberTable entry inside an instruction"
export ACHATES_NO_REBUILD=1
for mode in control lnt-inside; do
  d="$tmp/cli-$mode"
  java "${jvm[@]}" -cp "$tmp/cls:$lib/*" Review1d --dump-dbg "$d" "$mode" 52
  "$root/bin/achates" extract --classpath "$d" --compiler assembler --entry 'p.R#r0()I' --entry 'p.R#r2()I' --out "$d.json" > "$d.out" 2> "$d.err"
  x=$?
  if [ "$x" = 0 ] && grep -q '"constants"' "$d.json" && grep -qF '{"class":"p.D","name":"T","type":"[I","root":0,"arrays":[{"id":0,"type":"[I","elements":["7","8"]}]}' "$d.json" \
      && grep -qF '{"class":"p.D","name":"K","type":"I","value":"5"}' "$d.json"; then
    echo "   ok   $mode: exit 0, the document records p.D.T = {7, 8} and p.D.K = 5"
  else
    fail "$mode: exit $x, document $([ -e "$d.json" ] && echo written || echo none), stderr: $(head -c 300 "$d.err")"
  fi
done

if [ "$deep" = 1 ]; then
  echo "== 4. the plants: the judge fails on each of twenty-five copies of a lifter class with one rule changed (tools/plants1d.py)"
  command -v python3 > /dev/null || fail "python3 is not on PATH (the plants)"
  mkdir -p "$tmp/plants"
  if PYTHONDONTWRITEBYTECODE=1 python3 "$here/tools/plants1d.py" "$root" "$tmp/plants" "$tmp/cls" "$lib" "$tmp/judge.txt" "$tmp/plants/out" --rand 2000 > "$tmp/plants.txt" 2>&1; then
    sed 's/^/   /' "$tmp/plants.txt"
  else
    sed 's/^/   /' "$tmp/plants.txt"; fail "the plants (see above)"
  fi
fi

if [ "$fails" = 0 ]; then echo "M5-T1d review fixtures: all ok ($oks judge checks)"; exit 0; fi
echo "M5-T1d review fixtures: FAILED ($fails)" >&2
exit 1
