#!/usr/bin/env bash
# Reviewer checks for M12-S3a (docs/reviews/M12-S3a.md; docs/notes/m12-s3-test-review.md, P1 to P5, P7 and P8).
# Usage:  tests/fixtures/review/M12-S3a/run.sh [--deep] [<repo root>]   (default: the current directory)
# Exit 0 when all pass. The gate runs this script (scripts/gate.sh, review_runs). Needs bash, git, java, javac and the installed
# CLI (frontend/cli/build/install/achates).
#
# The property: every failure the tests caught before M12-S3a is still caught. No memo key stays still when a file a set or a
# step reads changes; no step is recorded passed that had not passed; and no budget, limit, comparison or probe changes.
#   1. F1 (round 1; P1): a capped pool step is judged by the lowest factor of the probe's readings that overlap its run
#      (scripts/gate.sh, "the probe"), also when one of them is still open at the step's end. tools/open-reading.sh: a step of
#      twice its cap of CPU, a complete reading of factor 4.00 inside its run and a reading of factor 1.00 that starts before the
#      step ends and reaches the log after it. The row must be OVER CAP at factor 1.00 and the pass must not be in the memo
#      (expected/open-reading.txt), as on main, where bg_end judged the step after the queue had returned. At round 1 the step
#      is settled within a poll of its end, the open reading is not in the log yet, and the row is `ok` at 4.00, memoized.
#   2. F2 (round 1; P4): the key of the twelve tool steps moves when what the tools read of STATUS.md moves. tools/milestone.sh:
#      pairs of trees that differ in STATUS.md alone; the tool's reading is achates.fixture.Milestone.current and
#      achates.fixture.Waiting.read (tools/Ms.java; pinned in expected/milestone-tool.txt), the key is the root's tool_tree. Every
#      pair whose reading differs must move the key. At round 1 the key takes the milestone from review_milestone (a line that
#      starts `**Milestone:** M<n>`, one space) and the tool from the first `**Milestone:**\s*M<n>` anywhere in the file: six
#      pairs keep their key. The key reads the waiting entries over lines that \n ends (review_status), the tool over the lines
#      of Files.readAllLines (\n, \r\n, \r): two more pairs keep theirs. Before P4 those steps were keyed on the whole checkout.
#   4. F3 (round 2; the repair of F1): a tier stopped while a capped pool step has finished and a reading that overlaps its run is
#      still open records no pass for it. tools/stop-open.sh: the step of check 1 (under its cap only at reading 1's factor 4.00);
#      reading 2 is open when the step ends; the stop is the supervisor's (TERM to the sampler and to the tier's shell), the sampler
#      gone when the shell's handler (tier_term) runs. The handler must leave the step unsettled and the memo empty
#      (expected/stop-open.txt), as on main, where a stop records nothing. At round 2 the repair of F1 holds the step back only while
#      the sampler's process lives (probe_open), the stop has ended it, and the handler settles the step `pass` at 4.00, memoized.
#      Round 3: the driver sends TERM to the tier's shell every 20 ms until it has ended, as the supervisor does. With one TERM
#      the check waited for ever when bash lost the handler (2 of 40 runs on the branch; see check 6), and its end removed the pool
#      while a step's shell still wrote to it (2 of 40).
#   6. Round 3 (no finding; the builder's change to the repair of F3, pinned): the same tier, whose shell goes on for three polls
#      between the sampler's end and its own TERM (tools/stop-open.sh late; expected/stop-late.txt). That is a stop whose first
#      TERM the shell's handler did not answer: bash 5.2.21 loses a trap that falls into the expansion of a command substitution
#      (the shell prints "trap: line 2: unexpected EOF while looking for matching `)'" and goes on; 19 of 40 stops of check 4 on
#      the branch), and the supervisor's next TERM comes 20 ms later. The step must stay unsettled and the memo empty: the reading
#      that was open at its end will never be in the log. With round 2's repair as the reviewer prescribed it (probe_open: the
#      marker and a live sampler), the poll after the sampler's end settles the step `pass` at 4.00, memoized, in 10 of 10 runs;
#      the branch holds the step back while the marker exists, whoever ended the sampler. On main a poll settles nothing.
#   5. F4 (round 2; the repair of F2): the key's part for STATUS.md moves when what a set's own reader takes of it moves, and still
#      moves with the tools' reading when the file holds a NUL byte. tools/milestone.sh, the pairs named r2-: the tool's reading
#      over a file with a NUL (review_milestone's grep gives nothing for such a file); the milestone as M1-T2's and M3-D2spike's
#      run.sh read it (the first line that starts `**Milestone:** M<n>`; M4-T3b's index3b.py and M2-T6a's M2Goldens.java read that
#      line too) under a line that quotes another token; the waiting entries as M3-D2spike's run.sh reads them (lines that \n ends)
#      with a \r inside an entry. The readings are pinned in expected/milestone-round2.txt. At round 2 review_milestone is the tools'
#      reading alone (the first token anywhere) and review_status cuts lines at \r: three pairs keep their key. On main and at
#      round 1 these sets' keys held the line's number (the same sed) and the entries over \n lines, and all five pairs move.
#   --deep:
#   3. P7 (no finding): the first run of the limit mode of MutationKeepOutcomesTest's p44 test, as its helper makes it, with the
#      start limit the test's text gives that mode (tools/Limit7.java): the JVM side answers inside the limits, the stand-in
#      model reaches its limit, and nothing is kept (expected/limit7.txt). The store rule also keeps nothing when the JVM side
#      reaches a limit, so a limit too short for the JVM side would make the test's "not kept" pass without the model's limit.
set -uo pipefail
deep=0 root=.
for arg in "$@"; do case "$arg" in --deep) deep=1;; *) root="$arg";; esac; done
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
root="$(cd "$root" && pwd -P)" || exit 2
lib="$root/frontend/cli/build/install/achates/lib"
[ -d "$lib" ] || { echo "M12-S3a review: FAIL no $lib (install the CLI)" >&2; exit 1; }
tmp="$(mktemp -d)"; tmp="$(cd "$tmp" && pwd -P)"
trap 'rm -rf "$tmp"' EXIT
fails=0
fail() { echo "FAIL $1"; fails=$((fails + 1)); }
ok() { echo "ok   $1"; }

