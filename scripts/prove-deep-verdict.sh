#!/usr/bin/env bash
# Scratch consumers of the real convention plugin, selector, recorder and step. No fixture is edited.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$root/build"
scratch="$(mktemp -d "$root/build/deep-verdict-proof.XXXXXX")"
rv="$root/tests/fixtures/review/M5-T8-f1"
mkdir -p "$scratch/gradle" "$scratch/scripts" "$scratch/a/src/test/java/p" "$scratch/b/src/test/java/p"
cp "$root/gradle/libs.versions.toml" "$scratch/gradle/"
cp "$root/gradle.properties" "$scratch/"
cp "$root/scripts/jar-complete.sh" "$scratch/scripts/"
cat > "$scratch/settings.gradle" <<EOF2
pluginManagement { includeBuild('$root/build-logic') }
rootProject.name = 'deep-verdict-proof'
dependencyResolutionManagement { repositories { mavenCentral() } }
include(':a', ':b', ':frontend:deepverdict')
project(':frontend:deepverdict').projectDir = file('$root/frontend/deepverdict')
EOF2
# The recorder is built inside the scratch checkout too, so no competing build can modify its output.
cp -r "$root/frontend/deepverdict" "$scratch/recorder"
rm -rf "$scratch/recorder/build"
sed -i "s|file('$root/frontend/deepverdict')|file('recorder')|" "$scratch/settings.gradle"
base_build() {
  cat > "$scratch/$1/build.gradle" <<'EOF2'
plugins { id 'achates.java-module' }
dependencies { testImplementation libs.junit.platform.launcher }
// Reviewer's throwable plants predate -Xlint:serial. Keep every other production compile check.
tasks.withType(JavaCompile).configureEach { options.compilerArgs.add('-Xlint:-serial') }
EOF2
}
reset() {
  local file
  rm -rf "$scratch/a/src/test" "$scratch/b/src/test"
  mkdir -p "$scratch/a/src/test/java/p" "$scratch/b/src/test/java/p"
  base_build a; base_build b
  for file in "$@"; do cp "$file" "$scratch/a/src/test/java/p/"; done
}
checks=0
run() {
  local expected=$1 label=$2 rc=0; shift 2
  bash "$root/scripts/deep-verdict.sh" --project "$scratch" "$@" -- --offline --build-cache > "$scratch/$label.log" 2>&1 || rc=$?
  if [[ $expected == ok && $rc != 0 || $expected == red && $rc == 0 ]]; then
    cat "$scratch/$label.log"; echo "deep proof FAIL: $label expected $expected, exit $rc"; exit 1
  fi
  # A compile/configuration error must never masquerade as a caught worker failure.
  if rg -q 'Compilation failed|Could not compile|circular dependency|Could not resolve|does not exist|cannot find symbol' "$scratch/$label.log"; then
    cat "$scratch/$label.log"; echo "deep proof harness failure: $label"; exit 1
  fi
  if ! rg -q '^deep verdict: modules=' "$scratch/$label.log"; then
    cat "$scratch/$label.log"; echo "deep proof harness failure: $label did not reach the judge"; exit 1
  fi
  rg '^deep verdict:' "$scratch/$label.log" | tail -1
  checks=$((checks + 1)); echo "deep proof $label: $expected"
}
plain="$rv/consumer/src/test/java/p/Plain.java"
reset "$plain"; run ok pass :a
reset
cat > "$scratch/a/src/test/java/p/FailingRecord.java" <<'EOF2'
package p;
import org.junit.jupiter.api.*;
@Tag("deep") class FailingRecord {
 @Test void fails() { Assertions.fail("earlier execution plant"); }
}
EOF2
echo "tasks.named('deepTest') { ignoreFailures = true }" >> "$scratch/a/build.gradle"
run red earlier-failing-record :a
rg -qF 'RED (d)' "$scratch/earlier-failing-record.log"

# Leave that honest failing record in place. A direct execution must replace it
# before Gradle snapshots deepRecord into the cache. The per-proof nonce makes
# this first passing execution a cache miss without changing its second run.
reset "$plain"
printf "tasks.named('deepTest') { inputs.property 'deepProofNonce', '%s' }\n" "${scratch##*/}" >> "$scratch/a/build.gradle"
direct_rc=0
"$root/gradlew" -p "$scratch" --console=plain :a:deepTest --offline --build-cache > "$scratch/direct-after-stale.log" 2>&1 || direct_rc=$?
if [[ $direct_rc != 0 ]] || rg -q ':a:deepTest FROM-CACHE' "$scratch/direct-after-stale.log"; then
  cat "$scratch/direct-after-stale.log"; echo "deep proof FAIL: direct execution after stale record, exit $direct_rc"; exit 1
fi
if ! java "$root/frontend/deepverdict/src/main/java/achates/deep/Judge.java" --exit "$direct_rc" "$scratch/a" > "$scratch/direct-after-stale-judge.log" 2>&1; then
  cat "$scratch/direct-after-stale-judge.log"; echo 'deep proof FAIL: the direct execution kept the earlier failing record'; exit 1
fi
checks=$((checks + 1)); echo 'deep proof direct-after-stale: ok'

# R3 deletion breaks up-to-date and restores both outputs from that passing cache entry.
run ok cache-pass :a
rg -q ':a:deepTest FROM-CACHE' "$scratch/cache-pass.log"
for file in BeforeAllAbort Skips; do
  reset "$rv/consumer/src/test/java/p/$file.java"; run red "$file" :a
