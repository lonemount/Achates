# M6-T1a lane-T gate checkpoint — 2026-10-13

**Verdict: FAILED, make exit 2; stopped before completion and text review.**
The sole failed check row is `review fixtures: M1-T1a` (step exit 1).
This is a check failure within both budgets, not a budget-only result or the
known depth-test-only failure. The user explicitly directed any other red row
to be recorded with its owner and stopped; no second gate ran and no repair
was made in this continuation.

## Scope and lane

Continuation base/text: `fdb3881c`; local `main`: `9ad4c4a1`.
The operator provided the gap between C1's runs and specified one gate on lane T.
The container read `cpu.max` as `400000 100000` and
`cpuset.cpus.effective` as `0,2,4,6` (four fast cores). No host-load wait,
main merge, store cleanup, test flag, stack, budget or governance change.
The gate ran in the foreground to completion through this shell command:

```sh
set -o pipefail
make gate 2>&1 | tee docs/notes/m6-t1a-gate.log
```

The gate's own unchanged worker pool accounts for the log's background-step
labels. The shell did not background the gate. Complete stdout/stderr is
[m6-t1a-gate.log](m6-t1a-gate.log); its unchanged final table and probe readings
are [m6-t1a-gate-table.txt](m6-t1a-gate-table.txt).

## Failure and owners

`tests/fixtures/review/M1-T1a/tools/Canon.java` 99–143 documents and implements
an executable-patch contract for section 10's Violation column: **every inline
code span** must match `<example>: set|delete|insert <pointer> [<json>]`.
The independent reader reports these six lines:

```text
FAIL patches: V-FLAG-1: cannot read patch `nullable`
FAIL patches: V-FLAG-1: cannot read patch `this`
FAIL patches: V-FLAG-1: cannot read patch `I`
FAIL patches: V-FLAG-1: cannot read patch `V`
FAIL patches: V-FLAG-1: cannot read patch `unsigned`
FAIL patches: V-FLAG-1: cannot read patch `[I`
```

The preceding check passes:

```text
ok   patch V-FLAG-1: `add: set /methods/0/params/0/unsigned true` reports V-FLAG-1
```

The six spans are explanatory prose appended in this branch's
`docs/ir-spec.md` section 10 V-FLAG-1 Violation cell (line 1436 at this head).
The concrete patch is preserved and valid on its javac example; the prose's
backticks make the reader try to execute words as patches.
**Text-formatting owner: builder-trusted, M6-T1a. Independent-set owner:
reviewer, `tests/fixtures/review/M1-T1a/tools/Canon.java`.**
This is a formatting incompatibility introduced by the text, not a fixture
verdict disagreement. A future continuation can keep the approved requirement
and concrete patch while moving the explanatory prose out of the patch column
or spelling that prose without patch code spans. This checkpoint changes
neither text nor reader because the user's stop rule applies.

## Completed and incomplete validation

The table contains 17 ok check rows, one failed check row and two cancelled
rows (the in-flight `review fixtures: M2-T1a` and generated-code build).
The fail-fast gate did not complete the remaining reviews, goldens,
determinism, quick differential or evidence; none is claimed passed.
Gradle build, the Lean runtime/proofs/conformance build, quick conformance
(125 operations, zero failures/timeouts/crashes), fixture lint/build/list,
coverage, license, promise and the completed self-check steps pass.
Raw/judged C is 200.6 CPU s against 2400; W77.8 against limit 1800; f1.00, Q4/1.

The Gradle IR XML reports `DepthTest` **22 tests, zero failure/error/skip**,
including `theDeepestValidDocumentIsJudgedOnA256KiBStack`; `InvalidDocumentsTest`
reports five tests, zero failure/error/skip. The user-authorized depth-only
gate retry therefore does not apply.

Read-only consistency checks pass: `git diff --check`; all 36 IR-spec and
three ownership JSON blocks equal their pre-text (`3e9043ca`) bytes.
`main...HEAD` changes no trusted source/runtime, golden, ProofRegression or
Aeneas path. The text and API readings remain `m6-t1a-text.md`.
The retained step-0 review body (everything after its first line) has SHA256
`0980f8303e8bd88355f723f4f9dfe6c9a855f365e792f01ba2611e71000d7b13`;
the review file is not changed in this checkpoint.

## Handoff

`STATUS.md` keeps M6-T1a under Tasks in progress; no Done line or
`status: requested` text review is written before a successful gate.
The three step-0 rounds remain in `docs/reviews/M6-T1a.md`, including round 3's
no-finding design verdict on decision **"M6-T1a-r2"**.
**R3-N1 remains open for the architect:** constructors with a value-class or
unsigned parameter can carry DefaultConstructorMarker, and KN2's approved
arity guard then refuses the entire fact, including a neighboring nullable
parameter. No marker mapping or arity exception is introduced here.
Merge continues to wait for C1's close.

The builder-trusted allowlist excludes `docs/runs/**`; the full T1 entry and
unchanged table are supplied as [m6-t1a-gate-runs.patch](m6-t1a-gate-runs.patch)
for triage to apply to `docs/runs/M6.md`. No runs file is edited directly.

Final foreground `make t0`: **PASS, exit 0**, W4.3/180 s, C/f4.9/240
CPU s, Q4/1, f1.00; every check row ok, Gradle tests memoized on the same
tree, no affected fixtures/methods. Complete output/table:
[m6-t1a-gate-t0.log](m6-t1a-gate-t0.log). The ordinary commit hook enforces
T0 again; it is not bypassed.

## Gate table (unchanged)

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  0.6        -        -
install the achates command                  ok                  0.4   1797.7      0.1
achates fixtures lint                        ok                  1.1   1794.5      0.4
achates fixtures build                       ok                  2.9   1793.3      1.7
achates fixtures list                        ok                  0.6   1790.3      0.5
no forbidden keyword in AchatesExec          ok                  0.0   1789.6      0.0
mutation runner self-test                    ok                  8.6   1789.6     13.1
deep verdict judge self-test                 ok                  0.6   1780.9      1.1
make check-promise                           ok                  0.0   1780.2      0.0
lake build AchatesExec AchatesProof conformance ok                  9.0   1798.7     25.1
review fixtures: M1-T1a                      FAILED (1)         15.3   1740.3     12.3
gradle build                                 ok                 57.2   1794.5      2.2
review fixtures: M1-T1d                      ok                  0.2   1740.8      0.0
review fixtures: M2-T1a                      cancelled             -        -        -
review fixtures: M2-T1d                      ok                 19.4   1744.3     18.2
review fixtures: M2-T1e                      ok                  0.1   1744.6      0.0
build of generated code                      cancelled             -        -        -
conformance --profile quick                  ok                  3.5   1744.5      3.7
coverage rule (achates coverage)             ok                  1.0   1789.6      0.7
licenses of the public fixtures (achates licenses check) ok                  3.5   1789.6      2.2
gradle daemons                               accounting            -        -     58.3
the gate's own shell                         accounting            -        -     60.0
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at     55.3  took   1.5  cpu   0.9  factor 1.00
total FAILED wall=77.8 budget=600 limit=1800.0 C=200.6 f=1.00 judged=200.6 Q=4/1 S=2400.0
make: *** [Makefile:22: gate] Error 1
```
