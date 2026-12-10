#!/usr/bin/env bash
# Reviewer fixtures for M5-F3b (the 65 `java-patch` entries of M5-F3b: each patch under mutation/patches against its entry in
# mutation/catalog.toml). Usage, from anywhere:
#   tests/fixtures/review/M5-F3b/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_runs). The gate part needs java, javac, python3 and git and the
# CLI's install (about 45 CPU s alone: one JVM plants and runs the 65 variants); --deep also needs lake and lean/'s AchatesExec build
# (the Lean of the emitter's variants elaborated, a few minutes).
#
# The property (decision "M3-mutkinds", items 1, 4 and 5; plan/M5-tasks.md M5-F3a and M5-F3b, the reviewer step): each patch plants its
# entry's `bug`, in its entry's `component`, and changes nothing else. The pins of the patches' changed lines are this set's
# expected/changed-lines.sha256 and expected/patches.tsv, which review/M3-T18's tools/patches.py checks (PIN_SETS).
#   1. tools/Probes6.java (javac, release 21), tools/Std6.java (javac with the install's kotlin-stdlib jar: M6-T3b's reviewer step, the
#      group d4std, whose class path ends with that jar), tools/probes6.asm (the product's test assembler) and the class-file groups of CF1 to CF4
#      (tools/Gen6.java, by review/M5-T1-f2's tools/Raw.java) are the probes; tools/Statics6.java prints a hand-written static-table
#      document (the lifter refuses every store through a static, so only it reaches the checker's own STATIC_ARRAY_WRITE for a store).
#   2. tools/Plant6.java plants each of the 65 patches in a scratch copy of the files it touches (git apply outside any repository,
#      strict), compiles them against the install's jars and runs, with the planted classes first (one JVM), the pipeline of
#      `achates fixtures` (lift, write, check, emit) over each group of tools/runs.txt that the variant's component reaches, and the
#      checker alone on the static document; tools/probes6.py: the table of what each variant changes against the control, and the
#      control's own verdicts, constants and errors whole, must be expected/plant.tsv (every row derived from the entry before it was read
#      off; docs/reviews/M5-F3b.md).
#   --deep: the Lean that the control and each of the eight emitter variants emit for the groups `emit` and `emit-two`, elaborated with
#      `lake env lean` (Types, Consts, Funs in order): which build, and the first error of those that do not, must be expected/lean.txt.
set -u
deep=0
if [ "${1:-}" = "--deep" ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
jvm=(-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData -XX:ActiveProcessorCount=1)
jc=(-J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -J-XX:ActiveProcessorCount=1 -nowarn -proc:none)
lib="$root/frontend/cli/build/install/achates/lib"
[ -d "$lib" ] || "$root/bin/achates" --version > /dev/null 2>&1
ids=(lift-const-d1-nestmate-link lift-const-d1-owner-subclass-link lift-const-d1-descriptor-ignored lift-const-d2-superinterface-allowed
     lift-const-d2-superclass-not-object-allowed lift-const-d2-interface-holder-allowed lift-const-d2-writer-scan-named-owner-only
     lift-const-d2-writer-scan-reachable-only lift-const-d3-backward-branch-allowed lift-const-d3-invokestatic-allowed
     lift-const-d3-handler-allowed lift-const-d3-second-clinit-unchecked lift-const-d3-multianew-sum-of-counts lift-const-d3-bound-exclusive
     lift-const-d3-bound-per-allocation lift-const-d3-aconst-null-allowed lift-const-d4-version50-allowed lift-const-d4-loader-defines-classpath
     lift-const-d4-loader-reused lift-const-d4-all-fields-not-fixed lift-const-walk-identity-unchecked lift-const-walk-sharing-within-field-only
     lift-const-walk-sharing-first-field-only lift-const-null-value-unchecked lift-const-null-row-allowed lift-cf1-compare-decoded-only
     lift-cf1-unused-entries-skipped lift-cf2-off lift-cf2-name-only lift-cf4-off lift-cf4-nesthost-threshold-56 lift-cf4-code-attributes-unchecked
     lift-cf3-checks-used-classes-only lift-jdk-arraycopy-unequal-types-linked lift-jdk-arraycopy-merge-typed-linked lift-jdk-range-fill-linked
     lift-jdk-link-owner-ignored lift-jdk-link-unlisted-same-class lift-jdk-link-interface-methodref lift-jdk-narrow-arg-range-unchecked
     lift-jdk-nonnull-checks-dropped lift-jdk-copyof-newsize-before-null emit-jdk-arraycopy-no-writeback
     emit-jdk-arraycopy-equal-path-reads-after-rebind emit-jdk-fill-narrow-no-conversion emit-jdk-copyof-writes-back-source
     emit-const-scalar-no-width-conversion emit-const-array-child-id-off-by-one emit-const-array-elements-reversed emit-const-name-from-class-only
     own-statics-array-write-allowed own-statics-array-write-local-alias-missed own-statics-return-allowed own-statics-store-into-owned-tree-allowed
     own-statics-pass-writer-allowed own-statics-pass-to-static-reader-allowed own-statics-pass-scalar-reader-refused
     own-statics-read-anchored-as-allocation own-extracted-constants-word-not-listed own-jdk-arraycopy-equal-path-rejected
     own-jdk-arraycopy-unequal-paths-accepted own-jdk-fill-summary-no-write own-jdk-arraycopy-dst-write-missing own-jdk-copyof-result-shares-source
     own-jdk-externals-list-direct-only)
tmp="$(mktemp -d)"            # outside the checkout: git apply must find no repository
trap 'rm -rf "$tmp"' EXIT

echo "== 1. the probes: Java, assembler, class-file groups, the static document"
mkdir -p "$tmp/dirs/java" "$tmp/dirs/std" "$tmp/drv"
stdlib="$(ls "$lib"/kotlin-stdlib-[0-9]*.jar 2> /dev/null | head -1)"
if javac "${jc[@]}" --release 21 -d "$tmp/dirs/java" "$here/tools/Probes6.java" > "$tmp/javac.txt" 2>&1 \
   && [ -n "$stdlib" ] && javac "${jc[@]}" --release 21 -cp "$stdlib" -d "$tmp/dirs/std" "$here/tools/Std6.java" >> "$tmp/javac.txt" 2>&1 \
   && javac "${jc[@]}" -cp "$lib/*" -d "$tmp/drv" "$here/tools/Plant6.java" "$here/tools/Gen6.java" "$root/tests/fixtures/review/M5-T1-f2/tools/Raw.java" >> "$tmp/javac.txt" 2>&1 \
   && java "${jvm[@]}" -cp "$tmp/drv:$lib/*" review.Gen6 "$tmp/dirs" "$tmp/dirs/java" "$here/tools/probes6.asm" \
   && java "${jvm[@]}" "$here/tools/Statics6.java" > "$tmp/stat.ir.json"; then
  echo "== 2. the 65 patches planted, the probes through each (tools/Plant6.java), the table (tools/probes6.py)"
  if java "${jvm[@]}" -cp "$tmp/drv:$lib/*" Plant6 --statics "$tmp/stat.ir.json" "$root" "$lib" "$tmp/plant" "$tmp/dirs" "$here/tools/runs.txt" "${ids[@]}" > "$tmp/plant.txt" 2>&1; then
    tail -1 "$tmp/plant.txt"
    python3 "$here/tools/probes6.py" "$tmp/plant" "$here" || fail "tools/probes6.py"
  else grep -E "^FAIL|Exception" "$tmp/plant.txt" | head -10; fail "tools/Plant6.java"; fi
else head -10 "$tmp/javac.txt"; fail "the probes or the tools do not build"; fi

if [ "$deep" = 1 ]; then
  echo "== deep. the Lean of the emitter's variants, elaborated"
  : > "$tmp/lean.txt"
  for v in control emit-jdk-arraycopy-no-writeback emit-jdk-arraycopy-equal-path-reads-after-rebind emit-jdk-fill-narrow-no-conversion \
           emit-jdk-copyof-writes-back-source emit-const-scalar-no-width-conversion emit-const-array-child-id-off-by-one \
           emit-const-array-elements-reversed emit-const-name-from-class-only; do
    for g in emit emit-two; do
      src="$tmp/plant/$v/$g.lean"; out="$tmp/olean/$v/$g"; mkdir -p "$out"
      if [ ! -d "$src" ]; then echo "$v $g: no Lean ($(head -c 200 "$tmp/plant/$v/$g.error" 2>/dev/null))" >> "$tmp/lean.txt"; continue; fi
      res=builds
      for m in Types Consts Funs; do
        if ! (cd "$root/lean" && LEAN_PATH="$out" lake env lean -R "$src" -o "$out/$m.olean" "$src/$m.lean") > "$out/$m.log" 2>&1; then
          first="$(grep -m1 -E 'error(\([^)]*\))?:' "$out/$m.log" | sed -E 's/^.*error(\([^)]*\))?: //; s/`[^`]*`/<name>/g; s/:.*$//')"
          res="$m fails: $first"; break
        fi
      done
      echo "$v $g: $res" >> "$tmp/lean.txt"
    done
  done
  if grep -v '^#' "$here/expected/lean.txt" | diff - "$tmp/lean.txt"; then echo "ok   the Lean of the emitter's variants is expected/lean.txt"
  else fail "the Lean of the emitter's variants differs from expected/lean.txt"; fi
fi

if [ "$fails" = 0 ]; then echo "M5-F3b review set: all ok"; else echo "M5-F3b review set: $fails FAIL"; fi
[ "$fails" = 0 ]
