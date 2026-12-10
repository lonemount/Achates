# C1-N1: lane-T gate before round 3

Builder-trusted, 2026-10-20, branch `C1-N1`, starting at `7ed889c68`.
The continuation is the operator's gate-and-request step after round 2's
F4 (`4fa24b9e0`); no repair belongs to this session.

## Prerequisites, merge and rule 5

F4 repair `672e7014e` and round-3 request `7ed889c68` are committed.
The starting tree is clean. The request's first line is `status: requested`,
its diff range is `main...C1-N1`, and both earlier rounds and the complete
Step before round 1 remain. Round 3 is the last before three rounds.

Lane T: nproc 4, cpuset `0,2,4,6`, cpu.max `400000 100000`,
memory.max 7,516,192,768 (7 GiB). No other timed work in this container;
all commands run sequentially in the foreground. Early host load:
2.39 / 3.12 / 4.28. No budget, cap, limit or input count changes.

Main advanced from the last merged `12b7d81b7` to `afb69cb3e`
(Merge the native-trace diagnostic repair). The prescribed
`git merge-tree --write-tree --name-only HEAD main` exited 0,
tree `9ded9ef4eab5a817fc31b13466296a25157e9856`, no conflict names.
Automatic merge `c71162e76` contains no hand edits; the index was
explicitly checked equal to the preview tree before committing.

Read the full `git diff main -- STATUS.md`: 342 insertions, no deletion,
all C1-N1's own records, earlier tables and role steps. Compared the
last merged main's lines deleted by current main against the merged
file: zero nonempty deleted lines restored. The header and other tasks'
records are main's. No union-driver cleanup is needed. The separate
rule-5 commit records the reading and this lane's continuation claim.

The merge leaves all trusted components and review/C1-N1 unchanged
from `7ed889c68`; all tracked goldens equal main's. Main supplies the
new fixture goldens and native-trace diagnostic repair, without any
resolution or repair by this session.

