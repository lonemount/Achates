#!/usr/bin/env bash
# Reviewer set for M8-F1 (docs/reviews/M8-F1.md; plan/M8-tasks.md, "M8-F1").
#   tests/fixtures/review/M8-F1/run.sh [<repo root>]      (default: the current directory); exit 0 when every check passes.
# The property: a `rule:` token in the `covers:` line of an M8-F1 ACCEPT part names a rule whose accept (docs/ownership.md, the rule
# table, "Accepts") the part's goldens show, for each compiler of its header; three controls that do show it are recognised.
# No compiler, no JVM: tools/covers.py reads the headers and the goldens under tests/fixtures/expected (well under a second).
set -euo pipefail
root="${1:-.}"
exec python3 -I "$(dirname "$0")/tools/covers.py" "$root"
