#!/usr/bin/env bash
# Reviewer set for M6-T1d (the harness's inputs for the nullable and unsigned flags: frontend/diff, frontend/jvmrun, frontend/cli's
# HarnessShapes and DiffUnits, frontend/value's ClassTable, frontend/verify's ScalarType), filed at round 1 (docs/reviews/M6-T1d.md,
# "Round 1"). Usage, from anywhere:
#   tests/fixtures/review/M6-T1d/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when every check passes.
#
# The property (docs/promise/assumptions.md 2, 3 and 5; same-behavior.md 2 and 3.1 item 2; docs/value-format.md 12 to 14;
# docs/fixture-format.md 9.1): every input the harness builds satisfies the manifest's words as the IR's flags except them: `null` is
# among a parameter's inputs exactly when the IR marks it `nullable`, at the root only (no null row, never `this`); a field is null only
# when its record marks it; an `unsigned` slot draws the boundary bit patterns as its signed carrier; a written nullable parameter that
# was null at entry is `null` in `post` and equals the model's `none`; the flags are in every memo identity; and every input of a method
# with no flag stays byte for byte (R11).
#
# 1. The probes are compiled: tools/probes/Flags1d.java by javac, tools/probes/Kt1d.kt by the install's kotlinc; the tools against the
#    install's lib (tools/Probe1d.java in the cli package for HarnessShapes and DiffUnits.shapes; tools/Pin1d.java; tools/Dump.java;
#    tools/Wire1d.java in the jvmrun package for the shape's reader).
# 2. The kotlinc document: `achates extract`, the flags of tools/flags.txt set as KN1 to KN3 have the lifter write them (tools/flags1d.py),
#    `achates validate-ir` (V-FLAG-1) and `achates check` (every method ACCEPTED, its writes as expected/manifest.txt).
# 3. R11: tools/Pin1d.java on the branch prints the flag-free recipes' lines, objects and wires; equal to expected/r11.txt, main
#    325f3d9a2's generator and builder (tools/pin-r11.sh).
# 4. tools/Probe1d.java, sections A to E: the generator's domain with flags (null root iff marked, never a null row, the nine unsigned
#    bit patterns first, bounds kept, pins first); the object builder's marked fields (parity of the field seed, unmarked fields as
#    main's, hooks judged as 9.1 says); the shape's wire (round trip, identity, a flag-free shape's old bytes, tampered wires refused);
#    HarnessShapes positions (receiver counted, constructor's receiver omitted) and DiffUnits.shapes; the real worker (JvmRunner) and
#    Diff with a hand model: a null root and null marked fields through the worker, the T? post, the memo identity, a model that writes
#    some for an entry null fails.
# 5. `achates jvm-run --ir --heap-check` on tools/lines.tsv (a null root, a null marked field, the unsigned bits): expected/jvmrun.txt,
#    each line derived from tools/probes/Kt1d.kt by hand.
# --deep adds: 6. the emitted model (`achates lean`, `lake build`, `achates run`) against the JVM on tools/lines.tsv and on the harness's
#    generated lines of the methods without an object parameter (`Probe1d gen`, smoke, seed 7; not `mk`, whose `IntArray(k)` near 2^31 is a
#    resource failure on both sides, outside the comparison), outcomes equal line for line.
#
# No fixture marker: the files are drivers and probes, judged here. About 15 CPU s; --deep about 100 CPU s more. Needs python3, java,
# javac (the pinned JDK 21), the CLI's install (kotlinc and kotlin-stdlib in its lib) and, for --deep, lake and lean/ with its library built.
set -u
deep=0
if [ "${1:-}" = --deep ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0; oks=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
ok() { echo "ok   $1"; oks=$((oks + 1)); }
export PYTHONDONTWRITEBYTECODE=1
for t in python3 java javac; do command -v "$t" > /dev/null || { echo "M6-T1d review: FAIL $t is not on PATH" >&2; exit 1; }; done
achates="$root/bin/achates"
ACHATES_NO_REBUILD="${ACHATES_NO_REBUILD:-}" "$achates" --version > /dev/null 2>&1 || { echo "M6-T1d review: FAIL bin/achates does not run" >&2; exit 1; }
lib="$root/frontend/cli/build/install/achates/lib"
one() { ls "$lib"/$1-[0-9]*.jar 2> /dev/null | head -1; }
STDLIB="$(one kotlin-stdlib)"
KCP="$(one kotlin-compiler-embeddable):$STDLIB:$(one kotlin-script-runtime):$(one kotlin-reflect):$(one kotlinx-coroutines-core-jvm):$(one annotations):$(one kotlin-daemon-embeddable):$(one kotlin-build-tools-api)"
[ -n "$STDLIB" ] && [ -n "$(one kotlin-compiler-embeddable)" ] && [ -n "$(one diff)" ] && [ -n "$(one jvmrun)" ] || { echo "M6-T1d review: FAIL the install's lib lacks kotlinc, kotlin-stdlib, diff or jvmrun" >&2; exit 1; }
jvm=(-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -Xshare:auto)

echo "== 1. the probes and the tools, compiled"
mkdir -p "$tmp/javac" "$tmp/kotlinc" "$tmp/cls" "$tmp/scratch"
javac --release 21 -g -nowarn -d "$tmp/javac" "$here/tools/probes/Flags1d.java" > "$tmp/javac.log" 2>&1 || { cat "$tmp/javac.log"; fail "javac compiles Flags1d.java"; }
java "${jvm[@]}" -cp "$KCP" org.jetbrains.kotlin.cli.jvm.K2JVMCompiler -jvm-target 21 -no-stdlib -no-reflect -nowarn -module-name fixture -cp "$STDLIB" \
  -d "$tmp/kotlinc" "$here/tools/probes/Kt1d.kt" > "$tmp/kotlinc.log" 2>&1 || { cat "$tmp/kotlinc.log"; fail "kotlinc compiles Kt1d.kt"; }
javac "${jvm[@]/#/-J}" --release 21 -nowarn -cp "$lib/*" -d "$tmp/cls" "$here/tools/Probe1d.java" "$here/tools/Pin1d.java" "$here/tools/Dump.java" "$here/tools/Wire1d.java" > "$tmp/javac2.log" 2>&1 \
  || { cat "$tmp/javac2.log"; echo "M6-T1d review: FAIL the tools do not compile" >&2; exit 1; }
ok "Flags1d.java (javac), Kt1d.kt (kotlinc) and the tools compile"

echo "== 2. the kotlinc document: extract, the flags of tools/flags.txt, validate-ir, check"
args=()
while IFS= read -r id; do case "$id" in ''|'#'*) continue ;; esac; args+=("--entry=$id"); done < "$here/tools/entries.txt"
"$achates" extract --compiler=kotlinc --classpath="$tmp/kotlinc:$STDLIB" "${args[@]}" --out="$tmp/kt1d.raw.json" > "$tmp/extract.log" 2>&1 || { cat "$tmp/extract.log"; fail "extract"; }
python3 "$here/tools/flags1d.py" "$tmp/kt1d.raw.json" "$here/tools/flags.txt" "$tmp/kt1d.ir.json" || fail "flags1d.py"
"$achates" validate-ir "$tmp/kt1d.ir.json" > "$tmp/valid.txt" 2>&1 && ok "the flagged kotlinc document is valid (V-FLAG-1)" \
  || { sed 's/^/   /' "$tmp/valid.txt" | head -5; fail "the flagged kotlinc document is valid (V-FLAG-1)"; }
