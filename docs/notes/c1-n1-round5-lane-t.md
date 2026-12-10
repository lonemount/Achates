# C1-N1: lane-T gate before round 5

Builder-trusted, 2026-10-21, branch `C1-N1`, starting at
`18f1c6444cba2083d9dce49764de4870a98ba43e`.
The F7 repair `e03d3f72995721c854ad466031641fc6ec32e7c1`
and round-5 request `18f1c6444` are committed ancestors of the
clean starting head. STATUS has the exact F7 repair handoff.
The person allowed the repair and fifth round to the operator,
2026-10-20 about 20:00 -0700, "5th round", R10 (c).
Every earlier request, verdict and Step before round 1 stays.

## Preflight and automatic merge

Lane T: nproc 4, cpuset `0,2,4,6`, cpu.max `400000 100000`,
memory.max 7,516,192,768 bytes (7 GiB). No other timed workload
is running in this container; all validation runs sequentially,
in the foreground. Initial host load: `8.41 9.60 11.52`.
No budget, cap, wall limit or input count changes.

Main advanced from last merged `a7e4893f58f68de8ac84e108c142855e03b475ae`
to `068797b70d7cc92734542e307da83dfbeee07b30`.
`git merge-tree --write-tree --name-only HEAD main` exits 0,
printing only tree `864052eacd2a055dc4c986c1300cfa79b754d928`.
`git merge --no-commit main` merges automatically; `git write-tree`
equals the preview before the STATUS claim and this note.
No conflict, manual source resolution or review-set port is needed.
Main changes no lift file. Its automatic merge changes are retained.

