#!/usr/bin/env bash
# The worker's TV_VALIDATION seam in the set's worker runs. A helper: it judges nothing. It writes its arguments to the log,
# one a line, and becomes the real scripts/tv-check.sh with the same arguments, input and environment.
#   RVE_REAL_VALIDATION   the real scripts/tv-check.sh        RVE_VALIDATION_LOG   a file
set -u
real="${RVE_REAL_VALIDATION:?validation.sh (review stand-in): RVE_REAL_VALIDATION is not set}"
{ echo validation; printf '  %s\n' "$@"; } >> "${RVE_VALIDATION_LOG:-/dev/null}"
exec bash "$real" "$@"
