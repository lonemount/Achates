#!/usr/bin/env python3
"""plant.py <root> <dst> <plant>: copy <root>/scripts to <dst>/scripts and apply one plant to the gate's own machinery
(never to a self-test case). Each plant is an exact text replacement with a fixed number of sites; a plant whose text is
not found that many times exits 3 ("does not apply"), so a later edit of the anchor is a loud failure, never a vacuous pass.

  serial     background steps run one at a time unless a case sets BG_MAX (scripts/gate.sh: BG_MAX=0 -> 1, both sites)
  pool-one   a pool runs one step at a time whatever BG_MAX says (bg_begin's wait: -ge "$BG_MAX" -> -ge 1)
  no-timer   a foreground step runs with no timer (step(): the /usr/bin/timeout wrapper of a budgeted step dropped)
  no-cancel  a cancelled background step is not killed (kill_tree returns at once)
  no-limit   the supervisor sets no wall-clock limit for --supervisor-test (scripts/GateSupervisor.java: 2 -> 0, as deep)
  memo-over  (round 4) a background step that passed over its CPU cap is memoized as a pass is (bg_end's OVER CAP branch
             records the slot's entry with the ok branch's line)
"""
import shutil, sys
from pathlib import Path

PLANTS = {
    "serial": ("gate.sh", [("\nBG_MAX=0\n", "\nBG_MAX=1\n", 1), ("\n  BG_MAX=0; Q_N=0\n", "\n  BG_MAX=1; Q_N=0\n", 1)]),
    "pool-one": ("gate.sh", [('    while [ "$BG_RUNNING" -ge "$BG_MAX" ]; do', '    while [ "$BG_RUNNING" -ge 1 ]; do', 1)]),
    "no-timer": ("gate.sh", [(
        '''( step_identity "$cpuf"; /usr/bin/timeout --kill-after=5 "$(printf '%d.%06d' "$(( rem / 1000000 ))" "$(( rem % 1000000 ))")" "$@"; rc=$?;''',
        '''( step_identity "$cpuf"; "$@"; rc=$?;''', 1)]),
    "no-cancel": ("gate.sh", [("kill_tree() {   # the process and all it started\n",
                               "kill_tree() {   # the process and all it started\n  return 0\n", 1)]),
    "no-limit": ("GateSupervisor.java", [('case "--supervisor-test" -> 2;', 'case "--supervisor-test" -> 0;', 1)]),
    "memo-over": ("gate.sh", [(
        '    FAILED=1; add_row "$name" "OVER CAP" "$(secs "$used")" "$limit" "$cpu" "$fcol" "$jcol" "$thr"\n',
        '    FAILED=1; add_row "$name" "OVER CAP" "$(secs "$used")" "$limit" "$cpu" "$fcol" "$jcol" "$thr"\n'
        '    [ -z "$(cat "$slot.entry")" ] || memo_record "$(cat "$slot.entry")" "$name"\n', 1)]),
}

def main():
    if len(sys.argv) != 4 or sys.argv[3] not in PLANTS:
        sys.exit("usage: plant.py <root> <dst> " + "|".join(PLANTS))
    root, dst, name = Path(sys.argv[1]), Path(sys.argv[2]), sys.argv[3]
    shutil.copytree(root / "scripts", dst / "scripts", symlinks=True)
    file, edits = PLANTS[name]
    path = dst / "scripts" / file
    text = path.read_text()
    for old, new, sites in edits:
        n = text.count(old)
        if n != sites:
            print(f"plant {name}: {file} has {n} site(s) of {old.strip()[:60]!r}, not {sites}: does not apply", file=sys.stderr)
            sys.exit(3)
        text = text.replace(old, new)
    path.write_text(text)
    print(f"plant {name}: {file} planted")

main()
