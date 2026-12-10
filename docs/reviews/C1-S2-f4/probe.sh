#!/usr/bin/env bash
# C1-S2-f4 reviewer probes (L21's first bullet against 13.1, 13.2, 3.3, L15, L30/L33, section 7). review/M2-T2b's class path
# (the four product jars, ASM, Jackson, kotlinc's) and its judges (M2-T1a, M2-T1d, M2-T1e, M2-T2a tools, M2-T2b's Nop), with the
# probe classes of this directory; then runs one of them.
# Usage: docs/reviews/C1-S2-f4/probe.sh <repo root> <work dir> <Main> [args...]
#   Probes4 <out dir>            rounds 1 and 2's probes, judged against the round-4 text (exit 0 when none stands)
#   Probes5 <out dir>            round 3's probes: the findings F7 to F9, outside since round 4, and what held (exit 0 when none stands)
#   Probes6 <out dir>            rounds 4 and 5's probes: the walk's W1a to W2b, F10's five and A9 (outside the round-5 domain), the architect's
#                                R1, M1, V1 and the reviewer's X probes, N7, N8 and the measurements apart (exit 1 while a finding stands)
set -u
root="$(cd "${1:?usage: probe.sh <repo root> <work dir> <Main> [args]}" && pwd)"; shift; tmp="$(mkdir -p "$1" && cd "$1" && pwd)"; shift
here="$root/tests/fixtures/review/M2-T2b"; probes="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
( cd "$root" && ./gradlew -q :frontend:structure:jar :frontend:lift:jar :frontend:ir:jar :frontend:fixture:jar ) || exit 1
fixturecp="$(cd "$root" && ./gradlew -q -I "$here/tools/runtime-classpath.gradle" :frontend:fixture:reviewRuntimeClasspath 2>/dev/null | tail -1)"
version() { sed -n "s/^$1 = \"\([^\"]*\)\".*/\1/p" "$root/gradle/libs.versions.toml" | head -1; }
asm="$(version asm)"; jackson="$(version jackson)"
caches=""
for c in "${GRADLE_USER_HOME:-}/caches" "${GRADLE_RO_DEP_CACHE:-}" "${ACHATES_GRADLE_SHARED_HOME:-}/caches" "$root/.gradle-user/caches" "$HOME/.gradle/caches"; do
  case "$c" in /caches|"") continue ;; esac
  [ -d "$c/modules-2/files-2.1" ] && caches="$caches $c/modules-2/files-2.1"
done
jar() { for c in $caches; do f="$(find "$c/$1" -name "$2-$3.jar" 2>/dev/null | head -1)"; [ -n "$f" ] && { echo "$f"; return; }; done; }
cp="$root/frontend/structure/build/libs/structure-0.1.0.jar:$root/frontend/lift/build/libs/lift-0.1.0.jar:$root/frontend/ir/build/libs/ir-0.1.0.jar:$root/frontend/fixture/build/libs/fixture-0.1.0.jar"
for m in asm asm-tree asm-analysis asm-util; do cp="$cp:$(jar org.ow2.asm "$m" "$asm")"; done
cp="$cp:$(jar com.fasterxml.jackson.core jackson-core "$jackson"):$fixturecp"
echo "$cp" > "$tmp/cp.txt"
javac -proc:none -J-XX:TieredStopAtLevel=1 -cp "$cp" -d "$tmp/tools" "$here"/../M2-T1a/tools/*.java "$here"/../M2-T1d/tools/*.java "$here"/../M2-T1e/tools/*.java "$here/../M2-T2a/tools/Structure.java" "$here"/tools/*.java "$probes"/*.java || exit 1
main="$1"; shift; java -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -Xss256m -cp "$cp:$tmp/tools" "$main" "$@"
