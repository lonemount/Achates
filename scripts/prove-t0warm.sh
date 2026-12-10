#!/usr/bin/env bash
# Check the tier split and Gradle's real cache/invalidation behavior in small, isolated projects.
# No fixture, shared seed, or production source is changed. Run from any directory.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$root/build"
scratch="$(mktemp -d "$root/build/t0warm-proof.XXXXXX")"
# The seed must grow after its first publication, and an already seeded checkout must refresh too.
seed_env() {
  env -i PATH="$PATH" ACHATES_IN_CONTAINER=1 GRADLE_USER_HOME="$scratch/shared" \
    ACHATES_CACHE="$scratch/cache" sh -c '. "$1/scripts/gradle-env.sh"; achates_gradle_env "$2"; if [ "$3" = publish ]; then achates_gradle_seed_publish "$2"; fi' \
    sh "$root" "$1" "${2:-pull}"
}
for project in seed-producer seed-consumer; do
  mkdir -p "$scratch/$project/gradle/wrapper"
  cp "$root/gradle/wrapper/gradle-wrapper.properties" "$scratch/$project/gradle/wrapper/"
done
seed_env "$scratch/seed-producer"
version="$(sed -n 's/^distributionUrl=.*gradle-\([0-9][0-9.]*\)-.*/\1/p' "$root/gradle/wrapper/gradle-wrapper.properties")"
producer_cache="$scratch/seed-producer/.gradle-user/caches/$version"
key_a=00112233445566778899aabbccddeeff
key_b=fedcba9876543210fedcba9876543210
mkdir -p "$producer_cache/kotlin-dsl/scripts/$key_a" "$producer_cache/transforms/$key_a"
echo first > "$producer_cache/kotlin-dsl/scripts/$key_a/compiled"
echo first > "$producer_cache/transforms/$key_a/metadata.bin"
seed_env "$scratch/seed-producer" publish
seed_env "$scratch/seed-consumer"
mkdir -p "$producer_cache/kotlin-dsl/scripts/$key_b" "$producer_cache/kotlin-dsl/accessors/$key_b-PS" \
  "$producer_cache/transforms/$key_b" "$producer_cache/transforms/$key_b-in-progress"
echo later > "$producer_cache/kotlin-dsl/scripts/$key_b/compiled"
echo accessor > "$producer_cache/kotlin-dsl/accessors/$key_b-PS/compiled"
echo later > "$producer_cache/transforms/$key_b/metadata.bin"
echo partial > "$producer_cache/transforms/$key_b-in-progress/metadata.bin"
echo locked > "$producer_cache/transforms/transforms.lock"
seed_env "$scratch/seed-producer" publish
touch -t 200001010000 "$scratch/seed-consumer/.gradle-user/.seeded"
seed_env "$scratch/seed-consumer"
consumer_cache="$scratch/seed-consumer/.gradle-user/caches/$version"
[ "$(cat "$consumer_cache/kotlin-dsl/scripts/$key_b/compiled")" = later ]
[ "$(cat "$consumer_cache/kotlin-dsl/accessors/$key_b-PS/compiled")" = accessor ]
[ "$(cat "$consumer_cache/transforms/$key_b/metadata.bin")" = later ]
[ ! -e "$consumer_cache/transforms/$key_b-in-progress" ]
[ ! -e "$consumer_cache/transforms/transforms.lock" ]
[ "$(cat "$consumer_cache/kotlin-dsl/scripts/$key_a/compiled")" = first ]
echo 't0warm seed proof: later compiler workspaces reach an existing home; locks and temporary workspaces stay out.'
if [ "${1:-}" = --seed-only ]; then exit 0; fi
make_project() {
  local dest=$1
  mkdir -p "$dest/gradle" "$dest/src/main/java" "$dest/src/test/java"
  cp "$root/gradle/libs.versions.toml" "$dest/gradle/"
  cp "$root/gradle.properties" "$dest/"
  cat > "$dest/settings.gradle" <<EOF
pluginManagement { includeBuild('$root/build-logic') }
rootProject.name = 't0warm-proof'
dependencyResolutionManagement { repositories { mavenCentral() } }
include(':frontend:deepverdict')
project(':frontend:deepverdict').projectDir = file('$root/frontend/deepverdict')
EOF
  echo "plugins { id 'achates.java-module' }" > "$dest/build.gradle"
  # VerifyClasses reads the root's script; these are copies, never rewritten production files.
  mkdir -p "$dest/scripts"
  cp "$root/scripts/jar-complete.sh" "$dest/scripts/"
  cat > "$dest/src/main/java/Value.java" <<'EOF'
public final class Value { public static int get() { return 1; } }
EOF
  cat > "$dest/src/test/java/TierTest.java" <<'EOF'
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.assertEquals;
public final class TierTest {
  @Test void untagged() { assertEquals(1, Value.get()); }
  @Tag("fast") @Test void fast() { assertEquals(1, Value.get()); }
  @Tag("gate") @Test void gate() { assertEquals(1, Value.get()); }
  @Tag("deep") @Test void deep() { assertEquals(1, Value.get()); }
  @Tag("gate") @Tag("deep") @Test void gateAndDeep() { assertEquals(1, Value.get()); }
}
EOF
}
gw() { "$root/gradlew" -p "$1" --offline --console=plain --build-cache "${@:2}"; }
expect_cases() {
  local xml=$1 expected=$2 actual
  actual="$(sed -n 's/.*<testcase name="\([^"]*\)".*/\1/p' "$xml" | sort | paste -sd ',')"
  [ "$actual" = "$expected" ] || { echo "wrong cases in $xml: $actual (wanted $expected)" >&2; exit 1; }
}
make_project "$scratch/producer"
gw "$scratch/producer" build > "$scratch/producer.log" 2>&1
expect_cases "$scratch/producer/build/test-results/test/TEST-TierTest.xml" 'fast(),untagged()'
expect_cases "$scratch/producer/build/test-results/gateTest/TEST-TierTest.xml" 'gate()'
make_project "$scratch/consumer"
gw "$scratch/consumer" -Pachates.t0=true test --info > "$scratch/consumer.log" 2>&1
rg -q '^> Task :test FROM-CACHE$' "$scratch/consumer.log"
! rg -q '^> Task :gateTest' "$scratch/consumer.log"
expect_cases "$scratch/consumer/build/test-results/test/TEST-TierTest.xml" 'fast(),untagged()'
gw "$scratch/consumer" deepTest > "$scratch/deep.log" 2>&1
expect_cases "$scratch/consumer/build/test-results/deepTest/TEST-TierTest.xml" 'deep(),gateAndDeep()'
sed -i 's/return 1;/return 2;/' "$scratch/consumer/src/main/java/Value.java"
if gw "$scratch/consumer" -Pachates.t0=true test --info > "$scratch/changed.log" 2>&1; then
  echo 'changed source incorrectly passed' >&2; exit 1
fi
rg -q '^> Task :test FAILED$' "$scratch/changed.log"
rg -q '2 tests completed, 2 failed' "$scratch/changed.log"
echo "t0warm proof: normal build covers fast + untagged + gate; fresh T0 restores only fast + untagged; deep covers deep + gate/deep; changed source runs and fails both tests. Logs: $scratch"
