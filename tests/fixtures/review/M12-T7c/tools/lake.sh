#!/usr/bin/env bash
# M12-T7c review set, a helper (it judges nothing): the worker's TV_LAKE seam in the set's worker runs (M12-T9).
# One call is answered here, the worker's once-per-run library replay, by its whole argument list:
#   --root <root> -C <root>/lean env lean --run <root>/lean/AchatesProof/TvCheck/Main.lean --replay-modules AchatesProof
# It prints a line of the form of the replay's ok line (all counts 0: no replay ran) and exits 0, as the stand-in of
# scripts/tv-build.sh's own --self-test answers the same call. Every other call (the version, the build of the replay
# program, each package's build, the listing) goes to the real scripts/lake.sh with its arguments, input and
# environment unchanged, and ends with its status. The library replay is checked by `make proofs` (step 5a) and by
# tests/fixtures/review/M12-T9; the set's worker cases check the validation phase, the phase names and the audits.
#   TVC_REAL_LAKE   the real scripts/lake.sh
#   TVC_LAKE_LOG    a file: one line for each call answered here (the driver wants exactly one for a run)
set -u
real="${TVC_REAL_LAKE:?lake.sh (M12-T7c review): TVC_REAL_LAKE is not set}"
if [ "$#" = 10 ] && [ "$1" = --root ] && [ "$3" = -C ] && [ "$4" = "$2/lean" ] && [ "$5" = env ] && [ "$6" = lean ] &&
   [ "$7" = --run ] && [ "$8" = "$2/lean/AchatesProof/TvCheck/Main.lean" ] && [ "$9" = --replay-modules ] && [ "${10}" = AchatesProof ]; then
  [ -z "${TVC_LAKE_LOG:-}" ] || printf 'library replay answered by the stand-in: %s\n' "$*" >> "$TVC_LAKE_LOG"
  printf 'replay: ok: 0 declarations of 0 modules replayed from the toolchain, 0 unsafe or partial not added, 0 duplicate theorems checked and dropped\n'
  exit 0
fi
exec bash "$real" "$@"
