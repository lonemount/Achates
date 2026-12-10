#!/usr/bin/env bash
# Architect's stand-in for M5-T8-f1's second redesign (plan/M5-tasks.md, "M5-T8-f1", R1 to R7 and the classes K1 to K4):
# the reviewer's probes of rounds 1 and 2 (tests/fixtures/review/M5-T8-f1/), and new ones, against the text.
#   docs/notes/m5-t8-f1-round3/probes3.sh all | <mode>...
#   modes: green round1 stale load late oom kill union disabled cache nested issues empty vacuity r2vacuity dryrun deactivate
# Setup: a fresh copy of the reviewer's set under build/rv8f1-arch3/set*, with this directory's Recorder.java and Select.java
# (R1, R2), judge3.py (R4) and plants/ laid over it. Each probe is a copy of r2/ under build/rv8f1-arch3/runs/. Before each
# Gradle run the driver does what R3 says the step does: it deletes the copy's selection and record. Not a gate set; no run.sh.
# The record of the architect's run: expected.txt (file names carry pids and times).
set -uo pipefail
here="$(cd "$(dirname "$0")" && pwd)"; root="$(cd "$here/../../.." && pwd)"; base="$root/build/rv8f1-arch3"; mkdir -p "$base"
set="$base/set"; n=1; while [ -e "$set" ]; do set="$base/set-$n"; n=$((n+1)); done
cp -r "$root/tests/fixtures/review/M5-T8-f1" "$set"; cp "$here/Recorder.java" "$here/Select.java" "$set/r2/recorder/java/achates/deep/"
cp "$here/judge3.py" "$set/tools/"; mkdir -p "$set/plants3"; cp "$here"/plants/*.java "$set/plants3/"
out="$base/runs"; mkdir -p "$out"; rv="$root/tests/fixtures/review/M5-T8-f1"
src="$set/consumer/src/test/java/p"; pl="$set/consumer/plants"; p2="$set/r2/plants"; p3="$set/plants3"
G=("$root/gradlew" --offline -q)
fresh() {
  local d="$out/$1" n=1 b="$out/$1"; shift
  while [ -e "$d" ]; do d="$b-$n"; n=$((n+1)); done
  mkdir -p "$d/src/test/java/p"; cp -r "$set/r2/recorder" "$set/r2/build.gradle.kts" "$set/r2/settings.gradle.kts" "$d/"
  for f in "$@"; do cp "$f" "$d/src/test/java/p/"; done; echo "$d"
}
predel() { local m; for m in "$@"; do rm -rf "$m/build/deep-record" "$m/build/deep-selection.tsv"; done; }
gr() { local d="$1"; shift; predel "$d"; "${G[@]}" -p "$d" "$@" > "$d.log" 2>&1; RC=$?; echo "  gradle $* -> exit $RC"; }
judge() { python3 "$set/tools/judge3.py" --exit "$RC" "$@" | sed 's/^/  /'; }
rec() { local d="$1"; echo "  record of $(basename "$d"):"; cat "$d"/build/deep-record/*.tsv 2>/dev/null | sed 's/^/    /' | cut -c1-170 || true; }
green_set=("$src/Plain.java" "$src/Params.java" "$src/ParamClass.java" "$src/Outer.java" "$src/Overloads.java" "$p2/FullFactory.java" "$p2/Ids.java")

green() { echo "== green (round 2's control)"; local d; d="$(fresh green "${green_set[@]}")"; gr "$d" deep; grep -h '^plan' "$d"/build/deep-record/*.tsv | sed 's/^/  /'; judge "$d"; }
round1() {
  echo "== round1: round 1's shapes"; local d
  echo "-- shapes"; d="$(fresh shapes "$src"/*.java)"; rm -f "$d/src/test/java/p/Discover.java"; gr "$d" deep; judge "$d"
  echo "-- shapes, --tests p.Plain"; gr "$d" deep --tests p.Plain; judge "$d"
  echo "-- zero"; d="$(fresh zero "${green_set[@]}" "$pl/TwoTemplates.java")"; gr "$d" deep; judge "$d"
  echo "-- listener (M5-T1b's shape)"; d="$(fresh listener "${green_set[@]}" "$pl/ListenerThrow.java")"; gr "$d" deep; judge "$d"
  echo "-- halt"; d="$(fresh halt "${green_set[@]}" "$pl/HaltH.java")"; gr "$d" deep; judge "$d"
  echo "-- exit"; d="$(fresh exit "${green_set[@]}" "$pl/HaltE.java")"; gr "$d" deep; judge "$d"
}
stale() {
  echo "== stale (round 1): a run with Stale.java, then the class removed and the step run again"; local d
  d="$(fresh stale "${green_set[@]}" "$src/Stale.java")"; gr "$d" deep; judge "$d"
  rm "$d/src/test/java/p/Stale.java"; gr "$d" deep; echo "  Stale in selection or record: $(grep -c Stale "$d"/build/deep-selection.tsv "$d"/build/deep-record/*.tsv | tr '\n' ' ')"; judge "$d"
}
load() {
  echo "== load (round 1): a deep class whose superclass is absent at run time"; local d
  d="$(fresh load "${green_set[@]}" "$pl/load/Ref.java")"; mkdir -p "$d/helper"; cp -r "$pl/helper/h" "$d/helper/"
  printf '%s\n' 'sourceSets.create("helper") { java.srcDir("helper") }' 'dependencies { "testCompileOnly"(sourceSets["helper"].output) }' >> "$d/build.gradle.kts"
  gr "$d" deep; grep -m2 -E 'critical issue|resolution failed' "$d.log" | sed 's/^/  log: /' | cut -c1-160; judge "$d"
}
late() {
  echo "== late (X2)"; local d c
  for c in LateTemplate LateFactory LateClassTemplate LateAfterAll LateUnreportable; do
    echo "-- $c"; d="$(fresh "late-$c" "$p2/$c.java")"; gr "$d" deep; rec "$d"; judge "$d"
  done
  echo "-- ZLast beside the green shapes"; d="$(fresh late-mixed "${green_set[@]}")"; sed 's/class LateTemplate/class ZLast/' "$p2/LateTemplate.java" > "$d/src/test/java/p/ZLast.java"
  gr "$d" deep; judge "$d"
}
oom() { echo "== oom"; local d; d="$(fresh oom "$p2/LateOom.java")"; gr "$d" deep; rec "$d"; judge "$d"; RC=0; echo "  -- the same record with Gradle's exit read as 0:"; judge "$d"; }
kill9() { echo "== kill"; local d; d="$(fresh kill "$p2/LateKill.java")"; gr "$d" deep; rec "$d"; judge "$d"; RC=0; echo "  -- the same record with Gradle's exit read as 0:"; judge "$d"; }
union() {
  echo "== union (X3): p.Same in modules a and b; b's JVM ends with status 0 at it"
  local d="$out/union" n=1; while [ -e "$d" ]; do d="$out/union-$n"; n=$((n+1)); done
  mkdir -p "$d"; printf '%s\n' 'rootProject.name = "rv8f1r3union"' 'dependencyResolutionManagement { repositories { mavenCentral() } }' 'include("a", "b")' > "$d/settings.gradle.kts"
  local m; for m in a b; do mkdir -p "$d/$m/src/test/java/p"; cp -r "$set/r2/recorder" "$set/r2/build.gradle.kts" "$d/$m/"; cp "$p2/Same.java" "$d/$m/src/test/java/p/"; done
  echo 'deep { systemProperty("same.halt", "true") }' >> "$d/b/build.gradle.kts"
  predel "$d/a" "$d/b"; "${G[@]}" -p "$d" :a:deep :b:deep > "$d.log" 2>&1; RC=$?; echo "  gradle :a:deep :b:deep -> exit $RC"; rec "$d/a"; rec "$d/b"; judge "$d/a" "$d/b"
}
disabled() {
  echo "== disabled (X4)"; local d; d="$(fresh disabled "${green_set[@]}")"; gr "$d" deep; judge "$d"
  sed -i 's/void ok() {}/void ok() { throw new AssertionError("fails now"); }/' "$d/src/test/java/p/Plain.java"; echo 'deep { enabled = false }' >> "$d/build.gradle.kts"
  echo "  -- Plain.ok() fails; deep { enabled = false }"; gr "$d" deep; judge "$d"
  sed -i '$d' "$d/build.gradle.kts"; echo "  -- a dry run of the build (-m)"; gr "$d" -m deep; judge "$d"
  echo "  -- -x deep"; gr "$d" deep -x deep; judge "$d"
  echo "  -- a real run"; gr "$d" deep; judge "$d"
}
cache() {
  echo "== cache (X4's repair): the step deletes; the build cache restores the record of the same inputs"; local d; d="$(fresh cache "${green_set[@]}")"; echo 'org.gradle.caching=true' > "$d/gradle.properties"
  gr "$d" deep; ls "$d/build/deep-record" | sed 's/^/  record file: /'; judge "$d"
  echo "  -- the step again, same inputs"; predel "$d"; "$root/gradlew" --offline -p "$d" deep --console=plain > "$d.cache.log" 2>&1; RC=$?; echo "  gradle deep -> exit $RC"
  grep -E '^> Task :deep( |$)' "$d.cache.log" | sed 's/^/  /'; ls "$d/build/deep-record" | sed 's/^/  record file: /'; judge "$d"
  echo "  -- the same inputs without the deletion (round 2's step): Gradle keeps the earlier outputs"; "$root/gradlew" --offline -p "$d" deep --console=plain > "$d.utd.log" 2>&1; RC=$?; grep -E '^> Task :deep( |$)' "$d.utd.log" | sed 's/^/  /'
}
nested() {
  echo "== nested (N1): a deep test runs a launcher of its own"; local d
  echo "-- over a class that is not deep"; d="$(fresh nested "$src/Plain.java" "$p2/Nester.java" "$p2/NestedOnly.java")"; gr "$d" deep; ls "$d/build/deep-record" | wc -l | sed 's/^/  record files: /'; rec "$d"; judge "$d"
  echo "-- over the module's deep class p.Plain"; d="$(fresh nested-deep "$src/Plain.java" "$p3/NesterDeep.java")"; gr "$d" deep; ls "$d/build/deep-record" | wc -l | sed 's/^/  record files: /'; judge "$d"
  echo "-- the same, then the JVM ends with status 0 (-Dnester.halt=true)"; echo 'deep { systemProperty("nester.halt", "true") }' >> "$d/build.gradle.kts"; gr "$d" deep; rec "$d"; judge "$d"
}
issues() {
  echo "== issues (round 2's P5, N2)"; local d; d="$(fresh issues "$p2/Issues.java")"; gr "$d" deep; judge "$d"
  d="$(fresh issues-notdeep "$src/Plain.java" "$p2/NotDeepIssue.java")"; gr "$d" deep; judge "$d"
}
empty() {
  echo "== empty (N3): a module with no deep test"; local d g; d="$(fresh empty "$p2/NestedOnly.java")"; gr "$d" deep; cat "$d/build/deep-selection.tsv" | sed 's/^/  selection: /'; rec "$d"; judge "$d"
  echo "  -- beside the green copy"; g="$(fresh empty-green "${green_set[@]}")"; gr "$g" deep; judge "$d" "$g"
}
vacuity() {
  echo "== vacuity (new): a container below an entry that ran no test"; local d c
  for c in ClassTemplateZero FactoryEmptyContainer; do echo "-- $c"; d="$(fresh "vac-$c" "$src/Plain.java" "$p3/$c.java")"; gr "$d" deep; rec "$d"; judge "$d"; done
}
r2vacuity() {
  echo "== r2vacuity: the vacuity plants under round 2's text, with the reviewer's own recorder and judge2.py (no deletion: round 2's step)"; local c d
  for c in ClassTemplateZero FactoryEmptyContainer; do
    d="$out/r2vac-$c" ; n=1; while [ -e "$d" ]; do d="$out/r2vac-$c-$n"; n=$((n+1)); done; mkdir -p "$d/src/test/java/p"
    cp -r "$rv/r2/recorder" "$rv/r2/build.gradle.kts" "$rv/r2/settings.gradle.kts" "$d/"; cp "$src/Plain.java" "$p3/$c.java" "$d/src/test/java/p/"
    "${G[@]}" -p "$d" deep > "$d.log" 2>&1; RC=$?; echo "-- $c: gradle deep -> exit $RC"; python3 "$rv/tools/judge2.py" --exit "$RC" "$d" | sed 's/^/  /'
  done
}
dryrun() {
  echo "== dryrun (new)"; local d; d="$(fresh dryrun "${green_set[@]}")"
  echo "-- Gradle's --test-dry-run"; gr "$d" deep --test-dry-run; judge "$d"
  echo "-- JUnit's junit.platform.execution.dryRun.enabled=true"; echo 'deep { systemProperty("junit.platform.execution.dryRun.enabled", "true") }' >> "$d/build.gradle.kts"; gr "$d" deep; judge "$d"
}
deactivate() {
  echo "== deactivate (new): junit.platform.execution.listeners.deactivate names the recorder"; local d; d="$(fresh deactivate "${green_set[@]}")"
  echo 'deep { systemProperty("junit.platform.execution.listeners.deactivate", "achates.deep.*") }' >> "$d/build.gradle.kts"; gr "$d" deep; judge "$d"
}
all=(green round1 stale load late oom kill union disabled cache nested issues empty vacuity r2vacuity dryrun deactivate)
[ "${1:-all}" = all ] && set -- "${all[@]}"
for m in "$@"; do case "$m" in kill) kill9 ;; *) "$m" ;; esac; done
exit 0
