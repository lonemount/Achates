#!/usr/bin/env bash
# By hand, not in the gate (round 2's observations O4 and O5, docs/reviews/M6-T2d-f1.md): the boot layer that ClosureListing's module
# access (N10) and F5's jar-fallback rule read is the renderer's own JVM's. Two planted copies of the install's kotlin-stdlib jar, each
# with kotlin/UnsignedKt.uintCompare(II)I (row 46) prefixed by one call: O4 to jdk/incubator/vector/VectorShape.preferredShape()
# (exported, not resolved by default), O5 to the jar's own fresh sun/misc/ReviewFresh.m()V (a package of jdk.unsupported, in the default
# boot layer). For each: the pinned JVM's default class-path run of uintCompare (CallO4), then the CLI's jdk-closure (the install's
# jars, the planted jar in kotlin-stdlib's place) under the default renderer and under the boot layer that changes it, printing exit,
# row 46's verdict and the stop. An optional <fix class dir> (e.g. a kept plants.sh copy's fix-F2/fix) goes first on the CLI's class path.
# Usage, from the repo root: tests/fixtures/review/M6-T2d-f1/tools/byhand/o45.sh [<fix class dir>]
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
lib="$PWD/frontend/cli/build/install/achates/lib"
std="$(ls "$lib"/kotlin-stdlib-[0-9]*.jar)"
asm="$(ls "$lib"/asm-[0-9]*.jar):$(ls "$lib"/asm-tree-[0-9]*.jar)"
others="$(ls "$lib"/*.jar | grep -v /kotlin-stdlib- | tr '\n' ':')"
pre="${1:+$1:}"
mkdir -p build
tmp="$(mktemp -d "$PWD/build/o45.XXXXXX")"
trap 'rm -rf "$tmp"' EXIT
javac -nowarn -cp "$asm:$std" -d "$tmp" "$here"/*.java || exit 1
for o in "O4 PlantO4 --add-modules=jdk.incubator.vector" "O5 PlantO5 --limit-modules=java.se"; do
  set -- $o
  java -cp "$tmp:$asm" "$2" "$std" "$tmp/$1.jar" || exit 1
  echo "$1: the pinned JVM, default class-path run: $(java -cp "$tmp:$tmp/$1.jar" CallO4)"
  for opt in "" "$3"; do
    java -XX:ActiveProcessorCount=1 -XX:+UseSerialGC $opt -cp "$pre$others$tmp/$1.jar" achates.cli.Main jdk-closure --versions versions.toml \
      > "$tmp/out" 2> "$tmp/err"
    echo "$1: jdk-closure ${opt:-(default boot layer)}: exit $?, $(grep '^verdict 46 ' "$tmp/out" || echo 'no verdict 46')$(grep -v WARNING "$tmp/err" | head -c 200 | sed 's/^/, /')"
  done
done