"$achates" check --out="$tmp/kt1d.manifest.json" "$tmp/kt1d.ir.json" > "$tmp/check.txt" 2>&1 || { cat "$tmp/check.txt"; fail "achates check"; }
python3 - "$tmp/kt1d.manifest.json" > "$tmp/manifest.txt" <<'PY'
import json, sys
for e in json.load(open(sys.argv[1]))["methods"]:
    print(e["id"], e["status"], ",".join(e.get("writes", [])) or "-")
PY
if diff "$here/expected/manifest.txt" "$tmp/manifest.txt" > "$tmp/mdiff.txt"; then ok "every method of Kt1d.kt is ACCEPTED with the writes of expected/manifest.txt"
else sed 's/^/   /' "$tmp/mdiff.txt"; fail "the manifest of Kt1d.kt differs from expected/manifest.txt"; fi

echo "== 3. R11: the flag-free recipes on the branch (tools/Pin1d.java) equal main's (expected/r11.txt)"
java "${jvm[@]}" -cp "$lib/*:$tmp/javac:$tmp/cls" achates.cli.Pin1d > "$tmp/r11.txt" 2> "$tmp/r11.err" || { head -5 "$tmp/r11.err"; fail "Pin1d runs"; }
if diff "$here/expected/r11.txt" "$tmp/r11.txt" > "$tmp/r11.diff"; then ok "$(wc -l < "$tmp/r11.txt") flag-free recipes: lines, objects and wires byte for byte as main's"
else sed 's/^/   /' "$tmp/r11.diff" | head -20; fail "a flag-free recipe differs from main's (R11)"; fi

echo "== 4. tools/Probe1d.java, sections A to E"
java "${jvm[@]}" -cp "$lib/*:$tmp/javac:$tmp/cls" achates.cli.Probe1d "$tmp/scratch" "$tmp/javac" "$tmp/kt1d.ir.json" > "$tmp/probe.txt" 2> "$tmp/probe.err"; rc=$?
grep -v '^ok' "$tmp/probe.txt" | sed 's/^/   /'
if [ "$rc" = 0 ]; then ok "$(grep -c '^ok' "$tmp/probe.txt") checks of Probe1d"; else head -5 "$tmp/probe.err" | sed 's/^/   /'; fail "Probe1d (exit $rc): $(grep -c '^FAIL' "$tmp/probe.txt") failed"; fi

