# C1-N1: trusted merge step (c)

Builder-trusted, 2026-10-20, lane L2 (cpuset `9,11`, quota two cores).
Starting HEAD: `7de6e927eb9a6685d6454661f668672f24c17710`.
Merged main: `fbc3c8e6091c193d8d9a0f9c11f0afd4339e6041`.
Merge base: `6c5698e06b9f0003a79c7a56413a6b30566c3b4a`.

## Prerequisite and scope

Step (b) is committed: `548ef545f` restores the reviewer's two files,
and `7de6e927e` records the preview. The starting tree was clean. A fresh
`git merge-tree --write-tree --name-only HEAD main` exits 1, tree
`bccbeb0763654c208546c54e500fa103281e584a`, naming exactly `Lifter.java`,
`Refusal.java` and `catch-census.txt`. `git merge --no-commit main` finds
exactly those conflicts. The other roles' files merge automatically;
their patch/pin ports remain steps (d) and (e).

The resolutions read `docs/ir-spec.md` L12, L19(d), L30, L33, L38,
L41 (J1, J4, J6/J7), sections 6.1, 7 and 7.1; PLAN sections 3, 4,
6, 7 and 8; the three C1 stubs in `plan/C1-tasks.md`; and the
follow-up and rule-5 text in `plan/M6-tasks.md`. No text or promise
changes. No conflict requires a choice outside those texts.

## Each conflicted hunk

`Lifter.java` has four conflict regions:

1. `liftBlocks`: keep main's `AnalysisThread.run`, `onAnalysisThread`
   and `countWork` (L41 J1/J7). Inside the wrapper keep the branch's
   collection of candidates after `Stage.rangeLinks`: this API's complete
   step 3 has no structurer, so it decides L19(d) there before closure.
2. `Stage` and `Scanned`: retain the branch's original block form, call
   sites and translated call map, and main's per-method `Meter` on the
   same stage. Deferred `CallRanges` receives that exact meter, so its
   superlinear work shares A with the analyses and structurer (J7).
   Its wrapper catches `VirtualMachineError` as main does (J4), and
   unwraps `Meter.failure` before making an internal failure. Remove
   `Scanned.staticFlowFailure`: main's J6 runs the static-write flow at
   step 3, beside the type rows, rather than saving a step-1 throwable.
   `Scanned.reasons` still means step 1 only (C1-N8).
3. The eager `CallRanges` construction before the call-link loop: remove
   it, as the branch does. L19(d) waits for the complete step-3 verdict,
   including the structurer for `liftDocument` (C1-N7). Links (a) to (c)
   and closure remain applicable even to a refused caller. Main's
   structurer wrapper and its meter are retained by the automatic merge.
4. Stage construction and the enclosing catch: construct the combined
   stage with sites, translated calls and meter. Retain main's
   `RuntimeException | VirtualMachineError` catch and J7-limit unwrapping.

`Refusal.java` has three conflict regions:

1. The start of `reasons`/`scan`: keep the branch's step-1-only `scan`
   and the convenience composition `unreachable(scan(...))`. Return
   the list directly, removing the old `Scan`/saved-throwable wrapper
   and static-flow parameter because main's J6 moved that flow to step 3.
2. Between the scan and reachability walk: return the scan's ordered
   reasons, without L38's flow, then keep the branch's separate
   `unreachable` entry. The lifter calls it only after class and
   instruction-link rows, so section 7's step 2 sees all of step 1.
3. The return of the reachability walk: keep the branch's immutable
   `List.copyOf(reasons)`. Its content and order equal main's copied list;
   this changes no refusal.

`catch-census.txt` has one conflict region, the Lifter catch rows:

1. Keep main's candidates, culprit, liftMethod, structured and validate
   rows with their J4/J7 handling. Add the branch's deferred `rangeLinks`
   row with the combined wrapper's `VirtualMachineError` and J7-limit
   behavior. The automatically merged `Constructors.thisReceivers` row
   remains, as do main's other new rows.

