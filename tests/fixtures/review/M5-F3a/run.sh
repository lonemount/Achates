#!/usr/bin/env bash
# Reviewer fixtures for M5-F3a (the 21 `java-patch` entries of M5-F3a: each patch under mutation/patches against its entry in
# mutation/catalog.toml). Usage, from anywhere:
#   tests/fixtures/review/M5-F3a/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_runs). The gate part needs java, javac, javap, python3 and git
# and the CLI's install (about 25 CPU s); --deep also needs bin/achates and lake, and takes about an hour on a loaded host (RunCatalog's
# module compiles and a dump of every fixture per entry, two differential runs of a mutant's CLI, sixteen wrong patches).
# Since M5-mutdeep-f2, --deep 1 also makes the cold builds of the set's own new result store.
#
# The property (decision "M3-mutkinds", items 1, 4 and 5; plan/M5-tasks.md M5-F3a, reviewer step): each patch plants its entry's `bug`,
# in its entry's `component`, and changes nothing else. The IR module's three readers of a document, its writer and two rules of its
# validator; four places of the lifter (L3 for istore/lstore/iinc and not astore, L6 for a three-byte iinc and not a wide one, L16 for
# the four ordered if_icmp and not eq/ne or ifXX, iushr/lushr only); the checker's ALIAS_RETURN in two clauses that no return meets under
# both (a borrowed/moved join at one path keeps it in both), NULL_ELEMENTS at a return, a row store and a maybe-null use of one path (not
# NULLABLE_FIELD), AMBIGUOUS_PATH for a merge (nullable kept) and for each event of `stale`, and `writes` that lose a scalar store, the
# last of two or more written parameters (the call-site summary kept), or a move and a copy (with their covering).
#   1. tools/patches5.py: what each of the 21 patches deletes and adds, by text (review/M3-T18's tools/patches.py checks their shape,
#      their strict apply and their pinned changed lines, from this set's expected/changed-lines.sha256 and expected/patches.tsv).
#   2. tools/F3aProbes.java (a helper program: no header) compiled with javac; tools/Plant5.java plants each of the 21 patches in a scratch
#      copy of the files it touches, compiles them against the install's jars and runs, with the planted classes first (one JVM), the
#      pipeline of `achates fixtures` (lift, write, check, emit) on the probes, the checker alone, the reader and writer, and the
#      validator, and the checker alone on tools/Statics5.java's hand-written static-table document (the lifter extracts no constant
#      before M5-T1d; the S(F) boundary of the four patches re-based on M5-T1b); tools/probes5.py: the table of what each variant
#      changes must be expected/plant.tsv.
#   --deep 1. The product's launch, `bin/achates mutate --check-patches --with-waiting --keep --only <the 21>` from the checkout
#      (MutateCommand builds the runner's launch itself, table L of M5-mutdeep-f2), with a new empty result store of the set's own,
#      into a scratch directory by its real path (each applies, compiles, changes a part: the runner's exit; its standard error holds
#      the `mutation-snapshot<TAB><64 hex>` line); f2's kept layout (shared/plants/<component> for each control, m/<id> for each entry)
#      is read through a view of links, jp/control-<component> and jp/<id>, so every reader keeps its paths; then
#      tools/dumps5.py over the control and mutant dumps of every fixture: each change is the bug's (a code lost, writes shrunk, a part
#      that holds the construct the bug reads), and the fixtures and methods each entry's caught_by names change, but those of
#      expected/caught-by.txt; then tools/sawplants5.py: the judge's rule for STATIC_ARRAY_WRITE lost at a call (the two summary
#      entries; docs/ownership.md section 6) on the kept dumps of OwnStaticTablePassed as they are, and seven wrong-direction plants
#      of them, each a FAIL (C1-S2-f3, third session).
#      Then tools/signplants5.py (M12-S4, round 2's step): the judge's rule for ir-reader-switch-key-sign-dropped since f81188b29 (a
#      part changes exactly when it holds a switch with a negative key whose keys keep V-SWITCH-1's order with the sign dropped; no
#      part an error) on six kept parts as they are, and eight wrong-direction plants of them, each a FAIL.
#   --deep 2. The two entries whose recorded catch counted no mismatch (docs/runs/M5.md, "M5-F3a builder step"): the mutant's CLI on one
#      method its caught_by names, alone with its fixture: ConstLong.cPow32 and TrickyIncDec.selfInc must fail with a row that differs.
#   --deep 3. tools/power5.py: twenty-two wrong versions of the patches (each crossing a boundary its entry draws), each seen by step 2.
set -u
deep=0
if [ "${1:-}" = "--deep" ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
# jp_view <scratch> <view>: f2's kept layout as main's jp/ (M5-mutdeep-f2, the twenty-ninth note, Б4.2): <view>/control-<component> a link
# to <scratch>/shared/plants/<component>, <view>/<id> a link to <scratch>/m/<id> (with --check-patches, the java-patch entries only)
jp_view() {
  local d
  mkdir "$2" || return 1
  for d in "$1"/shared/plants/*/; do [ -d "$d" ] && ln -s "${d%/}" "$2/control-$(basename "$d")"; done
  for d in "$1"/m/*/; do [ -d "$d" ] && ln -s "${d%/}" "$2/$(basename "$d")"; done
  return 0
}
jvm=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:ActiveProcessorCount=1)
JAVA_OPTS="${jvm[*]}${JAVA_OPTS:+ $JAVA_OPTS}"; export JAVA_OPTS
lib="$root/frontend/cli/build/install/achates/lib"
ids=(ir-reader-long-const-wraps-32 ir-reader-switch-key-sign-dropped ir-reader-field-final-from-nullable ir-writer-switch-keys-text-order
     ir-validator-nn1-adjacent-only ir-validator-div1-kill-by-read lift-no-freshness-store lift-iinc-immediate-unsigned
     lift-icmp-operands-swapped lift-iushr-as-ishr own-off-alias-return-params-borrowed own-off-alias-return-fresh-moved
     own-off-null-elements-return own-off-null-elements-store own-off-null-elements-maybe-null-use own-off-ambiguous-path-merge
     own-off-ambiguous-path-slot-write-stale own-off-ambiguous-path-index-assign-stale own-summary-writes-store-readonly
     own-summary-writes-last-param-readonly own-summary-writes-move-readonly)
