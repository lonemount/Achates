#!/usr/bin/env bash
# Reviewer fixtures for M6-F1b (the test writer's 37 M6 files, triage's goldens and evidence results of their 44 builds under
# tests/fixtures/expected/{ir,manifest,lean,evidence}, and builder-trusted's repair of F1 in frontend/emit's Translator.java).
# Usage, from anywhere:
#   tests/fixtures/review/M6-F1b/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_runs).
#
# The property (docs/reviews/M6-F1b.md, round 1): each file's header (verdict, reasons, evidence kinds) is what the texts give
# for its class files under each compiler, every golden and evidence result says the same, each file holds the construct its
# row names, no existing golden or result moved; and a used narrow result of a JDK row is bound once to a fresh `bN` and then
# converted into its local (docs/naming.md, "Objects, calls and exceptions (M4)", "Calls" case 2, "The numbers of the
# temporaries"). A golden is checked against the text and the class file, not against the tool.
# Checked here:
#   1. tools/headers1b.py: the manifest, evidence and Lean goldens of the 44 builds against their headers by the format's own
#      rules (parts and the implicit entry of section 4, selectors resolved by javap, 3.2's reason comparison, 6.1's evidence
#      kinds, the promise's words, Funs.lean and Main.lean, ir_sha256), and 17 plants in memory.
#   2. tools/scan1b.py: every method record of the 21 builds of the 18 files that it covers derived again from
#      `javap -c -p -s -l` by section 7's steps 1, 2 and 4 and 7.1's closure (with 7.2's 43 admitted rows, 3.2.4's test and
#      L34's resolution of a platform callee), equal to the manifests' lifter reasons; and 41 plants.
#   3. tools/assumes1b.py: the `assumes` and `hazards` of the 621 accepted entries of the 44 builds derived from their IR
#      goldens by docs/promise/assumptions.md 4 and docs/ownership.md 8, equal to the manifests', order included; 10 plants.
#   4. probes/Probes1b.kt through the CLI in a scratch root (`fixtures build --root`, `fixtures lean`): the narrow-call lines of
#      its Funs.lean (tools/narrow1b.sh) against expected/probes1b.txt, read line by line against the text (README); 2 plants.
# Needs java and javap (the pinned JDK 21), python3, bin/achates and the CLI's install (its kotlin-stdlib jar for L34's
# resolution), and the class files of `achates fixtures build --out build/fixtures` (the gate's build; the script builds the
# files it judges when they are missing). One JVM at a time, -XX:ActiveProcessorCount=1. About 30 CPU s.
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0
ok() { echo "ok   $1"; }
fail() { echo "FAIL $1"; fails=$((fails + 1)); }

for t in java javap python3; do
  command -v "$t" > /dev/null || { echo "M6-F1b review: FAIL $t is not on PATH" >&2; exit 1; }
