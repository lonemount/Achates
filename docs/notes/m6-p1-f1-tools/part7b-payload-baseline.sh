#!/usr/bin/env bash
set -euo pipefail
root=$(git rev-parse --show-toplevel)
cd "$root"
scratch="$root/build/m6-p1-f1/part7b"
# The fixed e22e5c9b classes are compiled by the saved key-baseline script.
baseline_cp="$scratch/baseline-classes/verify:$scratch/baseline-classes/jvmrun:$scratch/baseline-classes/conformance:$scratch/baseline-classes/diff"
for module in jvmrun conformance; do
  cp=$(cat "build/m6-p1-f1/$module-test-classpath.txt")
  if [ "$module" = jvmrun ]; then test=achates.jvmrun.FramingPayloadTest; else test=achates.conformance.FramingBatchTest; fi
  set +e
  ACHATES_CACHE="$scratch/store-red-$module" java -Xmx512m -XX:TieredStopAtLevel=1 -XX:+UseSerialGC \
    -cp "$baseline_cp:$cp" docs/notes/m6-p1-f1-tools/PlantJudge.java "$test" \
    > "docs/notes/m6-p1-f1-data/part7b/baseline-$module-payload.log" 2>&1
  result=$?
  set -e
  echo "$module baseline exit=$result"
  [ "$result" = 1 ]
done
cp=$(cat build/m6-p1-f1/conformance-test-classpath.txt)
set +e
ACHATES_CACHE="$scratch/store-red-harness" java -Xmx512m -XX:TieredStopAtLevel=1 -XX:+UseSerialGC \
  -Dachates.frame.batch.source="$scratch/baseline/frontend/conformance/src/main/java/achates/conformance/JvmBatch.java" \
  -cp "$baseline_cp:$cp" docs/notes/m6-p1-f1-tools/PlantJudge.java achates.conformance.FramingHarnessTest \
  > docs/notes/m6-p1-f1-data/part7b/baseline-harness-payload.log 2>&1
result=$?
set -e
echo "harness baseline exit=$result"
[ "$result" = 1 ]
