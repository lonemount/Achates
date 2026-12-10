#!/usr/bin/env bash
# Writes expected/r11.tsv: tools/Pin6.java's r11 grid run on main's generator at the branch's merge base (ddae3a8cc).
# By hand only (it needs history). Since the round-4 wait (main's a7fe2ce44 moved m4's Kotlin near misses), it compiles main's
# whole generator/src/main at the base against the install's other jars, so no class of the branch's generator is on the path.
# Re-pin only after reading that every moved row is main's (docs/reviews/M6-T6.md, "Round 4: waits").
# Usage: tools/pin-r11.sh [<repo root>]
set -eu
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
base=ddae3a8cc
lib="$root/frontend/cli/build/install/achates/lib"
cp="$(ls "$lib"/*.jar | grep -v '/generator-[^/]*\.jar$' | tr '\n' :)"
tmp="$root/build/rv6t6/pin-$$"
mkdir -p "$tmp/src" "$tmp/main" "$tmp/tools"
git -C "$root" archive "$base" generator/src/main/java | tar -x -C "$tmp/src"
javac --release 21 -nowarn -cp "$cp" -d "$tmp/main" $(find "$tmp/src" -name '*.java')
javac --release 21 -nowarn -cp "$tmp/main" -d "$tmp/tools" "$here/Pin6.java"
java -XX:ActiveProcessorCount=1 -cp "$tmp/main:$tmp/tools:$cp" review.Pin6 r11 > "$here/../expected/r11.tsv"
wc -l "$here/../expected/r11.tsv"
