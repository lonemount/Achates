#!/usr/bin/env bash
set -euo pipefail
root=$(git rev-parse --show-toplevel)
cd "$root"
scratch="$root/build/m6-p1-f1/part7b/census"
mkdir -p "$scratch/achates/jvmrun"
# Product sources stay in place; the judge reads this scratch copy instead.
sed '$d' frontend/jvmrun/src/main/java/achates/jvmrun/Worker.java > "$scratch/achates/jvmrun/Worker.java"
cat >> "$scratch/achates/jvmrun/Worker.java" <<'JAVA'
  private void plantedReader() throws java.io.IOException {
    new achates.verify.ChildLines(process).readLine();
  }
}
JAVA
cp=$(cat build/m6-p1-f1/jvmrun-test-classpath.txt)
set +e
ACHATES_CACHE="$scratch/store" java -Xmx512m -XX:TieredStopAtLevel=1 -XX:+UseSerialGC \
  -Dachates.output.jvmrun.sources="$scratch" \
  -Dachates.output.conformance.sources="$root/frontend/conformance/src/main/java" \
  -Dachates.output.diff.sources="$root/frontend/diff/src/main/java" \
  -Dachates.output.verify.sources="$root/frontend/verify/src/main/java" \
  -cp "$cp" docs/notes/m6-p1-f1-tools/PlantJudge.java achates.jvmrun.OutputConstructionTest \
  > docs/notes/m6-p1-f1-data/part7b/census-red.log 2>&1
result=$?
set -e
echo "census planted exit=$result"
[ "$result" = 1 ]
