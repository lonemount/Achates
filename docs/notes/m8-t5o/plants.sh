#!/usr/bin/env bash
# The plants of M8-T5o, item 6 (plan/M8-tasks.md on branch M8-T5), each added to a copy of the three-prover snapshot (docs/notes/m8-t5m/snapshot.sh) in turn and
# `scripts/proofs.sh --root <copy>` run (what `make proofs` runs; the scripts are this checkout's). Probes have no file or process IO: their effect is a log message.
#   docs/notes/m8-t5o/plants.sh <snapshot root> <work dir>     (<work dir> must not exist)
# The second opinion's LinkedProbe.lean is read with `git show M8-T5:<path>`; Probe6.lean is the reviewer's of round 6 (docs/reviews/promise-final-r6.md, F20), written below.
# Each plant prints the exit status, the first stderr line, the last `== <n>.` line printed, and whether the probe's message or an olean of it exists.
set -uo pipefail
snap="$(cd "$1" && pwd)"; [ ! -e "$2" ] || { echo "plants: $2 exists" >&2; exit 2; }
here="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
mkdir -p "$2"; work="$(cd "$2" && pwd)"
n=0; fails=0
fresh() { n=$((n + 1)); t="$work/p$n"; cp -a "$snap" "$t"; rm -f "$t/build/proofs/listing.key"; }
run() { # run <what> <want exit> <want first stderr line (fixed string, prefix)> <never printed> <no olean of>
  local what="$1" want="$2" line="$3" never="$4" stem="$5" rc last first ok=1
  ACHATES_CLI="$here/bin/achates" bash "$here/scripts/proofs.sh" --root "$t" > "$t/plant.out" 2> "$t/plant.err"; rc=$?
  cat "$t/plant.out" "$t/plant.err" > "$t/plant.log"
  last="$(grep -E '^== [0-9]\.' "$t/plant.out" | tail -1)"; first="$(head -1 "$t/plant.err")"
  printf '\n### %s\nproofs.sh: exit %s; first stderr line: %s\nlast step: %s\n' "$what" "$rc" "${first:0:230}" "${last:-none}"
  [ "$rc" = "$want" ] || ok=0
  case "$first" in "$line"*) ;; *) ok=0 ;; esac
  if [ -n "$never" ] && grep -qF "$never" "$t/plant.log"; then echo "(the probe's message $never WAS printed)"; ok=0; else echo "(the probe's message is never printed)"; fi
  if [ -n "$stem" ] && find "$t/lean/.lake" -name "$stem*.olean" 2> /dev/null | grep -q .; then echo "(an olean of $stem exists)"; ok=0; else echo "(no olean of ${stem:-the probe})"; fi
  if grep -qE '^== 5\.' "$t/plant.out"; then echo "(the suite was built: step 5 ran)"; else echo "(no step 5: nothing of the suite was built)"; fi
  [ "$ok" = 1 ] && echo "=> as expected" || { echo "=> NOT AS EXPECTED"; fails=$((fails + 1)); }
}

# 1. the second opinion's directory link (docs/reviews/promise-final-second.md round 6, F1): LinkedProbe.lean behind lean/ProofRegression/Linked
fresh; mkdir -p "$t/payload"; git -C "$here" show M8-T5:tests/fixtures/review/M8-T7-r6/LinkedProbe.lean > "$t/payload/Probe.lean"
ln -s ../../payload "$t/lean/ProofRegression/Linked"
run "the second opinion's directory link with LinkedProbe.lean (refused at the definition)" 1 "proof-suite: lean/ProofRegression/Linked is a symbolic link: the suite admits directories and regular files only" M8_T7_R6_LINK_ELABORATED Linked

# 2. the reviewer's Probe6.lean (round 6, F20): every node a kind of the list; the identifier names Lean.ofReduceBool
fresh; cat > "$t/lean/ProofRegression/Probe6.lean" <<'LEAN'
import AchatesProof

-- Review probe, promise final round 6: every node is a kind of the scan's list; the only effect is a trace line.
def probeTrace : Bool := dbgTrace "M8_T5_R6_REDUCEBOOL: this file's own code ran while Lean elaborated it" fun _ => true

def probeRan : probeTrace = true := Lean.ofReduceBool probeTrace true rfl
LEAN
run "the reviewer's Probe6.lean (refused at step 2 by the identifier)" 1 "scan_sources: REFUSED, lean/ProofRegression/Probe6.lean:6:" M8_T5_R6_REDUCEBOOL Probe6

# 3. a changed option: leanOptions gains debug.skipKernelTC (any changed byte would do)
fresh; sed -i 's/^leanOptions = { autoImplicit = false }$/leanOptions = { autoImplicit = false, debug.skipKernelTC = true }/' "$t/lean/lakefile.toml"
cmp -s "$t/lean/lakefile.toml" "$snap/lean/lakefile.toml" && { echo "plants: the lakefile did not change" >&2; exit 2; }
run "leanOptions gains debug.skipKernelTC (refused at step 0)" 1 "proofs: REFUSED, lean/lakefile.toml differs from its pin lean/AchatesProof/BuildConfig/lakefile.toml" "" ""
grep -qE '^== 1\.' "$t/plant.out" && { echo "(a Lake step ran: NOT AS EXPECTED)"; fails=$((fails + 1)); }

# 4. an empty lean/lakefile.lean
fresh; : > "$t/lean/lakefile.lean"
run "an empty lean/lakefile.lean (refused at step 0)" 1 "proofs: REFUSED, lean/lakefile.lean exists: Lake would read it before lean/lakefile.toml" "" ""
grep -qE '^== 1\.' "$t/plant.out" && { echo "(a Lake step ran: NOT AS EXPECTED)"; fails=$((fails + 1)); }

printf '\nplants failing their expectation: %s; logs: %s/p<n>/plant.log\n' "$fails" "$work"
[ "$fails" = 0 ]
