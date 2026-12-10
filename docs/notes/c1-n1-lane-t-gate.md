# C1-N1: lane-T gate and round-1 request

Builder-trusted, 2026-10-20, branch `C1-N1`. Starting HEAD
`0f82c6de28f516bf322ae5198bd1b1b5a1a2cdeb`.

## Prerequisites and rule 5

Checked reviewer step (e) before any validation: committed at the starting
HEAD, with review/M5-F3b-f3, review/M5-F3b, review/M3-T18, review/C1-N1
and every named whole-tree reader all ok on the merged branch. The record
is under C1-N1 in STATUS and in the review's preserved Step before round 1.
Steps (a) through (e) are committed; the starting worktree is clean.

Lane T has nproc 4, cpuset `0,2,4,6`, cpu.max `400000 100000` and
memory.max 7,516,192,768 bytes (7 GiB). No other timed work in this
container. The initial host load is 11.49 / 12.80 / 9.68.

Main is still `fbc3c8e6091c193d8d9a0f9c11f0afd4339e6041`, merged by
step (c) at `f9332a4b2`. `git merge-tree --write-tree --name-only HEAD
main` exits 0 with tree `cc721bb2b0936c155908b8d02535291b9f2683c8` and
no conflict names. `git merge main` reports Already up to date. No new
merge commit or conflict resolution is needed.

Read the full `git diff main -- STATUS.md`: only C1-N1's additions and
blank lines; no removed main line, no restored other-task line, no header
change. No union-driver cleanup is needed. A separate commit records
this reading and the lane-T claim, after the item-11 root Gradle command
and T0, before acceptance and the gate.

This continuation follows the operator's gate-and-request scope. No
product repair, patch port, fixture/pin change, deep run, budget change
or gate rerun belongs to it. Earlier merge/conflict and reviewer records
are retained. The plan's affected deep remains a separate lane-T/12-GiB
run, alone or in an approved stack, before merge.

## Validation

Results and the once-only gate table follow as the foreground commands
finish. Full temporary output is in ignored `build/c1-n1-lane-t-gate/`.

- Before the separate rule-5 record commit, required foreground
  `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`: PASS,
  exit 0, quiet output; no native-trace stop.
- Standalone foreground `make t0` before that commit: PASS, exit 0,
  every row ok; W7.5/180 s, C9.0, f1.02, judged8.8/240 CPU s, Q4/1.
  The ordinary hook still decides the commit.

## Lane-T results

- Rule-5 record commit: `d4092ea55`. The unchanged hook passed T0,
  W6.2/180 s, C7.6, f1.02, judged7.4/240 CPU s; all rows ok.
- Foreground acceptance `./gradlew -q :frontend:lift:test`: PASS, exit 0,
  W0.410 s, up to date. XML retains 652 fast tests and 25 gate-tagged
  tests, zero failures/errors/skips. No forced rerun or increased count.
  A first attempt to launch this with `/usr/bin/time` exited 127 because
  that optional timer is absent; Gradle was not started by that attempt.
  The command above used bash's timer.
- One foreground `make gate` on `d4092ea55`: **PASS, exit 0**, all
  128 check rows / 105 review sets ok; 19 rows memoized. W532.4/600 s
  (wall limit 1,800 s); C1683.1, f1.02, judged1638.9/2400 CPU s, Q4/1.
  No set over cap, cancellation or wall-limit end; no native-trace stop.
  review/C1-N1 freshly ok: W17.6, C10.8, f1.12, judged9.7 CPU s.
  review/M5-F3b-f3 freshly ok: W20.6, C22.6, f1.15, judged19.5 CPU s;
  review/M5-F3b: W26.0, C22.6, f1.08, judged20.7 CPU s; review/M3-T18:
  W0.1, C0.1, no factor reading, judged0.1 CPU s.

[Exact gate table](c1-n1-lane-t-gate/gate-table.txt),
[complete compressed output](c1-n1-lane-t-gate/gate.txt.gz), and the
acceptance/rule-5 tables are retained beside this note. The same gate
table is under C1-N1's Done line in STATUS.md. No gate rerun.

The round-1 request names C1-N1/N7/N8, their implementation commit, the
F1/F2 repairs and every role's merge step. The complete earlier Step
before round 1 stays byte-for-byte below it. The Done move is this
operator-directed gate-and-request continuation; approval and the
separate 12-GiB affected deep remain required before the operator's merge.

Before the final result/request commit, after the STATUS edit, required
foreground `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`:
PASS, exit 0, quiet output; no MutationNativeTraceTest stop.
Standalone T0 and the unchanged hook decide the commit.
Standalone final `make t0`: PASS, exit 0, all rows ok; W6.2/180 s,
C7.7, f1.02, judged7.6/240 CPU s, Q4/1. No native-trace stop.
[Table](c1-n1-lane-t-gate/t0-final-table.txt). The final commit uses the
ordinary pre-commit hook with no bypass.
