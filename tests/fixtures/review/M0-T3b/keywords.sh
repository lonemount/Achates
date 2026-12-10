#!/usr/bin/env bash
# achates-fixture
# source: review:M0-T3b
# feature: EXEC_KEYWORDS
# verdict: ACCEPT
# evidence: none
#
# The trusted Lean paths hold none of the four keywords of CLAUDE.md / PLAN §1 rule 4,
# in code or in comments, in any file (the README included): the M0-T7 gate greps the
# whole tree. Case-insensitive on purpose, so a comment cannot slip through by
# capitalization. Run from the repository root; exit 1 on a hit.
set -u
root="${1:-.}"
hits="$(grep -rniE 'sorry|axiom|implemented_by|unsafe' "$root/lean/AchatesExec.lean" "$root/lean/AchatesExec" 2>&1)"
rc=$?
if [ "$rc" -eq 0 ]; then
  echo "keywords: FAIL" >&2
  printf '%s\n' "$hits" >&2
  exit 1
elif [ "$rc" -eq 1 ]; then
  echo "keywords: ok"
  exit 0
else
  echo "keywords: grep error ($rc): $hits" >&2
  exit 2
fi
