#!/bin/bash
# The D3 attribute check: the tactic and proofs of ../D3.lean with a real `@[jspec]` attribute.
# Usage: run.sh          (builds in a temporary directory; nothing is written to the repository)
# It derives D3Attr/{Basic,Tactic,Test}.lean from ../D3.lean with gen.py, adds the hand-written
# D3Attr/Use.lean (cross-module lookup, tagging rules, local attribute) and builds it with `scripts/lake.sh -C <the copy> build`.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cp "$here/lakefile.toml" "$here/D3Attr.lean" "$here/../../lean-toolchain" "$tmp"/
mkdir -p "$tmp/D3Attr"
cp "$here/D3Attr/Use.lean" "$tmp/D3Attr/"
python3 "$here/gen.py" "$tmp"
"$here/../../../scripts/lake.sh" -C "$tmp" build 2>&1 | grep -v '^trace'   # the one route: the script checks this checkout, then Lake runs in the copy
echo "d3attr: ok"
