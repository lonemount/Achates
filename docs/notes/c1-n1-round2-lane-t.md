# C1-N1: lane-T gate before round 2

Builder-trusted, 2026-10-20, branch `C1-N1`, starting at `e2f175df0`.
This is the operator's gate-and-request continuation after round 1's
F3 (`1470f80c0`); no repair belongs to this session.

## Prerequisites, merge and rule 5

F3 repair `e8d531bd3` and round-2 request `e2f175df0` are committed;
the starting tree is clean. The request keeps round 1 and the complete
Step before round 1, and its first line is `status: requested`.

Lane T: nproc 4, cpuset `0,2,4,6`, affinity the same,
cpu.max `400000 100000`, memory.max 7,516,192,768 (7 GiB).
Initial host load: 2.24 / 7.90 / 11.00. No other timed work in this
container; every validation and commit runs sequentially in the foreground.

Main advanced from the last merged `fbc3c8e60` to `12b7d81b7`
(Merge M6-G16). `git merge-tree --write-tree --name-only HEAD main`
exited 0, tree `cba116e519e107ae489bfff7c6e0788695097416`, with no
conflict names. Automatic merge `42ec3594e` has no hand edits.

Read the full `git diff main -- STATUS.md` after the merge: only this
task's additions, including its historical gate table and role steps.
No main line was removed or restored by the union driver; the header
and every other task's records are main's. No cleanup is needed.
The separate rule-5 commit records the reading and this lane's claim.

Before the merge commit, required foreground
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`:
PASS, exit 0, W158.488 s, quiet output; no native-trace stop.
Standalone `make t0`: PASS, W33.4/180 s, C74.2, f1.04,
judged71.2/240 CPU s. The unchanged merge hook: PASS,
W32.7/180 s, C71.3, f1.09, judged65.0/240 CPU s. Every row ok;
no limit end or bypass. The mandatory root command runs again after
the rule-5 STATUS edit and before that separate commit.

## Continuation

Lift acceptance and the once-only gate follow the rule-5 commit.
The gate's complete table and result will be recorded here, under
this task's STATUS line and in the round-2 request. Any red stops this
session with its owner; no fixture, review set, comparison, patch,
rule, budget, limit or count is changed. The affected deep remains a
separate lane-T/12-GiB run before merge.

Temporary complete command logs are in `build/c1-n1-round2-lane-t/`;
permanent tables and compressed output accompany this note.

After the rule-5 STATUS edit, required foreground root Gradle: PASS,
exit 0, W181.874 s, quiet output; no native-trace stop. Standalone T0
PASS, W6.3/180 s, C7.7, f1.00, judged7.7/240 CPU s; every row ok.
The unchanged hook decides the separate record commit. The merge left
all trusted components, review sets, mutation patches and goldens
byte-for-byte as at `e2f175df0` (explicit `git diff --exit-code`).


## Gate and round-2 handoff

Rule-5 record committed at `582aa0f3a`; unchanged hook T0 PASS,
W7.8/180 s, C7.8, f1.00, judged7.8/240 CPU s; every row ok.
Lift acceptance `./gradlew -q :frontend:lift:test` PASS, exit 0,
W24.101 s. XML: 666 fast + 25 gate-tagged tests, zero failures,
errors or skips. Preflight repeated nproc/cpuset and checked the tree
clean and main unchanged before the gate.

One foreground `make gate` on `582aa0f3a`: **PASS, exit 0**,
all 128 check rows / 105 review sets ok, 19 memoized. W685.6 s,
budget 600 s, wall limit 1,800 s; C1685.9, f1.00,
judged1685.9/2400 CPU s, Q4/1. Wall exceeds the budget; the CPU
judgment is within its share. No cap failure, cancellation, limit
end or gate rerun. Host load observed during the gate included
19.40 / 11.17 / 10.17 and 19.59 / 15.91 / 12.42; the final reading
was 7.85 / 12.64 / 12.17. All probe readings are in the table.

Unchanged review/C1-N1 freshly ok: W15.9 s, C13.9, f1.08,
judged12.9 CPU s. All four F3 pins print `STALE`, other records and
N1's equal documents hold, eleven judge plants caught. The reviewer
owns removing those stale pins in round 2. Review/M5-F3b-f3 freshly
ok (W19.8, C23.2, judged21.4), M5-F3b freshly ok (W40.0, C22.4,
judged20.3), M3-T18 freshly ok (W0.2, C0.1, judged0.1).

All 1,922 IR documents, 1,922 manifests and 9,938 Lean modules equal
their goldens. Explicit comparison with main: no golden change.
Differential: 14,212/14,212 methods pass, 2,809,751 rows, zero
mismatches/timeouts/crashes. Evidence: 12,362/12,362 pass,
1,922 golden result files equal. No native-trace stop in the gate.

[Exact gate table](c1-n1-round2-lane-t/gate-table.txt),
[full compressed output](c1-n1-round2-lane-t/gate.txt.gz),
[unchanged C1-N1 output](c1-n1-round2-lane-t/review-C1-N1.txt),
[acceptance](c1-n1-round2-lane-t/lift-acceptance.txt), and
[preflight](c1-n1-round2-lane-t/gate-preflight.txt) are retained.

STATUS moves this continuation to Done with the complete new table;
the prior S1 repair, rule-5 reading and round-1 gate/role records stay.
The round-2 request names the gate's commit and result; its first line
stays `status: requested`, and the complete prior request, round 1 and
Step before round 1 stay byte-for-byte. The remaining work is round 2
and the separate lane-T/12-GiB affected deep before merge. Beyond the
clean merge, this session changes only STATUS and review/validation
records. No product repair, fixture, set, comparison, patch, rule,
budget, limit or count change; main still `12b7d81b7` at gate completion.

After the final STATUS edit, the required root Gradle command and
standalone T0 run in the foreground before the result/request commit;
the unchanged hook still decides the commit.

Required foreground root Gradle after the final STATUS edit: **PASS**,
exit 0, W0.542 s, quiet output, no native-trace stop. No STATUS edit
follows that run. The final standalone T0 and unchanged commit hook
follow; no native-trace occurrence has been added in this continuation.

Final standalone `make t0`: **PASS**, exit 0, W6.2/180 s, C7.6,
f1.00, judged7.6/240 CPU s; all rows ok, no limit end or native-trace
stop. [Table](c1-n1-round2-lane-t/t0-final-table.txt). The result/request
commit runs the unchanged ordinary hook, without bypass.
