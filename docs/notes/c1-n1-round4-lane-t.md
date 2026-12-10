# C1-N1: lane-T gate before round 4

Builder-trusted, 2026-10-21, branch `C1-N1`, starting at `cce5a8544`.
This is the person's gate-and-request continuation after F5/F6, not a
repair session. Round 4 was allowed to the operator on 2026-10-20 about
10:00 -0700, R10 (c); all earlier rounds remain in the review record.

## Prerequisites and automatic merge

F5/F6 repair `4995db1932514c83394db9227bb23bf5a96ebcc0`, round-4 request
`72f97a4d9` and reviewer merge step (3), `97c33b458` / `cce5a8544`, are
committed ancestors of the clean starting head. The review's first line
is `status: requested`, diff range `main...C1-N1`.

Lane T: nproc 4, cpuset `0,2,4,6`, cpu.max `400000 100000`, memory.max
7,516,192,768 bytes (7 GiB). No other timed workload is running in this
container; all validation commands are sequential and in the foreground.
Initial host load: `8.17 7.39 6.99`. No budget, cap, limit or input count
changes. The affected deep is a later lane-T/12-GiB run after approval.

Main advanced from last merged `65ea3a18b` to
`a7e4893f58f68de8ac84e108c142855e03b475ae` (Merge M6-T4b-f1).
The prescribed `git merge-tree --write-tree --name-only HEAD main`
exits 0 and prints only tree `02d3a62105da50708c52d75b161dfb161d657641`.
`git merge --no-commit main` merges automatically without a conflict;
`git write-tree` equals the preview before this session's STATUS claim
and note. No manual source resolution or reviewer pin port is needed;
main changes no lift file. The repair and both review sets stay as
reviewer step (3) left them.

