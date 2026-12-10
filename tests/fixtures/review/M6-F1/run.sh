#!/usr/bin/env bash
# Reviewer fixtures for M6-F1 (the test writer's part-1 files and the triage step's goldens of the six group-none files, seven
# builds, under tests/fixtures/expected/{ir,manifest,lean,evidence}). Usage, from anywhere:
#   tests/fixtures/review/M6-F1/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_runs).
#
# The property (docs/reviews/M6-F1.md): for each of the seven files and each compiler of its header, the header's verdict,
# reasons and evidence kinds are what the texts give for its class files (docs/ir-spec.md section 7 with 7.1, L19, L21, L29,
# L31 to L34, 2.6; docs/ownership.md sections 4 to 6; docs/fixture-format.md 2 to 4, 6.1, 6.2, 8, 12.1), every golden
# (IR, manifest, Lean) and the evidence result say the same, and a group-none file is judged; KtBangBang (group N) waited with no
# golden until M6-T1c's activation, and from it on waits for nothing and has every golden (the reviewer's step after M6-T1c's dry
# run). A golden is checked against the text and the class file, not against the tool.
# Checked here:
#   1. tools/headers6.py: the manifest, evidence and Lean goldens of the 7 builds against their headers by the format's own rules
#      (parts, selectors resolved by javap, 3.2's reason comparison, 6.1's evidence kinds, the promise's assumes words, Funs.lean's
#      definitions and Main.lean's registry, the manifest's ir_sha256 against the IR golden), and 15 plants in memory.
#   2. tools/scan6.py: every method record of the 7 documents derived again from `javap -c -p -s -l` by section 7's steps 1, 2
#      and 4 and 7.1's closure (ids, status, each reason's code, detail, offset and line in V-RSN-2's order), the 20 accepted
#      records against expected/records.tsv (hand-derived reads, writes, returns, callees, assumes), the call order of the
#      named-argument methods in the IR and Lean goldens against expected/calls.txt, and 34 plants.
#   3. tools/facts6.py: the class files of the 8 builds (KtBangBang's too) read with javap against the facts the headers and
#      prose rest on (temporaries and call order; inlined lambdas with their nop and no lambda object; dup; checkNotNull and no
#      checkNotNullParameter; the template shapes; the continuation descriptors; typeSwitch, requireNonNull, MatchException).
#   4. tools/catalog6.py: the 7 catalog rows (M6, written, group), STATUS.md's waiting lines (none of the 7 waits, KtBangBang
#      since M6-T1c's activation), the IR, manifest, evidence and Lean goldens of every compiler of the 7 headers, and the covers
#      tokens in plan/coverage.toml's [M6] tables; 13 plants (among them KtBangBang's line back and its goldens gone: the state
#      before the activation).
#   5. probes/Probes6.kt through the CLI in a scratch root (fixtures build --root, extract --closure, check): the claims beside the
#      files, pinned in expected/probes.txt: a scope function that returns its parameter is ALIAS_RETURN (apply, let, run); a
#      suspend function with no suspension point has UnsupCoroutine's three reasons and one that suspends is refused with its two
#      UNSUPPORTED_TYPE; a one-part Long template is String.valueOf(J) with no invokedynamic; a constant template folds away.
#   --deep adds 6. the goldens of the 7 builds regenerated with no cache (fixtures golden --no-cache) and 7. achates evidence on
#      the six group-none files with an empty cache, the deep profile and seed 7, every result equal to the committed one.
# Needs java and javap (the pinned JDK 21), python3, bin/achates and the CLI's install, and the class files of
# `achates fixtures build --out build/fixtures` (the gate's build; the script builds the files it judges when they are missing).
# One JVM at a time, -XX:ActiveProcessorCount=1. About 12 CPU s.
set -u
deep=0
if [ "${1:-}" = --deep ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0
ok() { echo "ok   $1"; }
fail() { echo "FAIL $1"; fails=$((fails + 1)); }

for t in java javap python3; do
  command -v "$t" > /dev/null || { echo "M6-F1 review: FAIL $t is not on PATH" >&2; exit 1; }
done
achates="$root/bin/achates"
[ -x "$achates" ] || { echo "M6-F1 review: FAIL $achates is missing" >&2; exit 1; }
"$achates" --version > /dev/null || { echo "M6-F1 review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1   # --version above built it when stale; nothing below may start Gradle beside the gate
export JAVA_OPTS="-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData${JAVA_OPTS:+ $JAVA_OPTS}"

# The seven files of M6-F1's part 1 (tests/fixtures/CATALOG.md, "Notes on the M6-F1 files"); the six judged ones first.
judged=(
  tests/fixtures/kotlin/tricky/KtLetApplyAlso.kt
  tests/fixtures/kotlin/tricky/KtNamedArgs.kt
  tests/fixtures/kotlin/spec/UnsupCoroutine.kt
  tests/fixtures/kotlin/spec/UnsupKotlinLambda.kt
  tests/fixtures/kotlin/spec/UnsupKotlinStringTemplate.kt
  tests/fixtures/java/spec/UnsupSwitchPattern.java
)
fixtures=("${judged[@]}" tests/fixtures/kotlin/tricky/KtBangBang.kt)
missing=()
for f in "${fixtures[@]}"; do
  [ -f "$root/$f" ] || { fail "$f is gone (update the list of this set)"; continue; }
  rel="${f#tests/fixtures/}"; stem="${rel%.*}"
  for c in $(sed -n 's|^// compilers: ||p' "$root/$f" | tr ',' ' '); do
    [ -d "$root/build/fixtures/$c/$stem" ] || { missing+=("$root/$f"); break; }
  done
done
if [ "${#missing[@]}" -gt 0 ]; then
  "$achates" fixtures build --with-waiting --out "$root/build/fixtures" "${missing[@]}" > "$tmp/build.txt" 2>&1 || { tail -5 "$tmp/build.txt"; fail "achates fixtures build of ${#missing[@]} fixture(s)"; }
fi

echo "== 1. the manifest, evidence and Lean goldens against the headers, and the plants"
( cd "$root" && python3 "$here/tools/headers6.py" "$root" --built "$root/build/fixtures" --plant "${judged[@]}" ) > "$tmp/headers.txt" 2>&1; rc=$?
grep '^FAIL ' "$tmp/headers.txt" | cut -c1-300
if [ "$rc" = 0 ] && grep -q '^ok   the manifest, evidence and Lean goldens of 7 builds against their headers: 30 judged methods$' "$tmp/headers.txt" \
   && [ "$(grep -c '^ok   plant caught' "$tmp/headers.txt")" = 15 ]; then ok "$(grep '^ok   the manifest' "$tmp/headers.txt" | sed 's/^ok   //'), 15 plants caught"
else fail "the manifest, evidence and Lean goldens against the headers (exit $rc)"; fi

echo "== 2. every method record of the 7 documents derived from the class files and the text; the accepted records and the call order pinned"
python3 "$here/tools/scan6.py" "$root" --built "$root/build/fixtures" --records "$here/expected/records.tsv" --calls "$here/expected/calls.txt" --plant "${judged[@]}" > "$tmp/scan.txt" 2>&1; rc=$?
grep '^FAIL ' "$tmp/scan.txt" | cut -c1-300
if [ "$rc" = 0 ] && grep -q "^ok   7 builds: 32 method records derived from the class files and the text equal the manifests' (20 accepted records pinned)$" "$tmp/scan.txt" \
   && [ "$(grep -c '^ok   plant caught' "$tmp/scan.txt")" = 34 ]; then ok "$(grep '^ok   7 builds' "$tmp/scan.txt" | sed 's/^ok   //'), 34 plants caught"
else fail "the records derived from the class files (exit $rc)"; fi

echo "== 3. the class files of the 8 builds against the facts the headers rest on (javap)"
python3 "$here/tools/facts6.py" "$root" --built "$root/build/fixtures" > "$tmp/facts.txt" 2>&1; rc=$?
grep '^FAIL ' "$tmp/facts.txt" | cut -c1-300
if [ "$rc" = 0 ] && grep -q '^ok   the class files of the 8 builds hold the facts the headers rest on: 75 checks$' "$tmp/facts.txt"; then ok "$(sed 's/^ok   //' "$tmp/facts.txt")"
else fail "the class files against the facts (exit $rc)"; fi

echo "== 4. the catalog rows, the waiting lines and the covers tokens"
python3 "$here/tools/catalog6.py" "$root" --plant > "$tmp/catalog.txt" 2>&1; rc=$?
grep '^FAIL ' "$tmp/catalog.txt" | cut -c1-300
if [ "$rc" = 0 ] && grep -q '^ok   7 catalog rows, waiting lines, goldens and covers tokens agree with the headers and the groups$' "$tmp/catalog.txt" \
   && [ "$(grep -c '^ok   plant caught' "$tmp/catalog.txt")" = 13 ]; then ok "$(grep '^ok   7 catalog' "$tmp/catalog.txt" | sed 's/^ok   //'), 13 plants caught"
else fail "the catalog rows, waiting lines, goldens and covers tokens (exit $rc)"; fi

echo "== 5. probes/Probes6.kt through the CLI in a scratch root"
sr="$tmp/root"
mkdir -p "$sr/tests/fixtures/kotlin/tricky" "$sr/lean"
cp "$root/versions.toml" "$sr/" && cp "$root/lean/lean-toolchain" "$sr/lean/"
printf '# STATUS\n\n**Milestone:** M6\n' > "$sr/STATUS.md"
{ printf '// achates-fixture\n// source: tricky-source\n// feature: Probes6\n// compilers: kotlinc\n// milestone: M6\n// verdict: ACCEPT\n// evidence: diff+monitor\n// covers: tricky:let-apply-also\n\n'
  cat "$here/probes/Probes6.kt"; } > "$sr/tests/fixtures/kotlin/tricky/Probes6.kt"
if ! "$achates" fixtures build --root "$sr" --out "$sr/out" > "$tmp/pbuild.txt" 2>&1; then tail -3 "$tmp/pbuild.txt"; fail "the probe does not build"
else
  entries=()
  for m in 'applyParam([I)[I' 'letParam([I)[I' 'runReturnsParam([I)[I' 'alsoParamIndex([II)I' 'leaf(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;' \
           'twice(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;' 'constTemplate()I' 'longOnlyPart(J)I'; do entries+=("--entry=tricky.Probes6Kt#$m"); done
  if ! "$achates" extract --closure --classpath "$sr/out/kotlinc/kotlin/tricky/Probes6" --compiler kotlinc --out "$sr/doc.json" "${entries[@]}" > "$tmp/pextract.txt" 2>&1; then
    tail -3 "$tmp/pextract.txt"; fail "achates extract on the probe"
  elif ! "$achates" check --out "$sr/man.json" "$sr/doc.json" > "$tmp/pcheck.txt" 2>&1; then
    tail -3 "$tmp/pcheck.txt"; fail "achates check on the probe"
  else
    python3 "$here/tools/scan6.py" "$root" --probe "$sr/man.json" "$sr/out/kotlinc/kotlin/tricky/Probes6" "$here/expected/probes.txt" > "$tmp/probe.txt" 2>&1; rc=$?
    grep '^FAIL \|^     ' "$tmp/probe.txt" | cut -c1-400
    if [ "$rc" = 0 ] && grep -q '^ok   8 probe methods as pinned$' "$tmp/probe.txt"; then ok "the probe's 8 methods as pinned: ALIAS_RETURN for apply/let/run of a parameter, the suspend shapes, the Long one-part template, the folded constant template"
    else fail "the probe against expected/probes.txt (exit $rc)"; fi
  fi
fi

if [ "$deep" = 1 ]; then
  echo "== 6. (--deep) the goldens of the 7 builds regenerated with no cache"
  # 40 = the five modules of each of the 7 packages (35) and the JdkExternal_Template.lean of the five refused packages.
  ( cd "$root" && "$achates" fixtures golden --no-cache "${judged[@]}" ) > "$tmp/golden.txt" 2>&1; rc=$?
  tail -3 "$tmp/golden.txt" | sed 's/^/     /'
  if [ "$rc" = 0 ] && grep -q '^golden IR: 7 document(s), 7 equal' "$tmp/golden.txt" && grep -q '^golden manifests: 7 manifest(s), 7 equal' "$tmp/golden.txt" \
     && grep -q '^golden Lean: [0-9]* module(s) in 7 package(s), [0-9]* equal' "$tmp/golden.txt" && ! grep -q ' differ' "$tmp/golden.txt"; then ok "7 IR documents, 7 manifests and the Lean packages equal with no cache"
  else fail "fixtures golden --no-cache (exit $rc)"; fi
  echo "== 7. (--deep) achates evidence on the six files, an empty cache, the deep profile, seed 7"
  mkdir -p "$tmp/cache"
  ( cd "$root" && "$achates" evidence --cache "$tmp/cache" --profile deep --seed 7 "${judged[@]}" ) > "$tmp/evidence.txt" 2>&1; rc=$?
  tail -2 "$tmp/evidence.txt" | sed 's/^/     /'
  if [ "$rc" = 0 ] && grep -q '^evidence: 30 method(s) judged, 30 pass, 0 pending, 0 fail' "$tmp/evidence.txt" \
     && grep -q '^evidence results: 7 equal to tests/fixtures/expected/evidence, 0 differ' "$tmp/evidence.txt"; then ok "30 methods pass, 7 results equal, with an empty cache and the deep profile"
  else fail "achates evidence with an empty cache and the deep profile (exit $rc)"; fi
fi

if [ "$fails" = 0 ]; then echo "M6-F1 review fixtures: all ok"; exit 0; fi
echo "M6-F1 review fixtures: $fails FAILED"; exit 1