echo "== 1. F1: a capped pool step whose run a still-open reading of the probe overlaps"
bash "$here/tools/open-reading.sh" "$root" > "$tmp/open.txt" 2>&1
if grep -v '^row: ' "$tmp/open.txt" | cmp -s - "$here/expected/open-reading.txt"; then ok "$(grep '^row: ' "$tmp/open.txt")"
else sed 's/^/   /' "$tmp/open.txt"; fail "the step is not judged by the lowest factor of the readings that overlap its run (wanted OVER CAP at 1.00, no memo entry)"; fi

echo "== 2. F2: the tool steps' key against what the tools read of STATUS.md"
bash "$here/tools/milestone.sh" "$root" "$lib" "$tmp/ms" > "$tmp/ms.txt" 2> "$tmp/ms.err"
grep '^r2-' "$tmp/ms.txt" > "$tmp/ms2.txt"; grep -v '^r2-' "$tmp/ms.txt" > "$tmp/ms1.txt"
if sed 's/, key .*//' "$tmp/ms1.txt" | cmp -s - "$here/expected/milestone-tool.txt"; then
  ok "the tool's readings are the pinned ones ($(wc -l < "$tmp/ms1.txt") pairs)"
  still="$(grep ', tool moved, key same$' "$tmp/ms1.txt" | sed 's/: tool .*, tool moved/: tool moved/')"
  if [ -z "$still" ]; then ok "every pair that moves the tool's reading moves the key"
  else sed 's/^/   /' <<< "$still"; fail "the tool's reading of STATUS.md moves and the key of the tool steps does not ($(wc -l <<< "$still") pairs)"; fi