The cleanly merged scan call sites also need the combined `scan` signature:
both candidates and the historical M1 API read only step 1 there, then
ask reachability after the class/link reasons. Main's J6 step-3 flow,
meter, verification and translated-call handling are preserved. All
M6-T4b code and all of the branch's `Constructors`, `Code`,
`StackDescriptors` and F1/F2 tests merge without a conflict.

## Integration regression

`MeterTest.deferredRangesShareTheStructurersMeterOnlyAfterItsAcceptance`
fills the method's remaining A exactly in the structurer. A successful
structurer is followed by L19(d), whose first node passes M_A and must
produce the named J7 failure, not an internal crash. A refusing structurer
with the same exhausted A writes its sole structural reason: no L19(d)
runs. This checks the interaction of main's J7 and the branch's N7.
The first compilation found an incorrect test-constructor argument type;
the test now uses `Ir.Reason`'s Optional fields. No product change followed
that compilation failure.

## Validation and handoff

Results are appended below as the foreground commands finish. Rule 5's
STATUS reading is a separate commit after the merge. This session performs
only step (c); no gate, affected deep, Done move or round-1 request.
The review's current status remains unchanged. Next is the builder's
step (d), then the reviewer's step (e), then lane T.

- Foreground `./gradlew -q :frontend:lift:test`: PASS, exit 0,
  wall 44.844 s. XML totals: 652 fast tests and 25 gate-tagged module
  tests, zero failures, errors or skips. Includes the combined-meter
  regression, all C1 follow-ups, F1/F2, main's J1/J4/J6/J7 cases and
  the catch census.
- Required foreground root command before the merge commit,
  `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`:
  PASS, exit 0, wall 200.370 s, quiet output; no native-trace stop.

