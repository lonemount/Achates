#!/usr/bin/env bash
# C2-T1zm (docs/notes/c2-t1zm.md): emission-only scan of the generator step's units (no Lean build). Args: seed count
set -uo pipefail
root="$1"; seed="$2"; count="$3"
S="$root/build/C2-T1zm/scan"; L="$root/frontend/cli/build/install/achates/lib"
CP="$S/emit-classes:$S/classes:$L/*"
cd "$root" || exit 1
date -u +%FT%TZ
java -Xmx3g -cp "$CP" achates.cli.ShapeScan "$root" "$seed" "$count" 5 gen "$S/cache-$seed-$count" > "$S/gen-$seed-$count.log" 2>&1 || { echo "gen failed"; exit 1; }
pids=()
for c in ecj javac kotlinc; do
  ( /usr/bin/env time -v true >/dev/null 2>&1; SECONDS=0; java -Xmx4g -cp "$CP" achates.cli.ShapeScan "$root" "$seed" "$count" 5 "$c" "$S/cache-$seed-$count" > "$S/scan-$seed-$count-$c.log" 2>&1; echo "$c exit $? wall ${SECONDS}s" ) &
  pids+=($!)
done
rc=0; for p in "${pids[@]}"; do wait "$p" || rc=1; done
date -u +%FT%TZ
echo "done rc=$rc"