done
achates="$root/bin/achates"
[ -x "$achates" ] || { echo "M6-F1b review: FAIL $achates is missing" >&2; exit 1; }
"$achates" --version > /dev/null || { echo "M6-F1b review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1   # --version above built it when stale; nothing below may start Gradle beside the gate
export JAVA_OPTS="-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData${JAVA_OPTS:+ $JAVA_OPTS}"

mapfile -t files < "$here/expected/files.txt"
mapfile -t derived < "$here/expected/derived.txt"
missing=()
for f in "${files[@]}"; do
  [ -f "$root/$f" ] || { fail "$f is gone (update expected/files.txt)"; continue; }
  rel="${f#tests/fixtures/}"; stem="${rel%.*}"
  for c in $(sed -n 's|^// compilers: ||p' "$root/$f" | tr ',' ' '); do
    [ -d "$root/build/fixtures/$c/$stem" ] || { missing+=("$root/$f"); break; }
  done
done
if [ "${#missing[@]}" -gt 0 ]; then
  "$achates" fixtures build --out "$root/build/fixtures" "${missing[@]}" > "$tmp/build.txt" 2>&1 || { tail -5 "$tmp/build.txt"; fail "achates fixtures build of ${#missing[@]} fixture(s)"; }
fi

echo "== 1. the manifest, evidence and Lean goldens of the 44 builds against their headers, and the plants"
( cd "$root" && python3 "$here/tools/headers1b.py" "$root" --built "$root/build/fixtures" --plant "${files[@]}" ) > "$tmp/headers.txt" 2>&1; rc=$?
grep '^FAIL \|^Traceback' "$tmp/headers.txt" | cut -c1-300
if [ "$rc" = 0 ] && grep -q '^ok   the manifest, evidence and Lean goldens of 44 builds against their headers: 684 judged methods$' "$tmp/headers.txt" \
   && [ "$(grep -c '^ok   plant caught' "$tmp/headers.txt")" = 17 ]; then ok "$(grep '^ok   the manifest' "$tmp/headers.txt" | sed 's/^ok   //'), 17 plants caught"
else fail "the manifest, evidence and Lean goldens against the headers (exit $rc)"; fi

echo "== 2. the method records of the 18 covered files derived from the class files and the text"
python3 "$here/tools/scan1b.py" "$root" --built "$root/build/fixtures" --plant "${derived[@]}" > "$tmp/scan.txt" 2>&1; rc=$?
grep '^FAIL \|^Traceback' "$tmp/scan.txt" | cut -c1-300
if [ "$rc" = 0 ] && grep -q "^ok   21 builds: 377 method records derived from the class files and the text equal the manifests' (0 accepted records pinned)$" "$tmp/scan.txt" \
   && [ "$(grep -c '^ok   plant caught' "$tmp/scan.txt")" = 41 ]; then ok "21 builds: 377 method records derived from the class files equal the manifests', 41 plants caught"
else fail "the records derived from the class files (exit $rc)"; fi

echo "== 3. assumes and hazards of every accepted entry derived from the IR goldens"
python3 "$here/tools/assumes1b.py" "$root" --plant "${files[@]}" > "$tmp/assumes.txt" 2>&1; rc=$?
grep '^FAIL \|^Traceback' "$tmp/assumes.txt" | cut -c1-300
if [ "$rc" = 0 ] && grep -q "^ok   44 builds: assumes and hazards of 621 accepted entries derived from the IR goldens equal the manifests'$" "$tmp/assumes.txt" \
   && [ "$(grep -c '^ok   plant caught' "$tmp/assumes.txt")" = 10 ]; then ok "$(grep '^ok   44 builds' "$tmp/assumes.txt" | sed 's/^ok   //'), 10 plants caught"
else fail "assumes and hazards against the IR goldens (exit $rc)"; fi

echo "== 4. probes/Probes1b.kt through the CLI in a scratch root: F1's fresh bN"
sr="$tmp/root"
mkdir -p "$sr/tests/fixtures/kotlin/tricky" "$sr/lean"
cp "$root/versions.toml" "$sr/" && cp "$root/lean/lean-toolchain" "$sr/lean/"
printf '# STATUS\n\n**Milestone:** M6\n' > "$sr/STATUS.md"
{ printf '// achates-fixture\n// source: tricky-source\n// feature: Probes1b\n// compilers: kotlinc\n// milestone: M6\n// verdict: ACCEPT\n// evidence: diff+monitor\n// covers: tricky:unsigned-conv\n\n'
  cat "$here/probes/Probes1b.kt"; } > "$sr/tests/fixtures/kotlin/tricky/Probes1b.kt"
funs="$sr/lean-out/kotlinc/kotlin/tricky/Probes1b/Funs.lean"
if ! "$achates" fixtures build --root "$sr" --out "$sr/out" > "$tmp/pbuild.txt" 2>&1; then tail -3 "$tmp/pbuild.txt"; fail "the probe does not build"
elif ! grep -q '8 judged method(s)' "$tmp/pbuild.txt"; then tail -3 "$tmp/pbuild.txt"; fail "the probe has not 8 judged methods"
elif ! "$achates" fixtures lean --root "$sr" --built "$sr/out" --lean-dir "$root/lean" --out "$sr/lean-out" > "$tmp/plean.txt" 2>&1 || [ ! -f "$funs" ]; then
  tail -3 "$tmp/plean.txt"; fail "achates fixtures lean on the probe"
else
  bash "$here/tools/narrow1b.sh" "$funs" > "$tmp/narrow.txt"
  if diff "$here/expected/probes1b.txt" "$tmp/narrow.txt" > "$tmp/narrow.diff"; then
    ok "the probe's narrow-call lines as pinned: b2 past a parameter or a local b1, b3 past b1 and b2, one counter with a Boolean document call, the loop's b1 before the method's b2, let _ for a dropped result"
  else sed 's/^/     /' "$tmp/narrow.diff" | head -20; fail "the probe's narrow-call lines differ from expected/probes1b.txt"; fi
  # plants: the form before F1's repair (the result converted in place), and a binder that takes a parameter's spelling
  sed 's/^  let b2 ← _root_\.Jdk\.Kotlin\.ubyteConstructor (_root_\.Java\.toByte x_1)/  let t1 ← _root_.Jdk.Kotlin.ubyteConstructor (_root_.Java.toByte x_1)/; s/^  let t1 := _root_\.Java\.ofByte b2  -- line 20/  let t1 := _root_.Java.ofByte t1  -- line 20/' "$funs" > "$tmp/plant1.lean"
  sed '/^def tricky\.Probes1bKt\.clashParam /,/^-- /s/b2/b1/' "$funs" > "$tmp/plant2.lean"
  for k in 1 2; do
    if cmp -s "$funs" "$tmp/plant$k.lean"; then fail "probe plant $k changed nothing"
    elif bash "$here/tools/narrow1b.sh" "$tmp/plant$k.lean" | diff -q "$here/expected/probes1b.txt" - > /dev/null; then fail "probe plant $k not caught"
    else ok "probe plant $k caught"; fi
  done
fi

if [ "$fails" = 0 ]; then echo "M6-F1b review fixtures: all ok"; exit 0; fi
echo "M6-F1b review fixtures: $fails FAILED"; exit 1
