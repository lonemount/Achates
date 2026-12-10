#!/usr/bin/env bash
# M3-T4a: the differential of docs/notes/naming-control-flow-m3.md. From the repository root, after `./gradlew :frontend:cli:installDist
# :frontend:emit:testClasses`:
#   docs/notes/naming-control-flow-m3/run.sh original|patched <from seed> <to seed> <methods in a document> [<output dir>]
# `original` is the reviewer's Reemit2 as it is in tests/fixtures/review/M2-T6a/tools; `patched` is that file with Reemit2.diff applied
# to a copy under build/naming-m3/ (nothing under tests/ is touched). It prints the goldens' result, then the random documents'.
set -eu
mode="$1"; from="$2"; to="$3"; methods="$4"; out="${5:-build/naming-m3/out-$mode}"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "$here/../../.." && pwd)"
cd "$root"
work="build/naming-m3/$mode"
mkdir -p "$work/tools" "$work/classes"
cp tests/fixtures/review/M2-T6a/tools/Reemit2.java "$work/tools/Reemit2.java"
if [ "$mode" = patched ]; then (cd "$work/tools" && git apply --no-index "$root/docs/notes/naming-control-flow-m3/Reemit2.diff"); fi
lib=frontend/cli/build/install/achates/lib
cp=""; for j in "$lib"/*.jar; do cp="$cp${cp:+:}$j"; done
cp="$cp:frontend/emit/build/classes/java/test"
javac -proc:none -cp "$cp" -d "$work/classes" tests/fixtures/review/M2-T1a/tools/*.java tests/fixtures/review/M2-T1d/tools/*.java \
  tests/fixtures/review/M2-T1e/tools/Linked.java tests/fixtures/review/M1-S1/tools/Reemit.java "$work/tools/Reemit2.java" \
  "$here/Differ.java" "$here/Gold.java" 2>&1 | grep -v '^Note' || true
reserved=frontend/emit/src/main/resources/achates/emit/lean-reserved.txt
java -Xss256m -cp "$cp:$work/classes" Gold tests/fixtures/expected "$reserved" | tail -3
java -Xss256m -cp "$cp:$work/classes" Differ "$from" "$to" "$methods" "$reserved" "$out" | tail -4
