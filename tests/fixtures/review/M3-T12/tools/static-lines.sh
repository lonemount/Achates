#!/usr/bin/env bash
# The lines of a build file that declare a Test task's inputs or pass its properties or environment, comments and indentation stripped:
#   tools/static-lines.sh <build.gradle.kts>...
# run.sh compares the output on frontend/{emit,lift,structure}/build.gradle.kts with expected/build-files.txt (the text of the
# M3-T12 diff), and requires every `inputs.` line to carry withPathSensitivity(PathSensitivity.RELATIVE) and no
# `systemProperty(` line to carry a path. (`environment(` lines since the census of the crash form, 2026-10-12: a location in
# Test.environment is no input of the key; tools/keys.py requires it to be a declared root of the task.)
set -u
for f in "$@"; do
  echo "== $f"
  sed -e 's|//.*$||' -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//' "$f" \
    | grep -E '^tasks\.(withType|named|test)|inputs\.|systemProperty\(|environment\(|jvmArgumentProviders|"achates\.[a-zA-Z0-9._-]+" to |^\)\)\)|^}$'
done
