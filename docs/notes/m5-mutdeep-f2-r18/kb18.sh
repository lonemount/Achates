#!/usr/bin/env bash
# P48's check K (b) (architect, M5-mutdeep-f2 round 17, kb17.sh), as round 18 keeps it (N77): the one change is that a list of changed
# paths that is not there, or cannot be read, is a stop (exit 2), where kb17.sh's failed redirection ran the loop on nothing and said
# "0 paths outside", exit 0 (a crash of a check's input that passed; found by round 18's crash table, probes18.sh n77). The rule is round
# 17's: the paths that differ between main at the merge base and B may lie only beneath mutation/, frontend/cli/src/, docs/, plan/,
# tests/fixtures/review/ or be STATUS.md; any other path is red.
#   bash kb18.sh <file: one changed path per line>     (git diff --name-only <merge base> <B> > the file)
# Exit 0 when every path is allowed; 1 with each path outside, printed "DIFF outside the paths B may change: <path>"; 2 on a stop.
set -u
[ -f "$1" ] && [ -r "$1" ] || { echo "STOP: the list of changed paths $1 is not there or cannot be read"; exit 2; }
bad=0
while IFS= read -r p; do
  [ -z "$p" ] && continue
  case $p in
    mutation/*|frontend/cli/src/*|docs/*|plan/*|tests/fixtures/review/*|STATUS.md) ;;
    *) echo "DIFF outside the paths B may change: $p"; bad=$((bad + 1)) ;;
  esac
done < "$1"
echo "K (b): $bad paths outside"
exit $((bad > 0))
