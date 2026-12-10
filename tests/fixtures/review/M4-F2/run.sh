#!/usr/bin/env bash
# Reviewer fixtures for M4-F2 (the first mined public programs: tests/fixtures/public/**, and their goldens under
# tests/fixtures/expected/ir/{javac,ecj}/public). Usage, from anywhere:
#   tests/fixtures/review/M4-F2/run.sh [--deep] [<repo root>]     (default: the current directory; --deep runs the same checks)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_runs).
#
# The property (plan/M4-tasks.md, M4-F2's reviewer step): the goldens of the public programs are the approved pipeline's output,
# and each result follows its header. The pipeline's own regeneration (the gate's golden and evidence steps) says the first half
# for the bytes; the M3-T3c, M3-T4a, M3-T6 and M4-T2a sets read every manifest, Lean golden and result again, the public ones
# included. What no set read again before this one is the IR's refusals of M3's and M4's records: review/M1-S1 and
# review/M2-T6a judge M1's and M2's records only, and their fixture lists leave tests/fixtures/public out. So:
#   1. tools/Refusals2.java, a second reading of docs/ir-spec.md section 7 (step 1, the scan; step 2, unreachable code; step 3,
#      the type rows of L22 and L30 to L37; step 4, the callees) and 7.1 (the run set of the header's entries with the closure,
#      S0, M*), written from the text and the JVMS: on the class files of every public fixture under javac and ECJ, it derives
#      the records of the run and each refused record's reasons (code, detail, `at` from the bytes of the Code attribute, `line` by
#      L10, the order of V-RSN-2), and the IR golden must hold exactly those records, exactly those reasons, and a body for every
#      other record. Since every judged method's manifest reasons are its refusal's (the checker copies them), this checks every
#      judged REJECT part's codes against the text. It also checks fixture-format 13.2: the parts judge every method of the
#      primary class but the constructors;
#   2. power: one error planted in a copy of each golden, in memory (a reason dropped, an `at` or a `line` moved, a detail changed,
#      two reasons swapped, a refused record given a body, a record dropped) and a method part left out of each header with two
#      or more: each must be reported;
#   3. power of the documents: three other readings of one sentence each (-Dalt: L38's STATIC_ARRAY_WRITE at step 1, on a refused
#      method too, main's reading before M5-T2-f1's J6 (it was "never reported" until J6 left the public corpus with none);
#      java.lang.AssertionError taken as a predefined class, L31 and L35; no UNKNOWN_EXTERNAL for a callee of the run that is
#      not in M*, 7.1) must each disagree with the goldens.
# Needs java and javac (the pinned JDK 21), bin/achates and the CLI's install (frontend/cli/build/install/achates/lib: the pinned
# ASM and Jackson jars), and the class files of `achates fixtures build --out build/fixtures` (the gate's build; the script
# builds the public fixtures it judges when they are missing). One JVM at a time, -XX:ActiveProcessorCount=1: a few CPU s.
set -u
if [ "${1:-}" = --deep ]; then shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
# M5-T10b (R3): the JVMs this set starts write the gate's class-loading log as well, the trace that cuts its install (`cli loaded`):
# a `java` first on PATH that adds JAVA_OPTS' -Xlog:class+load option and no other.
mkdir -p "$tmp/jvm" && printf '#!/bin/sh\nlog=""; for o in ${JAVA_OPTS:-}; do case "$o" in -Xlog:class+load*) log="$log $o" ;; esac; done\nexec "%s" $log "$@"\n' \
  "$(command -v java)" > "$tmp/jvm/java" && chmod +x "$tmp/jvm/java" && PATH="$tmp/jvm:$PATH"
fails=0
ok() { echo "ok   $1"; }
fail() { echo "FAIL $1"; fails=$((fails + 1)); }

for t in java javac; do
  command -v "$t" > /dev/null || { echo "M4-F2 review: FAIL $t is not on PATH" >&2; exit 1; }
