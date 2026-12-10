#!/usr/bin/env bash
# `achates` with the shapes of the array methods given to `achates diff` (M3-T4b; docs/notes/emitter-m3.md section 5, item 2).
#   docs/notes/emitter-m3/adiff.sh diff --with-waiting --method=all --generated=0 --profile=quick tests/fixtures/java
# It compiles a copy of frontend/cli's DiffUnits with docs/notes/emitter-m3/diffunits-shapes.patch applied into build/t4b/patch (git-ignored)
# and puts that class in front of the installed CLI's class path. Nothing in the tree is changed. When the patch is already in the tree
# (a builder has applied it), the installed CLI is run as it is.
set -euo pipefail
root="$(git rev-parse --show-toplevel)"
here="$root/docs/notes/emitter-m3"
"$root/bin/achates" --version > /dev/null          # builds the install again when a source is newer
lib="$root/frontend/cli/build/install/achates/lib"
if grep -q 'Map<String, Unit.Shape> shapes(' "$root/frontend/cli/src/main/java/achates/cli/DiffUnits.java"; then
  exec java -cp "$lib/*" achates.cli.Main "$@"
fi
work="$root/build/t4b/patch"
src="frontend/cli/src/main/java/achates/cli"
mkdir -p "$work/tree/$src" "$work/classes"
cp "$root/$src/DiffUnits.java" "$work/tree/$src/DiffUnits.java"
( cd "$root" && git apply --unsafe-paths --directory=build/t4b/patch/tree "$here/diffunits-shapes.patch" )
javac -d "$work/classes" -cp "$lib/*" "$work/tree/$src/DiffUnits.java"
exec java -cp "$work/classes:$lib/*" achates.cli.Main "$@"
