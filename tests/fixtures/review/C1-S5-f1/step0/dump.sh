#!/usr/bin/env bash
# Step 0 probe of C1-S5-f1, item 9 (the manifest as an oracle): `achates fixtures dump` of a fixture subset, as RunCatalog.dump
# makes it (--built, --out, a cache), with the install or with a planted checker class ahead of the install's jars.
#   dump.sh <repo root> <built fixtures> <out dir> <cache dir> [--plant <class dir>] [--generated N] <fixture paths...>
# No run.sh: this is not a gate set. Needs the installed CLI (bin/achates --version builds it).
set -euo pipefail
root="$(cd "$1" && pwd)"; built="$2"; out="$3"; cache="$4"; shift 4
plant=""; gen="0"
while [ $# -gt 0 ]; do
  case "$1" in
    --plant) plant="$2"; shift 2 ;;
    --generated) gen="$2"; shift 2 ;;
    *) break ;;
  esac
done
lib="$root/frontend/cli/build/install/achates/lib"
[ -d "$lib" ] || { echo "no install under $lib (run bin/achates --version)" >&2; exit 2; }
cp="$lib/*"
[ -n "$plant" ] && cp="$plant:$cp"
mkdir -p "$out" "$cache"
exec java -XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -cp "$cp" achates.cli.Main fixtures dump --root "$root" --built "$built" --out "$out" --cache "$cache" --generated "$gen" "$@"
