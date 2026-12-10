#!/usr/bin/env bash
# Read-only baseline archive; compile each module separately so whole-module hash boundaries stay real.
set -euo pipefail
root=$(git rev-parse --show-toplevel)
cd "$root"
scratch="$root/build/m6-p1-f1/part7b"
mkdir -p "$scratch/baseline" docs/notes/m6-p1-f1-data/part7b
git archive e22e5c9b frontend/jvmrun/src/main/java frontend/conformance/src/main/java \
  frontend/diff/src/main/java frontend/verify/src/main/java versions.toml | tar -x -C "$scratch/baseline"
ACHATES_CACHE="$scratch/store-compile" ./gradlew :frontend:diff:testClasses :frontend:diff:imagePlantClasspath \
  --init-script docs/notes/m6-p1-f1-tools/classpaths.init.gradle --no-configuration-cache --console=plain
cp=$(cat build/m6-p1-f1/diff-test-classpath.txt)
baseline_cp=''
for module in verify jvmrun conformance diff; do
  classes="$scratch/baseline-classes/$module"
  mkdir -p "$classes"
  rg --files "$scratch/baseline/frontend/$module/src/main/java" -g '*.java' | sort > "$scratch/$module-sources.txt"
  javac --release 21 -cp "$baseline_cp:$cp" -d "$classes" @"$scratch/$module-sources.txt"
  baseline_cp="$baseline_cp:$classes"
done
cp "$scratch/baseline/versions.toml" "$scratch/baseline-classes/verify/achates-versions.toml"
ACHATES_CACHE="$scratch/store-key-archive" java -Xmx512m -XX:TieredStopAtLevel=1 -XX:+UseSerialGC \
  -cp "$baseline_cp:$cp" docs/notes/m6-p1-f1-tools/PlantJudge.java achates.diff.ConformanceKeyTest
