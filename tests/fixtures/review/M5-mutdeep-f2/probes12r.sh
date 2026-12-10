#!/usr/bin/env bash
# Reviewer's probes of M5-mutdeep-f2, step 0, round 12 (decision "M5-mutdeep-f2, round 12's form"). Not a fixture and not a gate check.
#   searches  the decision's three searches, against the lines it reads from them (/usr/bin/timeout at step and bg_begin only; the processes
#             outside a step: tree_versions, tier_deep's and deep_generated_affected's `affected`; --cache-below in four commands)
#   r11       P27 to P30 again, as docs/notes/m5-mutdeep-f2-r11/README.md gives them: probes11r.sh's p27 p28 p29 p30 sections
#   selftest  the gate's memo step `bin/achates mutate --self-test` (family M by its first words; RunCatalog's --list-commands does not list
#             it) into a new private store: what it keeps there
#   top       the architect's open item (i): the one top-level entry that `affected --list units` keeps. Its writer (GenRun, the generator's
#             jar) and its place: the store's root (MemoCache's <aa>/<key>), in no sub-store. And the gate's own memo (scripts/memo.sh) keeps
#             in the same store, under gate/, so K0's check cannot be "the store is empty"; `achates gen` through the install's own
#             launcher ($install_dir/bin/achates, a name of the gate's), which a stub of the copy's bin/achates does not replace, keeps one
#             entry, at the store's root and in no sub-store (F25)
#   overlay   F24: the overlay pass (item 2 (a)) passes on results computed with no key. (c) first, fail-safe: an unreadable directory in a
#             witness's class-path root stops evidence at the extraction memo (exit 1). (d) conformance (`--ops iadd --profile smoke`, the
#             runner built: no Lean build) on a scratch root whose lean/ is the checkout's (files linked, .lake copied): its results kept once
#             in a private lower store; then with an empty upper above that lower, as the pass runs it: as is, every row is read (memoized)
#             and the upper stays empty; with one unreadable empty directory under lean/AchatesExec/, RuntimeKey.of throws, Harness's
#             leanSources is null ("the key cannot be computed: every result is a miss and none is stored"), every row is computed (no
#             memoized mark), the upper stays empty, and the command exits 0 with every row passing: both of the pass's conditions hold.
#             DiffUnits.config takes the same RuntimeKey.of (the differential's and evidence's results), Diff a null key per method, and
#             EvidenceJudge.run a null key per witness run
#   k5        N58: item 3 (c)'s "each planted result's own line" against K5's P3 (one fixture with a throwing and a sleeping witness): the
#             tier's evidence over such a fixture is one line; it adds to evidence/ one entry per witness run that is kept (the throwing
#             one and the file's passing one), none for the sleeping one: the same count as the fixture without the sleeping witness
#             (P3t). Javac only, no Lean; the sleeping witness costs 20 s
#   bash tests/fixtures/review/M5-mutdeep-f2/probes12r.sh <scratch: absent or empty> [searches r11 selftest top overlay k5]
# Every JVM runs in the foreground, one at a time. No Gradle, no Lean build. Every store is a new private directory under the scratch;
# nothing is written to ACHATES_CACHE or the checkout.
set -u
here=$(cd "$(dirname "$0")" && pwd); CO=$(cd "$here/../../../.." && pwd)
S=${1:?scratch directory}; shift
if [ -e "$S" ] && [ -n "$(ls -A "$S")" ]; then echo "the scratch directory must be absent or empty"; exit 2; fi
mkdir -p "$S/tmp" && S=$(cd "$S" && pwd)
secs=("$@"); [ ${#secs[@]} -eq 0 ] && secs=(searches r11 selftest top overlay k5)
CLEAN=(env -u ACHATES_CACHE -u ACHATES_CACHE_BELOW -u JAVA_OPTS -u ACHATES_OPTS -u JAVA_TOOL_OPTIONS -u JDK_JAVA_OPTIONS -u _JAVA_OPTIONS
       ACHATES_NO_REBUILD=1 JAVA_OPTS=-XX:ActiveProcessorCount=1 TMPDIR="$S/tmp")
bad=0
expect() { # expect <what> <wanted> <got>
  if [ "$2" = "$3" ]; then echo "   ok   $1: $3"; else echo "   BAD  $1: wanted $2, got $3"; bad=$((bad + 1)); fi
}
count() { find "$1" -type f 2>/dev/null | wc -l | tr -d ' '; }
# root <dir> [skip...]: a scratch root, every top-level entry of the checkout linked but build, .git, the stores and the skipped ones
root() {
  local r=$1; shift; mkdir -p "$r/build"
  for p in "$CO"/* "$CO"/.[!.]*; do
    local n; n=$(basename "$p")
    case " build .git .achates-cache .gradle .gradle-user $* " in *" $n "*) continue ;; esac
    ln -s "$p" "$r/$n"
  done
}
# fixture <root> <path> <awk program>: the checkout's fixture at <path>, rewritten by awk, in the root (tests/ is the root's own)
fixture() {
  local r=$1 fx=$2; mkdir -p "$r/$(dirname "$fx")"; [ -e "$r/tests/fixtures/expected" ] || ln -s "$CO/tests/fixtures/expected" "$r/tests/fixtures/expected"
  awk "$3" "$CO/$fx" > "$r/$fx"
}
cd "$CO" || exit 2

for sec in "${secs[@]}"; do case $sec in
searches)
  echo "== searches: the decision's three, against what it reads from them"
  expect "/usr/bin/timeout outside self_test: the lines of step and bg_begin" "157 341" \
    "$(grep -nE '/usr/bin/timeout' scripts/gate.sh | cut -d: -f1 | tr '\n' ' ' | sed 's/ $//')"
  expect "search 1's hits (157, 341: the runners; 611, 641: comments; 2081, 2085: self_test)" "157 341 611 641 2081 2085" \
    "$(grep -nE '(^|[^_a-z])timeout\b' scripts/gate.sh | cut -d: -f1 | tr '\n' ' ' | sed 's/ $//')"
  for f in step bg_begin; do
    expect "$f is a function whose body starts /usr/bin/timeout" yes "$(bash -c '. scripts/gate.sh >/dev/null 2>&1; declare -f '"$f"' | grep -q /usr/bin/timeout && echo yes || echo no' 2>/dev/null)"
  done
  expect "search 2's hits outside a step's command and the self-test: tree_versions, deep_generated_affected, tier_deep" "196 1212 1217" \
    "$(grep -nE '(^|[ ;(|&])(java|javac|jar|bin/achates|\./gradlew|gradle|make)( |$)' scripts/gate.sh | cut -d: -f1 | awk '$1 == 196 || $1 == 1212 || $1 == 1217' | tr '\n' ' ' | sed 's/ $//')"
  expect "review_begin runs reads_install_prepare (javac, the install's index) outside a step" yes \
    "$(sed -n '/^review_begin() {/,/^}/p' scripts/gate.sh | grep -q 'reads_install_prepare' && grep -q 'javac --release 21' scripts/review-loaded.sh && echo yes || echo no)"
  expect "commands with --cache-below" "ConformanceCommand DiffCommand EvidenceCommand FixturesCommand" \
    "$(grep -l 'names = "--cache-below"' frontend/cli/src/main/java/achates/cli/*.java | xargs -n1 basename | sed 's/\.java$//' | sort | tr '\n' ' ' | sed 's/ $//')" ;;
r11)
  echo "== r11: P27 to P30 again (probes11r.sh p27 p28 p29 p30)"
  bash "$here/probes11r.sh" "$S/r11" p27 p28 p29 p30 > "$S/r11.out" 2>&1; x=$?
  sed 's/^/   /' "$S/r11.out" | grep -vE '^   # '
  expect "probes11r.sh p27 p28 p29 p30 exit" 0 "$x" ;;
selftest)
  echo "== selftest: the gate's memo step 'mutation runner self-test' into a new private store"
  st=$S/selftest; mkdir -p "$st"
  "${CLEAN[@]}" ACHATES_CACHE="$st" timeout 600 bin/achates mutate --self-test > "$S/selftest.out" 2>&1; x=$?
  expect "mutate --self-test exit, its last line" "0 RunCatalog self-test: all checks pass" "$x $(tail -n 1 "$S/selftest.out")"
  expect "entries it keeps in the inherited store" 0 "$(count "$st")" ;;
top)
  echo "== top: the top-level entry that affected --list units keeps, and the gate's memo in the same store"
  st=$S/top; mkdir -p "$st"
  "${CLEAN[@]}" ACHATES_CACHE="$st" bin/achates fixtures build --out "$S/top-built" tests/fixtures/java/spec/Arith.java > "$S/top-build.txt" 2>&1
  expect "fixtures build exit" 0 "$?"
  "${CLEAN[@]}" ACHATES_CACHE="$st" bin/achates affected --since main --list units --generated 1 --gen-chunk 1 --built "$S/top-built" \
    tests/fixtures/java/spec/Arith.java > "$S/top.out" 2> "$S/top.err"
  expect "affected --since main --list units --generated 1 exit, a gen/ unit listed" "0 yes" "$? $(grep -q '^gen/' "$S/top.out" && echo yes || echo no)"
  expect "the store's top level after it (directories and entries)" "compile/ extract/ one <aa>/ directory" \
    "$(cd "$st" && ls -d */ | sort | awk '/^(compile|extract)\/$/ { k = k $0 " "; next } /^[0-9a-f][0-9a-f]\/$/ { n++ } END { printf "%sone <aa>/ directory", k; if (n != 1) printf " (%d)", n }')"
  e=$(find "$st" -mindepth 2 -maxdepth 2 -type f -regex '.*/[0-9a-f][0-9a-f]/[0-9a-f]*' | head -1)
  expect "the top-level entry holds the generator's manifest (achates-gen/0.1)" yes "$(grep -aq 'achates-gen/0.1' "$e" && echo yes || echo no)"
  expect "its writer: GenRun.run puts into the store it is given, DiffUnits gives the store's root" yes \
    "$(grep -q 'cache.put(key, encode(files))' generator/src/main/java/achates/gen/GenRun.java && grep -q 'GenRun.run(new Generator.Options(.*), dir, store)' frontend/cli/src/main/java/achates/cli/DiffUnits.java && echo yes || echo no)"
  expect "its key hashes the generator's code (GenRun.codeHash; the generator's jar is K (a)'s)" yes \
    "$(grep -q '.string("generator", codeHash())' generator/src/main/java/achates/gen/GenRun.java && echo yes || echo no)"
  m=$S/top-memo; mkdir -p "$m"
  ( ACHATES_CACHE=$m; export ACHATES_CACHE; . scripts/memo.sh; memo_record "$(memo_path "$(memo_key probe)")" probe )
  expect "the gate's memo_record (memo_step, bg_end) writes the same store, under gate/" "gate" "$(cd "$m" && ls)"
  g=$S/top-gen; mkdir -p "$g"
  ( cd "$S" && "${CLEAN[@]}" ACHATES_CACHE="$g" "$CO/$(bash -c '. "$0/scripts/gate.sh" > /dev/null 2>&1; echo "$install_dir"' "$CO")/bin/achates" gen --seed 1 --count 1 --out "$S/top-gen-out" ) > "$S/top-gen.txt" 2>&1
  expect "the install's own launcher (\$install_dir/bin/achates, which the copy's bin/achates stub does not replace) runs gen: exit" 0 "$?"
  expect "what it keeps: entries at the store's root, entries in any sub-store" "1 0" \
    "$(find "$g" -mindepth 2 -maxdepth 2 -type f -regex '.*/[0-9a-f][0-9a-f]/[0-9a-f]*' | wc -l | tr -d ' ') $(find "$g" -mindepth 3 -type f | wc -l | tr -d ' ')" ;;
overlay)
  echo "== overlay (F24): results computed with no key pass the overlay pass"
  # (c) a witness's class path that cannot be hashed: fail-safe, the extraction memo stops evidence first
  R=$S/root-ov; root "$R" tests; fx=tests/fixtures/java/ownership/OwnMoveTwice.java
  fixture "$R" "$fx" '/^\/\/ compilers: / { print "// compilers: javac"; next } { print }'
  low=$S/ov-lower; mkdir -p "$low"
  ( cd "$S" && "${CLEAN[@]}" ACHATES_CACHE="$low" "$CO/bin/achates" fixtures build --root "$R" --out "$R/build/fixtures" "$R/$fx" ) > "$S/ov-build.txt" 2>&1
  expect "(c) fixtures build exit" 0 "$?"
  cls=$(find "$R/build/fixtures/javac" -name OwnMoveTwice.class | head -1); cp=${cls%/ownership/OwnMoveTwice.class}
  mkdir -p "$cp/zz-unreadable"; chmod 000 "$cp/zz-unreadable"
  up=$S/ov-upper-c; mkdir -p "$up"
  ( cd "$S" && "${CLEAN[@]}" ACHATES_CACHE="$up" ACHATES_CACHE_BELOW="$low" "$CO/bin/achates" evidence --root "$R" --built "$R/build/fixtures" "$R/$fx" ) > "$S/ov-c.out" 2>&1; x=$?
  chmod 755 "$cp/zz-unreadable"
  expect "(c) evidence with an unreadable directory in the class-path root: exit, stopped by" "1 ExtractionMemo.classPathHash" \
    "$x $(grep -m1 -oE 'ExtractionMemo\.classPathHash' "$S/ov-c.out")"
  # (d) conformance on a root whose runtime cannot be hashed
  R=$S/root-cf; root "$R" lean; mkdir -p "$R/lean/AchatesExec"
  for p in "$CO"/lean/* "$CO"/lean/.[!.]*; do
    n=$(basename "$p"); case $n in .lake|AchatesExec) continue ;; esac; ln -s "$p" "$R/lean/$n"
  done
  for p in "$CO"/lean/AchatesExec/*; do ln -s "$p" "$R/lean/AchatesExec/$(basename "$p")"; done
  cp -a "$CO/lean/.lake" "$R/lean/.lake"
  conf() { # conf <store> <below or -> <out>
    local below=(); [ "$2" = - ] || below=(ACHATES_CACHE_BELOW="$2")
    ( cd "$S" && "${CLEAN[@]}" ACHATES_CACHE="$1" "${below[@]}" "$CO/bin/achates" conformance --root "$R" --ops iadd --profile smoke ) > "$3" 2>&1
  }
  low=$S/cf-lower; mkdir -p "$low"; conf "$low" - "$S/cf-low.out"; x=$?
  expect "(d) conformance into the lower: exit, conformance/ entries kept (> 0)" "0 yes" "$x $([ "$(count "$low/conformance")" -gt 0 ] && echo yes || echo no)"
  kept=$(count "$low/conformance")
  up=$S/cf-upper-a; mkdir -p "$up"; conf "$up" "$low" "$S/cf-a.out"; x=$?
  expect "(d) as is, above the lower: exit, entries in the upper, rows marked (memoized)" "0 0 yes" \
    "$x $(count "$up") $(grep -q 'memoized' "$S/cf-a.out" && echo yes || echo no)"
  mkdir -p "$R/lean/AchatesExec/zz-unreadable"; chmod 000 "$R/lean/AchatesExec/zz-unreadable"
  up=$S/cf-upper-b; mkdir -p "$up"; conf "$up" "$low" "$S/cf-b.out"; x=$?
  chmod 755 "$R/lean/AchatesExec/zz-unreadable"
  expect "(d) no key, above the lower: exit, entries in the upper, rows marked (memoized)" "0 0 no" \
    "$x $(count "$up") $(grep -q 'memoized' "$S/cf-b.out" && echo yes || echo no)"
  expect "(d) no key: its counts (no failure, limit, crash or row not run)" \
    "1 operation(s) run, 0 failed|0 JVM timeout(s), 0 model timeout(s), 0 crash(es); 0 JVM row(s) not run, 0 model row(s) not run; 0 JVM failure(s), 0 model failure(s) stopped batches" \
    "$(tail -n 2 "$S/cf-b.out" | paste -sd '|')"
  expect "(d) no key: the row, but for its model ms and mark, is the lower's (the JVM side read below, the model computed)" same \
    "$([ "$(grep '^iadd' "$S/cf-a.out" | awk '{ print $1, $2, $3, $4, $5, $6, $7, $8 }')" = "$(grep '^iadd' "$S/cf-b.out" | awk '{ print $1, $2, $3, $4, $5, $6, $7, $8 }')" ] && echo same || echo differ)"
  expect "(d) the lower after both (it is only read)" "$kept" "$(count "$low/conformance")"
  echo "   (d) as is:  $(tail -n 1 "$S/cf-a.out" | cut -c1-150)"
  echo "   (d) no key: $(tail -n 1 "$S/cf-b.out" | cut -c1-150)"
  echo "   the no-key paths, each 'computed, nothing stored', none in item 2 (b)'s list:"
  grep -nE 'no key: the run is made and nothing is stored' frontend/cli/src/main/java/achates/cli/EvidenceJudge.java | sed 's/^ */      EvidenceJudge.java:/' | cut -c1-120
  grep -nE 'a key that cannot be computed counts as a miss' frontend/diff/src/main/java/achates/diff/Diff.java | sed 's/^ */      Diff.java:/' | cut -c1-120
  grep -nE 'the key cannot be computed: every result is a miss and none is stored' frontend/conformance/src/main/java/achates/conformance/Harness.java frontend/cli/src/main/java/achates/cli/DiffUnits.java | sed 's/^ */      /' | cut -c1-140 ;;
k5)
  echo "== k5 (N58): one evidence line holds P3's failing and limit-ended witness runs"
  R=$S/root-k5; root "$R" tests; d=tests/fixtures/java/ownership
  hdr='/^\/\/ compilers: / { print "// compilers: javac"; next }'
  # P3: twice's witness throws, twiceThis's sleeps past the 20 s limit; makeTwice keeps the file's witness. P3t: the throwing one alone.
  fixture "$R" "$d/OwnMoveTwice.java" "$hdr"'
    /^\/\/ method: twice$/ { print; print "// witness: ThrowDriver#run"; next }
    /^\/\/ method: twiceThis$/ { print; print "// witness: SleepDriver#run"; next }
    { print }
    END { print "final class ThrowDriver { static void run() { if (System.nanoTime() != 0) throw new IllegalStateException(\"K5 plant: throws\"); } }"
          print "final class SleepDriver { static void run() throws Exception { Thread.sleep(25_000); } }" }'
  sed -e 's/OwnMoveTwice\b/OwnMoveTwiceT/g' -e '/^\/\/ witness: SleepDriver#run$/d' -e '/^\/\/ method: twiceThis$/d' -e 's/^final class SleepDriver.*//' \
    "$R/$d/OwnMoveTwice.java" > "$R/$d/OwnMoveTwiceT.java"
  for f in "$d/OwnMoveTwice.java" "$d/OwnMoveTwiceT.java"; do
    st=$S/k5-$(basename "$f" .java); mkdir -p "$st"
    ( cd "$S" && "${CLEAN[@]}" ACHATES_CACHE="$st" "$CO/bin/achates" fixtures build --root "$R" --out "$R/build/$(basename "$st")" "$R/$f" ) > "$st.build" 2>&1
    echo "   $f: the tier's fixtures build: exit $? ($(grep -c 'witness-run' "$st.build") witness-run line(s))"
    before=$(count "$st/evidence")
    ( cd "$S" && "${CLEAN[@]}" ACHATES_CACHE="$st" "$CO/bin/achates" evidence --root "$R" --built "$R/build/$(basename "$st")" "$R/$f" ) > "$st.ev" 2>&1; x=$?
    echo "   $f: the tier's evidence: exit $x; evidence/ entries it adds: $(( $(count "$st/evidence") - before )); $(grep -c 'did not finish' "$st.ev") 'did not finish' line(s)"
    eval "add_$(basename "$st" | tr -c 'A-Za-z0-9\n' _)=$(( $(count "$st/evidence") - before ))"
  done
  expect "entries that P3's one line adds (twice: throws; twiceThis: sleeps; makeTwice: the file's witness passes)" 2 "${add_k5_OwnMoveTwice:-?}"
  expect "entries that P3t's line adds (twice: throws; makeTwice: passes; no sleeping witness)" 2 "${add_k5_OwnMoveTwiceT:-?}" ;;
*) echo "unknown section $sec"; exit 2 ;;
esac; done
echo "== $bad BAD"
[ "$bad" = 0 ]