# outside the checkout (git apply must find no repository, RunCatalog refuses a scratch under it), by its real path; a failed
# mktemp stops here, before any trap
tmp="$(mktemp -d)" && tmp="$(cd "$tmp" && pwd -P)" && [ -n "$tmp" ] || { echo "FAIL no temporary directory"; exit 1; }
trap 'chmod -R u+w "$tmp" 2> /dev/null; rm -rf "$tmp"' EXIT     # the runner keeps its snapshot read-only

echo "== 1. the 21 patches against their entries, by text"
python3 "$here/tools/patches5.py" "$root" "$here" || fail "tools/patches5.py"

echo "== 2. the probes through the product and through each planted reader, writer, validator, lifter and checker"
mkdir -p "$tmp/cls"
if javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -J-XX:ActiveProcessorCount=1 -g -d "$tmp/cls" "$here/tools/F3aProbes.java" > "$tmp/javac.txt" 2>&1 \
   && javap -J-XX:TieredStopAtLevel=1 -J-XX:ActiveProcessorCount=1 -p -s -cp "$tmp/cls" review.F3aOwn review.Box3 review.Pt3 review.Seg3 review.Holder3 \
        | python3 "$root/tests/fixtures/review/M4-F4/tools/ids.py" > "$tmp/own.ids" \
   && javap -J-XX:TieredStopAtLevel=1 -J-XX:ActiveProcessorCount=1 -p -s -cp "$tmp/cls" review.F3aLift \
        | python3 "$root/tests/fixtures/review/M4-F4/tools/ids.py" > "$tmp/lift.ids"; then
  java "${jvm[@]}" "$here/tools/Statics5.java" > "$tmp/stat.ir.json" || fail "tools/Statics5.java"
  # Plant5 lifts in its own JVM, so it is compiled and started with java -cp, never by the source-file launcher, whose
  # --add-modules=ALL-DEFAULT is outside L38.4's closed list (since M5-T1-f1 every link reads it: L12's G0, L38.4's harness words).
  # Since M6-T1e a variant that cannot be planted (a stale patch: Plant5's FAIL line) fails the set and leaves the table of the others to
  # judge: its rows show as expected and not seen.
  if javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -J-XX:ActiveProcessorCount=1 -nowarn -d "$tmp/plant5" "$here/tools/Plant5.java" > "$tmp/javac-plant5.txt" 2>&1; then
    java "${jvm[@]}" -cp "$tmp/plant5" Plant5 --statics "$tmp/stat.ir.json" "$root" "$lib" "$tmp/plant" "$tmp/cls" "$tmp/own.ids" "$tmp/lift.ids" "${ids[@]}" \
      || fail "tools/Plant5.java"
    if [ -d "$tmp/plant/control" ]; then python3 "$here/tools/probes5.py" "$tmp/plant" "$here" || fail "tools/probes5.py"
    else fail "tools/Plant5.java ran no control"; fi
  else head -10 "$tmp/javac-plant5.txt"; fail "tools/Plant5.java"; fi
