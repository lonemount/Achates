#!/usr/bin/env bash
# C2-T1zo (docs/notes/c2-t1zo.md): the emission-only scan of decision "C2-T1zm" again (no Lean build), with
# C2-T1n's install (06d18f4a9) copied to build/C2-T1zo/install and docs/notes/c2-t1zm/ShapeScan.java compiled
# against it into build/C2-T1zo/scan/classes. Args: root seed count
set -uo pipefail
root="$1"; seed="$2"; count="$3"
S="$root/build/C2-T1zo/scan"; L="$root/build/C2-T1zo/install/lib"
CP="$S/classes:$L/*"
cd "$root" || exit 1
date -u +%FT%TZ
java -Xmx3g -cp "$CP" achates.cli.ShapeScan "$root" "$seed" "$count" 5 gen "$S/cache-$seed-$count" > "$S/gen-$seed-$count.log" 2>&1 || { echo "gen failed"; exit 1; }
echo "gen done $(date -u +%FT%TZ)"
pids=()
for c in ecj javac kotlinc; do
  ( SECONDS=0; java -Xmx4g -cp "$CP" achates.cli.ShapeScan "$root" "$seed" "$count" 5 "$c" "$S/cache-$seed-$count" > "$S/scan-$seed-$count-$c.log" 2>&1; echo "$c exit $? wall ${SECONDS}s $(date -u +%FT%TZ)" ) &
  pids+=($!)
done
rc=0; for p in "${pids[@]}"; do wait "$p" || rc=1; done
date -u +%FT%TZ
echo "done rc=$rc"
