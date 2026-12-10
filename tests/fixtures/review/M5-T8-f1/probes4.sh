#!/usr/bin/env bash
# Reviewer step of M5-T8-f1, on the builder's diff (303ee896): round 3's probes against the real step, not a stand-in. A scratch
# project includes the checkout's build-logic (the convention plugin: deepSelection, deepTest's record directory and recorder) and a
# copy of frontend/deepverdict (Recorder, Select), and modules `a` and `b` hold a case's classes; each run is
# `scripts/deep-verdict.sh --project <scratch> :a -- --offline [args]` (R3's deletion, Gradle, the judge Judge.java), as the deep
# tier's steps call it. The verdict is in docs/reviews/M5-T8-f1.md, "Reviewer step on the diff"; this session's run is
# expected/diff-review.txt, a record (pids, instants and paths vary), and the pins under expected/pins/ come from it.
#   tests/fixtures/review/M5-T8-f1/probes4.sh <mode>...      modes: green plat1 plat2 plat3 plat4 plat5 forks1 forks2 forkhalt two icpt
#   PROBES4_PIN=<dir> keeps each run's selections and records under <dir>/<case>/<module>/ (run.sh's pins).
# One Gradle build at a time, under nice; each mode is a few minutes at most on a busy host. Not a gate set: run.sh judges the pins.
set -uo pipefail
here="$(cd "$(dirname "$0")" && pwd)"; root="$(cd "$here/../../../.." && pwd)"; base="$root/build/rv8f1d"; mkdir -p "$base"
s="$base/proj"
if [ ! -d "$s/recorder" ]; then
  mkdir -p "$s/gradle" "$s/scripts"
  cp "$root/gradle/libs.versions.toml" "$s/gradle/"; cp "$root/gradle.properties" "$s/"; cp "$root/scripts/jar-complete.sh" "$s/scripts/"
  cp -r "$root/frontend/deepverdict" "$s/recorder"; rm -rf "$s/recorder/build"
