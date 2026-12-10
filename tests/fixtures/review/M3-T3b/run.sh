#!/usr/bin/env bash
# Reviewer fixtures for M3-T3b (the checker v1, frontend/own, against docs/ownership.md). Usage:
#   tests/fixtures/review/M3-T3b/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` does not exist yet, so this script is the evidence runner. The judge is the
# product: achates.own.OwnChecker on the bytes of the document that the author's scratch lifter of docs/notes/ir-spec-check-m3
# writes for each program (the product lifter refuses arrays until M3-T1c). tools/Judge.java drives it, compiled into the
# package of the kits with the jars of frontend/own and frontend/ir (built here with ./gradlew; the gate runs this set after
# its own Gradle build for that reason) and the author's prototype and value model of docs/notes/ownership-v1.
#
#   1. fixtures: every .java here (javac, then ECJ) and, under --deep or when KOTLIN_LIB is set, the .kt (kotlinc): the
#      product's verdict and reason set must be the header's (docs/fixture-format.md 3.2); an accepted method must agree with
#      the JVM in the value model of section 2 on inputs that satisfy A (the result, every parameter's final value, the
#      exception class, the forest, the unwritten parameters unchanged, and the model's dynamic binding at every use must be
#      the product's resolution entry, section 9); the manifest members the judge computes again from the IR (assumes,
#      hazards, callees, returns, externals, lean) must be the entry's; and the lines of the manifest the text fixes (verdict,
#      reasons with lines, lean, reads, writes, the kind of the result, callees, assumes, hazards; or the refusal of the
#      document) must be expected/<compiler>/<Name>.own.txt byte for byte. M6-T1e reviewer step: a part whose verdict
#      docs/ownership.md as M6-T1a's text gives it moves (KN4) is a line of expected/m6.txt, which check 3 reads: there the
#      prototype, the v1 text's reading, must give the line's first reading, and the header gives its second.
#   2. random programs with the shapes the author's generator does not write (tools/Gen3b.java: nested loops with labeled
#      continue and break, do-while, labeled blocks, switch with fall-through in a loop, returns hoisted out of nested loops,
#      chains of moves in loops, outlines in loops): the same judgement for every method, with no header. The gate judges
#      12 programs of 8 methods under javac; --deep 300 under javac and 200 under ECJ with 100 inputs a method.
#   3. power: with -Djudge=proto the judge takes the verdicts and the resolution from the author's prototype instead of the
#      product, and OWN_MUT=<fault> plants one of its twelve faults (one part of a rule switched off); some fixture that
#      passes in check 1 must fail under each, so that the set sees a checker that leaves a rule out. The gate tries two
#      faults (the move's kill and its rewrite), --deep all twelve.
#
# The gate runs this with -Dinputs=24 on a JVM with the serial collector (C1-only until M6-T1e's reviewer step, below). Needs java, javac (the pinned JDK 21),
# ./gradlew, and bin/achates, whose install (frontend/cli/build/install/achates/lib) gives the lift, ir and fixture jars the
# kits compile against, the pinned ASM jars, ECJ and the Kotlin stdlib (bin/achates runs ./gradlew :frontend:cli:installDist
# when the CLI is stale).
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
  command -v "$t" > /dev/null || { echo "M3-T3b review: FAIL $t is not on PATH" >&2; exit 1; }
done
[ -x "$root/gradlew" ] || { echo "M3-T3b review: FAIL no $root/gradlew" >&2; exit 1; }
short=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
# M6-T1e reviewer step: the gate part's JVMs run one at a time, with one processor's worth of threads (as review/M3-T3a's and M3-T4a's since
# the M3-T4b reviewer step) and the full JIT: the checker of M6-T1e takes 2.3 to 3.5 times the CPU per judgement on the nests (LimitNest
# 1.9 s against 0.55 on the same 450,382 judgements; PlainNest's 12,582,906, cut at the limit, the same too), which a C1-only JVM pays
# again. Alone on lane L2: 41.3 CPU s as it was, 39.7 one at a time, 28.8 one at a time with C2 (main's set: 18.8). Every check stays.
one=-XX:ActiveProcessorCount=1
if [ "$deep" = 1 ]; then jvm=(java -Xss64m -Dinputs=100); else jvm=(java -XX:+UseSerialGC -XX:-UsePerfData "$one" -Xss64m -Dinputs=24); export JAVA_OPTS="${JAVA_OPTS:-${short[*]}}"; fi
kit="$root/docs/notes/ir-spec-check-m3/src/achates/lift"
own="$root/docs/notes/ownership-v1/src/achates/lift"
[ -d "$kit" ] || { echo "M3-T3b review: FAIL no $kit (the kit of docs/notes/ir-spec-check-m3.md)" >&2; exit 1; }
[ -d "$own" ] || { echo "M3-T3b review: FAIL no $own (the prototype of docs/notes/ownership-v1.md)" >&2; exit 1; }

