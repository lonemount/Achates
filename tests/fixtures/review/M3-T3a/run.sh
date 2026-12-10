#!/usr/bin/env bash
# Reviewer fixtures for M3-T3a (docs/ownership.md: the rules of checker v1, a text with no code). Usage:
#   tests/fixtures/review/M3-T3a/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. `achates evidence` does not exist yet and the checker of M3-T3b does not either, so this script is
# the evidence runner, and the judge is the author's own reading of the text: the prototype checker and the value model of
# docs/notes/ownership-v1/src (OwnCheck, OwnModel), on the IR of the scratch lifter of docs/notes/ir-spec-check-m3/src.
# tools/Probe.java drives them (it is compiled into the kits' package).
#
#   1. fixtures: every .java here (javac, then ECJ) and, under --deep or when KOTLIN_LIB is set, the .kt (kotlinc): the
#      prototype's verdict and reason set must be the header's (docs/fixture-format.md 3.2); an accepted method must agree
#      with the JVM in the value model on inputs that satisfy A (the result, every parameter's final value, the exception
#      class, the forest, the unwritten parameters unchanged, the bindings at the uses); and the manifest lines the text
#      fixes (verdict, reasons with lines, reads, writes, the kind of the result, callees) must be expected/<compiler>/
#      <Name>.own.txt byte for byte. M6-T1e reviewer step: a part whose verdict docs/ownership.md as M6-T1a's text gives it moves
#      (KN4: a null test or check of a maybe-null local refines it, and the callers follow) is a line of expected/m6.txt: the
#      prototype, the v1 text's reading, must still give its first reading there, and the header the second (the M6 reading).
#   2. the text's reading: the prototype has a kill at an allocation that runs again, which the text says no program
#      needs (section 4, the third event). With OWN_MUT=noallockill the prototype is the text; its lines must be the same.
#   3. planted faults: with each of the prototype's planted faults (OWN_MUT=<fault>, one part of a rule switched off) some
#      file that passes in check 1 must fail, so that the set is not vacuous. The gate tries six faults, --deep all twelve.
#
# DeadCall.java was round 1's finding (the text's `callees` had no word about reachability; round 2's text counts every
# call of the IR and the prototype follows it). JoinLen.java is the other finding of round 1, an accept that pins what
# the emitter owes for alen(x) in a path after a join. LoopPass.java is round 2's finding: its pins carry the text's
# reasons (section 5, "The iteration"), and the prototype adds a reason at a `return` hoisted behind a `break` to a
# target outside the loop, because it joins the states that such a break sends over every pass of the iteration; the
# file failed check 1 until the prototype took them from the final pass only (docs/reviews/M3-T3a.md, round 2; closed
# in round 3). OuterSend.java (round 3) presses the sentence the text gained for it with sends the source writes itself:
# a labeled break to an enclosing block and a labeled continue to the outer loop, alone and inside an outer loop.
#
# The gate runs this with -Dinputs=24 (inputs per method in the JVM comparison; 200 under --deep) on a C1-only JVM with the
# serial collector. CPU (M3-T4b reviewer step, decision "M2-plan2" item 5): the probe JVMs run one at a time and with
# -XX:ActiveProcessorCount=1. The agent container has four visible cores and a quota of two (cpu.max 200000 100000), and a JVM
# that sizes itself for two processors inflates its CPU about three times when it runs beside other JVMs there (one probe: 1.8
# CPU s alone, 6 to 7 each when three or six run at once; the gate read the set at 74 CPU s with every check passing). One at a
# time with the flag the gate part is about 20 CPU s alone (cap 60); nothing moved behind --deep: the work was never the cost.
# Needs java and javac (the pinned JDK 21), the pinned ASM jars (a Gradle dependency cache or the CLI's
# install), and bin/achates, whose install (frontend/cli/build/install/achates/lib) gives the lift and ir jars the kits
# compile against, ECJ and the Kotlin stdlib (bin/achates runs ./gradlew :frontend:cli:installDist when the CLI is stale).
set -u
deep=0
if [ "${1:-}" = --deep ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
# M5-T10b (R3): the JVMs this set starts write the gate's class-loading log as well, the trace that cuts its install (`cli loaded`):
# a `java` first on PATH that adds JAVA_OPTS' -Xlog:class+load option and no other.
mkdir -p "$tmp/jvm" && printf '#!/bin/sh\nlog=""; for o in ${JAVA_OPTS:-}; do case "$o" in -Xlog:class+load*) log="$log $o" ;; esac; done\nexec "%s" $log "$@"\n' \
  "$(command -v java)" > "$tmp/jvm/java" && chmod +x "$tmp/jvm/java" && PATH="$tmp/jvm:$PATH"
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }

