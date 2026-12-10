#!/usr/bin/env bash
# The differential of M3's chunk c0000 (seed 20261005, 25 programs, javac, ecj, kotlinc) on a package in a form (M4-T11a).
#   diffform.sh FORM [CLANG-FLAGS] [-- more achates diff arguments]
# Runs the product's `achates diff` unchanged, with two stand-in classes (shadow/) before the product's jar: the Lean of each chunk is written in
# FORM (forms.py) and, when CLANG-FLAGS is not empty, the package is built with `moreLeancArgs`. The memo is a directory of its own per FORM and flags.
# It overwrites build/gen/s20261005-n25/lean/*/c0000, which is scratch. Run it from the repository root, one at a time.
set -euo pipefail
form="${1:?form}"; flags="${2:-}"; shift $(( $# > 1 ? 2 : 1 )) || true
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
scratch="$root/build/t11a"
lib="$root/frontend/cli/build/install/achates/lib"
mkdir -p "$scratch/shadow-classes"
javac -d "$scratch/shadow-classes" -cp "$lib/*" "$root"/docs/notes/lean-size-probe/shadow/achates/cli/*.java
key="$(printf '%s|%s' "$form" "$flags" | sha256sum | cut -c1-12)"
cd "$root"
exec java -Dprobe.form="$form" -Dprobe.forms="$root/docs/notes/lean-size-probe/forms.py" -Dprobe.leancargs="$flags" \
  -cp "$scratch/shadow-classes:$lib/*" achates.cli.Main diff --method all --profile quick --no-fixtures --generated 25 --gen-seed 20261005 --gen-chunk 25 \
  --cache "$scratch/cache-$key" "$@"
