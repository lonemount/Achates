#!/usr/bin/env bash
# C1-S2-f3 (M2-T2b finding): review/M2-T2b's class path, then MinCycle <out> (the shrunk case) or Probe346 <k> <seed> <out> (one graph of `Nop graphs`).
# Usage: docs/reviews/C1-S2-f3/probe.sh <repo root> <work dir> MinCycle <out dir>; e.g. probe.sh . build/c1s2f3 MinCycle build/c1s2f3/min
set -u
root="$(cd "${1:?usage: probe.sh <repo root> <work dir> MinCycle <out> | Probe346 <k> <seed> <out>}" && pwd)"; shift; tmp="$(mkdir -p "$1" && cd "$1" && pwd)"; shift; here="$root/tests/fixtures/review/M2-T2b"; probes="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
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
javac -proc:none -cp "$cp" -d "$tmp/tools" "$here"/../M2-T1a/tools/*.java "$here"/../M2-T1d/tools/*.java "$here"/../M2-T1e/tools/*.java "$here/../M2-T2a/tools/Structure.java" "$here"/tools/*.java "$probes"/*.java || exit 1
main="$1"; shift; java -Xss256m -cp "$cp:$tmp/tools" "$main" "$@"
