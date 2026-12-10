#!/usr/bin/env bash
# P26 (decision "M5-mutdeep-f2, round 10's form", item 1): K (d)'s selection by its rule, and K (d)'s three light commands (D1, D2, D6) run once
# with the worktree's install into a new private store. Not K (d) itself: one install, one tree, no comparison. From the worktree's root:
#   bash docs/notes/m5-mutdeep-f2-r10/p26.sh
# Writes only under a new directory of mktemp -d (printed); never ACHATES_CACHE's store; starts no Gradle (ACHATES_NO_REBUILD=1).
set -u
n=docs/notes/m5-mutdeep-f2-r10
R="$(mktemp -d "${TMPDIR:-/tmp}/p26-XXXXXX")"; mkdir -p "$R/store"
E=(env -u ACHATES_CACHE_BELOW ACHATES_NO_REBUILD=1 ACHATES_CACHE="$R/store")
mask() { sed -e "s|$R|<scratch>|g" -e "s|$PWD|<worktree>|g"; }
"${E[@]}" bin/achates fixtures list --json > "$R/list.json" 2> "$R/list.err"; echo "fixtures list --json: exit $?"
python3 "$n/select10.py" "$R/list.json" "$n/selection.txt"; echo "select10.py: exit $?"
mapfile -t F < <(grep -v '^#' "$n/selection.txt" | grep .)
t() { local s e rc; s=$(date +%s%N); "$@" > "$R/out.txt" 2>&1; rc=$?; e=$(date +%s%N); tail -n 3 "$R/out.txt" | mask; echo "  -> exit $rc, $(( (e - s) / 1000000 )) ms wall"; }
echo "== D1: bin/achates fixtures build --out <scratch>/fx F"; t "${E[@]}" nice -n 19 bin/achates fixtures build --out "$R/fx" "${F[@]}"
echo "== D2: bin/achates fixtures golden --built <scratch>/fx F"; t "${E[@]}" nice -n 19 bin/achates fixtures golden --built "$R/fx" "${F[@]}"
echo "== D6: bin/achates near-miss --seed 1 --count 2 --out <scratch>/nm"; t "${E[@]}" nice -n 19 bin/achates near-miss --seed 1 --count 2 --out "$R/nm"
echo "== the store's families after D1, D2, D6 (regular files per sub-store; the top's two-hex directories together):"
for d in "$R"/store/*/; do b=$(basename "$d"); c=$(find "$d" -type f | wc -l); case "$b" in [0-9a-f][0-9a-f]) echo "top $c";; *) echo "$b $c";; esac; done | awk '{n[$1]+=$2} END {for (k in n) print "  " k ": " n[k]}' | sort
echo "scratch: <scratch> (left in place)"
