#!/usr/bin/env bash
# Reviewer set for M12-F1 (docs/reviews/M12-F1.md; plan/M12-tasks.md, "M12-F1").
#   tests/fixtures/review/M12-F1/run.sh [<repo root>]      (default: the current directory); exit 0 when every check passes.
# The property: each `rule:` token of the forty Tv* fixtures' `covers:` lines is a rule of docs/ownership.md section 6's table; on a REJECT
# part it is the rule whose reject code the part reports (the table's column or the rule's paragraph); on the ACCEPT parts it is a rule
# whose accept the goldens show, for each compiler of the header. Twelve controls pass and five plants are caught.
# No compiler, no JVM: tools/covers.py reads the headers, docs/ownership.md and the goldens under tests/fixtures/expected (well under a second).
set -euo pipefail
root="${1:-.}"
exec python3 -I "$(dirname "$0")/tools/covers.py" "$root"