else cat "$tmp/ms1.txt" "$tmp/ms.err" | sed 's/^/   /'; fail "tools/milestone.sh: the tool's readings are not expected/milestone-tool.txt"; fi

echo "== 4. F3: a tier stopped while a reading that overlaps a finished capped step's run is open"
bash "$here/tools/stop-open.sh" "$root" > "$tmp/stop.txt" 2>&1
if cmp -s "$tmp/stop.txt" "$here/expected/stop-open.txt"; then ok "the stop leaves the step unsettled and records no pass"
else sed 's/^/   /' "$tmp/stop.txt"; fail "a capped step is recorded at a stop without the reading that was open at its end (wanted settled: none, memo: 0)"; fi

echo "== 6. the tier's shell goes on between the sampler's end and its own stop"
bash "$here/tools/stop-open.sh" "$root" late > "$tmp/late.txt" 2>&1
if cmp -s "$tmp/late.txt" "$here/expected/stop-late.txt"; then ok "the polls after the sampler's end leave the step unsettled and record no pass"
else sed 's/^/   /' "$tmp/late.txt"; fail "a capped step is recorded after the sampler's end without the reading that was open at its end (wanted settled: none, memo: 0)"; fi

echo "== 5. F4: the key's part for STATUS.md against the sets' own readers, and a NUL byte"
if sed 's/, key .*//' "$tmp/ms2.txt" | cmp -s - "$here/expected/milestone-round2.txt"; then
  ok "the readings are the pinned ones ($(wc -l < "$tmp/ms2.txt") pairs)"
  still="$(grep ' moved, key same$' "$tmp/ms2.txt" | sed 's/: \([a-z]*\) .*, [a-z]* moved/: \1 moved/')"
  if [ -z "$still" ]; then ok "every pair that moves a reading moves the key"
  else sed 's/^/   /' <<< "$still"; fail "a reading of STATUS.md moves and its part of the key does not ($(wc -l <<< "$still") pairs)"; fi
else cat "$tmp/ms2.txt" "$tmp/ms.err" | sed 's/^/   /'; fail "tools/milestone.sh: the round 2 readings are not expected/milestone-round2.txt"; fi

if [ "$deep" = 1 ]; then
  echo "== 3. P7: the limit mode's first run under the start limit the test gives it"
  t7="$root/frontend/cli/src/test/java/achates/cli/MutationKeepOutcomesTest.java"
  startup="$(sed -n 's/.*long startupMillis=mode\.equals("limit") ? \([0-9_]*\) : [0-9_]*;.*/\1/p' "$t7" | tr -d _)"
  if [[ "$startup" =~ ^[1-9][0-9]*$ ]]; then
    mkdir -p "$tmp/l7/cls" "$tmp/l7/scratch"
    if javac -nowarn -proc:none -cp "$lib/*" -d "$tmp/l7/cls" "$here/tools/Limit7.java" > "$tmp/l7/javac.txt" 2>&1 \
       && java -XX:+UseSerialGC -cp "$tmp/l7/cls:$lib/*" Limit7 "$root" "$startup" "${JAVA_HOME:-/opt/java/openjdk}" "$tmp/l7/scratch" > "$tmp/l7/out.txt" 2> "$tmp/l7/err.txt" \
       && cmp -s "$tmp/l7/out.txt" "$here/expected/limit7.txt"; then ok "start limit $startup ms: $(cat "$tmp/l7/out.txt") ($(sed 's/, note:.*//' "$tmp/l7/err.txt"))"
    else cat "$tmp/l7/javac.txt" "$tmp/l7/out.txt" "$tmp/l7/err.txt" 2> /dev/null | head -8 | sed 's/^/   /'; fail "the limit mode's first run under a start limit of $startup ms is not expected/limit7.txt"; fi
  else fail "the limit mode's start limit is not in $t7 as P7 wrote it (port the match)"; fi
fi

if [ "$fails" = 0 ]; then echo "M12-S3a review set: all pass"; else echo "M12-S3a review set: $fails FAIL"; exit 1; fi
