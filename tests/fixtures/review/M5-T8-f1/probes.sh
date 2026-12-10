#!/usr/bin/env bash
# Reviewer step 0 of M5-T8-f1: the probes of the form F1 to F4 (plan/M5-tasks.md, "M5-T8-f1") on a stand-in consumer.
#   probes.sh all [<repo root>]       every mode below, in order (about 3 minutes: nine small Gradle builds)
#   probes.sh shapes | filter | stale | listener | halt | zero | load | bin
# Each mode copies consumer/ to build/rv8f1/<mode>/ under the repo root, runs the checkout's gradlew offline on it, and prints
# what the step's two sides would see: the selection (Discover.java: the JUnit Platform's discovery with the task's classes,
# class path and tag filter) and the results (Gradle's JUnit XML by tools/cases.py; its binary results by tools/BinRead.java).
# Not a gate set: no run.sh (the reviewer step on the builder's diff adds one). The record of this session: expected/step0.txt.
set -uo pipefail
mode="${1:-all}"; root="$(cd "${2:-$(dirname "$0")/../../../..}" && pwd)"
set="$root/tests/fixtures/review/M5-T8-f1"; out="$root/build/rv8f1"; mkdir -p "$out"
G=("$root/gradlew" --offline -q)
gradle_dist() { ls -d "${GRADLE_USER_HOME:-$HOME/.gradle}"/wrapper/dists/gradle-8.10-bin/*/gradle-8.10 2>/dev/null | head -1; }

fresh() {  # fresh <name> [<plant file>...]: a copy of the consumer with the named plants among its tests
  local d="$out/$1"; shift; local n=1
  while [ -e "$d" ]; do d="$out/$1-$n"; n=$((n+1)); done
  cp -r "$set/consumer" "$d"; for p in "$@"; do cp "$p" "$d/src/test/java/p/"; done; echo "$d"
}
run() {  # run <dir> <args...>: gradle in the copy; prints the exit code, keeps the log beside it
  local d="$1"; shift; "${G[@]}" -p "$d" "$@" > "$d.log" 2>&1; local rc=$?; echo "gradle $* -> exit $rc"; return 0; }
xml() { python3 "$set/tools/cases.py" "$1/build/test-results/deep"; }
discover() { "${G[@]}" -p "$1" discover 2>&1 | grep -E '^\s*(TEST|CONTAINER)' ; }
bin() {
  local dist cp; dist="$(gradle_dist)"; [ -n "$dist" ] || { echo "(no Gradle 8.10 distribution under GRADLE_USER_HOME: bin skipped)"; return 0; }
  cp="$(ls "$dist"/lib/*.jar "$dist"/lib/plugins/*.jar | tr '\n' ':')"
  mkdir -p "$out/binread"; javac -proc:none -d "$out/binread" -cp "$cp" "$set/tools/BinRead.java" || return 0
  java -cp "$out/binread:$cp" BinRead "$1/build/test-results/deep/binary" 2>&1 | grep -v SLF4J
}

shapes() {
  echo "== shapes: the selection (discovery, tag deep) and the XML of one run of every shape in consumer/src"
  local d; d="$(fresh shapes)"; echo "-- selection"; discover "$d"; echo "-- run"; run "$d" deep; xml "$d"
  echo "$d" > "$out/.shapes"
}
filter() {
  echo "== filter: the same copy run again with --tests p.Plain: which XML files remain (F2: stale files of an earlier run?)"
  local d; d="$(cat "$out/.shapes" 2>/dev/null || fresh filter)"; run "$d" deep --tests p.Plain; ls "$d/build/test-results/deep" | grep xml
}
stale() {
  echo "== stale: Stale.java removed from the copy, run again: does TEST-p.Stale.xml outlive its class?"
  local d; d="$(cat "$out/.shapes" 2>/dev/null || fresh stale)"; rm -f "$d/src/test/java/p/Stale.java"; run "$d" deep; ls "$d/build/test-results/deep" | grep xml
}
listener() {
  echo "== listener: a failure whose throwable Gradle's listener cannot report (M5-T1b's shape)"
  local d; d="$(fresh listener "$set/consumer/plants/ListenerThrow.java")"; run "$d" deep; grep -E 'tests completed|failing tests' "$d.log"; xml "$d" | grep -A3 ListenerThrow
}
halt() {
  echo "== halt: a test ends its JVM with status 0 (Runtime.halt, then System.exit); the classes after it never run"
  local d; d="$(fresh halt "$set/consumer/plants/HaltH.java")"; run "$d" deep; xml "$d"
  d="$(fresh exit "$set/consumer/plants/HaltE.java")"; run "$d" deep; xml "$d"
}
zero() {
  echo "== zero: two deep templates in one class, one with zero invocations (allowZeroInvocations): selection vs XML vs binary results"
  local d; d="$(fresh zero "$set/consumer/plants/TwoTemplates.java")"; echo "-- selection"; discover "$d" | grep -A2 TwoTemplates; echo "-- run"; run "$d" deep; xml "$d" | grep -A2 TwoTemplates
  echo "-- binary results"; bin "$d" | grep -A2 TwoTemplates
}
load() {
  echo "== load: a deep test class whose superclass is absent from the runtime class path (a discovery issue, JUnit 5.13+)"
  local d; d="$(fresh load "$set/consumer/plants/load/Ref.java")"; mkdir -p "$d/helper"; cp -r "$set/consumer/plants/helper/h" "$d/helper/"
  printf '%s\n' 'sourceSets.create("helper") { java.srcDir("helper") }' 'dependencies { "testCompileOnly"(sourceSets["helper"].output) }' >> "$d/build.gradle.kts"
  echo "-- selection"; "${G[@]}" -p "$d" discover > "$d.discover.log" 2>&1; echo "discover -> exit $?"; grep -m1 -E 'DiscoveryIssueException|critical issue' "$d.discover.log"
  echo "-- run"; run "$d" deep; grep -E 'tests completed|failing tests' "$d.log"; xml "$d" | grep -i -A2 'ref\|jupiter'
}
binmode() {
  echo "== bin: Gradle's binary results of the shapes run: name (JUnit's legacy reporting name) beside the display name the XML uses"
  local d; d="$(cat "$out/.shapes" 2>/dev/null || fresh bin)"; [ -d "$d/build/test-results/deep/binary" ] || run "$d" deep; bin "$d"
}
case "$mode" in
  all) shapes; binmode; filter; stale; listener; halt; zero; load ;;
  shapes) shapes ;; filter) filter ;; stale) stale ;; listener) listener ;; halt) halt ;; zero) zero ;; load) load ;; bin) binmode ;;
  *) echo "usage: probes.sh all|shapes|filter|stale|listener|halt|zero|load|bin [<repo root>]" >&2; exit 2 ;;
esac
exit 0
