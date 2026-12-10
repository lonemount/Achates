#!/usr/bin/env bash
# Review set M5-T8-f1, the reviewer step on the builder's diff (docs/reviews/M5-T8-f1.md, "Reviewer step on the diff"; README).
#   run.sh [<repo root>] [--power]
# Compiles the branch's frontend/deepverdict sources (Judge, Recorder, Select) with tools/Drive4.java and tools/ReviewWorker.java, and the
# plants of rounds 1 to 3 that the checks use, then runs Drive4 in one JVM (since M5-T1-f1 with ACHATES_DEEP_RECORD, the recorder's
# channel; a second JVM runs the green case without it):
#   - the pins (expected/pins/<case>/: the selections and records of probes4.sh's runs through the real step, Gradle 8.10's worker and
#     the branch's recorder) judged again: each row must equal the pinned one (R4 (a) to (h); R3-N1's one file per worker JVM);
#   - R3-N1 without Gradle: a listener in org.junit.platform.zz that runs a launcher at the worker's plan start leaves two files from one
#     JVM, which must be red, on the module's deep class and under a narrowed worker plan; the same classes without it, ok and red (f).
# --power runs the same on a copy of Judge.java without the one-file-per-JVM rule: plat2 and plat4 must then read `ok`.
# No Gradle and no CLI: the JDK, and the JUnit jars of the dependency cache (versions from gradle/libs.versions.toml). One JVM at a time.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
power=0; args=()
for a in "$@"; do if [ "$a" = --power ]; then power=1; else args+=("$a"); fi; done
root="$(cd "${args[0]:-$here/../../../..}" && pwd)"
J=(-XX:ActiveProcessorCount=1 -XX:+UseSerialGC -XX:TieredStopAtLevel=1 -Xshare:auto)
t="$(mktemp -d "${TMPDIR:-/tmp}/rv8f1d.XXXXXX")"; trap 'rm -rf "$t"' EXIT

junit="$(sed -n 's/^junit *= *"\([0-9.]*\)".*/\1/p' "$root/gradle/libs.versions.toml")"
[ -n "$junit" ] || { echo "run.sh: no junit version in gradle/libs.versions.toml"; exit 1; }
platform="1.${junit#5.}"
caches=()
for c in "${GRADLE_USER_HOME:-}/caches" "${GRADLE_RO_DEP_CACHE:-}" "${ACHATES_GRADLE_SHARED_HOME:-}/caches" "$root/.gradle-user/caches" "$HOME/.gradle/caches"; do
  [ -d "$c/modules-2/files-2.1" ] && caches+=("$c/modules-2/files-2.1")
done
jar() {   # jar <group> <artifact> [<version>]: the jar from the first cache that has it; the highest version when none is given
  local c f
  for c in "${caches[@]}"; do
    f="$(find "$c/$1/$2/${3:-}" -name "$2-*.jar" ! -name '*-sources.jar' ! -name '*-javadoc.jar' 2>/dev/null | sort -V | tail -1)"
    [ -n "$f" ] && { echo "$f"; return 0; }
  done
  echo "run.sh: $1:$2:${3:-any} is in no dependency cache (${caches[*]:-none})" >&2; return 1
}
cp=""
for g in "org.junit.platform junit-platform-launcher $platform" "org.junit.platform junit-platform-engine $platform" \
         "org.junit.platform junit-platform-commons $platform" "org.junit.jupiter junit-jupiter-api $junit" \
         "org.junit.jupiter junit-jupiter-engine $junit" "org.junit.jupiter junit-jupiter-params $junit" \
         "org.opentest4j opentest4j" "org.apiguardian apiguardian-api"; do
  # shellcheck disable=SC2086
  cp="$cp:$(jar $g)"
done
cp="${cp#:}"

dv="$root/frontend/deepverdict/src/main"
main=("$dv/java/achates/deep/Judge.java" "$dv/java/achates/deep/Recorder.java" "$dv/java/achates/deep/Select.java")
if [ "$power" = 1 ]; then   # the plant: the branch's Judge without its one-file-per-JVM line (it must be there to be removed)
  mkdir -p "$t/power"
  grep -v 'second file from worker JVM' "$dv/java/achates/deep/Judge.java" > "$t/power/Judge.java"
  [ "$(wc -l < "$t/power/Judge.java")" = "$(( $(wc -l < "$dv/java/achates/deep/Judge.java") - 1 ))" ] \
    || { echo "run.sh --power: Judge.java has no single line with the one-file-per-JVM rule"; exit 1; }
  main[0]="$t/power/Judge.java"
fi
mkdir -p "$t/main" "$t/plants"
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 --release 21 -nowarn -d "$t/main" -cp "$cp" \
  "${main[@]}" "$here/tools/ReviewWorker.java" "$here/tools/Drive4.java"
src="$here/consumer/src/test/java/p"
javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 --release 21 -nowarn -d "$t/plants" -cp "$cp" \
  "$src/Plain.java" "$src/Params.java" "$src/ParamClass.java" "$src/Outer.java" "$src/Overloads.java" \
  "$here/r2/plants/FullFactory.java" "$here/r2/plants/Ids.java" "$here/r2/plants/NestedOnly.java" "$here/r3/plants/Other.java" \
  "$here/r3/plants/zz/Nesting.java"
# The recorder's service registration is the branch's resources directory, as on deepTest's class path.
# Since M5-T1-f1 the recorder reads its directory from ACHATES_DEEP_RECORD (deepTest's Test.environment; decision "M5-T1-f1, the tool
# JVM's arguments", item 5): one directory for this JVM, emptied before each case, its files moved to the case's module after it. Then
# the variable absent, in a second JVM: the recorder writes nothing, and the judge is red (no worker record).
rc=0
ACHATES_DEEP_RECORD="$t/record" java "${J[@]}" -cp "$t/main:$dv/resources:$cp" Drive4 "$t/run" "$t/plants" "$here/expected/pins" $([ "$power" = 1 ] && echo --power) || rc=1
env -u ACHATES_DEEP_RECORD java "${J[@]}" -cp "$t/main:$dv/resources:$cp" Drive4 "$t/run-absent" "$t/plants" "$here/expected/pins" --absent || rc=1
exit "$rc"
