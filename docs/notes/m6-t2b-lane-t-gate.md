# M6-T2b: lane-T gate continuation

Builder-trusted, 2026-10-20. This session changes records only.

## Preflight and main merge

- Lane T: `nproc` 4; `cpuset.cpus.effective` `0,2,4,6`;
  `memory.max` `12884901888`; `cpu.max` `400000 100000` (Q4/1).
- Starting head `f643af0ca`; main `da7f45ae4`.
- `git merge-tree --write-tree HEAD main`: exit 0, no conflict, tree
  `edfb2f8757748b99ab39fa96c8a8fa1de47bf8da`.
- `git merge --no-ff --no-edit main`: clean merge `4823bd1e0`.
- Rule 5: read `git diff main -- STATUS.md` after the merge. It adds only
  this branch's one handoff line under Tasks in progress. No line that main
  removed came back, so there is nothing to remove. This reading gets its
  own ordinary commit before the gate.
- The person's continuation brief orders this session's gate, round 1, then
  the affected deep, then the operator's finish. The affected deep stays
  pending for after the review; no deep tier runs in this session.

## Required checks before the rule-5 commit

`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` ran once
in the foreground after the STATUS edit. **Exit 1**, W178.089 s; 535 CLI
tests, one failure. `achates.cli.MutateCommandTest` had 10 tests, one failure,
no errors, W26.194 s. Its failing method is
`selfTestUsesTheSameRunnerAsTheGate()`.

The mutation self-test's missing-input StoreWalk `layout` probe stopped with
an unnamed `openat` (flags `524288`, fd `9`) for
`file:///tmp/hsperfdata_agent/18788`. Its trace-kinds check returned 2 and
RunCatalog reported one failed check (test expected exit 0, got 1).
Owner: builder, the CLI mutation self-test and mutation native trace. No
trusted runtime path is involved. This is **occurrence 2** of this outside-task
MutateCommandTest stop; S2's occurrence 1 remains in the implementation note.
It is **not** the person's narrowly named `MutationNativeTraceTest` exception.

The continuation stops here under the person's no-repair/no-other-red rule.
`make gate` has **not run**, and neither has affected deep. No Done move or
renewed review request is made. The normal pre-commit T0 decides whether this
rule-5 reading and stop record can be committed; it is never bypassed.

Artifacts: `m6-t2b-lane-t-gate/rule5-item11.log`, `rule5-item11.time`,
`root-MutateCommandTest.xml.gz` (unaltered XML copied/compressed before the
hook), and `root-failure.txt`. The initial timing wrapper found no
`/usr/bin/time` and exited 127 before invoking Gradle; the actual once-only
command used Bash's builtin `time` with no altered test flags or environment.

Next: once this stop is addressed by its owner, resume the lane-T gate; if
it is green, request round 1, then run affected deep, then operator finish.
No production/test/fixture/trace rule or comparison was edited here.


## First stop-record commit hook: budget only

The ordinary `git commit` failed because T0 was over budget only. Every
check passed: root Gradle fast tests (157.4 s), CLI install, fixture lint
(1,397 valid), affected build/goldens (zero affected), AchatesExec build, and
affected smoke differential (nothing affected since the merged HEAD).
W168.3/180 s; C264.8 CPU s, f1.08, judged244.5/240 CPU s, Q4/1.
No test failure, cap failure, wall-limit end or cancellation. No commit
was created. Full hook output: `rule5-commit-first.log.gz` in the data directory.

This is CLAUDE.md's explicit T0 budget-only retry case. Wait for low 1-minute
load, run the root item-11 command once before the next commit attempt (this
STATUS edit records the failed attempt), then retry the normal hook. The
root-command failure above remains the reason to stop before the gate;
passing T0 does not turn it into the named native-trace exception.


## Root command before the ordinary retry

After a 30-second idle wait, host 1-minute load was 4.88 on 20 online host
CPUs (`0-19`), with six runnable tasks. The required root command ran once
more in the foreground before the next commit attempt and **passed, exit 0**,
W159.186 s; no native-trace/test failure. Output/timing: `retry-item11.log`
and `retry-item11.time` in the data directory. This passing check does not
erase occurrence 2 or resume the stopped gate session.


## Continuation, 2026-10-21: clean merge and rule 5