fi
mkdir -p "$s/a" "$s/b"
cat > "$s/settings.gradle" <<EOF
pluginManagement { includeBuild('$root/build-logic') }
rootProject.name = 'rv8f1d'
dependencyResolutionManagement { repositories { mavenCentral() } }
include(':a', ':b', ':frontend:deepverdict')
project(':frontend:deepverdict').projectDir = file('recorder')
EOF
# The copy of the recorder module must be the branch's: a stale scratch from another commit would judge other code.
diff -r -x build "$root/frontend/deepverdict" "$s/recorder" > /dev/null || { echo "probes4: $s/recorder differs from frontend/deepverdict; use a fresh build/rv8f1d" >&2; exit 2; }
src="$here/consumer/src/test/java/p"; p2="$here/r2/plants"; p3="$here/r3/plants"
green_set=("$src/Plain.java" "$src/Params.java" "$src/ParamClass.java" "$src/Outer.java" "$src/Overloads.java" "$p2/FullFactory.java" "$p2/Ids.java")
reset() {   # reset <java files>...: module a with exactly these test classes, module b with none, each with the base build file
  local m f
  for m in a b; do
    rm -rf "$s/$m/src" "$s/$m/build/deep-record" "$s/$m/build/deep-selection.tsv"; mkdir -p "$s/$m/src/test/java/p"
    cat > "$s/$m/build.gradle" <<'EOF'
plugins { id 'achates.java-module' }
dependencies { testImplementation libs.junit.platform.launcher }   // Nesting.java and Nester.java run launchers of their own
tasks.withType(JavaCompile).configureEach { options.compilerArgs.add('-Xlint:-serial') }
EOF
  done
  for f in "$@"; do cp "$f" "$s/a/src/test/java/p/"; done
}
deepconf() { echo "tasks.named('deepTest') { $1 }" >> "$s/a/build.gradle"; }
listener() {   # the round 3 plant: a TestExecutionListener in org.junit.platform.zz that runs a launcher at the worker's plan start
  mkdir -p "$s/a/src/test/java/org/junit/platform/zz" "$s/a/src/test/resources/META-INF/services"
  cp "$p3/zz/Nesting.java" "$s/a/src/test/java/org/junit/platform/zz/"
  echo org.junit.platform.zz.Nesting > "$s/a/src/test/resources/META-INF/services/org.junit.platform.launcher.TestExecutionListener"
}
run() {   # run <case> [gradle args]...: the real step on MODULES (default :a), then what each module's record holds
  local c="$1" log m f n jvms mods; shift; log="$base/$c.log"; mods="${MODULES:-:a}"
  nice -n 10 bash "$root/scripts/deep-verdict.sh" --project "$s" $mods -- --offline "$@" > "$log" 2>&1; local rc=$?
  echo "  step: deep-verdict.sh $mods -- --offline $* -> exit $rc"
  grep -E '^> Task :[ab]:deepTest|BUILD (SUCCESSFUL|FAILED)|error:|warning:' "$log" | sed 's/^/  gradle: /' | head -8
  echo "  $(grep '^deep verdict:' "$log" | tail -1 | sed "s|$s/||g")"
  for m in $mods; do m="${m#:}"; n=0
    jvms="$(cat "$s/$m"/build/deep-record/*.tsv 2>/dev/null | awk -F'\t' '$1=="plan" && $2=="started" {print $3" "$4}' | sort -u | wc -l)"
    for f in "$s/$m"/build/deep-record/*.tsv; do [ -e "$f" ] && n=$((n+1)); done
    echo "  $m: record files: $n, worker JVMs (pid and start instant on the plan-start lines): $jvms"
    for f in "$s/$m"/build/deep-record/*.tsv; do [ -e "$f" ] || continue
      echo "    $(head -1 "$f" | cut -f1,2,3,5 | tr '\t' ' '): $(wc -l < "$f") lines, last: $(tail -1 "$f" | tr '\t' ' ' | cut -c1-50)"; done
    if [ -n "${PROBES4_PIN:-}" ]; then
      mkdir -p "$PROBES4_PIN/$c/$m/record"
      [ -f "$s/$m/build/deep-selection.tsv" ] && cp "$s/$m/build/deep-selection.tsv" "$PROBES4_PIN/$c/$m/selection.tsv"
      for f in "$s/$m"/build/deep-record/*.tsv; do [ -e "$f" ] && cp "$f" "$PROBES4_PIN/$c/$m/record/"; done
    fi
  done
  if [ -n "${PROBES4_PIN:-}" ]; then
    echo "$rc" > "$PROBES4_PIN/$c/step-exit"; grep -o 'exit=[0-9]*' "$log" | tail -1 | cut -d= -f2 > "$PROBES4_PIN/$c/gradle-exit"
    grep '^deep verdict:' "$log" | tail -1 | sed "s|$s/||g" > "$PROBES4_PIN/$c/verdict"
  fi
}

green() { echo "== green: the green copy of rounds 2 and 3 (12 entries: templates, a class template, a nested class, overloads, factories, ids with %5B)"
  reset "${green_set[@]}"; run green; }
plat1() { echo "== plat1: Nesting (org.junit.platform.zz) runs a launcher over p.NestedOnly (not deep) at the worker's plan start"
  reset "$src/Plain.java" "$p2/NestedOnly.java"; listener; run plat1; }
plat2() { echo "== plat2: the same over the module's deep class p.Plain (round 3: two whole green files from one JVM, ok)"
  reset "$src/Plain.java" "$p2/NestedOnly.java"; listener; deepconf "systemProperty 'nesting.target', 'p.Plain'; systemProperty 'nesting.deep', 'true'"; run plat2; }
plat3() { echo "== plat3: the same, --tests p.NestedOnly (the worker's plan has no deep test)"
  reset "$src/Plain.java" "$p2/NestedOnly.java"; listener; deepconf "systemProperty 'nesting.target', 'p.Plain'; systemProperty 'nesting.deep', 'true'"; run plat3 --tests p.NestedOnly; }
plat4() { echo "== plat4: a second deep class p.Other, --tests p.Other: the worker runs p.Other, the nested plan p.Plain (round 3: ok, R3-N1)"
  reset "$src/Plain.java" "$p2/NestedOnly.java" "$p3/Other.java"; listener; deepconf "systemProperty 'nesting.target', 'p.Plain'; systemProperty 'nesting.deep', 'true'"; run plat4 --tests p.Other; }
plat5() { echo "== plat5: control, plat4 without the listener: --tests p.Other, then the whole run"
  reset "$src/Plain.java" "$p2/NestedOnly.java" "$p3/Other.java"; run plat5-filter --tests p.Other; run plat5-whole; }
# forkEvery and maxParallelForks are @Internal to Gradle's Test task: without --no-build-cache the green run's entry is restored (FROM-CACHE).
forks1() { echo "== forks1: the green copy, forkEvery = 1 (one JVM and one file per class file; the one-file-per-JVM rule must not be red)"
  reset "${green_set[@]}"; deepconf 'forkEvery = 1'; run forks1 --no-build-cache; }
forks2() { echo "== forks2: the green copy, maxParallelForks = 2"
  reset "${green_set[@]}"; deepconf 'maxParallelForks = 2'; run forks2 --no-build-cache; }
forkhalt() { echo "== forkhalt: the green copy and AHalt (status 0 at its second invocation, in its own JVM), forkEvery = 1"
  reset "${green_set[@]}" "$p3/AHalt.java"; deepconf 'forkEvery = 1'; run forkhalt; }
two() { echo "== two: one step over two modules, p.Plain in a and p.Other in b (the judge's set of JVMs spans the modules)"
  reset "$src/Plain.java"; cp "$p3/Other.java" "$s/b/src/test/java/p/"; MODULES=":a :b" run two; }
icpt() { echo "== icpt: a LauncherInterceptor between Gradle's worker and the launcher (no worker file: red)"
  reset "${green_set[@]}" "$p3/Icpt.java"; mkdir -p "$s/a/src/test/resources/META-INF/services"
  echo p.Icpt > "$s/a/src/test/resources/META-INF/services/org.junit.platform.launcher.LauncherInterceptor"
  deepconf "systemProperty 'junit.platform.launcher.interceptors.enabled', 'true'"; run icpt; }

[ "$#" -gt 0 ] || { echo "usage: probes4.sh <mode>... (green plat1 plat2 plat3 plat4 plat5 forks1 forks2 forkhalt two icpt)" >&2; exit 2; }
echo "# probes4.sh $*, $(git -C "$root" rev-parse --short HEAD), $(date -u +%FT%TZ), 1-minute load $(cut -d' ' -f1 /proc/loadavg), $(nproc) CPUs"
for m in "$@"; do "$m"; done
echo "# end $(date -u +%FT%TZ), 1-minute load $(cut -d' ' -f1 /proc/loadavg)"