done
for shape in disabled assumption; do
  reset
  if [[ $shape == disabled ]]; then method='@Disabled @Test void m() {}';
  else method='@Test void m() { Assumptions.assumeTrue(false); }'; fi
  cat > "$scratch/a/src/test/java/p/Skip.java" <<EOF2
package p;
import org.junit.jupiter.api.*;
@Tag("deep") class Skip { $method }
EOF2
  run red "$shape-alone" :a
done
for file in HaltH HaltE ListenerThrow TwoTemplates; do
  reset "$rv/consumer/plants/$file.java"; run red "$file" :a
done
for file in LateTemplate LateFactory LateClassTemplate LateAfterAll LateUnreportable; do
  reset "$rv/r2/plants/$file.java"; run red "$file" :a
done
reset "$rv/r2/plants/LateTemplate.java"
run red cache-cut-first :a
run red cache-cut-restored :a
rg -q ':a:deepTest FROM-CACHE' "$scratch/cache-cut-restored.log"
for file in ClassTemplateZero FactoryEmptyContainer; do
  reset "$rv/r3/standin/$file.java"; run red "$file" :a
done
reset "$rv/r3/plants/ZeroClass.java"; run red class-zero-entry :a
# A genuinely failing invocation and an empty factory alone.
reset
cat > "$scratch/a/src/test/java/p/Failing.java" <<'EOF2'
package p;
import org.junit.jupiter.api.*;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;
@Tag("deep") class Failing {
 @ParameterizedTest @ValueSource(ints={1,2}) void m(int n) { Assertions.assertEquals(1,n); }
}
EOF2
run red failing-invocation :a
reset
cat > "$scratch/a/src/test/java/p/Empty.java" <<'EOF2'
package p;
import org.junit.jupiter.api.*;
import java.util.stream.Stream;
@Tag("deep") class Empty { @TestFactory Stream<DynamicTest> f() { return Stream.empty(); } }
EOF2
run red empty-factory :a
reset
cat > "$scratch/a/src/test/java/p/Fail.java" <<'EOF2'
package p;
import org.junit.jupiter.api.*;
@Tag("deep") class Fail { @Test void f() { Assertions.fail("plant"); } }
EOF2
run red failure :a
reset "$plain" "$rv/consumer/src/test/java/p/Params.java"
# --tests is intentionally not used by selection; narrowing execution below it is red.
bash "$root/scripts/deep-verdict.sh" --project "$scratch" :a -- --offline --tests p.Plain > "$scratch/filter.log" 2>&1 && { echo 'filter incorrectly ok'; exit 1; }
rg -q '\(f\)' "$scratch/filter.log"; checks=$((checks+1)); echo 'deep proof filter: red'
reset "$plain"; run ok before-disable :a
echo "tasks.named('deepTest') { enabled = false }" >> "$scratch/a/build.gradle"
run red disabled :a
reset "$plain"
bash "$root/scripts/deep-verdict.sh" --project "$scratch" :a -- --offline --test-dry-run > "$scratch/dryrun.log" 2>&1 && { echo 'dryrun incorrectly ok'; exit 1; }
rg -q '\(c\)' "$scratch/dryrun.log"; checks=$((checks+1)); echo 'deep proof dryrun: red'
reset "$rv/r2/plants/Same.java"
cp "$rv/r2/plants/Same.java" "$scratch/b/src/test/java/p/"
echo "tasks.named('deepTest') { systemProperty 'same.halt', 'true' }" >> "$scratch/b/build.gradle"
run red modules-same-name :a :b
reset "$plain" "$rv/r3/standin/NesterDeep.java"; run ok nested-launcher :a
reset "$rv/r2/plants/LateTemplate.java"
echo "tasks.named('deepTest') { forkEvery = 1 }" >> "$scratch/a/build.gradle"
run red fork-late-halt :a
reset "$rv/r2/plants/LateTemplate.java"
echo "tasks.named('deepTest') { systemProperty 'junit.jupiter.execution.parallel.enabled', 'true'; systemProperty 'junit.jupiter.execution.parallel.mode.default', 'concurrent' }" >> "$scratch/a/build.gradle"
run red parallel-late-halt :a
reset "$rv/r3/plants/ExitThread.java" "$rv/r3/plants/ExitThreadZ.java"
run red thread-exit :a
# A listener in a namespace the caller walk skips: two records with the same pid/start instant must be red.
reset "$plain"
mkdir -p "$scratch/a/src/test/java/org/junit/platform/zz" "$scratch/a/src/test/resources/META-INF/services"
cp "$rv/r3/plants/zz/Nesting.java" "$scratch/a/src/test/java/org/junit/platform/zz/"
printf '%s\n' org.junit.platform.zz.Nesting > "$scratch/a/src/test/resources/META-INF/services/org.junit.platform.launcher.TestExecutionListener"
echo "tasks.named('deepTest') { systemProperty 'nesting.target', 'p.Plain'; systemProperty 'nesting.deep', 'true' }" >> "$scratch/a/build.gradle"
run red impersonating-listener :a
rg -q 'second file from worker JVM' "$scratch/impersonating-listener.log"
echo "deep verdict proof: $checks checks passed; logs: $scratch"
