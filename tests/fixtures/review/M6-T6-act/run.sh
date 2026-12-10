#!/usr/bin/env bash
# Reviewer set for M6-T6-act (the differential's seed set at m6: DiffUnits, GeneratedEntries, GeneratedDump, GoldenIr's closure and family
# check, generatedRanges; the m6 data class's input hook in M6Programs, c095b020f), filed at round 1 (docs/reviews/M6-T6-act.md). Usage,
# from anywhere:
#   tests/fixtures/review/M6-T6-act/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when every check passes.
#
# The property (plan/M6-tasks.md, M6-T6 and "Order" item 6; docs/generator.md sections 5, 13 and 14; docs/fixture-format.md 9.1): the
# differential's generated seed set is `achates gen --seed 1 --count 50 --features m6 --lang both`, and each compiler's units compare
# exactly the manifest's entries for its source language (javac and ECJ: no `lang` or `java`; kotlinc: no `lang` or `kotlin`, so
# `nullableReturn` is kotlinc's alone), in the manifest's order, nothing a compiler adds; every one of them is ACCEPTED and has a model;
# the dump of the extraction goldens and the replay of one method select alike; every bound of a source's header reaches the inputs;
# the data class's objects are built by its `gen(int)` hook, which is no entry; the gate's seed has no zero bin; and the texts name the
# seed set the code selects. R11 (m1 to m5 byte for byte) is review/M6-T6's step 6, which this set does not repeat.
#
# 1. tools/Units6a.java is compiled against the install.
# 2. `bin/achates gen --seed 1 --count 50 --features m6 --lang both --strict` (the gate's seed) exits 0; tools/act6a.py hist: neither
#    histogram has a zero bin, and each of the m6 bins (`kotlin:*`) is positive.
# 3. tools/Units6a.java on a scratch root (the product's own GeneratedDump.write and DiffUnits.generated, in one JVM; no Lean build),
#    10 programs of seed 1 in chunks of 5, and tools/act6a.py units on what it prints (the checks are listed there).
#    --deep: the differential's own selection, 50 programs in chunks of 10.
# 4. F1 (round 1): tools/texts6a.py: every present-tense sentence of docs/generator.md and docs/testing.md that names the differential's
#    seed set names DiffUnits.SEED_SET_FEATURES's feature set.
# 5. --deep: the smoke differential of the first two programs in the checkout (build/gen/s1-n2, a store of its own): every method passes,
#    among them, under each compiler, the five entries whose object input only the hook builds (dataCopy, dataComponents and Data's
#    component1, component2 and copy).
# tools/plant6a.sh (by hand; expected/plants.txt): twelve plants of the product, each reported by step 3.
#
# No fixture marker: the files are drivers, judged here. About 25 CPU s; --deep about 100 more. Needs python3, java, javac (the pinned
# JDK 21) and the CLI's install; --deep needs the checkout's lean/ built (`lake build AchatesExec`).
set -u
deep=0
if [ "${1:-}" = --deep ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0; oks=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
ok() { echo "ok   $1"; oks=$((oks + 1)); }
export PYTHONDONTWRITEBYTECODE=1
for t in python3 java javac; do command -v "$t" > /dev/null || { echo "M6-T6-act review: FAIL $t is not on PATH" >&2; exit 1; }; done
achates="$root/bin/achates"
lib="$root/frontend/cli/build/install/achates/lib"
ls "$lib"/cli-[0-9]*.jar > /dev/null 2>&1 || { echo "M6-T6-act review: FAIL no CLI install at $lib" >&2; exit 1; }
jvm=(-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData)
export JAVA_OPTS="${JAVA_OPTS:--XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData} -XX:ActiveProcessorCount=1"
judge() { # judge <output> <the tool's exit>: read a tool's ok/FAIL lines into this set's counts
  local line
  while IFS= read -r line; do
    case "$line" in ok*) ok "${line#ok   }" ;; FAIL*) fail "${line#FAIL }" ;; *) echo "$line" ;; esac
  done < "$1"
  # C2-T1t: the tool's own exit (it was not read). Not 0 beside no FAIL line, a tool that stopped on an exception after an ok line, is a failure.
  [ "$2" = 0 ] || grep -q '^FAIL' "$1" || fail "the tool exits $2 with no FAIL line; its last line: $(tail -n 1 "$1" | cut -c1-160)"
}

