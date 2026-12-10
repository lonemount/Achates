#!/usr/bin/env bash
# Reviewer step of M5-T8-f1 on the diff, round 3 (docs/reviews/M5-T8-f1.md): the record directory as a PathProperties location
# (19d75c78, round 2's F1). Through the real step, a deep result stored by one checkout is found by a checkout at another path
# (M3-T12 (b) for deepTest, which review/M3-T12 pins at the key), and the record restored there is judged as it was where it was
# made (K3: the same declared inputs, the same verdict).
# Two scratch projects shaped like probes4.sh's (an includeBuild of a build-logic, a copy of frontend/deepverdict, modules a and b),
# X and Y, at two paths of different lengths under one fresh directory build/rv8f1r3p5.*; the checkout's Gradle home, so one local
# build cache. Each mode runs `scripts/deep-verdict.sh --project <X> :a -- --offline --info`, then the same on Y, and prints both
# keys of :a:deepTest, the task's outcome lines, the judge's rows (project path cut) and whether Y's selection and record equal X's.
#   probes5.sh <mode>...      modes: green (12 entries, ok) plat2 (round 3's listener: two files from one JVM, red)
#   PROBES5_LOGIC=<dir>       the build-logic to include (default: the checkout's). The control is round 2's (7f4b3ceb, line 81 a
#                             Test.systemProperty with the absolute path): PROBES5_EXPECT=miss, Y must then run the tests itself.
# Exit 1 when an expectation fails: by default Y's task is FROM-CACHE under X's key, and its rows, selection and record are X's.
# One Gradle build at a time, under nice; a mode is two builds (a few minutes on a busy host). Not a gate set: a record.
set -uo pipefail
here="$(cd "$(dirname "$0")" && pwd)"; root="$(cd "$here/../../../.." && pwd)"
logic="$(cd "${PROBES5_LOGIC:-$root/build-logic}" && pwd)"; expect="${PROBES5_EXPECT:-hit}"
mkdir -p "$root/build"; base="$(mktemp -d "$root/build/rv8f1r3p5.XXXXXX")"
X="$base/x/proj"; Y="$base/y/a-longer-directory/proj"
src="$here/consumer/src/test/java/p"; p2="$here/r2/plants"; p3="$here/r3/plants"
green_set=("$src/Plain.java" "$src/Params.java" "$src/ParamClass.java" "$src/Outer.java" "$src/Overloads.java" "$p2/FullFactory.java" "$p2/Ids.java")
fails=0; bad() { echo "  FAIL $*"; fails=$((fails + 1)); }

