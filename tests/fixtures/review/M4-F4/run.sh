#!/usr/bin/env bash
# Reviewer fixtures for M4-F4 (the 13 `java-patch` entries of M4-F4: each patch under mutation/patches against its entry in
# mutation/catalog.toml). Usage, from anywhere:
#   tests/fixtures/review/M4-F4/run.sh [--deep] [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_runs). The gate part needs java, javac, javap, python3, git
# and bin/achates (about 20 s wall); --deep also needs lake and takes about 10 min (RunCatalog's module compiles and a dump of every
# fixture per entry, and five Lake packages).
# Since M5-mutdeep-f2, --deep 1 also makes the cold builds of the set's own new result store.
#
# The property (decision "M3-mutkinds", items 1, 4 and 5; plan/M4-tasks.md M4-F4, reviewer step): each patch plants its entry's `bug`, in
# its entry's `component`, and changes nothing else. For the checker's nine: rule 3's two clauses stay independent of each other, a
# receiver-only fault keeps a static method's argument 0, the index fault keeps rule 4's binding invalidation, the summary faults move
# only `writes` (and the ALIAS_ARGS that rests on them), and the component fault only members of a cycle and their callers. For the
# emitter's four: each changes the intended component or value, leaves every emitted function well typed, and a constructor's result
# (or an ordinary method's) as the other patch leaves it.
#   1. tools/patches4.py: what each of the 13 patches deletes and adds, by text (review/M3-T18's tools/patches.py checks their shape,
#      their strict apply and their pinned changed lines, from this set's expected/changed-lines.sha256 and expected/patches.tsv).
#   2. tools/F4Own.java and tools/F4Emit.java (helper programs: no header) compiled with javac, lifted with `achates extract`, then
#      tools/Plant4.java plants each of the 13 patches in a scratch copy of the files it touches, compiles them against the install's
#      jars and runs the product's checker and emitter with the planted classes first (one JVM); tools/probes4.py: the table of the
#      own probes (each method's verdict and `writes`, product and nine patches) must be expected/own.tsv, and the emitted functions
#      that each emit patch changes must be expected/emit.tsv. Since M5-T2c the checker also runs alone on tools/Statics4.java's
#      hand-written static-table document (frozen roots given to lifted callees and to the JDK rows), whose table must be
#      expected/stat.tsv.
#   --deep 1. The product's launch, `bin/achates mutate --check-patches --with-waiting --keep --only <the 13>` from the checkout
#      (MutateCommand builds the runner's launch itself, table L of M5-mutdeep-f2), with a new empty result store of the set's own,
#      into a scratch directory by its real path (each applies, compiles, changes a part: the runner's exit; its standard error holds
#      the `mutation-snapshot<TAB><64 hex>` line); f2's kept layout (shared/plants/<component> for each control, m/<id> for each entry)
#      is read through a view of links, jp/control-<component> and jp/<id>, so the reader keeps its paths; then
#      tools/dumps4.py over the control and mutant dumps of every fixture: each change is the bug's (above), and the methods each
#      entry's caught_by names change, but those of expected/caught-by.txt.
#   --deep 2. tools/emitrun.py: the packages of tools/F4Emit.java (product and four emit patches) build against lean/ with no warning,
#      and expected/emit-inputs.tsv through each package's bridge and the JVM must give expected/emit-run.tsv: the product equals the
#      JVM on every line, each patch differs where its bug says.
#   --deep 3. tools/power4.py: twelve wrong versions of the patches (each crossing a boundary that its entry draws), each seen by step 2.
set -u
deep=0
if [ "${1:-}" = "--deep" ]; then deep=1; shift; fi
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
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
achates="$root/bin/achates"
lib="$root/frontend/cli/build/install/achates/lib"
ids=(own-off-alias-args own-off-alias-args-write-read own-off-alias-args-both-written own-alias-args-index-vars-distinct
     own-alias-args-receiver-skipped own-alias-args-read-only-rejected own-summary-drop-callee-writes own-summary-drop-receiver-writes
     own-summary-scc-single-round emit-tuple-drop-this emit-return-entry-this emit-call-no-writeback-this emit-ctor-result-zero-object)
# outside the checkout (git apply must find no repository, RunCatalog refuses a scratch under it), by its real path; a failed
# mktemp stops here, before any trap
tmp="$(mktemp -d)" && tmp="$(cd "$tmp" && pwd -P)" && [ -n "$tmp" ] || { echo "FAIL no temporary directory"; exit 1; }
trap 'chmod -R u+w "$tmp" 2> /dev/null; rm -rf "$tmp"' EXIT     # the runner keeps its snapshot read-only
# M5-T10b (R3): the JVMs this set starts write the gate's class-loading log as well, the trace that cuts its install (`cli loaded`):
# a `java` first on PATH that adds JAVA_OPTS' -Xlog:class+load option and no other.
mkdir -p "$tmp/jvm" && printf '#!/bin/sh\nlog=""; for o in ${JAVA_OPTS:-}; do case "$o" in -Xlog:class+load*) log="$log $o" ;; esac; done\nexec "%s" $log "$@"\n' \
  "$(command -v java)" > "$tmp/jvm/java" && chmod +x "$tmp/jvm/java" && PATH="$tmp/jvm:$PATH"