echo "== 1. the tools, compiled"
mkdir -p "$tmp/cls"
javac "${jvm[@]/#/-J}" --release 21 -nowarn -cp "$lib/*" -d "$tmp/cls" "$here/tools/Units6a.java" > "$tmp/javac.log" 2>&1 \
  || { cat "$tmp/javac.log"; echo "M6-T6-act review: FAIL the tools do not compile" >&2; exit 1; }
ok "tools/Units6a.java compiles against the install"

echo "== 2. the gate's seed: gen --seed 1 --count 50 --features m6 --lang both --strict, and its histograms"
if ACHATES_CACHE="$tmp/gen-cache" "$achates" gen --seed 1 --count 50 --features m6 --lang both --strict --out "$tmp/gen" > "$tmp/gen.log" 2>&1; then
  ok "gen --strict exits 0: $(head -1 "$tmp/gen.log")"
  python3 "$here/tools/act6a.py" hist "$tmp/gen" > "$tmp/hist.txt" 2>&1; judge "$tmp/hist.txt" $?
else
  sed 's/^/   /' "$tmp/gen.log" | head -5; fail "gen --strict exits 0"
fi

run_units() { # <count> <chunk>
  local n="$1" k="$2" d="$tmp/u$1"
  mkdir -p "$d/root/lean"
  cp "$root/lean/lean-toolchain" "$d/root/lean/"
  echo "== 3. the differential's units and the dump, $n programs of seed 1 in chunks of $k (tools/Units6a.java, tools/act6a.py)"
  if java "${jvm[@]}" -cp "$tmp/cls:$lib/*" achates.cli.Units6a dump "$d/root" 1 "$n" "$k" "$d/dump" "$d/store" > "$d/out.txt" 2> "$d/err.txt"; then
    ok "tools/Units6a.java: $(grep -m1 '^generated' "$d/out.txt"), $(grep -c '^m ' "$d/out.txt") entries"
  else
    sed 's/^/   /' "$d/err.txt" | grep -v '^   \s*at ' | head -5; fail "tools/Units6a.java exits 0"; return
  fi
  python3 "$here/tools/act6a.py" units "$d/out.txt" "$d/root/build/gen/s1-n$n" "$d/dump" 1 "$n" "$k" > "$d/judge.txt" 2>&1; judge "$d/judge.txt" $?
}
if [ "$deep" = 1 ]; then run_units 50 10; else run_units 10 5; fi

echo "== 4. F1: the texts name the seed set the code selects (tools/texts6a.py)"
python3 "$here/tools/texts6a.py" "$root" > "$tmp/texts.txt" 2>&1; judge "$tmp/texts.txt" $?

if [ "$deep" = 1 ]; then
  echo "== 5. --deep: the smoke differential of programs 0 and 1 (build/gen/s1-n2 in the checkout, a store of its own)"
  ( cd "$root" && ACHATES_NO_REBUILD=1 "$achates" diff --root "$root" --method all --no-fixtures --generated 2 --gen-chunk 2 --profile smoke \
      --jobs 2 --cache "$tmp/diff-store" > "$tmp/diff.txt" 2>&1 ); rc=$?
  total="$(grep -E '^[0-9]+ method\(s\) in [0-9]+ unit\(s\)' "$tmp/diff.txt")"
  if [ "$rc" = 0 ] && printf '%s' "$total" | grep -qE ': ([0-9]+) pass, 0 fail, 0 not modeled, 0 error\(s\)'; then ok "smoke differential exits 0: $total"
  else tail -5 "$tmp/diff.txt" | sed 's/^/   /'; fail "smoke differential of programs 0 and 1 exits 0 with every method passing (exit $rc)"; fi
  hooked="$(grep -cE '^pass .* gen\.G000[01](#dataCopy\(|#dataComponents\(|Data#component1\(|Data#component2\(|Data#copy\()' "$tmp/diff.txt")"
  [ "$hooked" = 30 ] && ok "the five entries whose object input the hook builds pass in 2 programs under 3 compilers (30)" \
    || fail "the five hook-built entries pass in 2 programs under 3 compilers: $hooked of 30"
fi

echo "M6-T6-act review: $oks ok, $fails failed"
[ "$fails" = 0 ]