Before the merge commit, the exact required foreground command
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`
**PASS**, exit 0, W157.602 s, quiet output. Fresh native-trace XML:
60 tests, zero failures/errors/skips, timestamp 16:02:55 UTC,
class 40.890 s. No native-trace stop.

Standalone foreground `make t0` **PASS**, W8.8/180 s,
C/f10.9/240 CPU s, f1.00, Q4/1; all rows ok. Unchanged merge hook
**PASS**, W6.7/180 s, C/f8.3/240 CPU s, f1.00, Q4/1; all rows ok,
no stop, limit end or bypass. Exact tables:
[t0 before merge](c1-n1-round3-lane-t/t0-merge-table.txt),
[merge hook](c1-n1-round3-lane-t/merge-hook-table.txt).

After the rule-5 STATUS edit, the required root Gradle command runs
once in the foreground before its separate commit. Lift acceptance
and the once-only gate follow. Any red stops with its owner; this
session repairs nothing. The affected deep remains a separate lane-T
run at 12 GiB before merge, alone or in an approved stack.

Temporary complete command logs and timings are in
`build/c1-n1-round3-lane-t/`; permanent tables and the compressed gate
output accompany this note.

After the rule-5 STATUS edit, exact required foreground root Gradle
**PASS**, exit 0, W0.448 s, quiet output (warm; no fresh native-trace
class claimed). No STATUS edit follows that run. Standalone T0 and
the unchanged hook decide the separate record commit next.

Rule-5 standalone T0 **PASS**, W6.1/180 s, C/f7.5/240 CPU s,
f1.00, Q4/1; all rows ok, no stop or limit end.
[Exact table](c1-n1-round3-lane-t/t0-rule5-table.txt). No STATUS edit
or product change follows the required root command.

## Gate and round-3 handoff

Rule-5 reading committed at `dbedbcb9f`; its unchanged hook T0 **PASS**,
W6.1/180 s, C/f7.5/240 CPU s, f1.00, Q4/1; all rows ok, no stop.
[Exact hook table](c1-n1-round3-lane-t/rule5-hook-table.txt).
Lift acceptance `./gradlew -q :frontend:lift:test` **PASS**, exit 0,
W18.684 s; XML 687 fast + 25 gate-tagged tests, zero failures,
errors or skips. The preflight repeated nproc/cpuset, checked the tree
clean and main unchanged, and recorded quota, affinity and memory.

One foreground `make gate` on
`dbedbcb9f5fc6cde59b10187acea89facdb831a7`, starting 16:05:47 UTC:
**PASS, exit 0, total ok**, all 130 check rows / 107 review sets ok,
20 memoized. W550.3/600 s (wall limit1,800), C1675.8,
f1.02, judged1641.3/2400 CPU s, Q4/1. Every step finished;
no cap failure, cancellation or wall-limit end, and no rerun.
The wrapper's wall time is 550.835 s. Initial load was
2.48 / 2.92 / 3.95; sampled high 12.98 / 6.46 / 5.05;
final 4.51 / 7.20 / 5.99. Probe readings are in the full table,
and additional load snapshots are retained beside it.

Unchanged review/C1-N1 freshly **ok**: W19.3, C17.8,
f1.08, judged16.5 CPU s. `STALE F4`, every other record,
N1's byte-equal documents and all 19 judge plants hold. The F4
pin remains untouched for the reviewer. M5-F3b-f3 freshly ok
(W18.6, judged20.9), M5-F3b freshly ok (W23.7, judged20.7),
M3-T18 freshly ok (W0.2, judged0.1). No review-set repair.

All 1,932 IR documents and manifests and 9,988 Lean modules
match goldens; explicit comparison with main shows no golden change.
Differential: 14,212/14,212 methods pass, 2,809,751 rows, zero
mismatches, all methods memoized. Evidence: 12,375/12,375 pass,
1,932 golden result files equal. Native-trace gate checks: 2/2,
zero failures/errors/skips, 120.875 s. No known native-trace stop
in this gate or its preparation.

[Exact gate table](c1-n1-round3-lane-t/gate-table.txt),
[full compressed output](c1-n1-round3-lane-t/gate.txt.gz),
[unchanged C1-N1 output](c1-n1-round3-lane-t/review-C1-N1.txt),
[preflight](c1-n1-round3-lane-t/gate-preflight.txt), and
[load snapshots](c1-n1-round3-lane-t/gate-load.txt) are retained.

STATUS moves this continuation to Done with the entire table; the
L1 repair and rule-5 record move with it, and all earlier records
remain. The round-3 request names the gate's commit and result;
its first line is `status: requested`, its diff is `main...C1-N1`,
and both earlier rounds and the complete Step before round 1 are
unchanged. Round 3 is the last before three rounds. The separate
lane-T/12-GiB affected deep remains before merge, alone or in an
approved stack. Main remains `afb69cb3e` at gate completion.

Beyond the automatic merge, this continuation changes only STATUS,
review/validation records and logs. No product, fixture, golden,
review set, mutation patch, rule, promise, comparison, build file,
budget, cap, wall limit or input count is changed. No new API or
spec interpretation was needed; the repair's sources remain in
`c1-n1-f4.md`.

After the final STATUS edit, the exact required root Gradle command
runs once in the foreground; standalone T0 and the unchanged hook
then decide the result/request commit.

After the final STATUS edit, the exact required foreground root Gradle
command **PASS**, exit 0, W0.606 s, quiet output (warm; no fresh class
claimed). No STATUS edit follows that run and no known-stop occurrence
is added. Standalone T0 and the unchanged hook follow.

Final standalone foreground `make t0` **PASS**, exit 0,
W6.0/180 s, C/f7.6/240 CPU s, f1.00, Q4/1; all rows ok,
no native-trace stop or limit end.
[Exact table](c1-n1-round3-lane-t/t0-final-table.txt).
The result/request commit runs the ordinary unchanged hook, without bypass.
