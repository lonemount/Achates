#!/usr/bin/env bash
# Reviewer fixtures for M6-F2 (the test writer's Kotlin ownership pairs, and the triage step's goldens of the seven group-none files
# under tests/fixtures/expected/{ir,manifest,lean,evidence}). Usage, from anywhere:
#   tests/fixtures/review/M6-F2/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_runs).
#
# The property (docs/reviews/M6-F2.md): for each of the seven group-none files (OwnKtCtorPropParam, OwnKtGetterArray and
# OwnKtVarProperty in Java and Kotlin, and the Kotlin OwnExnThrowNonFresh), the header's verdicts, reasons and evidence kinds are
# what the texts give for its class files under every compiler of the header (docs/ir-spec.md sections 2, 6 and 7; docs/ownership.md
# sections 3 to 8; docs/naming.md; docs/fixture-format.md 2 to 4, 6.1, 6.2, 8, 12.1); every golden (IR, manifest, Lean) and the
# evidence result say the same; each Kotlin file and its Java twin say the same; the 10 files of group D and the 12 of group N, which
# M6-T3b's and M6-T1c's activations took out of waiting, have no waiting line and every golden (the reviewer's steps after
# M6-T3b's dry run, its mismatch 4, and after M6-T1c's); and the catalog keeps every row it had, with a row for each new stem. A
# golden is checked against the text and the class file, not against the tool.
# Checked here:
#   1. tools/headers8.py: the manifest, evidence and Lean goldens of the 10 builds against their headers by the format's own rules
#      (parts, selectors and witnesses resolved by javap, 3.2's reason comparison, 6.1's evidence kinds and 6.2's details, Funs.lean's
#      comment, Main.lean's registry, Consts.lean, ir_sha256), and 31 plants in memory.
#   2. tools/scan8.py: every method record of the 10 documents derived again from `javap -c -p -s -l` by section 7's steps, 7.1's
#      closure and M*, then the checker's S* over the own reasons pinned in expected/checker.tsv: status and reasons (code, detail,
#      at, line) equal to the manifest's and the IR's; 40 plants.
#   3. tools/ir8.py: the 12 lifted records of the IR goldens lifted again from javap (L3, L10, L29, L30, L32, L33, 2.5) and the class
#      records by 2.6's class set, equal as JSON values; the javac, ecj and kotlinc goldens of a stem equal but for the compiler, the
#      lines, the names and L29's tests; 107 plants.
#   4. tools/lean8.py: the 50 modules of the 10 Lean packages written again from the IR and manifest goldens by docs/naming.md and
#      compared byte for byte; 115 plants.
#   5. tools/catalog8.py: sections 3.11 and 3.13 keep their rows, the 17 rows of M6-F2, no waiting line of groups N, D and none,
#      every golden of the 29 files, and each group-none part's `covers` a rule whose rejects carry its codes; 23 plants (among
#      them group D's lines back and its goldens gone, and group N's: the states before the two activations).
#   6. probes/Probes8.kt through the CLI in a scratch root (fixtures build --root, extract --closure, check), pinned in
#      expected/probes.txt and derived again by scan8.py where it can: the claims beside the headers (a copy is accepted, in a
#      constructor, a getter and a setter; `private set` and `@JvmField`; two stores on one line are one reason; the caller of the
#      idiom's constructor is UNKNOWN_EXTERNAL; a predefined or a nullable exception type is the same type row; a fresh throw is
#      accepted).
#   7. tools/Share8.java on the JVM, independent of the witnesses and of `achates evidence`: in each of the 9 builds of the three
#      stems the judged method shares by identity what its reason says (the field is the argument, the result is the field), and
#      the probe's three copying classes share nothing (the controls).
#   --deep adds 8. the goldens of the 7 files regenerated with no cache (fixtures golden --no-cache) and 9. achates evidence on them
#      with an empty cache, the deep profile and seed 7, every result equal to the committed one.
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
  command -v "$t" > /dev/null || { echo "M6-F2 review: FAIL $t is not on PATH" >&2; exit 1; }