echo "== building the jars of frontend/own and frontend/ir"
( cd "$root" && ./gradlew -q :frontend:own:jar :frontend:ir:jar ) > "$tmp/gradle.txt" 2>&1 \
  || { cat "$tmp/gradle.txt" >&2; echo "M3-T3b review: FAIL gradle build failed" >&2; exit 1; }
ownjar="$root/frontend/own/build/libs/own-0.1.0.jar"
irjar="$root/frontend/ir/build/libs/ir-0.1.0.jar"
[ -f "$ownjar" ] && [ -f "$irjar" ] || { echo "M3-T3b review: FAIL no $ownjar or $irjar" >&2; exit 1; }

ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M3-T3b review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
[ -d "$lib" ] || { echo "M3-T3b review: FAIL no CLI install at $lib" >&2; exit 1; }
if [ "$deep" = 1 ] && [ -z "${KOTLIN_LIB:-}" ]; then export KOTLIN_LIB="$lib"; fi

version() { sed -n "s/^$1 = \"\([^\"]*\)\".*/\1/p" "$root/gradle/libs.versions.toml" | head -1; }
asm="$(version asm)"
[ -n "$asm" ] || { echo "M3-T3b review: FAIL no asm version in gradle/libs.versions.toml" >&2; exit 1; }
caches=""
for c in "${GRADLE_USER_HOME:-}/caches" "${GRADLE_RO_DEP_CACHE:-}" "${ACHATES_GRADLE_SHARED_HOME:-}/caches" "$root/.gradle-user/caches" "$HOME/.gradle/caches"; do
  case "$c" in /caches|"") continue ;; esac
  [ -d "$c/modules-2/files-2.1" ] && caches="$caches $c/modules-2/files-2.1"
done
jar() {
  for c in $caches; do f="$(find "$c/org.ow2.asm/$1" -name "$1-$asm.jar" 2>/dev/null | head -1)"; [ -n "$f" ] && { echo "$f"; return; }; done
  f="$lib/$1-$asm.jar"; [ -f "$f" ] && echo "$f"
}
cp="$ownjar:$irjar"
for m in asm asm-tree asm-analysis asm-util; do
  j="$(jar "$m")"; [ -n "$j" ] || { echo "M3-T3b review: FAIL $m-$asm.jar is in no Gradle cache ($caches) and not in the CLI's install" >&2; exit 1; }
  cp="$cp:$j"
done
for j in lift fixture; do
  f="$(ls "$lib"/$j-*.jar 2>/dev/null | head -1)"; [ -n "$f" ] || { echo "M3-T3b review: FAIL no $j jar in $lib" >&2; exit 1; }
  cp="$cp:$f"
done
for j in jackson-core ecj kotlin-stdlib; do
  f="$(ls "$lib"/$j-*.jar 2>/dev/null | head -1)"; [ -n "$f" ] && cp="$cp:$f"
done

javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -cp "$cp" -d "$tmp/kit" "$kit"/*.java "$own"/*.java "$here"/tools/*.java > "$tmp/javac.txt" 2>&1 \
  || { echo "M3-T3b review: FAIL the kits and the tools do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }
judge() { "${jvm[@]}" -cp "$tmp/kit:$cp" achates.lift.Judge "$@"; }
javas=("$here"/*.java)
kts=("$here"/*.kt)

echo "== 1. the fixtures against the header, the JVM (the product's verdicts, the value model), the members of section 8, and expected/"
batch() {   # <compiler> <judge mode> <fault> <files...>: Judge writes <Name>.own.txt under out-<compiler>[-<fault>]
  local compiler="$1" mode="$2" mut="$3"; shift 3
  local out="$tmp/out-$compiler${mut:+-$mut}"
  mkdir -p "$out"
  if [ "$compiler" = ecj ]; then COMPILER=ecj OWN_MUT="$mut" "${jvm[@]}" -Djudge="$mode" -cp "$tmp/kit:$cp" achates.lift.Judge "$out" "$@" > "$tmp/judge-$compiler${mut:+-$mut}.txt" 2>&1
  else OWN_MUT="$mut" "${jvm[@]}" -Djudge="$mode" -cp "$tmp/kit:$cp" achates.lift.Judge "$out" "$@" > "$tmp/judge-$compiler${mut:+-$mut}.txt" 2>&1; fi
}
report() {   # <compiler> <files...>: the judge's lines, then each document against expected/<compiler>
  local compiler="$1"; shift
  local out="$tmp/out-$compiler" f n
  grep -E '^(ok|FAIL|skip) ' "$tmp/judge-$compiler.txt" | sed "s/^/   /"
  grep -E '^     ' "$tmp/judge-$compiler.txt"
  grep -q '^FAIL' "$tmp/judge-$compiler.txt" && fail "$compiler: $(grep -c '^FAIL' "$tmp/judge-$compiler.txt") file(s) (see above)"
  for f in "$@"; do
    n="$(basename "$f")"; n="${n%.*}"
    if [ ! -f "$out/$n.own.txt" ]; then fail "$compiler: no document for $n"; continue; fi
    if [ ! -f "$here/expected/$compiler/$n.own.txt" ]; then fail "$compiler: no expected/$compiler/$n.own.txt"; continue; fi
    if cmp -s "$out/$n.own.txt" "$here/expected/$compiler/$n.own.txt"; then echo "   $compiler: $n.own.txt is expected/$compiler/$n.own.txt byte for byte"
    else fail "$compiler: $n differs from expected/$compiler/$n.own.txt:"; diff "$here/expected/$compiler/$n.own.txt" "$out/$n.own.txt" | head -8; fi
  done
}
if [ "$deep" = 1 ]; then
  batch javac product "" "${javas[@]}" &
  batch ecj product "" "${javas[@]}" &
  if [ -n "${KOTLIN_LIB:-}" ]; then batch kotlinc product "" "${kts[@]}" & fi
  wait
else
  batch javac product "" "${javas[@]}"
  batch ecj product "" "${javas[@]}"
  if [ -n "${KOTLIN_LIB:-}" ]; then batch kotlinc product "" "${kts[@]}"; fi
fi
report javac "${javas[@]}"
report ecj "${javas[@]}"
if [ -n "${KOTLIN_LIB:-}" ]; then report kotlinc "${kts[@]}"; else echo "   kotlinc: skipped (set KOTLIN_LIB=$lib, or --deep)"; fi

echo "== 2. random programs with the shapes of this review (tools/Gen3b.java), judged by the product against the JVM"
random() {   # <compiler> <seed0> <programs> <methods>
  local compiler="$1"; shift
  local out="$tmp/random-$compiler"
  mkdir -p "$out"
  if [ "$compiler" = ecj ]; then COMPILER=ecj judge "$out" --random "$@" > "$tmp/random-$compiler.txt" 2>&1; else judge "$out" --random "$@" > "$tmp/random-$compiler.txt" 2>&1; fi
  local rc=$?
  local line
  line="$(tail -1 "$tmp/random-$compiler.txt")"
  echo "   $compiler, seeds $1 to $(($1 + $2 - 1)), $2 programs of $3 methods: $(cat "$out"/*.own.txt | awk '{print $2}' | sort | uniq -c | awk '{printf "%s %s ", $2, $1}') | $line"
  grep -E '^(FAIL|     )' "$tmp/random-$compiler.txt" | head -20
  [ "$rc" = 0 ] || fail "$compiler: a random program fails (see above)"
}
if [ "$deep" = 1 ]; then random javac 3000 300 10; random ecj 7000 200 10; else random javac 3000 12 8; fi

echo "== 3. power: with the prototype as the judge and one of its faults planted, some fixture that passes in check 1 must fail"
# the files with a header and a model run (not the three programs without a header, nor Hazards, whose methods the kit's model cannot run)
power=()
passing=""
for f in "${javas[@]}"; do
  n="$(basename "$f")"; n="${n%.*}"
  grep -q "^ok   $n " "$tmp/judge-javac.txt" || continue
  grep -q '^// achates-fixture' "$f" || continue
  grep -q '^// judge: no-model' "$f" && continue
  power+=("$f"); passing="$passing $n"
done
echo "   files that pass and can see a fault: $passing"
if [ "$deep" = 1 ]; then faults=(noaliasreturn noaliasstore norewrite nomovewrite nojoin nomaybenull nokillmove nonullret noindexok nonullstore coverexact nokillassign)
else faults=(nokillmove norewrite); fi
n=0
for m in "${faults[@]}"; do   # four at a time under --deep (twelve JVMs at once made the host crawl); one at a time in the gate
  if [ "$deep" = 1 ]; then batch javac proto "$m" "${power[@]}" & else batch javac proto "$m" "${power[@]}"; fi
  n=$((n + 1)); if [ $((n % 4)) = 0 ]; then wait; fi
done
wait
for m in "${faults[@]}"; do
  seen=""
  for n in $passing; do grep -q "^FAIL $n " "$tmp/judge-javac-$m.txt" && seen="$seen $n"; done
  if [ -n "$seen" ]; then echo "   $m: seen by$seen"; else fail "the planted fault $m is seen by no file that passes"; fi
done

echo "M3-T3b review: $fails failed"
if [ "$fails" = 0 ]; then echo "M3-T3b review fixtures: all ok"; else echo "M3-T3b review fixtures: FAILED" >&2; exit 1; fi