echo "== 1. the 13 patches against their entries, by text"
python3 "$here/tools/patches4.py" "$root" "$here" || fail "tools/patches4.py"

echo "== 2. the probes through the product and through each planted checker and emitter"
entries() {   # entries <classes dir> <class>... : the --entry options of every method of the classes but the harness's gen hook
  javap -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -p -s -cp "$1" "${@:2}" | python3 "$here/tools/ids.py" | grep -v '#gen(' | sed 's/^/--entry=/'
}
mkdir -p "$tmp/cls"
if javac -J-XX:TieredStopAtLevel=1 -J-XX:+UseSerialGC -g -d "$tmp/cls" "$here/tools/F4Own.java" "$here/tools/F4Emit.java" > "$tmp/javac.txt" 2>&1 \
   && mapfile -t own < <(entries "$tmp/cls" review.F4Own review.F4Val) && mapfile -t emit < <(entries "$tmp/cls" review.F4Emit) \
   && "$achates" extract --compiler=javac --classpath="$tmp/cls" --out="$tmp/own.ir.json" "${own[@]}" > "$tmp/extract.txt" 2>&1 \
   && "$achates" extract --compiler=javac --classpath="$tmp/cls" --out="$tmp/emit.ir.json" "${emit[@]}" >> "$tmp/extract.txt" 2>&1; then
  grep -q ' 0 refused' <(sed -n 1p "$tmp/extract.txt") && grep -q ' 0 refused' <(sed -n 2p "$tmp/extract.txt") \
    || fail "a probe method is refused by the lifter: $(cat "$tmp/extract.txt")"
  java "${jvm[@]}" "$here/tools/Statics4.java" > "$tmp/stat.ir.json" || fail "tools/Statics4.java"
  if java "${jvm[@]}" "$here/tools/Plant4.java" --statics "$tmp/stat.ir.json" "$root" "$lib" "$tmp/plant" "$tmp/own.ir.json" "$tmp/emit.ir.json" "${ids[@]}"; then
    python3 "$here/tools/probes4.py" "$tmp/plant" "$here" || fail "tools/probes4.py"
  else fail "tools/Plant4.java"; fi
else cat "$tmp/javac.txt" "$tmp/extract.txt" 2>/dev/null | head -10; fail "javac or achates extract on the probes"; fi

if [ "$deep" = 1 ]; then
  echo "== deep 1. achates mutate --check-patches --with-waiting --keep --only <the 13>, then tools/dumps4.py over the dumps"
  only="$(IFS=,; echo "${ids[*]}")"
  # The product's launch (M5-mutdeep-f2; docs/mutation.md): MutateCommand builds the runner's launch itself (table L) and passes
  # ACHATES_CACHE as its result store, here a new empty one of the set's own; the runner's own exit, not tee's, decides the step
  mkdir "$tmp/store"
  (cd "$root" && ACHATES_CACHE="$tmp/store" bin/achates mutate --check-patches --with-waiting --keep --only "$only" --scratch "$tmp/scratch" --root "$root") 2>&1 | tee "$tmp/check-patches.txt"
  [ "${PIPESTATUS[0]}" = 0 ] || fail "achates mutate --check-patches"
  [ -d "$tmp/scratch" ] && jp_view "$tmp/scratch" "$tmp/jp"
  if [ -d "$tmp/jp" ]; then ACHATES_ROOT="$root" python3 "$here/tools/dumps4.py" "$tmp/jp" "$here" || fail "tools/dumps4.py"; else fail "no $tmp/jp"; fi
  echo "== deep 2. the emit probes' packages built against lean/, through the bridge and the JVM"
  "$achates" check --out "$tmp/emit.manifest.json" "$tmp/emit.ir.json" > /dev/null || fail "achates check on the emit probes"
  if python3 "$here/tools/emitrun.py" "$tmp/plant" "$tmp/emit.ir.json" "$tmp/emit.manifest.json" "$tmp/cls" "$achates" "$root/lean" \
       "$here/expected/emit-inputs.tsv" control emit-tuple-drop-this emit-return-entry-this emit-call-no-writeback-this emit-ctor-result-zero-object > "$tmp/emit-run.tsv"; then
    if diff "$here/expected/emit-run.tsv" "$tmp/emit-run.tsv" > "$tmp/emit-run.diff"; then echo "ok   the emit probes: $(($(wc -l < "$tmp/emit-run.tsv") - 1)) lines, as expected/emit-run.tsv"
    else head -20 "$tmp/emit-run.diff"; fail "the emit probes' lines differ from expected/emit-run.tsv"; fi
  else cat "$tmp/emit-run.tsv" | head -20; fail "tools/emitrun.py"; fi
  echo "== deep 3. the power of the probes: wrong versions of the patches (tools/power4.py), each seen by step 2's tables"
  python3 "$here/tools/power4.py" "$root" "$here" "$tmp/power" "$lib" "$tmp/own.ir.json" "$tmp/emit.ir.json" "$tmp/stat.ir.json" || fail "tools/power4.py"
fi

if [ "$fails" = 0 ]; then echo "M4-F4 review set: all ok"; else echo "M4-F4 review set: $fails FAIL"; fi
[ "$fails" = 0 ]