done
achates="$root/bin/achates"
[ -x "$achates" ] || { echo "M6-F2 review: FAIL $achates is missing" >&2; exit 1; }
"$achates" --version > /dev/null || { echo "M6-F2 review: FAIL bin/achates does not run" >&2; exit 1; }
export ACHATES_NO_REBUILD=1   # --version above built it when stale; nothing below may start Gradle beside the gate
export JAVA_OPTS="-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData${JAVA_OPTS:+ $JAVA_OPTS}"
stdlib="$(ls "$root"/frontend/cli/build/install/achates/lib/kotlin-stdlib-[0-9]*.jar 2> /dev/null | head -1)"
[ -n "$stdlib" ] || { echo "M6-F2 review: FAIL the CLI's install has no kotlin-stdlib jar" >&2; exit 1; }

# The seven group-none files of M6-F2 (tests/fixtures/CATALOG.md, sections 3.11 and 3.13); checks 1 to 4, 6 and 7 judge these. Of the
# other 22, group N's 12 wait; group D's 10 have their goldens from M6-T3b's activation on (check 5 reads which exist).
judged=()
for s in OwnKtCtorPropParam OwnKtGetterArray OwnKtVarProperty; do
  judged+=("tests/fixtures/java/ownership/$s.java" "tests/fixtures/kotlin/ownership/$s.kt")
done
judged+=("tests/fixtures/kotlin/ownership/OwnExnThrowNonFresh.kt")
missing=()
for f in "${judged[@]}"; do
  [ -f "$root/$f" ] || { fail "$f is gone (update the list of this set)"; continue; }
  rel="${f#tests/fixtures/}"; stem="${rel%.*}"
  case "$f" in
    *.kt) cs=kotlinc ;;
    *) cs="javac ecj" ;;
  esac
  for c in $cs; do [ -d "$root/build/fixtures/$c/$stem" ] || { missing+=("$root/$f"); break; }; done
done
if [ "${#missing[@]}" -gt 0 ]; then
  "$achates" fixtures build --out "$root/build/fixtures" "${missing[@]}" > "$tmp/build.txt" 2>&1 || { tail -5 "$tmp/build.txt"; fail "achates fixtures build of ${#missing[@]} fixture(s)"; }
fi

echo "== 1. the manifest, evidence and Lean goldens against the headers, and the plants"
( cd "$root" && python3 "$here/tools/headers8.py" "$root" --built "$root/build/fixtures" --plant "${judged[@]}" ) > "$tmp/headers.txt" 2>&1; rc=$?
grep '^FAIL ' "$tmp/headers.txt" | cut -c1-300
if [ "$rc" = 0 ] && grep -q '^ok   the manifest, evidence and Lean goldens of 10 builds against their headers: 13 judged methods$' "$tmp/headers.txt" \
   && [ "$(grep -c '^ok   plant caught' "$tmp/headers.txt")" = 31 ]; then ok "$(grep '^ok   the manifest' "$tmp/headers.txt" | sed 's/^ok   //'), 31 plants caught"
else fail "the manifest, evidence and Lean goldens against the headers (exit $rc)"; fi

echo "== 2. every method record of the 10 documents derived from the class files and the texts"
( cd "$root" && python3 "$here/tools/scan8.py" "$root" --built "$root/build/fixtures" --stdlib "$stdlib" --checker "$here/expected/checker.tsv" \
  --records "$here/expected/records.tsv" --plant "${judged[@]}" ) > "$tmp/scan.txt" 2>&1; rc=$?
grep '^FAIL ' "$tmp/scan.txt" | cut -c1-300
if [ "$rc" = 0 ] && grep -q "^ok   10 builds: 13 method records derived from the class files and the texts equal the manifests' and the IR's (0 accepted records pinned, 12 checker pins)$" "$tmp/scan.txt" \
   && grep -q '^ok   40 plants caught$' "$tmp/scan.txt"; then ok "$(grep '^ok   10 builds' "$tmp/scan.txt" | sed 's/^ok   //'), 40 plants caught"
else fail "the records derived from the class files (exit $rc)"; fi

