#!/usr/bin/env bash
# Reviewer step 0 of M5-T8-f1, round 2: the probes of the redesign R1 to R6 (plan/M5-tasks.md, "M5-T8-f1").
#   probes2.sh all [<repo root>]     every mode below, in order (about 25 small Gradle builds)
#   probes2.sh <mode> [<repo root>]  green | round1 | late | oom | kill | union | disabled | predelete | nested | issues | empty | repo
# Each copy goes under build/rv8f1r2/<name>/: r2/ (the redesign's shape: Recorder.java, Select.java, `deepSelection`, the
# record directory) with the named test classes, run by the checkout's gradlew offline. Then tools/judge2.py prints R3's
# verdict and the repair's (each entry and the identifiers above it finished). The record of this session: expected/round2.txt.
# Not a gate set: no run.sh (the reviewer step on the builder's diff adds one).
set -uo pipefail
root="$(cd "${2:-$(dirname "$0")/../../../..}" 2>/dev/null && pwd)"; [ -x "$root/gradlew" ] || root="$(cd "$(dirname "$0")/../../../.." && pwd)"
set="$root/tests/fixtures/review/M5-T8-f1"; out="$root/build/rv8f1r2"; mkdir -p "$out"
src="$set/consumer/src/test/java/p"; pl="$set/consumer/plants"; p2="$set/r2/plants"
G=("$root/gradlew" --offline -q)

fresh() {  # fresh <name> <test source>...: a copy of r2/ with the named classes as its tests; prints its directory
  local d="$out/$1" n=1 b="$out/$1"; shift
  while [ -e "$d" ]; do d="$b-$n"; n=$((n+1)); done
  mkdir -p "$d/src/test/java/p"; cp -r "$set/r2/recorder" "$set/r2/build.gradle.kts" "$set/r2/settings.gradle.kts" "$d/"
  for f in "$@"; do cp "$f" "$d/src/test/java/p/"; done; echo "$d"
}
gr() {  # gr <dir> <task/args...>: gradle in the copy; sets RC, keeps the log beside it
  local d="$1"; shift; "${G[@]}" -p "$d" "$@" > "$d.log" 2>&1; RC=$?; echo "  gradle $* -> exit $RC"; }