Lane T verified before other work: nproc 4, cpuset `0,2,4,6`,
`memory.max` `12884901888`, `cpu.max` `400000 100000` (Q4/1).
No other test, gate or timed command runs beside this session's commands.
Starting head `2c26da3f5`; main `068797b70`. The preview
`git merge-tree --write-tree --name-only HEAD main` exited 0 with only tree
`f9cb28e8510fef6b01a73b03db7242c6b4a2d178`, no conflicted files.
`git merge --no-ff --no-edit main` merged cleanly at `05b47cd45`.

Rule 5: read `git diff main -- STATUS.md` after the merge. It adds exactly
the branch's two prior progress records (the reviewer waiting for the gate
and the previous continuation's occurrence-2 stop). No line removed by main
was resurrected; nothing needs removal. The new continuation claim and this
reading get their own ordinary commit before the gate. Earlier stops and
the reviewer's waiting record remain history.

The required root command runs once in the foreground after the STATUS edit,
then the ordinary hook's T0 must pass. The acceptance's Lean build is inside
the once-only `make gate`; no affected deep in this session, per the person's
explicit order: gate, reviewer round 1, affected deep, operator finish.
Artifacts for this continuation use `m6-t2b-lane-t-gate-20261021/`.

The required root command passed, exit 0, W166.863 s,
2026-10-21T06:10:17.934067+00:00 to 2026-10-21T06:13:04.797132+00:00. CLI XML: 535 tests,
0 failures, 0 errors; no native-trace stop. Host 1-minute load
2.43 at start, 2.92 at end.
Output and timing: `root-rule5.log`, `root-rule5-result.json` in the data
directory above. The ordinary rule-5 commit's hook runs T0 next.


## 2026-10-21: once-only lane-T gate, reviewer-owned stop

Rule-5 commit `007a83e1c` passed its ordinary hook T0: W10.7/180 s,
C10.1 CPU s, f1.01, judged10.0/240 CPU s, Q4/1, `total ok`. Its full
output is `commit-rule5.log.gz` in the continuation's data directory.

`make gate` ran once in the foreground on the clean commit
`007a83e1c6920a5fdf15ac47caa2979fc999c1f3`, main
`068797b70d7cc92734542e307da83dfbeee07b30`, from
2026-10-21 06:13:58 to 06:19:28 UTC. **Exit 2, total FAILED**:
W329.6/1800 s; C1082.8 CPU s, f1.00, judged1082.8/2400 CPU s, Q4/1.
The wrapper measured W330.171 s. No budget failure, cap failure or
wall-limit end. The check failure caused three cancellations.

**Owner: reviewer, `tests/fixtures/review/M3-D2spike/`.** Exact table row:

```text
review fixtures: M3-D2spike                  FAILED (1)         33.3   1510.8     24.6
```

The first diagnostic is `tools/Library.lean:237:0: error: M3-D2spike
Library: 42 problem(s)`. It rejects `Jdk.Kotlin` constants and holders as
"not one of the five classes". Its ensuing operation-list checks see no
sealed operations and the set ends `M3-D2spike review: 21 failed`. The
set's header still describes 116 operations and the five JDK namespaces;
this branch has the approved fourteen new rows, seven under `Jdk.Kotlin`.
The exact observed output, including the cascaded failures, is saved in
`review-M3-D2spike-failure.txt`; this is a handoff, with no set repair or
comparison change in this session.

The gate's Lean acceptance build of `AchatesExec AchatesProof conformance`
passed (69 jobs), as did quick conformance, the mutation runner self-test,
the deep-verdict judge self-test, promise check, fixture lint/build, coverage,
determinism and the other completed review sets. Gradle build, generated
code build and `review fixtures: M4-T4a` were cancelled when the failed set
was collected. The full differential, evidence, goldens and later checks
were not reached. Thus this run does not establish the whole-runtime
recomputation or the task's green gate prerequisite.

The brief explicitly says a red in a reviewer's set belongs to the reviewer:
record its line and stop. No repair, gate rerun, affected deep, Done move or
renewed review readiness follows. `docs/reviews/M6-T2b.md` keeps first line
`status: requested` and records this unmet prerequisite; the prior waiting
round is retained. Round 1, affected deep, then operator finish remain pending.

Load was sampled at start/end in `gate-load.txt` (under ten minutes, so no
600-second sample fell inside the run): 1-minute load 2.55 to 9.95. No other
timed command ran alongside the gate. Full output: `gate.log.gz`; exact table:
`gate-table.txt`; resources/clean tested commit: `gate-preflight.json`;
UTC/exit/wall: `gate-result.json`; artifact hashes: `sha256.json`. These are
under `docs/notes/m6-t2b-lane-t-gate-20261021/`.

