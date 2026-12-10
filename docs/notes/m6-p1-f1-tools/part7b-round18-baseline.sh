#!/usr/bin/env bash
# Round-18 payload plants against the separately compiled e22e5c9b archive.
set -euo pipefail
root=$(git rev-parse --show-toplevel)
cd "$root"
scratch="$root/build/m6-p1-f1/part7b"
logs="$root/docs/notes/m6-p1-f1-data/part7b/round18"
mkdir -p "$logs"
baseline_cp="$scratch/baseline-classes/verify:$scratch/baseline-classes/jvmrun:$scratch/baseline-classes/conformance:$scratch/baseline-classes/diff"
for item in jvmrun.FramingPayloadTest jvmrun.MissingSuperclassPayloadTest conformance.FramingBatchTest conformance.FramingHarnessTest; do
  module=${item%%.*}
  cp=$(cat "build/m6-p1-f1/$module-test-classpath.txt")
  set +e
  ACHATES_CACHE="$scratch/round18-store-red-$item" java -Xmx512m -XX:TieredStopAtLevel=1 -XX:+UseSerialGC \
    -Dachates.frame.batch.source="$scratch/baseline/frontend/conformance/src/main/java/achates/conformance/JvmBatch.java" \
    -cp "$baseline_cp:$cp" docs/notes/m6-p1-f1-tools/PlantJudge.java "achates.$item" \
    > "$logs/red-$item.log" 2>&1
  result=$?
  set -e
  echo "$item baseline exit=$result (expected 1)"
  test "$result" = 1
done