echo "== 3. the IR goldens lifted again from the class files; the twins' IR"
( cd "$root" && python3 "$here/tools/ir8.py" "$root" --built "$root/build/fixtures" --plant "${judged[@]}" ) > "$tmp/ir.txt" 2>&1; rc=$?
grep '^FAIL ' "$tmp/ir.txt" | cut -c1-300
if [ "$rc" = 0 ] && grep -q '^ok   10 builds: the IR goldens equal the documents derived from the class files (12 lifted records, their classes); 6 twin comparisons agree$' "$tmp/ir.txt" \
   && grep -q '^ok   107 plants caught$' "$tmp/ir.txt"; then ok "$(grep '^ok   10 builds' "$tmp/ir.txt" | sed 's/^ok   //'), 107 plants caught"
else fail "the IR goldens against the class files (exit $rc)"; fi

echo "== 4. the Lean goldens written again from the IR and manifest goldens"
( cd "$root" && python3 "$here/tools/lean8.py" "$root" --plant "${judged[@]}" ) > "$tmp/lean.txt" 2>&1; rc=$?
grep '^FAIL ' "$tmp/lean.txt" | cut -c1-300
if [ "$rc" = 0 ] && grep -q '^ok   10 packages: 50 Lean modules equal the text derived from the IR and manifest goldens by docs/naming.md$' "$tmp/lean.txt" \
   && grep -q '^ok   115 plants caught$' "$tmp/lean.txt"; then ok "$(grep '^ok   10 packages' "$tmp/lean.txt" | sed 's/^ok   //'), 115 plants caught"
else fail "the Lean goldens against naming.md (exit $rc)"; fi

echo "== 5. the catalog rows, the waiting lines and which files have goldens"
python3 "$here/tools/catalog8.py" "$root" --plant > "$tmp/catalog.txt" 2>&1; rc=$?
grep '^FAIL ' "$tmp/catalog.txt" | cut -c1-300
if [ "$rc" = 0 ] && grep -q '^ok   29 files: the rows of 3.11 and 3.13 kept, 17 rows of M6-F2, no waiting line of groups N, D and none, the goldens of the 29 files of groups N, D and none$' "$tmp/catalog.txt" \
   && [ "$(grep -c '^ok   plant caught' "$tmp/catalog.txt")" = 23 ]; then ok "$(grep '^ok   29 files' "$tmp/catalog.txt" | sed 's/^ok   //'), the covers, 23 plants caught"
else fail "the catalog rows, the waiting lines and the goldens (exit $rc)"; fi

echo "== 6. probes/Probes8.kt through the CLI in a scratch root"
sr="$tmp/root"
mkdir -p "$sr/tests/fixtures/kotlin/ownership" "$sr/lean"
cp "$root/versions.toml" "$sr/" && cp "$root/lean/lean-toolchain" "$sr/lean/"
printf '# STATUS\n\n**Milestone:** M6\n' > "$sr/STATUS.md"
{ printf '// achates-fixture\n// source: ownership-rule\n// feature: Probes8\n// compilers: kotlinc\n// milestone: M6\n// verdict: REJECT\n// reason: UNSUPPORTED_TYPE\n// evidence: none\n// covers: rule:params-borrowed\n\n'
  cat "$here/probes/Probes8.kt"; } > "$sr/tests/fixtures/kotlin/ownership/Probes8.kt"
pcls="$sr/out/kotlinc/kotlin/ownership/Probes8"
if ! "$achates" fixtures build --root "$sr" --out "$sr/out" > "$tmp/pbuild.txt" 2>&1; then tail -3 "$tmp/pbuild.txt"; fail "the probe does not build"
else
  entries=()
  while IFS=$'\t' read -r id rest; do
    case "$id" in ''|'#'*) continue ;; esac
    [ "${rest%%$'\t'*}" = derive ] && continue
    entries+=("--entry=$id")
  done < "$here/expected/probes.txt"
  if ! "$achates" extract --closure --classpath "$pcls" --compiler kotlinc --out "$sr/doc.json" "${entries[@]}" > "$tmp/pextract.txt" 2>&1; then
    tail -3 "$tmp/pextract.txt"; fail "achates extract on the probe"
  elif ! "$achates" check --out "$sr/man.json" "$sr/doc.json" > "$tmp/pcheck.txt" 2>&1; then
    tail -3 "$tmp/pcheck.txt"; fail "achates check on the probe"
  else
    python3 "$here/tools/scan8.py" "$root" --stdlib "$stdlib" --probe "$sr/man.json" "$pcls" "$here/expected/probes.txt" > "$tmp/probe.txt" 2>&1; rc=$?
    grep '^FAIL ' "$tmp/probe.txt" | cut -c1-400
    if [ "$rc" = 0 ] && grep -q '^ok   21 probe methods as pinned$' "$tmp/probe.txt"; then ok "the probe's 13 records as pinned, 8 of them derived again: copies accepted (constructor, getter, setter), private set and @JvmField, one ALIAS_STORE for two stores, the caller UNKNOWN_EXTERNAL, the exception type rows, a fresh throw accepted"
    else fail "the probe against expected/probes.txt (exit $rc)"; fi
  fi