The table is retained below. A ready-to-apply entry for `docs/runs/M6.md` is
provided as `runs-entry.patch` in that directory for triage: builder-trusted's
allowlist includes notes, but does not include `docs/runs/**`.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.6        -        -
install the achates command                  ok                  0.1   1797.3      0.2
achates fixtures lint                        ok                  0.3   1795.9      0.5
achates fixtures build                       ok                  1.2   1795.6      2.0
achates fixtures list                        ok                  0.5   1794.3      0.6
no forbidden keyword in AchatesExec          ok                  0.0   1793.8      0.0
mutation runner self-test                    ok                 42.5   1793.7     53.2
deep verdict judge self-test                 ok                  0.8   1751.2      1.2
make check-promise                           ok                  0.0   1750.3      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.8      0.0
review fixtures: M3-D2spike                  FAILED (1)         33.3   1510.8     24.6
gradle build                                 cancelled             -        -        -
review fixtures: M0-T5                       ok                 13.5   1614.6      9.6     1.14      8.3        10/6ms
review fixtures: M0-T6                       ok                 13.2   1652.0     11.7     1.12     10.5         6/3ms
review fixtures: M1-T1d                      ok                  0.1   1652.2      0.1
review fixtures: M1-T3                       ok                  8.6   1571.7      6.7     1.14      5.9        11/5ms
review fixtures: M2-T1d                      ok                  0.2   1659.2      0.1
review fixtures: M2-T1e                      ok                  0.1   1672.6      0.1
review fixtures: M2-T3a                      ok                 10.8   1600.9      9.0     none      9.0         5/2ms
review fixtures: M2-T3b                      ok                 20.2   1672.6     21.8     1.06     20.4         8/4ms
review fixtures: M3-T13a                     ok                 44.0   1658.7     28.2     1.12     25.2       40/20ms
review fixtures: M4-T4a                      cancelled             -        -        -
review fixtures: M4-T4b                      ok                 34.8   1529.4     24.6     1.10     22.3       46/23ms
review fixtures: M5-T2c                      ok                 34.8   1638.6     27.8     1.12     24.7       42/21ms
review fixtures: M6-T1d                      ok                 35.1   1546.2     25.7     1.10     23.2       45/22ms
review fixtures: M6-T2a                      ok                 33.3   1562.9     26.0     1.12     23.1       38/19ms
review fixtures: M6-T4b                      ok                 43.4   1589.8     36.2     1.14     31.7       43/18ms
build of generated code                      cancelled             -        -        -
conformance --profile quick                  ok                 13.1   1672.4     25.6
determinism check (extract, lean twice, cmp) ok                 31.9   1603.7     19.8
coverage rule (achates coverage)             ok                  2.0   1793.8      0.9
licenses of the public fixtures (achates licenses check) ok                  4.4   1793.8      2.3
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -    722.9
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    127.3  took   0.8  cpu   0.9  factor 1.06
  at    148.1  took   1.0  cpu   0.9  factor 1.12
  at    169.2  took   1.2  cpu   0.9  factor 1.12
  at    190.4  took   1.2  cpu   0.9  factor 1.14
  at    211.7  took   1.3  cpu   0.9  factor 1.15
  at    233.0  took   1.2  cpu   0.9  factor 1.14
  at    254.3  took   1.4  cpu   0.9  factor 1.12
  at    275.8  took   1.3  cpu   0.9  factor 1.10
  at    297.2  took   1.1  cpu   0.9  factor 1.12
  at    318.4  took   1.6  cpu   0.9  factor 1.16
total FAILED wall=329.6 budget=600 limit=1800.0 C=1082.8 f=1.00 judged=1082.8 Q=4/1 S=2400.0
```

### Required root command before the stop-record commit

After the final STATUS edit, the item-11 command ran once in the foreground
and passed, exit 0, W163.212 s, from 2026-10-21T06:21:26.046745+00:00
to 2026-10-21T06:24:09.258565+00:00. CLI XML: 535 tests, 0 failures, 0 errors.
No native-trace stop. Host 1-minute load 4.21 to 4.38.
Output/timing: `root-stop.log`, `root-stop-result.json` in the continuation's
data directory. The ordinary hook's `make t0` still decides the commit.
No code, fixture, set, promise or comparison rule was changed.
