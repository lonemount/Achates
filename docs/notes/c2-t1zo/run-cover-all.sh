#!/usr/bin/env bash
# C2-T1zo (docs/notes/c2-t1zo.md): every covering document of the whole set (k = 2, 100 whole units), per compiler,
# emitted by docs/notes/c2-t1zo/CoverEmit.java (no Lean build), then column R of each and its check against the stock units.
# Args: root
set -uo pipefail
root="$1"; B="$root/build/C2-T1zo"; N="$root/docs/notes/c2-t1zo"
cd "$root" || exit 1
pids=()
for c in ecj javac kotlinc; do
  ( n=$(wc -l < "$B/docs-$c-R.tsv")
    java -Xmx2g -cp "$B/cover-classes:$B/install/lib/*" achates.cli.CoverEmit "$root" "$c" "$B/docs-$c-R.tsv" "$B/cover-all" $(seq 0 $((n-1))) > "$B/cover-all-emit-$c.log" 2>&1
    echo "$c emit exit $?"
    python3 -I "$N/shapes.py" "$B/cover-all" "$B/cover-all-$c.tsv" "$c"; echo "$c shapes exit $?"
    python3 -I "$N/check-cover.py" "$B/shapes-$c.tsv" "$B/cover-all-$c.tsv" "$B/docs-$c-R.tsv" > "$B/check-cover-all-$c.log"; echo "$c check exit $?" ) &
  pids+=($!)
done
for p in "${pids[@]}"; do wait "$p"; done
echo done
