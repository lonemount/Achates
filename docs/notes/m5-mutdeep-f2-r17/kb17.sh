#!/usr/bin/env bash
# P48 (architect, M5-mutdeep-f2 round 17): check K (b), the rule round 10 stated by reading, as a check: the paths that differ between
# main at the merge base and B may lie only beneath mutation/, frontend/cli/src/, docs/, plan/, tests/fixtures/review/ or be STATUS.md;
# any other path (the build files, the start script's and the manifests' sources, versions.toml, every other module) is red.
#   bash kb17.sh <file: one changed path per line>     (git diff --name-only <merge base> <B> > the file)
# Exit 0 when every path is allowed; 1 with each path outside, printed "DIFF outside the paths B may change: <path>".
set -u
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