- Standalone foreground `make t0` before the merge commit: PASS, exit 0;
  every row ok, no limit end or native-trace stop. Table:

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.5        -        -
gradle test (excluding deep, gate)           ok                  0.5    176.6      0.3
install the achates command                  ok                  1.6    175.6      1.7
achates fixtures lint                        ok                  0.3    173.9      0.4
achates fixtures build (--affected)          ok                  1.2    173.6      1.8
achates fixtures list                        ok                  0.4    172.4      0.6
golden IR and Lean of the fixtures (--affected) ok                  6.6    171.9     10.8
lake build AchatesExec                       ok                  0.1    177.7      0.0
achates diff --affected --profile smoke      ok                 13.8    165.3     20.3
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -      5.0
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=200000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.6  cpu   0.8  factor 1.00
total ok wall=28.7 budget=60 limit=180.0 C=41.3 f=1.00 judged=41.3 Q=2/1 S=120.0
```

## Merge commit and separate rule-5 reading

Merge commit `f9332a4b2` has the branch's prior HEAD and main `fbc3c8e60`
as its two parents. Its unchanged hook passed T0: W15.4/180 s,
C/f22.0/120 CPU s, f1.00, Q2/1. No limit end or native-trace stop.
The staged role-path check passed; inherited whitespace in main's logs
and recorded fixture output is unchanged (the diff against main of
our edited paths passes `git diff --check`).

Immediately after the merge, read `git diff main -- STATUS.md` in full.
It has only this branch's C1-N1 records and blank-line additions: no
removed main line, no restored line of another task, no header change.
There is therefore no union-driver cleanup to perform. In the separate
record commit, put step (c)'s claim/result under C1-N1's own line after
step (b), retaining all earlier records. The diff against main still
contains only this task's lines. The required root Gradle command is
run again after that STATUS edit, and the hook decides the commit.

Required foreground root Gradle command after the rule-5 STATUS edit:
PASS, exit 0, wall 173.124 s, quiet output; no native-trace stop.

## Post-merge scoped validation

Rule-5 record commit: `88f733af0`. Its unchanged hook passed T0:
W6.2/180 s, C/f7.2/120 CPU s, f1.00, Q2/1; every row ok, no limit
end or native-trace stop. All commands below ran sequentially in the
foreground, after that separate commit, with the installed current CLI.
These are L2 checks, not lane-T cap or gate records.

| Command | Exit | Wall seconds | Result |
|---|---:|---:|---|
| `./gradlew -q :frontend:lift:test` | 0 | 0.416 | Up-to-date; 652 fast and 25 gate-tagged tests, zero failures/errors/skips, originally executed in 44.844 s on these sources |
| `bin/achates fixtures build --out build/fixtures` | 0 | 1.611 | 1,922 built; 10 waiting parts, zero deferred/skipped/errors; 1,842 compile memos, zero newly compiled |
| `bin/achates fixtures golden` | 0 | 2.177 | 1,922 IR documents and manifests equal; 9,938 Lean modules in 1,922 packages equal; none missing or failing |
| `ACHATES_NO_REBUILD=1 bash tests/fixtures/review/C1-N1/run.sh "$PWD"` | 0 | 8.799 | All records, N1's byte-equal documents and all seven judge plants hold; child CPU 15.145 s |

The direct-child timers of Gradle exclude its daemon: no Gradle CPU-cost
claim is derived from them. The unchanged review set ran alone.

**Every golden is main's.** `git diff --exit-code main --
tests/fixtures/expected` exits 0, before and after the golden comparison.
No golden is updated, so there is no branch-specific golden difference
to name or justify. Likewise the constants mutation patch and the two
reviewer pins remain byte-for-byte main's for steps (d) and (e). No
fixture, reviewed pin, budget, limit, input count, rule or promise is
hand-edited. No other review set or catalog run belongs to this step.

The final STATUS line records step (c) as done under Tasks in progress,
and keeps the task there for the next roles. The earlier F1/F2 readiness
line is retained as an indented historical record, rather than presenting
its superseded reviewer handoff as the current task state. All other
STATUS lines are main's or this branch's earlier records. The review
document keeps `status: no request yet` and its complete earlier history.

Next: builder (d) ports the constants patch on the merged implementation;
reviewer (e) then re-plants/re-pins its two sets, including the README
paragraph automatically merged in step (c). Only then is the branch ready
for the operator's lane-T gate continuation. No gate, affected deep, Done
move or round-1 request occurred in this session.

Required foreground root Gradle command after the final STATUS edit:
PASS, exit 0, wall 0.629 s, quiet output; no native-trace stop. Every
required root run in this session passed, so there is no additional
known-stop occurrence to record. The handoff commit runs the unchanged
pre-commit hook's `make t0`; no bypass or file hiding.

Concise command output and the first two hook tables are retained in
[`c1-n1-merge/`](c1-n1-merge/). Full temporary command logs and timings
are under ignored `build/c1-n1-merge/`.

Final bookkeeping check caught the handoff summary replacing the
planned-task-list entry instead of the in-progress entry. Restored that
planned entry byte-for-byte from main, moved the summary and historical
readiness line into Tasks in progress, and asserted that everything
before that section equals main and the full STATUS diff has only
C1-N1 additions. The handoff commit is amended through the ordinary
hook after the required root command again. Its first hook had passed
(W6.5, C/f7.3/120 CPU s, f1.03); neither hook is bypassed.

Required root Gradle command after the corrected final STATUS edit:
PASS, exit 0, wall 0.597 s, quiet output; no native-trace stop.


## Merge step (2) before round 4

Builder-trusted, 2026-10-20, lane L1: cpuset `8,10`, cpu.max
`200000 100000`, memory.max 7,516,192,768 bytes (7 GiB).
Starting HEAD `c31fa8fa000228ebaab014dfbbfce00069f9de9f`;
main `65ea3a18b1cd0efe509d077c7c83260547dcbd57`;
merge base `afb69cb3e2e0e56f2d2477accf0b1981d98aad25`.
The reviewer committed step (1) as `2c207dc50` and `c31fa8fa0`.
Both are ancestors of the clean starting HEAD. The M5-F3b pin is
main's blob `4be4043e`; its branch form stays in history for the
reviewer's step (3).

Fresh `git merge-tree --write-tree --name-only HEAD main` exits 0,
printing only tree `8d28601464e65c828e8eb6db9427c95d6461e1dc`.
`git merge --no-commit main` merges automatically without conflict.
Before adding this step's claim and note, `git write-tree` equals
that preview exactly. No conflicted hunk exists to resolve or record;
no manual source, fixture, patch, golden or reviewer-pin edit is made.
The only lift changes supplied by main are `ClassFiles.java` and its
module tests (M6-G3's reader); C1-N1's constructor and refusal-order
repairs merge unchanged. The current task's text remains
`plan/M6-tasks.md`, "Tasks: C1's gaps", C1-N1 with N7/N8;
`docs/ir-spec.md` L19(d), L30, L33 and section 7; PLAN §§3, 4, 6,
7 and 8. No new API or spec interpretation is needed in this merge.

The merge commit is followed by rule 5's full STATUS diff reading
and any union-driver cleanup in a separate commit. Then the lift
module tests, fixture build and golden comparison, and every mutation
patch's `git apply --check` run sequentially in the foreground.
These are scoped L1 checks: no gate, deep, Done move or new review
request here. The review remains `status: requested`, diff
`main...C1-N1`, with its previous rounds and pending lane-T gate.
Next is the reviewer's step (3), then the gate on T and round 4.

Full temporary logs and timings are under
`build/c1-n1-round4-merge-step2/`. Permanent concise checks follow.

Before the first merge commit, after its STATUS claim, the exact required
foreground root Gradle command passed: exit 0, W303.619 s,
quiet output; no native-trace stop. It began on 2026-10-20 and finished
on 2026-10-21 UTC. Gradle client child CPU excludes its daemon and
is not a tier measurement. An initial attempt to use `/usr/bin/time`
found no such binary and did not start Gradle; the one actual run
used a foreground Python subprocess timer. No STATUS edit follows it.
The standalone T0 and the unchanged pre-commit hook decide the merge.

Standalone foreground T0 before the merge: **PASS**, exit 0,
W91.2/180 s, C114.4, f1.53, judged74.4/120 CPU s, Q2/1.
Wall exceeds the 60-second budget; CPU is within its share. All
rows finish ok, with no cap failure or wall-limit end. Smoke
differential: 14,340/14,340 methods, 686,033 rows, no mismatches,
timeouts or crashes (all results memoized). No native-trace stop.
[Exact table](c1-n1-merge/round4-step2/t0-merge-table.txt).
The unchanged hook runs its own T0; no bypass or hidden input.


### Step (2), separate rule-5 reading

Merge committed as `ebf36ff72`. The unchanged hook passed T0:
W50.5/180 s, C90.4, f1.12, judged80.5/120 CPU s, Q2/1;
every row ok, no native-trace stop or wall-limit end.
[Hook table](c1-n1-merge/round4-step2/merge-hook-table.txt).

After that commit, read `git diff main -- STATUS.md`: 513 additions,
zero deletions. They are C1-N1's own in-progress records, prior
repair/gate records and exact tables, and its closed fourth-round
allowance. The header, planned-task list and other tasks' records are
main's. Compared the old main `afb69cb3e` with merged main `65ea3a18b`:
zero nonempty lines removed by main reappear in this STATUS. No
union-driver cleanup is needed. The complete diff is retained in
`build/c1-n1-round4-merge-step2/status-rule5.diff`.

This separate commit records the reading under the step-(2) line,
without changing any other task, fixture, golden, source or reviewer
file. The required root Gradle command runs again after the STATUS
edit. Scoped acceptance follows this commit, then the reviewer owns
step (3); the gate stays on lane T before round 4.

After the rule-5 STATUS edit, required foreground root Gradle: **PASS**,
exit 0, W224.819 s, quiet output, no native-trace stop. No STATUS
edit follows this run before the separate reading commit.

Standalone rule-5 T0 **PASS**, exit 0: W7.0/180 s, C8.0, f1.08,
judged7.4/120 CPU s, Q2/1. All rows ok, nothing affected by the
documentation-only edit, no native-trace stop or wall-limit end.
[Table](c1-n1-merge/round4-step2/t0-rule5-table.txt). The unchanged
hook decides the separate reading commit.


### Step (2), scoped validation and reviewer handoff

Separate rule-5 record committed as `162b77eae`. Its unchanged hook
passed T0: W6.8/180 s, C7.9, f1.05, judged7.5/120 CPU s, Q2/1;
all rows ok, no native-trace stop or limit end.
[Table](c1-n1-merge/round4-step2/rule5-hook-table.txt).

After that commit, the requested checks ran sequentially in the
foreground on L1:

| Command | Exit | Wall s | Result |
|---|---:|---:|---|
| `./gradlew -q :frontend:lift:test` | 0 | 19.113 | 695 fast + 25 gate-tagged tests; zero failures/errors/skips |
| `bin/achates fixtures build --out build/fixtures` | 0 | 1.797 | 2,043 built, 89 waiting parts, zero errors; 1,863 compile memos, zero newly compiled |
| `bin/achates fixtures golden` | 0 | 2.337 | 1,956 IR documents, 1,956 manifests, 10,108 Lean modules equal; none missing or failing |
| `git apply --check <patch>` for every tracked `mutation/patches/*.patch` | 0 | 0.095 total | All 103 pass individually; no patch applied or ported |

[Counts](c1-n1-merge/round4-step2/lift-test-counts.json),
[fixture summary](c1-n1-merge/round4-step2/fixtures-build-summary.txt),
[golden output](c1-n1-merge/round4-step2/fixtures-golden.txt),
[every patch result](c1-n1-merge/round4-step2/patch-checks.json).
Timing JSON is alongside these files. Gradle's timer excludes the
daemon's child CPU; these are scoped L1 checks, not lane-T cap records.

**Every golden is main's.** `git diff --exit-code main --
tests/fixtures/expected` passes after all checks. No branch-specific
golden change exists to name or justify. No implementation, fixture,
patch or review-set edit was needed. Main remains `65ea3a18b`.

The reviewer's step (3) is next. Its M5-F3b pin remains main's blob
`4be4043e`, as step (1) required. The branch's two reviewed hashes are
still in `0f82c6de2`: `e79fa29d…` for
`lift-const-d4-all-fields-not-fixed` and `4c660aa5…` for
`lift-jdk-narrow-arg-range-unchecked` (main's are `680d710c…` and
`a42b94ff…`). Bringing the set and its prose to the merged branch
belongs to the reviewer; no set is run or edited in this step.
The review stays `status: requested`, diff `main...C1-N1`, with all
previous rounds retained and no new request. C1-N1 stays in Tasks in
progress; step (2) is done, and no task-wide Done move is claimed.
No gate or deep ran on L1. Step (3), then the gate on lane T and
round 4, precede an approval and its affected deep.

After the final STATUS edit, the exact required foreground root
Gradle command runs once more. Its result, the standalone T0 and
the unchanged final hook decide the handoff commit. No native-trace
stop has occurred in either prior root run or any T0 in this session.

Final required foreground root Gradle after the last STATUS edit:
**PASS**, exit 0, W0.725 s, quiet output (warm). No
STATUS edit follows it. No native-trace stop, so no additional
known-stop occurrence is recorded. The unchanged hook still
decides the handoff commit.

Final standalone foreground T0 **PASS**, exit 0: W7.2/180 s,
C/f9.4/120 CPU s, f1.00, Q2/1. All rows ok, no affected fixture or
differential, no native-trace stop or limit end.
[Table](c1-n1-merge/round4-step2/t0-handoff-table.txt). Role paths
and whitespace checks pass. The final commit runs the unchanged
hook without bypass; its full output is retained under
`build/c1-n1-round4-merge-step2/handoff-commit.txt`.