setup() {   # setup <project>
  local s="$1"
  mkdir -p "$s/gradle" "$s/scripts"
  cp "$root/gradle/libs.versions.toml" "$s/gradle/"; cp "$root/gradle.properties" "$s/"; cp "$root/scripts/jar-complete.sh" "$s/scripts/"
  cp -r "$root/frontend/deepverdict" "$s/recorder"; rm -rf "$s/recorder/build"
  cat > "$s/settings.gradle" <<EOF
pluginManagement { includeBuild('$logic') }
rootProject.name = 'rv8f1r3'
dependencyResolutionManagement { repositories { mavenCentral() } }
include(':a', ':b', ':frontend:deepverdict')
project(':frontend:deepverdict').projectDir = file('recorder')
EOF
}
reset() {   # reset <project> <java files>...: as probes4.sh's reset
  local s="$1" m f; shift
  for m in a b; do
    rm -rf "$s/$m"; mkdir -p "$s/$m/src/test/java/p"
    cat > "$s/$m/build.gradle" <<'EOF'
plugins { id 'achates.java-module' }
dependencies { testImplementation libs.junit.platform.launcher }   // Nesting.java runs a launcher of its own
tasks.withType(JavaCompile).configureEach { options.compilerArgs.add('-Xlint:-serial') }
EOF
  done
  for f in "$@"; do cp "$f" "$s/a/src/test/java/p/"; done
}
listener() {   # listener <project>: round 3's plant, as probes4.sh's plat2
  local s="$1"
  mkdir -p "$s/a/src/test/java/org/junit/platform/zz" "$s/a/src/test/resources/META-INF/services"
  cp "$p3/zz/Nesting.java" "$s/a/src/test/java/org/junit/platform/zz/"
  echo org.junit.platform.zz.Nesting > "$s/a/src/test/resources/META-INF/services/org.junit.platform.launcher.TestExecutionListener"
  echo "tasks.named('deepTest') { systemProperty 'nesting.target', 'p.Plain'; systemProperty 'nesting.deep', 'true' }" >> "$s/a/build.gradle"
}
key=() outcome=() row=() cur=
run() {   # run <project> <slot>: the real step on :a; key, outcome and row into slot 0 (X) or 1 (Y)
  local s="$1" i="$2" log="$1/../$cur.step.log" rc
  nice -n 10 bash "$root/scripts/deep-verdict.sh" --project "$s" :a -- --offline --info > "$log" 2>&1; rc=$?
  key[i]="$(grep -o "Build cache key for task ':a:deepTest' is [0-9a-f]*" "$log" | tail -1 | awk '{print $NF}')"
  outcome[i]="$(grep -E "^> Task :a:deepTest( |$)" "$log" | tail -1)"
  row[i]="$(grep '^deep verdict:' "$log" | tail -1 | sed "s|$s/||g")"
  echo "  ${s#"$base/"}: step exit $rc; key ${key[i]:-none}; ${outcome[i]:-no task line}"
  echo "    $(grep -c . <(ls "$s/a/build/deep-record" 2>/dev/null)) record file(s); ${row[i]}"
}
pair() {   # pair <case> <files>... [-- listener]: the case in X, then in Y, then the comparison
  local c="$1" lst=0 f files=(); shift; cur="$c"
  for f in "$@"; do if [ "$f" = --listener ]; then lst=1; else files+=("$f"); fi; done
  echo "== $c"
  for s in "$X" "$Y"; do reset "$s" "${files[@]}"; [ "$lst" = 1 ] && listener "$s"; done
  run "$X" 0; run "$Y" 1
  [ -n "${key[0]}" ] && [ -n "${key[1]}" ] || bad "$c: a key is missing (X ${key[0]:-none}, Y ${key[1]:-none})"
  if [ "$expect" = hit ]; then
    [ "${key[0]}" = "${key[1]}" ] || bad "$c: the keys differ at the other path"
    [ "${outcome[1]}" = "> Task :a:deepTest FROM-CACHE" ] || bad "$c: Y did not restore X's result: ${outcome[1]:-no task line}"
    [ "${row[0]}" = "${row[1]}" ] || bad "$c: the rows differ: X [${row[0]}], Y [${row[1]}]"
    diff -r "$X/a/build/deep-record" "$Y/a/build/deep-record" > /dev/null || bad "$c: Y's record is not X's"
    diff "$X/a/build/deep-selection.tsv" "$Y/a/build/deep-selection.tsv" > /dev/null || bad "$c: Y's selection is not X's"
  else
    [ "${key[0]}" != "${key[1]}" ] || bad "$c (control): the keys are equal at the other path"
    [ "${outcome[1]}" = "> Task :a:deepTest" ] || bad "$c (control): Y did not run the tests itself: ${outcome[1]:-no task line}"
  fi
  case "$c" in
    green) [[ ${row[1]} == *'-> ok' ]] || bad "$c: Y's row is not ok";;
    plat2) [[ ${row[1]} == *'-> RED (c) a: second file from worker JVM: '* ]] || bad "$c: Y's row is not red by the second file";;
  esac
}
green() { pair green "${green_set[@]}"; }
plat2() { pair plat2 "$src/Plain.java" "$p2/NestedOnly.java" --listener; }

[ "$#" -gt 0 ] || { echo "usage: probes5.sh <mode>... (green plat2)" >&2; exit 2; }
echo "# probes5.sh $*, $(git -C "$root" rev-parse --short HEAD), build-logic ${logic#"$root/"}, expect $expect, $(date -u +%FT%TZ), 1-minute load $(cut -d' ' -f1 /proc/loadavg), $(nproc) CPUs"
echo "# scratch ${base#"$root/"}"
setup "$X"; setup "$Y"
for m in "$@"; do "$m"; done
echo "# end $(date -u +%FT%TZ), 1-minute load $(cut -d' ' -f1 /proc/loadavg); $fails failure(s)"
[ "$fails" = 0 ]