done
achates="$root/bin/achates"
[ -x "$achates" ] || { echo "M4-F2 review: FAIL $achates is missing" >&2; exit 1; }
"$achates" --version > /dev/null || { echo "M4-F2 review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1   # --version above built it when stale; nothing below may start Gradle beside the gate
lib="$root/frontend/cli/build/install/achates/lib"
[ -d "$lib" ] || { echo "M4-F2 review: FAIL the CLI's install has no lib directory ($lib)" >&2; exit 1; }
cp=""
for j in "$lib"/asm-*.jar "$lib"/jackson-*.jar; do [ -f "$j" ] && cp="$cp${cp:+:}$j"; done
[ -n "$cp" ] || { echo "M4-F2 review: FAIL no ASM or Jackson jar in $lib" >&2; exit 1; }
jvm=(-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -nowarn -proc:none -cp "$cp" -d "$tmp/cls" "$here/tools/Refusals2.java" "$here/../M1-S1/tools/Statics5.java" > "$tmp/javac.txt" 2>&1 \
  || { echo "M4-F2 review: FAIL the tools do not compile:" >&2; cat "$tmp/javac.txt" >&2; exit 1; }

# The class files: the gate's build has them; a run alone builds the public fixtures that have none.
mapfile -t fixtures < <(grep -rlE '^// achates-fixture' "$root/tests/fixtures/public" 2> /dev/null | LC_ALL=C sort)
[ "${#fixtures[@]}" -ge 104 ] || fail "only ${#fixtures[@]} public fixtures (wanted at least 104, M4-F2)"
missing=()
for f in "${fixtures[@]}"; do
  rel="${f#"$root/tests/fixtures/"}"; stem="${rel%.java}"
  [ -d "$root/build/fixtures/javac/$stem" ] && [ -d "$root/build/fixtures/ecj/$stem" ] || missing+=("$f")
done
if [ "${#missing[@]}" -gt 0 ]; then
  "$achates" fixtures build --out "$root/build/fixtures" "${missing[@]}" > "$tmp/build.txt" 2>&1 || { tail -5 "$tmp/build.txt"; fail "achates fixtures build of ${#missing[@]} public fixture(s)"; }
fi

echo "== 1 and 2. the refusals of every public IR golden against the second reading of section 7, and the planted goldens"
java "${jvm[@]}" -Dplant=1 -cp "$cp:$tmp/cls" Refusals2 "$root" > "$tmp/out.txt" 2>&1; rc=$?
summary="$(grep ' documents judged, ' "$tmp/out.txt" | tail -1)"
plants="$(grep ' planted goldens reported$' "$tmp/out.txt" | tail -1)"
grep '^rows that fired: ' "$tmp/out.txt" | sed 's/^/     /'
if [ "$rc" = 0 ] && [[ "$summary" =~ ^([0-9]+)\ documents\ judged,\ ([0-9]+)\ records\ \(([0-9]+)\ refused,\ ([0-9]+)\ lifted\),\ 0\ undecided,\ 0\ failures$ ]] \
   && [ "${BASH_REMATCH[1]}" -ge 208 ] && [ "${BASH_REMATCH[3]}" -ge 464 ] && [ "${BASH_REMATCH[4]}" -ge 212 ]; then ok "the second reading gives every golden's records and refusals ($summary)"
else grep '^FAIL\|^undecided' "$tmp/out.txt" | head -20; fail "the second reading of section 7: exit $rc, '$summary' (wanted at least 208 documents, 464 refused and 212 lifted records, 0 undecided, 0 failures)"; fi
if [[ "$plants" =~ ^([0-9]+)\ of\ ([0-9]+)\ planted ]] && [ "${BASH_REMATCH[1]}" = "${BASH_REMATCH[2]}" ] && [ "${BASH_REMATCH[2]}" -ge 1600 ]; then ok "power: $plants"
else fail "power: '$plants' (wanted every plant reported, at least 1600)"; fi

echo "== 3. other readings of one sentence each disagree with the goldens"
for alt in sawRefused assertModeled noCalleeUe; do
  java "${jvm[@]}" -Dalt="$alt" -cp "$cp:$tmp/cls" Refusals2 "$root" > "$tmp/alt-$alt.txt" 2>&1; rc=$?
  n="$(grep -c '^FAIL ' "$tmp/alt-$alt.txt")"
  if [ "$rc" = 1 ] && [ "$n" -ge 1 ]; then ok "the reading '$alt' differs from the goldens ($n document(s))"
  else fail "the reading '$alt' does not differ from the goldens (exit $rc, $n FAIL line(s)): the documents do not reach its sentence"; fi
done

if [ "$fails" = 0 ]; then echo "M4-F2 review fixtures: all ok"; exit 0; fi
echo "M4-F2 review fixtures: FAILED ($fails check(s))" >&2
exit 1
