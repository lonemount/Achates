#!/usr/bin/env bash
# Reviewer fixtures for M6-F4 (the test writer's twelve Kotlin near-miss files, part 1, and the triage step's goldens of the eleven
# group-none ones under tests/fixtures/expected/{ir,manifest,lean,evidence}). Usage, from anywhere:
#   tests/fixtures/review/M6-F4/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_runs).
#
# The property (docs/reviews/M6-F4.md): for each of the eleven group-none files, the header's verdicts, reasons and evidence kinds are
# what the texts give for its class files (docs/ir-spec.md section 7 with 7.1 and 7.2, L19, L29, L31 to L35, L38, 2.6;
# docs/ownership.md sections 3 to 8; docs/fixture-format.md 2 to 4, 6.1, 6.2, 8, 12.1); every golden (IR, manifest, Lean) and the
# evidence result say the same; OwnKtLateinitIs (group N) waited with no golden until M6-T1c's activation, and from it on waits for
# nothing and has every golden (the reviewer's step after M6-T1c's dry run); and the catalog keeps every row it had, with one row
# for each new file. A golden is checked against the text and the class file, not against the tool.
# Checked here:
#   1. tools/headers7.py: the manifest, evidence and Lean goldens of the 11 builds against their headers by the format's own rules
#      (parts, selectors and witnesses resolved by javap, 3.2's reason comparison, 6.1's evidence kinds and 6.2's details, the
#      promise's assumes words, Funs.lean's comment and definitions, Main.lean's registry, Consts.lean and the IR's constants against
#      <clinit>, ir_sha256), and 26 plants in memory.
#   2. tools/scan7.py: every method record of the 11 documents derived again from `javap -c -p -s -l` by section 7's steps 1, 2
#      and 4, 7.1's closure and M*, 7.2's E1/E2, L19, L29, L31 to L35 and L38, then the checker's S* over the own reasons pinned in
#      expected/checker.tsv: status and reasons (code, detail, at, line) equal to the manifest's and the IR's; the 28 accepted
#      records equal to expected/records.tsv (hand-derived reads, writes, returns, callees, externals, assumes); 90 plants (91 before
#      M6-T4c: KS4 leaves `viaNothing` one reason, so the swap of two reasons no longer applies to OwnKtNothing).
#   3. tools/catalog7.py: the 12 rows of CATALOG.md section 3.15 (M6, K, the group, the rules = the covers), the 13 rows of
#      section 3.14 (M3-F1), which the branch dropped (finding F1, round 1), no waiting line in STATUS.md for any of the twelve
#      (OwnKtLateinitIs since M6-T1c's activation), the goldens of the twelve; 15 plants (among them OwnKtLateinitIs's line back
#      and its goldens gone: the state before the activation).
#   4. probes/Probes7.kt through the CLI in a scratch root (fixtures build --root, extract --closure, check), pinned in
#      expected/probes.txt and derived again by scan7.py: the claims beside the headers (a delegate with two implementers is
#      UNRESOLVED_DISPATCH; a.copyOf() is accepted with the admitted row; a non-zero `private var` initializer makes the reads of the
#      `val` beside it CLINIT_SIDE_EFFECT; check(c) { m } is refused as require is; the property-initializer form of Early).
#   --deep adds 5. the goldens of the 11 builds regenerated with no cache (fixtures golden --no-cache) and 6. achates evidence on
#      them with an empty cache, the deep profile and seed 7, every result equal to the committed one.
# Needs java and javap (the pinned JDK 21), python3, bin/achates and the CLI's install (its kotlin-stdlib jar resolves platform
# calls), and the class files of `achates fixtures build --out build/fixtures` (the gate's build; the script builds the files it
# judges when they are missing). One JVM at a time, -XX:ActiveProcessorCount=1.
set -u
deep=0
if [ "${1:-}" = --deep ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd -P)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
fails=0
ok() { echo "ok   $1"; }
fail() { echo "FAIL $1"; fails=$((fails + 1)); }

for t in java javap python3; do
  command -v "$t" > /dev/null || { echo "M6-F4 review: FAIL $t is not on PATH" >&2; exit 1; }
