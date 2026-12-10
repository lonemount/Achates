#!/usr/bin/env bash
# Step 0, round 2 of C1-S4-f1: every case of tools/Late.java under every weave of variants.sh, each case in a JVM of its own,
# then tools/Sweep2.java on a fixture build of this tree. About 40 s of CPU.
#   harness.sh <repo root> <scratch dir>        (writes <scratch>/late.txt and <scratch>/sweep2.txt, and prints both)
# Needs the installed CLI. The fixture build reads the shared store below (--cache-below) and writes only <scratch>/cache.
# No run.sh: not a gate set.
set -euo pipefail
root="$(cd "$1" && pwd -P)"; s="$2"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
lib="$root/frontend/cli/build/install/achates/lib"
"$here/variants.sh" "$root" "$s" > "$s.variants.txt"
{
  java -XX:ActiveProcessorCount=1 -cp "$s/v/item1:$lib/*" "$here/tools/Late.java" lookup "$s/cp-lookup"
  for c in L0 L1 L2 L3 L3r V P M0 M1 M2; do
    for v in main branch item1 layer; do
      echo "== $c $v"
      java -XX:ActiveProcessorCount=1 -cp "$s/v/$v:$lib/*" "$here/tools/Late.java" "$c" "$s/cp-$c-$v"
    done
  done
} > "$s/late.txt" 2>&1
cat "$s/late.txt"
ACHATES_NO_REBUILD=1 JAVA_OPTS="-XX:ActiveProcessorCount=1" "$root/bin/achates" fixtures build --root "$root" --out "$s/fixtures" \
  --cache "$s/cache" --cache-below "${ACHATES_CACHE:-$root/.achates-cache}" 2>&1 | tail -2
java -XX:ActiveProcessorCount=1 -cp "$lib/*" "$here/tools/Sweep2.java" "$root" "$s/fixtures" "$lib/$(cd "$lib" && ls kotlin-stdlib-*.jar)" > "$s/sweep2.txt"
cat "$s/sweep2.txt"