else cat "$tmp/javac.txt" | head -10; fail "javac or javap on the probes"; fi

if [ "$deep" = 1 ]; then
  echo "== deep 1. achates mutate --check-patches --with-waiting --keep --only <the 21>, then tools/dumps5.py over the dumps"
  only="$(IFS=,; echo "${ids[*]}")"
  # The product's launch (M5-mutdeep-f2; docs/mutation.md): MutateCommand builds the runner's launch itself (table L) and passes
  # ACHATES_CACHE as its result store, here a new empty one of the set's own; the runner's own exit, not tee's, decides the step
  mkdir "$tmp/store"
  (cd "$root" && ACHATES_CACHE="$tmp/store" bin/achates mutate --check-patches --with-waiting --keep --only "$only" --scratch "$tmp/scratch" --root "$root") 2>&1 | tee "$tmp/check-patches.txt"
  [ "${PIPESTATUS[0]}" = 0 ] || fail "achates mutate --check-patches"
  jp="$tmp/jp"
  [ -d "$tmp/scratch" ] && jp_view "$tmp/scratch" "$jp"
  if [ -d "$jp" ]; then ACHATES_ROOT="$root" python3 "$here/tools/dumps5.py" "$jp" "$here" || fail "tools/dumps5.py"; else fail "no $jp"; fi
  if [ -d "$jp" ]; then python3 "$here/tools/sawplants5.py" "$jp" "$here" || fail "tools/sawplants5.py"; fi
  if [ -d "$jp" ]; then python3 "$here/tools/signplants5.py" "$jp" "$here" || fail "tools/signplants5.py"; fi
  echo "== deep 2. the two catches the record counts with no mismatch: a named method alone, through the mutant's CLI"
  # a scratch root as RunCatalog's patchRoot: lean/ and tests/values copied, the rest linked, so no mutant's package lands in the checkout
  r="$tmp/root"; mkdir -p "$r/tests" && cp -a "$root/lean" "$r/lean" && cp -a "$root/tests/values" "$r/tests/values"
  for p in "$root"/*; do case "$(basename "$p")" in lean|build|tests) ;; *) ln -s "$p" "$r/$(basename "$p")";; esac; done
  for p in "$root"/tests/*; do [ -e "$r/tests/$(basename "$p")" ] || ln -s "$p" "$r/tests/$(basename "$p")"; done
  for pair in "ir-reader-long-const-wraps-32 spec.ConstLong#cPow32()J java/spec/ConstLong.java" \
              "lift-no-freshness-store tricky.TrickyIncDec#selfInc(I)I java/tricky/TrickyIncDec.java"; do
    set -- $pair
    cli="$jp/$1/install/bin/achates"
    if [ ! -x "$cli" ]; then fail "$1: no mutant CLI under $jp"; continue; fi
    out="$(ACHATES_NO_REBUILD=1 "$cli" diff --method "$2" --profile smoke --root "$r" --built "$root/build/fixtures" --cache "$tmp/diff-cache" \
           --jobs 1 --generated 0 --stop-at-first-mismatch "$r/tests/fixtures/$3" 2>&1)"
    summary="$(printf '%s\n' "$out" | grep -E '^1 method\(s\) in 1 unit\(s\): 0 pass, 1 fail, 0 not modeled, 0 error\(s\); [0-9]+ row\(s\), [1-9][0-9]* mismatch\(es\)')"
    if [ -n "$summary" ]; then echo "ok   $1: $2 fails on a row the model and the JVM give differently ($summary)"
    else printf '%s\n' "$out" | tail -8; fail "$1: $2 does not fail on a mismatching row under the mutant's CLI"; fi
  done
  echo "== deep 3. the power of the probes: wrong versions of the patches (tools/power5.py), each seen by step 2's table"
  python3 "$here/tools/power5.py" "$root" "$here" "$tmp/power" "$lib" "$tmp/cls" "$tmp/own.ids" "$tmp/lift.ids" "$tmp/stat.ir.json" || fail "tools/power5.py"
fi

if [ "$fails" = 0 ]; then echo "M5-F3a review set: all ok"; else echo "M5-F3a review set: $fails FAIL"; fi
[ "$fails" = 0 ]
