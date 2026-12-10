#!/bin/bash
# Reviewer fixtures for M0-T6 (D3 spike: `Spec`, `jstep`, the two models).  Usage: run.sh [--deep] [<repo root>]
# 1. Compiles lean/Spikes/D3.lean and lean/Spikes/D3mvcgen.lean to temporary oleans and runs every
#    *.lean fixture in this directory against them (fails on `sorry` in a fixture).
# 2. Runs D3Oracle.lean's `main` and D3Oracle.java on the pinned JDK (JIT and -Xint) and compares
#    the outputs byte for byte.
# 3. Builds the scratch package of lean/Spikes/d3attr (gen.py from D3.lean) with attr/Review.lean
#    added as a module: in the gate the module and its import closure (`lake build D3Attr.Review`:
#    Basic, Tactic, Test, Review); with --deep the whole package, as before M2-R2 (Use.lean, the
#    product's own test module, too). Nothing else differs between the two (README, "In the gate
#    and in --deep"); `make deep` runs the --deep form.
# Exits non-zero on any failure.  Needs lake, java, javac and python3 (the agent image has all).
set -uo pipefail
deep=0
if [ "${1:-}" = "--deep" ]; then deep=1; shift; fi
here=$(cd "$(dirname "$0")" && pwd)
root=$(cd "${1:-$here/../../../..}" && pwd)
bash "$root/scripts/lake.sh" --root "$root" --check || exit 1
build=$(mktemp -d)
trap 'rm -rf "$build"' EXIT
fail=0

if grep -n 'sorry' "$here"/*.lean "$here"/attr/*.lean; then
  echo "FAIL sorry in a fixture"; fail=1
fi

cd "$root/lean" || exit 1
for spike in D3 D3mvcgen; do
  if ! lake env lean --root=Spikes -o "$build/$spike.olean" "Spikes/$spike.lean" > "$build/$spike.txt" 2>&1; then
    echo "FAIL lean/Spikes/$spike.lean does not compile"; cat "$build/$spike.txt"; exit 1
  fi
done
export LEAN_PATH="$(lake env printenv LEAN_PATH):$build"

for f in "$here"/*.lean; do
  if lake env lean "$f" > "$build/out.txt" 2>&1; then
    echo "ok   $(basename "$f")"
  else
    echo "FAIL $(basename "$f")"; cat "$build/out.txt"; fail=1
  fi
done

# 2. The JDK oracle for both models.
mkdir -p "$build/j"
if ! command -v java > /dev/null || ! command -v javac > /dev/null; then
  echo "FAIL java/javac not on PATH (needed for the oracle check)"; fail=1
elif ! javac -d "$build/j" "$here/D3Oracle.java" > "$build/javac.txt" 2>&1; then
  echo "FAIL javac D3Oracle.java"; cat "$build/javac.txt"; fail=1
else
  java -cp "$build/j" review.D3Oracle > "$build/jdk.txt"
  java -Xint -cp "$build/j" review.D3Oracle > "$build/jdk-int.txt"
  lake env lean --run "$here/D3Oracle.lean" > "$build/lean.txt" 2>&1
  if ! cmp -s "$build/jdk.txt" "$build/jdk-int.txt"; then
    echo "FAIL JDK JIT and -Xint outputs differ"; fail=1
  elif [ ! -s "$build/jdk.txt" ]; then
    echo "FAIL the JDK oracle printed nothing"; fail=1
  elif cmp -s "$build/lean.txt" "$build/jdk.txt"; then
    echo "ok   oracle ($(wc -l < "$build/jdk.txt") rows identical, sha256 $(sha256sum < "$build/jdk.txt" | cut -c1-16)…)"
  else
    echo "FAIL the model and the JDK differ (first lines):"; diff "$build/lean.txt" "$build/jdk.txt" | head -20; fail=1
  fi
fi

# 3. The attribute package with the review module added (the module's import closure in the gate, every module with --deep).
attr="$root/lean/Spikes/d3attr"
pkg="$build/pkg"
mkdir -p "$pkg/D3Attr"
cp "$attr/lakefile.toml" "$attr/D3Attr.lean" "$root/lean/lean-toolchain" "$pkg"/
cp "$attr/D3Attr/Use.lean" "$pkg/D3Attr/"
cp "$here/attr/Review.lean" "$pkg/D3Attr/Review.lean"
echo "import D3Attr.Review" >> "$pkg/D3Attr.lean"
target=(); [ "$deep" = 1 ] || target=(D3Attr.Review)
if python3 "$attr/gen.py" "$pkg" && (cd "$pkg" && lake build "${target[@]}" > "$build/attr.txt" 2>&1); then
  echo "ok   attr/Review.lean (d3attr package, $([ "$deep" = 1 ] && echo 'every module' || echo 'the module and its import closure'))"
else
  echo "FAIL attr/Review.lean in the d3attr package"; grep -v '^trace\|^info' "$build/attr.txt" | head -60; fail=1
fi

exit $fail
