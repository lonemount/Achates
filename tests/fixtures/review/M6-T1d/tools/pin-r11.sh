#!/usr/bin/env bash
# Reviewer record of review/M6-T1d: how expected/r11.txt was made (not run by the gate). main's ArrayInputs, DiffInputs (frontend/diff),
# ObjectInputs and RunShape (frontend/jvmrun) at 325f3d9a2 are compiled against the branch's install and put first on the class path
# of tools/Pin1d.java; the output is the flag-free recipes' lines, objects and wires as main's code gives them. run.sh runs Pin1d on
# the branch and compares. Usage, from the repository root: tests/fixtures/review/M6-T1d/tools/pin-r11.sh [<main rev>] > expected/r11.txt
set -eu
rev="${1:-main}"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
lib="frontend/cli/build/install/achates/lib"
tmp="$(mktemp -d)"
mkdir -p "$tmp/src/achates/diff" "$tmp/src/achates/jvmrun" "$tmp/main" "$tmp/cls" "$tmp/probes"
for f in ArrayInputs DiffInputs; do git show "$rev:frontend/diff/src/main/java/achates/diff/$f.java" > "$tmp/src/achates/diff/$f.java"; done
for f in ObjectInputs RunShape; do git show "$rev:frontend/jvmrun/src/main/java/achates/jvmrun/$f.java" > "$tmp/src/achates/jvmrun/$f.java"; done
javac --release 21 -nowarn -cp "$lib/*" -d "$tmp/main" "$tmp"/src/achates/diff/*.java "$tmp"/src/achates/jvmrun/*.java
javac --release 21 -g -nowarn -d "$tmp/probes" "$here/probes/Flags1d.java"
javac --release 21 -nowarn -cp "$lib/*" -d "$tmp/cls" "$here/Pin1d.java" "$here/Dump.java"
java -XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -cp "$tmp/main:$lib/*:$tmp/probes:$tmp/cls" achates.cli.Pin1d
