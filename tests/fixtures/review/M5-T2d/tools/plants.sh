#!/usr/bin/env bash
# By hand, not in the gate: the power of review/M5-T2d. For each plant of tools/plants.py (or the named ones), a copy of the branch's
# frontend/jdkclosure sources with ClosureListing.java changed, compiled and put ahead of the install's jar, and run.sh's probe run
# with it. Each plant must give at least one FAIL; "none" (the unchanged copy) none. Usage, from the repo root:
#   tests/fixtures/review/M5-T2d/tools/plants.sh [none | <plant> ...]     (no argument: none and every plant)
# Prints one line per plant: its FAIL count and its first FAIL line. Exit 0 when every plant is seen and "none" passes.
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
lib="$PWD/frontend/cli/build/install/achates/lib"
cp=""
for j in jdkclosure asm asm-tree asm-util; do cp="$cp${cp:+:}$(ls "$lib"/$j-[0-9]*.jar | head -1)"; done
mkdir -p build
tmp="$(mktemp -d "$PWD/build/plants2d.XXXXXX")"
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/tools" "$tmp/app"
javac -nowarn -cp "$cp" -d "$tmp/tools" "$here"/tools/*.java || exit 1
javac -nowarn -d "$tmp/app" "$here"/probes/review2d/*.java || exit 1
plants=("$@")
[ ${#plants[@]} -gt 0 ] || mapfile -t plants < <(echo none; python3 "$here/tools/plants.py" --list)
bad=0
for p in "${plants[@]}"; do
  d="$tmp/$p"
  mkdir -p "$d/src" "$d/fix" "$d/boot" "$d/app"
  cp frontend/jdkclosure/src/main/java/achates/jdkclosure/*.java "$d/src/"
  cp -r "$tmp/app/." "$d/app/"
  if [ "$p" != none ]; then python3 "$here/tools/plants.py" "$d/src/ClosureListing.java" "$p" || { bad=1; continue; }; fi
  javac -nowarn -cp "$cp" -d "$d/fix" "$d"/src/*.java || { echo "$p: does not compile"; bad=1; continue; }
  java -XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -Xss8m -Xmx768m -cp "$d/fix:$tmp/tools:$cp" \
    achates.jdkclosure.Probe2d "$d/boot" "$d/app" > "$d/out.txt" 2>&1
  n="$(grep -c '^FAIL ' "$d/out.txt")"
  first="$(grep -m1 '^FAIL ' "$d/out.txt" | cut -c1-150)"
  if [ "$p" = none ]; then [ "$n" = 0 ] || bad=1; echo "none: $n FAIL"
  else [ "$n" -gt 0 ] || bad=1; echo "$p: $n FAIL${first:+  ($first)}"; fi
done
exit "$bad"