The merge commit is followed by a full `git diff main -- STATUS.md`
reading in a separate commit, including removal of any old-main lines
restored by the union driver. Before each commit after a STATUS edit,
the exact foreground item-11 command runs once:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`.
Standalone T0 and the unchanged hook decide each commit. A red outside
this task stops the session; no hook bypass is permitted. A stop only
in MutationNativeTraceTest is recorded as another known occurrence,
and the hook still decides the commit as the person's brief requires.

The task acceptance is `./gradlew -q :frontend:lift:test`, then one
foreground `make gate`. The gate result and complete table belong in
STATUS and this note; the round-4 request will name its commit and
result. Any gate red is recorded with its line and owner, with no
repair or gate rerun in this session.

No new API or spec interpretation is needed. The repair's sources are
in `c1-n1-f5-f6.md`; the implemented sections remain docs/ir-spec.md
L19(d), L30, L33, section 7 / 7.1, and PLAN §§3, 4, 6.1, 7 and 8.
Temporary full logs and elapsed timings are in
`build/c1-n1-round4-lane-t/`; permanent tables and gate output accompany
this note below.

Before the merge commit, after its STATUS claim, the required foreground
root Gradle command **PASS**, exit 0, W168.358 s, quiet output. No
native-trace stop occurred. No STATUS edit follows this run. Standalone
T0 and the unchanged pre-commit hook decide the merge commit next.

Standalone foreground T0 **PASS**, exit 0, W25.7/180 s,
C47.2, f1.01, judged46.5/240 CPU s, Q4/1; all rows ok, no limit
end or native-trace stop. All 1,956 documents/manifests and 10,108
Lean modules equal; smoke differential 4,221/4,221 pass, 190,569
rows, zero mismatches/timeouts/crashes.
[Exact table](c1-n1-round4-lane-t/t0-merge-table.txt).

## Separate rule-5 STATUS reading

Merge committed as `284fbe0b2`. Its unchanged hook T0 **PASS**,
W13.2/180 s, C23.7, f1.03, judged22.9/240 CPU s, Q4/1;
all rows ok, no native-trace stop or limit end.
[Exact hook table](c1-n1-round4-lane-t/merge-hook-table.txt).

Read `git diff main -- STATUS.md`: 516 additions, zero deletions,
all C1-N1 records, earlier exact tables, this continuation claim and
its closed fourth-round allowance. The header, task list and other
tasks are main’s. Compared old main `65ea3a18b` with merged main
`a7e4893f5`: no nonempty removed line is restored by the union driver.
No cleanup is needed. The full diff is kept in
`build/c1-n1-round4-lane-t/status-rule5.diff`.

This separate commit records the reading under this task’s line.
The required root Gradle command follows the STATUS edit; lift
acceptance and the once-only gate follow the commit. A generic
whitespace check of the merge also reports main’s existing raw logs
from M6-T4b-f1; they are carried unchanged, with no unrelated cleanup.

After the rule-5 STATUS edit, required foreground root Gradle **PASS**,
exit 0, W161.168 s, quiet output. No native-trace stop; no STATUS
edit follows it before this reading's commit.

Rule-5 standalone foreground T0 **PASS**, exit 0, W6.5/180 s,
C7.9, f1.02, judged7.8/240 CPU s, Q4/1; all rows ok, no stop
or wall-limit end.
[Table](c1-n1-round4-lane-t/t0-rule5-table.txt).

## Gate and round-4 handoff

Separate rule-5 reading committed as `dea6ad65a`; its unchanged hook
T0 **PASS**, W6.4/180 s, C7.8, f1.01, judged7.8/240 CPU s, Q4/1;
all rows ok, no native-trace stop or limit end.
[Exact hook table](c1-n1-round4-lane-t/rule5-hook-table.txt).

Acceptance `./gradlew -q :frontend:lift:test` **PASS**, exit 0,
W0.386 s (up to date). XML: 695 fast + 25 gate-tagged tests, zero
failures/errors/skips. The gate preflight checked the tree clean,
main unchanged, nproc 4 and cpuset `0,2,4,6`; every golden is main's.

One foreground `make gate` on
`dea6ad65a9e4235a3aa5727d7fc20c81ce13a16c`, starting
2026-10-21 01:33:52 UTC: **PASS, exit 0, total ok**. All 137 check
rows / 114 review sets ok, 20 memoized. W644.0/1800 s, budget600,
C1943.3, f1.00, judged1941.3/2400 CPU s, Q4/1. Wall is over the
budget; CPU is within its share. Every step finished, no set over
its cap, cancellation or limit end. No gate rerun or repair.
The foreground wrapper measured W644.556 s.

Unchanged review/C1-N1 freshly **ok**, W23.6 s, C22.0/f1.09,
judged20.0 CPU s: STALE F5/F6, all 42 runs, N1 byte equality and
all 27 judge plants hold. The finding lines stay untouched for the
reviewer in round 4. M5-F3b-f3, M5-F3b and M3-T18 also freshly ok;
no reviewer set is changed. All 1,956 IR documents/manifests and
10,108 Lean modules equal their goldens, every golden byte-for-byte
main's. Differential 14,340/14,340 pass, 2,829,631 rows, zero
mismatches/timeouts/crashes. Evidence 12,428/12,428 pass, 87 stop
fixtures, 10,119 differential results read. Native-trace gate checks
2/2, zero failures/errors/skips, class W120.784 s; no known stop.

[Exact gate table](c1-n1-round4-lane-t/gate-table.txt),
[full compressed output](c1-n1-round4-lane-t/gate.txt.gz),
[unchanged C1-N1 output](c1-n1-round4-lane-t/review-C1-N1.txt),
[preflight](c1-n1-round4-lane-t/gate-preflight.json),
[foreground elapsed timing](c1-n1-round4-lane-t/gate-time.json),
[load at start, 600 seconds and end](c1-n1-round4-lane-t/gate-load.txt),
and [lift test counts](c1-n1-round4-lane-t/lift-test-counts.json)
are retained. Load samples: `4.29 5.10 5.88`, `9.37 10.52 8.76`,
`6.57 9.59 8.52`. No load interpretation overrides the tier's probe.

STATUS moves this continuation to Done with the complete table and
retains earlier repair/wait/merge handoffs as history. The round-4
request names the gate's commit and result; its first line stays
`status: requested`, diff `main...C1-N1`, every earlier round and the
Step before round 1 intact. The person already allowed round 4;
no new allowance is pending. Next: round-4 review, then the separate
lane-T/12-GiB affected deep after approval before merge, alone or
in an approved stack. No deep is run in this session.

Main remains `a7e4893f5`. Beyond the automatic merge, this session
changes only STATUS, the review request, notes and validation logs.
No product, fixture, golden, reviewer set, comparison, mutation patch,
rule, promise, build file, budget, cap, limit or input count changed.
The exact required foreground root Gradle command follows this final
STATUS edit; standalone T0 and the unchanged hook decide the record
commit. No native-trace stop has occurred so far.

After the final STATUS edit, the exact required foreground root
Gradle command **PASS**, exit 0, W0.529 s, quiet output (up to date).
No STATUS edit follows it; no known-stop occurrence is added.

Final standalone foreground T0 **PASS**, exit 0, W6.3/180 s,
C/f7.8/240 CPU s, f1.00, Q4/1; all rows ok, no native-trace
stop or limit end.
[Exact table](c1-n1-round4-lane-t/t0-final-table.txt).
Role paths and whitespace of this session’s changes pass; the earlier
review document is preserved verbatim beneath the new gate update.
The result/request commit runs the ordinary unchanged hook, with
its full output under `build/c1-n1-round4-lane-t/commit-final.txt`.