for t in java javac; do
  command -v "$t" > /dev/null || { echo "M3-T3a review: FAIL $t is not on PATH" >&2; exit 1; }
done
short=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
one=-XX:ActiveProcessorCount=1   # one processor's worth of threads per JVM (the header)
if [ "$deep" = 1 ]; then jvm=(java "$one" -Xss64m -Dinputs=200); else jvm=(java "${short[@]}" "$one" -Xss64m -Dinputs=24); export JAVA_OPTS="${JAVA_OPTS:-${short[*]}}"; fi
kit="$root/docs/notes/ir-spec-check-m3/src/achates/lift"
own="$root/docs/notes/ownership-v1/src/achates/lift"
[ -d "$kit" ] || { echo "M3-T3a review: FAIL no $kit (the kit of docs/notes/ir-spec-check-m3.md)" >&2; exit 1; }
[ -d "$own" ] || { echo "M3-T3a review: FAIL no $own (the prototype of docs/notes/ownership-v1.md)" >&2; exit 1; }

ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$root/bin/achates" --version > /dev/null 2>&1 || { echo "M3-T3a review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
[ -d "$lib" ] || { echo "M3-T3a review: FAIL no CLI install at $lib" >&2; exit 1; }
if [ "$deep" = 1 ] && [ -z "${KOTLIN_LIB:-}" ]; then export KOTLIN_LIB="$lib"; fi

version() { sed -n "s/^$1 = \"\([^\"]*\)\".*/\1/p" "$root/gradle/libs.versions.toml" | head -1; }
asm="$(version asm)"
[ -n "$asm" ] || { echo "M3-T3a review: FAIL no asm version in gradle/libs.versions.toml" >&2; exit 1; }
caches=""
for c in "${GRADLE_USER_HOME:-}/caches" "${GRADLE_RO_DEP_CACHE:-}" "${ACHATES_GRADLE_SHARED_HOME:-}/caches" "$root/.gradle-user/caches" "$HOME/.gradle/caches"; do
  case "$c" in /caches|"") continue ;; esac
  [ -d "$c/modules-2/files-2.1" ] && caches="$caches $c/modules-2/files-2.1"
done
jar() {
  for c in $caches; do f="$(find "$c/org.ow2.asm/$1" -name "$1-$asm.jar" 2>/dev/null | head -1)"; [ -n "$f" ] && { echo "$f"; return; }; done
  f="$lib/$1-$asm.jar"; [ -f "$f" ] && echo "$f"
}
cp=""
for m in asm asm-tree asm-analysis asm-util; do
  j="$(jar "$m")"; [ -n "$j" ] || { echo "M3-T3a review: FAIL $m-$asm.jar is in no Gradle cache ($caches) and not in the CLI's install" >&2; exit 1; }
  cp="$cp${cp:+:}$j"
done
f="$(ls "$lib"/lift-*.jar 2>/dev/null | head -1)"; [ -n "$f" ] || { echo "M3-T3a review: FAIL no lift jar in $lib" >&2; exit 1; }
cp="$cp:$f"
# ir and fixture when the install has them: the runs here load no class of theirs, so the install that M5-T10b cuts by the trace of
# the runs (`cli loaded`) holds neither, and the checks are the same without them
for j in ir fixture; do
  f="$(ls "$lib"/$j-*.jar 2>/dev/null | head -1)"; [ -n "$f" ] && cp="$cp:$f"
done
for j in jackson-core ecj kotlin-stdlib; do
  f="$(ls "$lib"/$j-*.jar 2>/dev/null | head -1)"; [ -n "$f" ] && cp="$cp:$f"
done

javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC "-J$one" -nowarn -cp "$cp" -d "$tmp/kit" "$kit"/*.java "$own"/*.java "$here"/tools/Probe.java > "$tmp/javac.txt" 2>&1 \
  || { echo "M3-T3a review: FAIL the kits and the tools do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }
probe() { "${jvm[@]}" -cp "$tmp/kit:$cp" achates.lift.Probe "$@"; }
javas=("$here"/*.java)
kts=("$here"/*.kt)

echo "== 1. the fixtures against the header and the JVM (the prototype checker and the value model), and expected/"
batch() {   # <compiler> [<OWN_MUT>] <files...>: Probe writes <Name>.own.txt under out-<compiler><-mut>
  local compiler="$1" mut="$2"; shift 2
  local out="$tmp/out-$compiler${mut:+-$mut}"
  mkdir -p "$out"
  if [ "$compiler" = ecj ]; then COMPILER=ecj OWN_MUT="$mut" probe "$out" "$@" > "$tmp/probe-$compiler${mut:+-$mut}.txt" 2>&1
  else OWN_MUT="$mut" probe "$out" "$@" > "$tmp/probe-$compiler${mut:+-$mut}.txt" 2>&1; fi
}
report() {   # <compiler> <files...>: the probe's lines, then each document against expected/<compiler>
  local compiler="$1"; shift
  local out="$tmp/out-$compiler" f n
  grep -E '^(ok|FAIL|skip) ' "$tmp/probe-$compiler.txt" | sed "s/^/   /"
  grep -E '^     ' "$tmp/probe-$compiler.txt"
  grep -q '^FAIL' "$tmp/probe-$compiler.txt" && fail "$compiler: $(grep -c '^FAIL' "$tmp/probe-$compiler.txt") file(s) (see above)"
  for f in "$@"; do
    n="$(basename "$f")"; n="${n%.*}"
    if [ ! -f "$out/$n.own.txt" ]; then fail "$compiler: no document for $n"; continue; fi
    if [ ! -f "$here/expected/$compiler/$n.own.txt" ]; then fail "$compiler: no expected/$compiler/$n.own.txt"; continue; fi
    if cmp -s "$out/$n.own.txt" "$here/expected/$compiler/$n.own.txt"; then echo "   $compiler: $n.own.txt is expected/$compiler/$n.own.txt byte for byte"
    else fail "$compiler: $n differs from expected/$compiler/$n.own.txt:"; diff "$here/expected/$compiler/$n.own.txt" "$out/$n.own.txt" | head -8; fi
  done
}
batch javac "" "${javas[@]}"
batch ecj "" "${javas[@]}"
batch javac noallockill "${javas[@]}"
if [ -n "${KOTLIN_LIB:-}" ]; then batch kotlinc "" "${kts[@]}"; fi
report javac "${javas[@]}"
report ecj "${javas[@]}"
if [ -n "${KOTLIN_LIB:-}" ]; then report kotlinc "${kts[@]}"; else echo "   kotlinc: skipped (set KOTLIN_LIB to the install's lib, or --deep)"; fi

echo "== 2. the text's own reading (OWN_MUT=noallockill: no kill at an allocation that runs again) gives the same lines"
for f in "${javas[@]}"; do
  n="$(basename "$f")"; n="${n%.*}"
  if cmp -s "$tmp/out-javac-noallockill/$n.own.txt" "$tmp/out-javac/$n.own.txt"; then echo "   $n: the same"
  else fail "the text's reading differs from the prototype's on $n:"; diff "$tmp/out-javac/$n.own.txt" "$tmp/out-javac-noallockill/$n.own.txt" | head -6; fi
done

echo "== 3. planted faults: each must be seen by a file that passes in check 1"
passing=""
for f in "${javas[@]}"; do
  n="$(basename "$f")"; n="${n%.*}"
  grep -q "^ok   $n " "$tmp/probe-javac.txt" && passing="$passing $n"
done
echo "   files that pass: $passing"
if [ "$deep" = 1 ]; then faults=(noaliasreturn noaliasstore norewrite nomovewrite nojoin nomaybenull nokillmove nonullret noindexok nonullstore coverexact nokillassign)
else faults=(noindexok nokillmove nokillassign coverexact norewrite nojoin); fi
for m in "${faults[@]}"; do batch javac "$m" "${javas[@]}"; done
for m in "${faults[@]}"; do
  seen=""
  for n in $passing; do grep -q "^FAIL $n " "$tmp/probe-javac-$m.txt" && seen="$seen $n"; done
  if [ -n "$seen" ]; then echo "   $m: seen by$seen"; else fail "the planted fault $m is seen by no file that passes"; fi
done

echo "M3-T3a review: $fails failed"
if [ "$fails" = 0 ]; then echo "M3-T3a review fixtures: all ok"; else echo "M3-T3a review fixtures: FAILED" >&2; exit 1; fi