done
achates="$root/bin/achates"
[ -x "$achates" ] || { echo "M6-F4 review: FAIL $achates is missing" >&2; exit 1; }
"$achates" --version > /dev/null || { echo "M6-F4 review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1   # --version above built it when stale; nothing below may start Gradle beside the gate
export JAVA_OPTS="-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData${JAVA_OPTS:+ $JAVA_OPTS}"
stdlib="$(ls "$root"/frontend/cli/build/install/achates/lib/kotlin-stdlib-[0-9]*.jar 2> /dev/null | head -1)"
[ -n "$stdlib" ] || { echo "M6-F4 review: FAIL the CLI's install has no kotlin-stdlib jar" >&2; exit 1; }

# The eleven group-none files of M6-F4's part 1 (tests/fixtures/CATALOG.md, section 3.15); OwnKtLateinitIs waits (group N).
judged=()
for s in OwnKtRequire OwnKtStdlibCall OwnKtEqualsOp OwnKtLocalFun OwnKtSpread OwnKtPair OwnKtTopLevelVar OwnKtInner OwnKtInitOrder \
         OwnKtNothing OwnKtDelegation; do judged+=("tests/fixtures/kotlin/ownership/$s.kt"); done
missing=()
for f in "${judged[@]}"; do
  [ -f "$root/$f" ] || { fail "$f is gone (update the list of this set)"; continue; }
  rel="${f#tests/fixtures/}"; stem="${rel%.*}"
  [ -d "$root/build/fixtures/kotlinc/$stem" ] || missing+=("$root/$f")
done
if [ "${#missing[@]}" -gt 0 ]; then
  "$achates" fixtures build --out "$root/build/fixtures" "${missing[@]}" > "$tmp/build.txt" 2>&1 || { tail -5 "$tmp/build.txt"; fail "achates fixtures build of ${#missing[@]} fixture(s)"; }
fi

echo "== 1. the manifest, evidence and Lean goldens against the headers, and the plants"
( cd "$root" && python3 "$here/tools/headers7.py" "$root" --built "$root/build/fixtures" --plant "${judged[@]}" ) > "$tmp/headers.txt" 2>&1; rc=$?
grep '^FAIL ' "$tmp/headers.txt" | cut -c1-300
if [ "$rc" = 0 ] && grep -q '^ok   the manifest, evidence and Lean goldens of 11 builds against their headers: 43 judged methods$' "$tmp/headers.txt" \
   && [ "$(grep -c '^ok   plant caught' "$tmp/headers.txt")" = 26 ]; then ok "$(grep '^ok   the manifest' "$tmp/headers.txt" | sed 's/^ok   //'), 26 plants caught"
else fail "the manifest, evidence and Lean goldens against the headers (exit $rc)"; fi

echo "== 2. every method record of the 11 documents derived from the class files and the texts; the accepted records pinned"
python3 "$here/tools/scan7.py" "$root" --built "$root/build/fixtures" --stdlib "$stdlib" --checker "$here/expected/checker.tsv" \
  --records "$here/expected/records.tsv" --plant "${judged[@]}" > "$tmp/scan.txt" 2>&1; rc=$?
grep '^FAIL ' "$tmp/scan.txt" | cut -c1-300
if [ "$rc" = 0 ] && grep -q "^ok   11 builds: 54 method records derived from the class files and the texts equal the manifests' and the IR's (28 accepted records pinned, 3 checker pins)$" "$tmp/scan.txt" \
   && grep -q '^ok   90 plants caught$' "$tmp/scan.txt"; then ok "$(grep '^ok   11 builds' "$tmp/scan.txt" | sed 's/^ok   //'), 90 plants caught"
else fail "the records derived from the class files (exit $rc)"; fi

echo "== 3. the catalog rows (3.15 and 3.14), the waiting lines and which files have goldens"
python3 "$here/tools/catalog7.py" "$root" --plant > "$tmp/catalog.txt" 2>&1; rc=$?
grep '^FAIL ' "$tmp/catalog.txt" | cut -c1-300
if [ "$rc" = 0 ] && grep -q '^ok   12 catalog rows of section 3.15, the 13 rows of section 3.14, no waiting line and the goldens of the twelve agree with the plan$' "$tmp/catalog.txt" \
   && [ "$(grep -c '^ok   plant caught' "$tmp/catalog.txt")" = 15 ]; then ok "$(grep '^ok   12 catalog' "$tmp/catalog.txt" | sed 's/^ok   //'), 15 plants caught"
else fail "the catalog rows, the waiting lines and the goldens (exit $rc)"; fi

echo "== 4. probes/Probes7.kt through the CLI in a scratch root"
sr="$tmp/root"
mkdir -p "$sr/tests/fixtures/kotlin/ownership" "$sr/lean"
cp "$root/versions.toml" "$sr/" && cp "$root/lean/lean-toolchain" "$sr/lean/"
printf '# STATUS\n\n**Milestone:** M6\n' > "$sr/STATUS.md"
{ printf '// achates-fixture\n// source: ownership-rule\n// feature: Probes7\n// compilers: kotlinc\n// milestone: M6\n// verdict: REJECT\n// reason: UNKNOWN_EXTERNAL\n// evidence: none\n// covers: rule:callee-models\n\n'
  cat "$here/probes/Probes7.kt"; } > "$sr/tests/fixtures/kotlin/ownership/Probes7.kt"
pcls="$sr/out/kotlinc/kotlin/ownership/Probes7"
if ! "$achates" fixtures build --root "$sr" --out "$sr/out" > "$tmp/pbuild.txt" 2>&1; then tail -3 "$tmp/pbuild.txt"; fail "the probe does not build"
else
  entries=()
  for m in 'Probes7Kt#readView2(Lownership/View2;I)I' 'Probes7Kt#copied([I)[I' 'Probes7Kt#capped2(I)I' 'Probes7Kt#peek2()I' \
           'Probes7Kt#checkMsg(I)I' 'Early2#<init>()V'; do entries+=("--entry=ownership.$m"); done
  if ! "$achates" extract --closure --classpath "$pcls" --compiler kotlinc --out "$sr/doc.json" "${entries[@]}" > "$tmp/pextract.txt" 2>&1; then
    tail -3 "$tmp/pextract.txt"; fail "achates extract on the probe"
  elif ! "$achates" check --out "$sr/man.json" "$sr/doc.json" > "$tmp/pcheck.txt" 2>&1; then
    tail -3 "$tmp/pcheck.txt"; fail "achates check on the probe"
  else
    python3 "$here/tools/scan7.py" "$root" --stdlib "$stdlib" --probe "$sr/man.json" "$pcls" "$here/expected/probes.txt" > "$tmp/probe.txt" 2>&1; rc=$?
    grep '^FAIL ' "$tmp/probe.txt" | cut -c1-400
    if [ "$rc" = 0 ] && grep -q '^ok   14 probe methods as pinned$' "$tmp/probe.txt"; then ok "the probe's 14 lines as pinned: UNRESOLVED_DISPATCH for a delegate with two implementers, copyOf() accepted, CLINIT_SIDE_EFFECT beside a non-zero var, check { } refused, Early2 NULLABLE_FIELD"
    else fail "the probe against expected/probes.txt (exit $rc)"; fi
  fi
fi

if [ "$deep" = 1 ]; then
  echo "== 5. (--deep) the goldens of the 11 builds regenerated with no cache"
  ( cd "$root" && "$achates" fixtures golden --no-cache "${judged[@]}" ) > "$tmp/golden.txt" 2>&1; rc=$?
  tail -3 "$tmp/golden.txt" | sed 's/^/     /'
  # 83 = the seven modules of each of the 11 packages (77: the five, and Ir.lean and Tv.lean since M12-T4, 1c894e1e0, "activate seven-module
  # packages"; the pin read 61 = 55 + 6 before, counted again from tests/fixtures/expected/lean at M12-S4) and the JdkExternal_Template.lean
  # of the six that call an unknown platform method
  # (62 before M6-T4c: KS4 models kotlin.KotlinNothingValueException's ()V constructor, the one entry of OwnKtNothing's template)
  if [ "$rc" = 0 ] && grep -q '^golden IR: 11 document(s), 11 equal' "$tmp/golden.txt" && grep -q '^golden manifests: 11 manifest(s), 11 equal' "$tmp/golden.txt" \
     && grep -q '^golden Lean: 83 module(s) in 11 package(s), 83 equal' "$tmp/golden.txt" && ! grep -q ' differ' "$tmp/golden.txt"; then ok "11 IR documents, 11 manifests and 83 Lean modules equal with no cache"
  else fail "fixtures golden --no-cache (exit $rc)"; fi
  echo "== 6. (--deep) achates evidence on the 11 files, an empty cache, the deep profile, seed 7"
  mkdir -p "$tmp/cache"
  ( cd "$root" && ACHATES_CACHE="$tmp/cache" "$achates" evidence --cache "$tmp/cache" --profile deep --seed 7 "${judged[@]}" ) > "$tmp/evidence.txt" 2>&1; rc=$?
  grep -v '^Build completed' "$tmp/evidence.txt" | tail -2 | sed 's/^/     /'
  if [ "$rc" = 0 ] && grep -q '^evidence: 43 method(s) judged, 43 pass, 0 pending, 0 fail' "$tmp/evidence.txt" \
     && grep -q '^evidence results: 11 equal to tests/fixtures/expected/evidence, 0 differ' "$tmp/evidence.txt"; then ok "43 methods pass, 11 results equal, with an empty cache and the deep profile"
  else fail "achates evidence with an empty cache and the deep profile (exit $rc)"; fi
fi

if [ "$fails" = 0 ]; then echo "M6-F4 review fixtures: all ok"; exit 0; fi
echo "M6-F4 review fixtures: $fails FAILED"; exit 1
