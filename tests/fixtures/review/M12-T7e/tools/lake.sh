#!/usr/bin/env bash
# The worker's TV_LAKE seam in the set's worker runs. A helper: it judges nothing.
# One call is answered here, the worker's once-per-run library replay, by its whole argument list
#   --root <root> -C <root>/lean env lean --run <root>/lean/AchatesProof/TvCheck/Main.lean --replay-modules AchatesProof
# with a line of the form of the replay's ok line (all counts 0: no replay ran), as the stand-in of scripts/tv-build.sh's own
# --self-test answers it; `make proofs` (step 5a) and the replay's own review set check that replay. Every other call goes to
# the real scripts/lake.sh with its arguments, input and environment unchanged and ends with its status; the call that lists
# a package (`env lean --run <the lister> Types Consts Funs Ir Tv ...`) is written to the log first, one argument a line.
#   RVE_REAL_LAKE   the real scripts/lake.sh
#   RVE_LAKE_LOG    a file: `replay` for the call answered here, `listing` and its arguments for each listing
set -u
real="${RVE_REAL_LAKE:?lake.sh (review stand-in): RVE_REAL_LAKE is not set}"; log="${RVE_LAKE_LOG:-/dev/null}"
if [ "$#" = 10 ] && [ "$1" = --root ] && [ "$3" = -C ] && [ "$4" = "$2/lean" ] && [ "$5" = env ] && [ "$6" = lean ] &&
   [ "$7" = --run ] && [ "$8" = "$2/lean/AchatesProof/TvCheck/Main.lean" ] && [ "$9" = --replay-modules ] && [ "${10}" = AchatesProof ]; then
  echo replay >> "$log"
  printf 'replay: ok: 0 declarations of 0 modules replayed from the toolchain, 0 unsafe or partial not added, 0 duplicate theorems checked and dropped\n'
  exit 0
fi
case " $* " in
  *' env lean --run '*' Types Consts Funs Ir Tv '*) { echo listing; printf '  %s\n' "$@"; } >> "$log" ;;
esac
exec bash "$real" "$@"
