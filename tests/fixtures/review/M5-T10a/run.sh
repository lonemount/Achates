#!/usr/bin/env bash
# Reviewer checks for M5-T10a, the gate's own bookkeeping (scripts/gate.sh, scripts/review-reads.sh; builder, untrusted; the task's text is
# `git show M5-T7d:plan/M5-tasks.md`, section M5-T10a). The verdict is docs/reviews/M5-T10a.md; README.md says what each check reads. Usage:
#   tests/fixtures/review/M5-T10a/run.sh [<repo root>]     (default: the current directory)
# Exit 0 when all pass. The property: every review key and every message for a wrong declaration is the one main's functions give,
# byte for byte; the waits of the pool start no process for each poll; the two accounting rows change no verdict.
#   1. keys (tools/keys.sh): 97 planted declarations (each kind of line, each error, the selectors' edges: a directory against a prefix of
#      its name, a trailing slash and two, a gone file and a gone directory, a stem with dots, a golden that is a file, a directory or
#      a prefix, the boundary of the prefix, a selector with backslash escapes, a CR, a NUL, a decoded newline, duplicates, comments, no
#      final newline, several errors in one file) and two undeclared sets, on one planted tree (MEMO_FILES as tree_files prints it) with
#      a planted STATUS.md and versions. The entries, the diagnostics, the status and the key of review_tree, read as the gate's tier reads
#      them (reads_prepare, then reads_parse in a command substitution) and as --prove-reads reads them, against expected/keys.txt, the
#      record of main's functions at d6656346 (`tools/keys.sh . <out> --main d6656346`). The driver also counts the work in the tier's
#      mode: one parse per set, one path table, one install key.
#   2. polls (tools/polls.sh): bg_end, bg_begin at BG_MAX and q_run wait on a background `sleep T`, with xtrace carrying the pid of the
#      shell of each command: the forks of the wait (other pids, and commands that are programs) are the same for T=1 and T=3.
#   3. rows (tools/rows.sh): accounting_rows on planted readings (the arithmetic, a missing or malformed reading), and whole tiers in
#      this shell with a planted C and a planted daemon reading: the verdict is C's against the share, whatever the reading.
# Then the notes (README.md, N1 and N2): tools/keys.sh --notes on a tree with a top-level file named like a number and files whose names
# begin or end with a tab; N1's lines are pinned (expected/notes.txt), N2's are printed.
#
# About 5 CPU s, 40 s of wall (the sleeps). Needs bash 5, mawk (the image's awk), git. What it reads is in `reads`.
set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "${1:-.}" && pwd)"
out="$(mktemp -d)"
trap 'rm -rf "$out"' EXIT
fails=0
fail() { echo "   FAIL $1"; fails=$((fails + 1)); }

echo "== 1. keys and messages on the planted tree equal main's record (expected/keys.txt)"
if bash "$here/tools/keys.sh" "$root" "$out/keys" > "$out/keys.log" 2>&1; then
  sed 's/^/   /' "$out/keys.log"
  if diff "$here/expected/keys.txt" "$out/keys/keys.txt" > "$out/keys.diff"; then echo "   ok: $(grep -c '^== ' "$out/keys/keys.txt") sets, byte for byte"
  else fail "keys or messages differ from main's record:"; head -40 "$out/keys.diff" | sed 's/^/   /'; fi
else fail "tools/keys.sh:"; tail -20 "$out/keys.log" | sed 's/^/   /'; fi

echo "== 2. the waits of the pool start no process for each poll"
bash "$here/tools/polls.sh" "$root" "$out/polls" || fail "a wait polls with a process"

echo "== 3. the accounting rows judge nothing"
bash "$here/tools/rows.sh" "$root" "$out/rows" || fail "an accounting row reaches a verdict, or raises an error"

echo "== notes (README.md): shapes where main's functions and the change differ on a tree no checkout has"
if bash "$here/tools/keys.sh" "$root" "$out/notes" --notes > "$out/notes.log" 2>&1; then
  if diff "$here/expected/notes.txt" <(head -2 "$out/notes/notes.txt") > "$out/notes.diff"; then echo "   ok: N1 (a selector awk reads as a number) as pinned"
  else fail "N1 changed:"; sed 's/^/   /' "$out/notes.diff"; fi
  echo "   N2 (a file whose name begins or ends with a tab; not pinned):"; sed -n '4,5p' "$out/notes/notes.txt" | sed 's/^/      /'
else fail "tools/keys.sh --notes:"; tail -5 "$out/notes.log" | sed 's/^/   /'; fi

if [ "$fails" = 0 ]; then echo "M5-T10a review: all ok"; else echo "M5-T10a review: $fails FAILED"; exit 1; fi
