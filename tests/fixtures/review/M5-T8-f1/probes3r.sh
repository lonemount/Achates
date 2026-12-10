#!/usr/bin/env bash
# Reviewer step 0 of M5-T8-f1, round 3 (the last): new probes against the second redesign, R1 to R7 and the classes K1 to K4
# (plan/M5-tasks.md, "M5-T8-f1"; decision "M5-T8-f1, the second redesign"). The verdict is in docs/reviews/M5-T8-f1.md,
# "Step 0, round 3"; the record of this session's run is expected/round3.txt.
#   tests/fixtures/review/M5-T8-f1/probes3r.sh all | <mode>...
#   modes: forks parallel exitthread cachecut platformlistener zeroclass skipinv interceptor
# Setup, as the architect's docs/notes/m5-t8-f1-round3/probes3.sh does it: a fresh copy of this set under build/rv8f1r3/set*, with
# the architect's stand-in (r3/standin/: Recorder.java and Select.java for R1 and R2, judge3.py for R4, copied unchanged from
# docs/notes/m5-t8-f1-round3/ at 5007812b) laid over r2/. Each probe is a copy of r2/ under build/rv8f1r3/runs/, and before each
# Gradle run the driver deletes the copy's selection and record, as R3 says the step does. Not a gate set; no run.sh.
set -uo pipefail
here="$(cd "$(dirname "$0")" && pwd)"; root="$(cd "$here/../../../.." && pwd)"; base="$root/build/rv8f1r3"; mkdir -p "$base"
set="$base/set"; n=1; while [ -e "$set" ]; do set="$base/set-$n"; n=$((n+1)); done
cp -r "$here" "$set"; cp "$here/r3/standin/Recorder.java" "$here/r3/standin/Select.java" "$set/r2/recorder/java/achates/deep/"
out="$base/runs"; mkdir -p "$out"
src="$set/consumer/src/test/java/p"; p2="$set/r2/plants"; p3="$set/r3/plants"
G=("$root/gradlew" --offline -q)
green_set=("$src/Plain.java" "$src/Params.java" "$src/ParamClass.java" "$src/Outer.java" "$src/Overloads.java" "$p2/FullFactory.java" "$p2/Ids.java")
fresh() {
  local d="$out/$1" n=1 b="$out/$1"; shift
  while [ -e "$d" ]; do d="$b-$n"; n=$((n+1)); done
  mkdir -p "$d/src/test/java/p"; cp -r "$set/r2/recorder" "$set/r2/build.gradle.kts" "$set/r2/settings.gradle.kts" "$d/"
  for f in "$@"; do cp "$f" "$d/src/test/java/p/"; done; echo "$d"
}
service() { mkdir -p "$1/src/test/resources/META-INF/services"; echo "$3" >> "$1/src/test/resources/META-INF/services/$2"; }
deepconf() { echo "deep { $2 }" >> "$1/build.gradle.kts"; }
predel() { local m; for m in "$@"; do rm -rf "$m/build/deep-record" "$m/build/deep-selection.tsv"; done; }
gr() { local d="$1"; shift; predel "$d"; "${G[@]}" -p "$d" "$@" > "$d.log" 2>&1; RC=$?; echo "  gradle $* -> exit $RC"; }
judge() { python3 "$here/r3/standin/judge3.py" --exit "$RC" "$@" | sed 's/^/  /'; }
files() {
  local d="$1" f
  echo "  record files: $(ls "$d/build/deep-record" 2>/dev/null | wc -l), worker JVMs (pids on the plan-start lines): $(cat "$d"/build/deep-record/*.tsv 2>/dev/null | awk -F'\t' '$1=="plan" && $2=="started" {print $3}' | sort -u | wc -l)"
  for f in "$d"/build/deep-record/*.tsv; do [ -e "$f" ] || continue
    echo "    $(basename "$f"): $(wc -l < "$f") lines, first: $(head -1 "$f" | cut -f1,2,4 | tr '\t' ' '), last: $(tail -1 "$f" | tr '\t' ' ' | cut -c1-60)"; done
}

forks() {
  echo "== forks (K1: one execution of the plan per worker JVM; K2 per file): deep { forkEvery = 1 }, then maxParallelForks = 2"; local d
  echo "-- the green copy, forkEvery = 1"; d="$(fresh forks "${green_set[@]}")"; deepconf "$d" 'forkEvery = 1'; gr "$d" deep; files "$d"; judge "$d"
  echo "-- the green copy and AHalt (first class, its own JVM, status 0 at its second invocation), forkEvery = 1"
  d="$(fresh forks-halt "${green_set[@]}" "$p3/AHalt.java")"; deepconf "$d" 'forkEvery = 1'; gr "$d" deep; files "$d"; judge "$d"
  echo "-- the green copy, maxParallelForks = 2"; d="$(fresh forks-par "${green_set[@]}")"; deepconf "$d" 'maxParallelForks = 2'; gr "$d" deep; files "$d"; judge "$d"
}
par='systemProperty("junit.jupiter.execution.parallel.enabled", "true"); systemProperty("junit.jupiter.execution.parallel.mode.default", "concurrent"); systemProperty("junit.jupiter.execution.parallel.mode.classes.default", "concurrent")'
parallel() {
  echo "== parallel (K2 with Jupiter's concurrent execution: events from several threads; a container ends after its children)"; local d c
  echo "-- the green copy"; d="$(fresh par-green "${green_set[@]}")"; deepconf "$d" "$par"; gr "$d" deep; files "$d"; judge "$d"
  for c in LateTemplate LateFactory LateClassTemplate LateAfterAll; do
    echo "-- the green copy and $c (status 0 after its first pass), concurrent"
    d="$(fresh "par-$c" "${green_set[@]}" "$p2/$c.java")"; deepconf "$d" "$par"; gr "$d" deep; files "$d"; judge "$d"
  done
}
exitthread() {
  echo "== exitthread (K2's outside: work a test does not wait for): a passing test's thread calls System.exit(0)"; local d
  echo "-- after 0.5 s, while ExitThreadZ (3 s) runs"; d="$(fresh exitthread "$p3/ExitThread.java" "$p3/ExitThreadZ.java")"; gr "$d" deep; files "$d"; judge "$d"
  echo "-- after 0.5 s, beside the green copy (Ids, Outer, ... still to run)"; d="$(fresh exitthread-green "${green_set[@]}" "$p3/ExitThread.java" "$p3/ExitThreadZ.java")"; gr "$d" deep; files "$d"; judge "$d"
  echo "-- after 3 s, alone (the plan ends first)"; d="$(fresh exitthread-late "$p3/ExitThread.java")"; deepconf "$d" 'systemProperty("exit.after", "3000")'; gr "$d" deep; files "$d"; judge "$d"
}
cachecut() {
  echo "== cachecut (K3: a task that ended with status 0 and a cut record is stored, and restored cut)"; local d
  d="$(fresh cachecut "$src/Plain.java" "$p2/LateTemplate.java")"; echo 'org.gradle.caching=true' > "$d/gradle.properties"
  gr "$d" deep; files "$d"; judge "$d"
  echo "  -- the step again, same inputs"; predel "$d"; "$root/gradlew" --offline -p "$d" deep --console=plain > "$d.cache.log" 2>&1; RC=$?; echo "  gradle deep -> exit $RC"
  grep -E '^> Task :deep( |$)' "$d.cache.log" | sed 's/^/  /'; files "$d"; judge "$d"
}
platformlistener() {
  echo "== platformlistener (K1's caller test): a listener in org.junit.platform.zz on the test class path runs a launcher at the worker's plan start"; local d
  echo "-- over p.NestedOnly (not deep)"; d="$(fresh plat "$src/Plain.java" "$p2/NestedOnly.java")"; mkdir -p "$d/src/test/java/org/junit/platform/zz"
  cp "$p3/zz/Nesting.java" "$d/src/test/java/org/junit/platform/zz/"; service "$d" org.junit.platform.launcher.TestExecutionListener org.junit.platform.zz.Nesting
  gr "$d" deep; files "$d"; judge "$d"
  echo "-- over the module's deep class p.Plain (deep tag)"; deepconf "$d" 'systemProperty("nesting.target", "p.Plain"); systemProperty("nesting.deep", "true")'; gr "$d" deep; files "$d"; judge "$d"
  echo "-- the same, and --tests p.NestedOnly (the worker's plan has no deep test)"; gr "$d" deep --tests p.NestedOnly; files "$d"; judge "$d"
  echo "-- the same with a second deep class p.Other, and --tests p.Other (the worker's plan runs p.Other and not p.Plain)"
  cp "$p3/Other.java" "$d/src/test/java/p/"; gr "$d" deep --tests p.Other; files "$d"; judge "$d"
  echo "-- control: the same copy without the listener, --tests p.Other"; rm "$d/src/test/resources/META-INF/services/org.junit.platform.launcher.TestExecutionListener"
  gr "$d" deep --tests p.Other; files "$d"; judge "$d"
}
zeroclass() {
  echo "== zeroclass (K4): a class template with zero invocations as the entry, and as a nested class template beside a passing method"; local d c
  for c in ZeroClass ONest; do echo "-- $c"; d="$(fresh "zero-$c" "$src/Plain.java" "$p3/$c.java")"; gr "$d" deep; files "$d"; judge "$d"; grep -h "$c" "$d/build/deep-selection.tsv" | sed 's/^/  selection: /'; done
}
skipinv() {
  echo "== skipinv (outside K4: what a test body verifies): an InvocationInterceptor skips the test method's invocation"; local d
  d="$(fresh skipinv "$src/Plain.java" "$p3/SkipInv.java")"; gr "$d" deep; files "$d"; grep -h SkipInv "$d"/build/deep-record/*.tsv | sed 's/^/  /'; judge "$d"
}
interceptor() {
  echo "== interceptor (K1's caller test, the other side): a LauncherInterceptor between Gradle's worker and the launcher"; local d
  d="$(fresh icpt "${green_set[@]}" "$p3/Icpt.java")"; service "$d" org.junit.platform.launcher.LauncherInterceptor p.Icpt
  deepconf "$d" 'systemProperty("junit.platform.launcher.interceptors.enabled", "true")'; gr "$d" deep; files "$d"; judge "$d"
}
all=(forks parallel exitthread cachecut platformlistener zeroclass skipinv interceptor)
[ "${1:-all}" = all ] && set -- "${all[@]}"
echo "# probes3r.sh $*, $(date -u +%FT%TZ), 1-minute load $(cut -d' ' -f1 /proc/loadavg), $(nproc) CPUs"
for m in "$@"; do "$m"; done
echo "# end $(date -u +%FT%TZ), 1-minute load $(cut -d' ' -f1 /proc/loadavg)"
exit 0