After the merge, a separate commit records the full
`git diff main -- STATUS.md` reading and removes any deleted main
lines restored by union (rule 5). Before each commit following a
STATUS edit, the exact foreground item-11 command runs once:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`.
Standalone `make t0` and the ordinary unchanged hook decide commits.
A root-command/native-trace-only stop is recorded as another known
occurrence; the hook still decides the commit. An unrelated hook
failure stops the session, without bypass.

Acceptance: `./gradlew -q :frontend:lift:test`, then exactly one
foreground `make gate`. Any red is recorded with its exact line
and owner and ends this session; no repair or gate rerun.
The complete table goes under this task's STATUS line and alongside
this note; round 5 names the tested commit and result, with first
line `status: requested`, diff range `main...C1-N1`.
The separate affected deep follows approval on lane T at 12 GiB,
alone or in an approved stack, before merge.

No new API or spec interpretation is needed. The repair's sources
and validation are in `c1-n1-f7.md`. Implemented sections remain
PLAN sections 3, 4 (D5/D11), 6.1, 7, 8 and 9.6;
`docs/ir-spec.md` L19(d), L30, L33, section 7 / 7.1, and the F7
repair's L1/L2/L3/L12/L14/L15/L22. No fixture, golden, reviewer set,
comparison, mutation patch, rule or promise is edited in this session.
Full transient logs: `build/c1-n1-round5-lane-t/`.

Required foreground root Gradle after the merge/STATUS claim: **PASS**,
exit 0, W192.464 s, quiet output; no native-trace stop. No STATUS
edit follows before the merge commit. Standalone T0 and the ordinary
unchanged hook decide it next.

Standalone foreground T0 **PASS**, exit 0, W22.5/180 s,
C27.1, f1.04, judged25.9/240 CPU s, Q4/1. Every row ok;
no limit end or native-trace stop.
[Exact table](c1-n1-round5-lane-t/t0-merge-table.txt).

## Separate rule-5 STATUS reading

Merge committed as `c8c3a4208`. Its ordinary unchanged hook T0
**PASS**, W14.4/180 s, C24.3, f1.09, judged22.1/240 CPU s,
Q4/1. All rows ok, no limit end or native-trace stop.
[Exact hook table](c1-n1-round5-lane-t/merge-hook-table.txt).

Read the full `git diff main -- STATUS.md`: 696 additions, zero
deletions, all this task’s records, earlier exact gate tables and
closed round allowances. Header, task list and other tasks are main’s.
Compared main `a7e4893f5` with merged main `068797b70`: zero nonempty
removed lines are present in merged STATUS. No union cleanup is needed.
Full diff: `build/c1-n1-round5-lane-t/status-rule5.diff`.
This separate commit records the reading under this task’s line.

The required root Gradle command follows this STATUS edit; acceptance
and the once-only gate follow the commit. No product or reviewer file
is edited beyond the automatic merge.

After the rule-5 STATUS edit, the exact required foreground root
Gradle command **PASS**, exit 0, W162.076 s, quiet output;
no native-trace stop. No STATUS edit follows before this commit.

Rule-5 standalone foreground T0 **PASS**, W9.6/180 s,
C8.0, f1.02, judged7.8/240 CPU s, Q4/1; all rows ok,
no native-trace stop or limit end.
[Exact table](c1-n1-round5-lane-t/t0-rule5-table.txt).

## Gate and round-5 handoff

Separate rule-5 reading committed as `fd7f6e269`; ordinary hook T0
**PASS**, W6.4/180 s, C8.0, f1.03, judged7.7/240 CPU s, Q4/1.
All rows ok, no native-trace stop or limit end.
[Exact hook table](c1-n1-round5-lane-t/rule5-hook-table.txt).

Acceptance `./gradlew -q :frontend:lift:test` **PASS**, exit 0,
W18.051 s. XML counts: 709 fast + 25 gate-tagged tests, zero
failures/errors/skips. Preflight: tree clean, main unchanged,
nproc 4, cpuset `0,2,4,6`, every golden main's.

One foreground `make gate` on
`fd7f6e269282f253e8bcda59c3d3be13c814baa9`, starting
2026-10-21 09:35:37 UTC, **PASS**, exit 0, `total ok`.
All 138 check rows / 114 review sets ok (20 memoized).
W621.5/1800 s, budget600, C1959.3, f1.00, judged1959.3/2400
CPU s, Q4/1. Wall is over the budget; CPU is within its share.
Every step finished, no set over its cap, cancellation or limit end.
No gate rerun or repair. Foreground wrapper W622.074 s.

Unchanged review/C1-N1 freshly **ok**, W26.0 s, C24.9/f1.09,
judged22.8 CPU s. All 47 runs, byte-equal N1 documents and 32 judge
plants hold; STALE F7 on f7 and f7b. The reviewer's finding lines
remain untouched for round 5. The whole-tree readers and both
patch sets also freshly pass; no reviewer set is edited here.

Fixtures build 2,043, zero errors. All 1,956 IR documents/manifests
and 10,108 Lean modules equal their goldens, every golden byte-for-byte
main's. Differential 14,340/14,340 pass, 2,829,631 rows, zero
mismatches/timeouts/crashes, 14,340 memoized. Evidence 12,428/12,428
pass, 87 stop fixtures, 10,119 differential results read.
Native-trace gate checks 2/2, zero failures/errors/skips, class
W120.935 s. No known native-trace stop in any command this session.

[Exact gate table](c1-n1-round5-lane-t/gate-table.txt),
[full compressed output](c1-n1-round5-lane-t/gate.txt.gz),
[unchanged C1-N1 output](c1-n1-round5-lane-t/review-C1-N1.txt),
[preflight](c1-n1-round5-lane-t/gate-preflight.json),
[foreground timing](c1-n1-round5-lane-t/gate-time.json),
[load at start, 600 s and end](c1-n1-round5-lane-t/gate-load.txt),
[lift counts](c1-n1-round5-lane-t/lift-test-counts.json),
[acceptance timing](c1-n1-round5-lane-t/lift-acceptance-time.json),
[merge root timing](c1-n1-round5-lane-t/root-merge-time.json) and
[rule-5 root timing](c1-n1-round5-lane-t/root-rule5-time.json)
are retained. Host loads: `18.54 12.72 12.13`,
`13.48 15.95 14.72`, `12.25 15.52 14.61`.
The tier's own probe decides budget and cap readings.

STATUS moves this continuation to Done with the complete table,
retaining repair, rejection and gate handoffs as history.
Round 5's request names the tested gate commit/result; first line
stays `status: requested`, diff `main...C1-N1`. All earlier rounds
and Step before round 1 remain byte-for-byte as in the starting head.
Next: round-5 review, then a separate lane-T/12-GiB affected deep
after approval, before merge, alone or in an approved stack.
No deep in this session. Permanent assembler verdict fixtures remain
for the test writer.

Main remains `068797b70`. Beyond its automatic merge, this session
changes only STATUS, the round-5 request, notes and validation logs.
The required exact foreground root Gradle command follows this final
STATUS edit; standalone T0 and the ordinary unchanged hook decide
the result/request commit. No additional permission is pending.

After the final STATUS edit, the exact required foreground root
Gradle command **PASS**, exit 0, W0.665 s, quiet output (up to date).
No STATUS edit follows; no native-trace stop or new occurrence.
[Timing](c1-n1-round5-lane-t/root-final-time.json).

Final standalone foreground T0 **PASS**, exit 0, W6.5/180 s,
C/f7.9/240 CPU s, f1.00, Q4/1. All rows ok, no native-trace
stop or limit end. [Exact table](c1-n1-round5-lane-t/t0-final-table.txt).
The result/request commit runs the ordinary unchanged hook; full
output and timing stay under `build/c1-n1-round5-lane-t/commit-final.*`.
No STATUS or build-file edit follows its required root command.