judge() { python3 "$set/tools/judge2.py" --exit "$RC" "$@" | sed 's/^/  /'; }
show() {  # the selection's leaves and issues, and the record's lines, of a copy
  local d="$1"; echo "  selection of $(basename "$d"):"; sed 's/^/    /' "$d/build/deep-selection.tsv" 2>/dev/null || echo "    (none)"
  echo "  record of $(basename "$d"):"; cat "$d"/build/deep-record/*.tsv 2>/dev/null | sed 's/^/    /' || true; }
green_set=("$src/Plain.java" "$src/Params.java" "$src/ParamClass.java" "$src/Outer.java" "$src/Overloads.java" "$p2/FullFactory.java" "$p2/Ids.java")

green() {
  echo "== green: round 1's passing shapes (templates, a repeated test, a class template, a nested class, overloads), a full factory, ids with brackets"
  local d; d="$(fresh green "${green_set[@]}")"; gr "$d" deep; show "$d"; judge "$d"
}
round1() {
  echo "== round1: round 1's red shapes under R3 (each must stay red)"
  local d
  echo "-- shapes (BeforeAllAbort, Skips, the empty factory, Stale among the green ones)"; d="$(fresh shapes "$src"/*.java)"; rm -f "$d/src/test/java/p/Discover.java"; gr "$d" deep; judge "$d"
  echo "-- shapes, run --tests p.Plain";  gr "$d" deep --tests p.Plain; judge "$d"
  echo "-- zero (a zero-invocation template beside a full one)"; d="$(fresh zero "${green_set[@]}" "$pl/TwoTemplates.java")"; gr "$d" deep; judge "$d"
  echo "-- listener (M5-T1b's shape)"; d="$(fresh listener "${green_set[@]}" "$pl/ListenerThrow.java")"; gr "$d" deep; judge "$d"
  echo "-- halt (Runtime.halt(0) in a plain test, with the green shapes)"; d="$(fresh halt "${green_set[@]}" "$pl/HaltH.java")"; gr "$d" deep; judge "$d"
  echo "-- exit (System.exit(0) in a plain test, with the green shapes)"; d="$(fresh exit "${green_set[@]}" "$pl/HaltE.java")"; gr "$d" deep; judge "$d"
}
late() {
  echo "== late (X2): the JVM ends with status 0 after every entry has one passing test event"
  local d c
  for c in LateTemplate LateFactory LateClassTemplate LateAfterAll LateUnreportable; do
    echo "-- $c"; d="$(fresh "late-$c" "$p2/$c.java")"; gr "$d" deep; show "$d"; judge "$d"
  done
  echo "-- LateTemplate as ZLast, beside the green shapes: the worker runs the classes in name order, so it is last"
  d="$(fresh late-mixed "${green_set[@]}")"; sed 's/class LateTemplate/class ZLast/' "$p2/LateTemplate.java" > "$d/src/test/java/p/ZLast.java"
  gr "$d" deep; cut -f3 "$d"/build/deep-record/*.tsv | cut -d/ -f2 | uniq | tr '\n' ' ' | sed 's/^/  classes in the record: /'; echo; judge "$d"
}
oom() {
  echo "== oom: the second invocation throws OutOfMemoryError (JUnit rethrows it as unrecoverable)"
  local d; d="$(fresh oom "$p2/LateOom.java")"; gr "$d" deep; grep -m3 -E 'OutOfMemoryError|FAILED|tests completed' "$d.log" | sed 's/^/  log: /'; show "$d"; judge "$d"
}
kill9() {
  echo "== kill: the second invocation's JVM is killed by SIGKILL"
  local d; d="$(fresh kill "$p2/LateKill.java")"; gr "$d" deep; grep -m2 -E 'exit value|finished with' "$d.log" | sed 's/^/  log: /'; show "$d"; judge "$d"
}
union() {
  echo "== union (X3): one class name in modules a and b; b's test ends its JVM with status 0"
  local d="$out/union" n=1; while [ -e "$d" ]; do d="$out/union-$n"; n=$((n+1)); done
  mkdir -p "$d"; printf '%s\n' 'rootProject.name = "rv8f1r2union"' 'dependencyResolutionManagement { repositories { mavenCentral() } }' 'include("a", "b")' > "$d/settings.gradle.kts"
  local m; for m in a b; do mkdir -p "$d/$m/src/test/java/p"; cp -r "$set/r2/recorder" "$set/r2/build.gradle.kts" "$d/$m/"; cp "$p2/Same.java" "$d/$m/src/test/java/p/"; done
  echo 'deep { systemProperty("same.halt", "true") }' >> "$d/b/build.gradle.kts"
  gr "$d" :a:deep :b:deep; show "$d/a"; show "$d/b"
  echo "  -- each module against its own record"; judge "$d/a" "$d/b"
  echo "  -- the union of the selections against the union of the records"; judge --union "$d/a" "$d/b"
}
disabled() {
  echo "== disabled (X4): a green run, then a test made to fail and the task disabled; then the same as a dry run"
  local d; d="$(fresh disabled "${green_set[@]}")"; gr "$d" deep; judge "$d"
  sed -i 's/void ok() {}/void ok() { throw new AssertionError("fails now"); }/' "$d/src/test/java/p/Plain.java"
  echo 'deep { enabled = false }' >> "$d/build.gradle.kts"
  echo "  -- Plain.ok() now fails; deep { enabled = false }"; gr "$d" deep; ls -l --time-style=+%T "$d"/build/deep-record "$d"/build/deep-selection.tsv | sed 's/^/    /'; judge "$d"
  sed -i '$d' "$d/build.gradle.kts"
  echo "  -- the task enabled again, run as a dry run (-m)"; gr "$d" -m deep; judge "$d"
  echo "  -- the task enabled, a real run"; gr "$d" deep; judge "$d"
}
predelete() {
  echo "== predelete (X4's repair): the step removes the record before Gradle; the build cache restores it for the same inputs, a skipped task leaves none"
  local d; d="$(fresh predelete "${green_set[@]}")"; echo 'org.gradle.caching=true' > "$d/gradle.properties"
  gr "$d" deep; ls "$d/build/deep-record" | sed 's/^/  record file: /'; judge "$d"
  echo "  -- the record removed, the same inputs again"; rm -r "$d/build/deep-record"
  "$root/gradlew" --offline -p "$d" deep --console=plain > "$d.cache.log" 2>&1; RC=$?; echo "  gradle deep -> exit $RC"
  grep -E '^> Task :deep( |$)' "$d.cache.log" | sed 's/^/  /'; ls "$d/build/deep-record" | sed 's/^/  record file: /'; judge "$d"
  echo "  -- the record removed, the task disabled"; rm -r "$d/build/deep-record"; echo 'deep { enabled = false }' >> "$d/build.gradle.kts"
  gr "$d" deep; judge "$d"
}
nested() {
  echo "== nested: a deep test runs a launcher of its own over a class that is not deep"
  local d; d="$(fresh nested "$src/Plain.java" "$p2/Nester.java" "$p2/NestedOnly.java")"; gr "$d" deep; show "$d"; judge "$d"
}
issues() {
  echo "== issues: deep test methods JUnit does not run, reported at discovery (R1: an issue fails the task)"
  local d; d="$(fresh issues "$p2/Issues.java")"; gr "$d" deep; grep -h '^issue' "$d.log" | sed 's/^/  /'; show "$d"; judge "$d"
  echo "  -- the narrower reading (the selection stops only on JUnit's critical issues: -Pissues=critical)"; gr "$d" deep -Pissues=critical; show "$d"; judge "$d"
  echo "-- a class that is not deep with a private @Test, beside a deep test"; d="$(fresh issues-notdeep "$src/Plain.java" "$p2/NotDeepIssue.java")"; gr "$d" deep; grep -h '^issue' "$d.log" | sed 's/^/  /'; judge "$d"
}
empty() {
  echo "== empty: a module with no deep test (R1: its plan's one identifier without children is the engine root)"
  local d; d="$(fresh empty "$p2/NestedOnly.java")"; gr "$d" deep; show "$d"
  echo "  -- the engine root is no entry (R1's last sentence)"; judge "$d"
  echo "  -- the engine root is an entry (R1's \"an identifier with no children\")"; judge --engine-leaf "$d"
}
repo() {
  echo "== repo: R1's selection of every module of this checkout (Select.java on each deepTest's class path, classes and options)"
  local d="$out/repo" n=1 b="$out/repo" jars; while [ -e "$d" ]; do d="$b-$n"; n=$((n+1)); done; mkdir -p "$d/select"
  jars="$(find "${GRADLE_USER_HOME:-$HOME/.gradle}/caches/modules-2/files-2.1/org.junit.platform" -name 'junit-platform-*-1.14.4.jar' ! -name '*sources*' | tr '\n' ':')"
  javac -nowarn -proc:none -d "$d/select" -cp "$jars" "$set/r2/recorder/java/achates/deep/Select.java" 2>&1 | grep -v 'unknown enum constant\|apiguardian\|^[0-9]* warnings' || true
  ( cd "$root" && . scripts/gradle-env.sh && achates_gradle_env "$root" && ./gradlew -q -I "$set/tools/repo-selection.init.gradle.kts" \
      -Drv8f1.select="$d/select" -Drv8f1.out="$d" rv8f1Selection ) > "$d.log" 2>&1
  echo "  gradle rv8f1Selection -> exit $?"
  local f; for f in "$d"/*.tsv; do
    printf '  %-28s leaves=%-3s tests=%-3s templates/factories/class templates=%-3s issues=%s\n' "$(basename "$f" .tsv | tr _ :)" \
      "$(grep -c '^leaf' "$f")" "$(grep -c '^leaf.TEST' "$f")" "$(grep -c '^leaf.CONTAINER' "$f")" "$(grep -c '^issue' "$f")"
  done
  grep -h '^issue' "$d"/*.tsv | sort | uniq -c | sed 's/^/  /' | cut -c1-200
}
mode="${1:-all}"
case "$mode" in
  all) green; round1; late; oom; kill9; union; disabled; predelete; nested; issues; empty; repo ;;
  green|round1|late|oom|union|disabled|predelete|nested|issues|empty|repo) "$mode" ;;
  kill) kill9 ;;
  *) echo "usage: probes2.sh all|green|round1|late|oom|kill|union|disabled|predelete|nested|issues|empty|repo [<repo root>]" >&2; exit 2 ;;
esac
exit 0
