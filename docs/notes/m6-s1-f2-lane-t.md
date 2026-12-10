# M6-S1-f2: lane-T acceptance stop

2026-10-20, builder. The required preflight passed: `nproc` 4,
`cpuset.cpus.effective` `0,2,4,6`, CPU quota `400000 100000` (4 CPUs).
Commands ran sequentially in the foreground, with no other timed work
started by this session.

`git merge-tree --write-tree HEAD main` was clean. Merged `main` at
`4375df17fab44483ad08be4852b5fadf678cc69a` in `6b6430493`.
`git diff main -- STATUS.md` held only this task's existing line: no stale
entry restored by the union driver. That reading and the lane-T continuation
were committed separately in `d6c7f93ec`.

The required root Gradle command passed before each of those commits:

```sh
./gradlew -q -Pachates.t0=true test :frontend:cli:installDist
```

Explicit T0 and the normal hooks also passed:

| Commit/check | Wall seconds | Judged CPU seconds | Share CPU seconds |
|---|---:|---:|---:|
| Before merge, explicit T0 | 14.8 | 19.3 | 240 |
| Merge hook | 12.2 | 20.7 | 240 |
| Before rule-5 commit, explicit T0 | 6.1 | 7.4 | 240 |
| Rule-5 hook | 6.0 | 7.3 | 240 |

## Full self-test on d6c7f93ec

```sh
bash scripts/gate.sh --self-test
```

Exit **1**, wall **81.006 s**, user **44.594 s**, system **6.941 s**;
**346 checks passed, one failed**. The previously recorded L1 CPU-0
failures both passed here:

```text
self-test ok: the probe JVM flags stay equal under a one-CPU mask
self-test ok: the caller CPU mask cannot raise Q
self-test FAIL: prelude work and detached CPU are counted before E
self-test ok: daemon CPU and the residual shell have display-only rows
self-test ok: the supervisor reads adopted daemon CPU before ending and reaping it
self-test ok: detached process is ended before the total line
self-test ok: supervisor leaves a pre-existing process alive (detached)
```

The failed assertion is `scripts/gate-budget-test.sh:193–194`, owned by
the **builder**, in the supervisor/self-test accounting component. It
requires supervisor exit 0, `total ok`, and no `C=0.0 ` in its output.
The failure diagnostic at lines 190–192 (which prints on a nonzero exit
or a missing `total ok`) did not print. Thus the recorded result points
to the third conjunct, the displayed CPU value; that is an inference
from the unchanged assertion and its diagnostic, not a captured nested
total or a diagnosis of its cause. The adopted-daemon positive-CPU check
passed separately. No assertion, budget, stand-in or production code was
changed in this continuation.

The host sample taken after observing the red was
`6.35 6.08 5.99 5/1571 62314`; it was not sampled at the assertion itself.
The full self-test completed before the session proceeded to its record.

Stopped under the person's instruction to record any red and make no
repair in this session. **No self-test retry and no `make gate`**; no gate
table exists for this continuation. The task remains under Tasks in
progress, and `docs/reviews/M6-S1-f2.md` keeps `status: requested`.

An initial timing-wrapper invocation did not start the test because this
image lacks `/usr/bin/time` (shell exit 127). The single actual self-test
above used Bash's built-in `time`; its output and timing are preserved in
[self-test.log](m6-s1-f2-lane-t-data/self-test.log) and
[self-test.time](m6-s1-f2-lane-t-data/self-test.time).
Earlier T0 and hook logs are compressed in the same directory.

## Validation of the stop record

After the final STATUS edit, the required foreground root Gradle command
passed: wall 0.537 s, user 0.655 s, system 0.058 s. Explicit `make t0`
passed, `total ok`, W6.2/180 s, C/f7.5/240 CPU s, f1.00, Q4/1.
No `MutationNativeTraceTest` stop occurred. These record-only checks do
not retry the failed self-test. The commit runs the normal hook as well.