fi

echo "== 7. the sharing on the JVM, by identity, and the probe's copies as controls"
shares=()
for s in OwnKtCtorPropParam OwnKtGetterArray OwnKtVarProperty; do
  shares+=("$s=$root/build/fixtures/javac/java/ownership/$s" "$s=$root/build/fixtures/ecj/java/ownership/$s" "$s=$root/build/fixtures/kotlinc/kotlin/ownership/$s")
done
if [ -d "$pcls/ownership" ]; then
  java -XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData "$here/tools/Share8.java" "$stdlib" --shared "${shares[@]}" --copied "$pcls" > "$tmp/share.txt" 2>&1; rc=$?
  grep '^FAIL \|Exception' "$tmp/share.txt" | cut -c1-300
  if [ "$rc" = 0 ] && grep -q '^ok   12 shared, 3 copied$' "$tmp/share.txt"; then ok "12 judged comparisons share on the JVM in the 9 builds; the 3 copying controls do not"
  else fail "the sharing on the JVM (exit $rc)"; fi
else fail "the sharing on the JVM: the probe's build is missing (check 6)"; fi

if [ "$deep" = 1 ]; then
  echo "== 8. (--deep) the goldens of the 7 files regenerated with no cache"
  # 70 = the seven modules of each of the 10 packages: the five (50, the pin before) and Ir.lean and Tv.lean since M12-T4 (1c894e1e0, "activate
  # seven-module packages"), counted from tests/fixtures/expected/lean at M12-S4; none of the ten has a JdkExternal_Template.lean.
  ( cd "$root" && "$achates" fixtures golden --no-cache "${judged[@]}" ) > "$tmp/golden.txt" 2>&1; rc=$?
  tail -3 "$tmp/golden.txt" | sed 's/^/     /'
  if [ "$rc" = 0 ] && grep -q '^golden IR: 10 document(s), 10 equal' "$tmp/golden.txt" && grep -q '^golden manifests: 10 manifest(s), 10 equal' "$tmp/golden.txt" \
     && grep -q '^golden Lean: 70 module(s) in 10 package(s), 70 equal' "$tmp/golden.txt" && ! grep -q ' differ' "$tmp/golden.txt"; then ok "10 IR documents, 10 manifests and 70 Lean modules equal with no cache"
  else fail "fixtures golden --no-cache (exit $rc)"; fi
  echo "== 9. (--deep) achates evidence on the 7 files, an empty cache, the deep profile, seed 7"
  mkdir -p "$tmp/cache"
  ( cd "$root" && ACHATES_CACHE="$tmp/cache" "$achates" evidence --cache "$tmp/cache" --profile deep --seed 7 "${judged[@]}" ) > "$tmp/evidence.txt" 2>&1; rc=$?
  grep -v '^Build completed' "$tmp/evidence.txt" | tail -2 | sed 's/^/     /'
  if [ "$rc" = 0 ] && grep -q '^evidence: 13 method(s) judged, 13 pass, 0 pending, 0 fail' "$tmp/evidence.txt" \
     && grep -q '^evidence results: 10 equal to tests/fixtures/expected/evidence, 0 differ' "$tmp/evidence.txt"; then ok "13 methods pass, 10 results equal, with an empty cache and the deep profile"
  else fail "achates evidence with an empty cache and the deep profile (exit $rc)"; fi
fi

if [ "$fails" = 0 ]; then echo "M6-F2 review fixtures: all ok"; exit 0; fi
echo "M6-F2 review fixtures: $fails FAILED"; exit 1
