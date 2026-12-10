#!/usr/bin/env bash
# C2-T1zp (docs/notes/c2-t1zp.md): shapes1.py over every unit of each compiler, one process a compiler, beside each other.
# Args: lean-root out-dir tag. Reads the emitted units only (no Lean build).
set -uo pipefail
root="$1"; out="$2"; tag="$3"
here="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$out"
date -u +%FT%TZ
pids=()
for c in ecj javac kotlinc; do
  ( SECONDS=0; python3 -I "$here/shapes1.py" "$root" "$out/shapes1-$tag-$c.tsv" "$c" 2> "$out/shapes1-$tag-$c.err"
    echo "$c exit $? wall ${SECONDS}s rows $(wc -l < "$out/shapes1-$tag-$c.tsv")" ) &
  pids+=($!)
done
rc=0; for p in "${pids[@]}"; do wait "$p" || rc=1; done
date -u +%FT%TZ
echo "done rc=$rc"