echo "== 5. achates jvm-run --ir --heap-check on tools/lines.tsv: expected/jvmrun.txt"
: > "$tmp/jvmrun.txt"
for m in $(grep -v '^#' "$here/tools/lines.tsv" | cut -f1 | awk '!seen[$0]++'); do
  wr="$(grep -v '^#' "$here/tools/lines.tsv" | awk -F'\t' -v m="$m" '$1 == m { print $2; exit }')"
  grep -v '^#' "$here/tools/lines.tsv" | awk -F'\t' -v m="$m" '$1 == m { print $3 }' > "$tmp/in.ndjson"
  wa=(); [ "$wr" != - ] && wa=(--writes="$wr")
  "$achates" jvm-run --heap-check --no-cache --ir="$tmp/kt1d.ir.json" --classpath="$tmp/kotlinc:$STDLIB" --method="$m" "${wa[@]}" --inputs="$tmp/in.ndjson" > "$tmp/jvm.out" 2> "$tmp/jvm.err"; rc=$?
  [ "$rc" = 0 ] || { echo "   $m: jvm-run exit $rc"; head -3 "$tmp/jvm.err" | sed 's/^/   /'; }
  sed "s|^|$m\t|" "$tmp/jvm.out" >> "$tmp/jvmrun.txt"
done
if diff "$here/expected/jvmrun.txt" "$tmp/jvmrun.txt" > "$tmp/jdiff.txt"; then ok "$(wc -l < "$tmp/jvmrun.txt") outcomes as derived from Kt1d.kt (a null root, a null marked field, the unsigned bits)"
else sed 's/^/   /' "$tmp/jdiff.txt" | head -20; fail "a jvm-run outcome differs from expected/jvmrun.txt"; fi

if [ "$deep" = 1 ]; then
  echo "== 6. --deep: the model against the JVM on tools/lines.tsv and on the harness's generated lines"
  command -v lake > /dev/null || { echo "M6-T1d review: FAIL lake is not on PATH" >&2; exit 1; }
  w="$tmp/model"; mkdir -p "$w"
  "$achates" lean --manifest="$tmp/kt1d.manifest.json" --out="$w/pkg" "$tmp/kt1d.ir.json" > "$w/lean.txt" 2>&1 || { cat "$w/lean.txt"; fail "achates lean"; }
  (cd "$w/pkg" && lake build < /dev/null > ../lake.txt 2>&1) || { tail -20 "$w/lake.txt"; fail "lake build"; }
  exe="$w/pkg/.lake/build/bin/main"
  for m in $(grep -v '^#' "$here/tools/lines.tsv" | cut -f1 | awk '!seen[$0]++'); do
    wr="$(grep -v '^#' "$here/tools/lines.tsv" | awk -F'\t' -v m="$m" '$1 == m { print $2; exit }')"
    grep -v '^#' "$here/tools/lines.tsv" | awk -F'\t' -v m="$m" '$1 == m { print $3 }' > "$w/in.ndjson"
    case "$m" in *'(Lreview/Cell;'*|*'#mk('*) ;; *) java "${jvm[@]}" -cp "$lib/*:$tmp/javac:$tmp/cls" achates.cli.Probe1d gen "$tmp/kt1d.ir.json" "$m" smoke 7 >> "$w/in.ndjson" 2> "$w/gen.err" || { head -3 "$w/gen.err"; fail "$m: Probe1d gen"; } ;; esac
    wa=(); [ "$wr" != - ] && wa=(--writes="$wr")
    "$achates" run --ir="$tmp/kt1d.ir.json" --lean-exe="$exe" --method="$m" --inputs="$w/in.ndjson" > "$w/model.out" 2> "$w/model.err" || { head -3 "$w/model.err" | sed 's/^/   /'; }
    "$achates" jvm-run --heap-check --no-cache --ir="$tmp/kt1d.ir.json" --classpath="$tmp/kotlinc:$STDLIB" --method="$m" "${wa[@]}" --inputs="$w/in.ndjson" > "$w/jvm.out" 2> "$w/jvm.err"; rc=$?
    if [ "$rc" = 0 ] && cmp -s "$w/model.out" "$w/jvm.out" && [ -s "$w/jvm.out" ]; then ok "$m: model = JVM on $(wc -l < "$w/in.ndjson") input(s), monitor quiet"
    else paste -d'\n' "$w/in.ndjson" "$w/model.out" "$w/jvm.out" | head -12 | sed 's/^/   /'; head -3 "$w/jvm.err" | sed 's/^/   /'; fail "$m: model against JVM (jvm-run exit $rc)"; fi
  done
fi

echo "M6-T1d review: $oks ok, $fails failed"
[ "$fails" = 0 ]
