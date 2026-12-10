# M6-T3b: gate before round 1 on lane T (2026-10-21)

The continuation is restricted to merging main, the separate rule 5 STATUS
reading, and one foreground gate. A red is recorded with its owner and ends
the session without a repair or rerun. Round 1, the triage dry run, activation,
round 2, affected deep and `ops/finish` remain later steps.

## Prerequisites and merge

The first checks returned `nproc` 4 and `cpuset.cpus.effective` `0,2,4,6`.
The reviewer's committed prerequisite is `82206239e`: “M6-T3b reviewer, step
before round 1 done; the gate on lane T next”. The starting branch head is
`8ecbf2f14`, triage's companion evidence update. No other timed command runs
beside the gate or root commands in this session.

The common base was `65ea3a18b`. Main had advanced to `068797b70`.
`git merge-tree --write-tree HEAD main` returned exit 0 and tree
`5e0c26b5cb6ce0db3884a19f943f7d93f618028f`, with no conflict.
`git merge --no-commit main` merged STATUS and MethodAnalysis cleanly.
Merge commit: `6bea08217` (automatic merge only).

Before that commit, the foreground item 11 command
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passed, exit 0,
W183.516 s, no output and no MutationNativeTraceTest stop. The initial timing
wrapper found `/usr/bin/time` unavailable before executing Gradle; the actual
command ran once, using Python's monotonic clock to record its wall time.

The mandatory merge hook's `make t0` passed: `total ok`, W77.0/180 s,
C49.0/f1.16, judged 42.0/240.0 CPU s, Q4/1. The wall time exceeded the budget
but the judged CPU remained within its share; no bypass or rerun.

Records: [root result](m6-t3b-lane-t/merge-root.json),
[hook table](m6-t3b-lane-t/merge-t0-table.txt),
[full commit/hook log](m6-t3b-lane-t/merge-commit.log.gz).
The Python wrapper's CPU fields count its direct child; the gate/hook tables
are the authoritative tier CPU accounting (including Gradle daemons).

## Separate rule 5 reading

Read `git diff main -- STATUS.md` after the merge: 10 additions and no
deletions, all belonging to this branch's task history and its two findings.
Compared the base-to-main deleted/replaced lines with the automatic merge:
zero nonblank lines that main removed were restored. No cleanup is needed.
The existing task history, waiting lines, reviewer findings and request stay.
This reading and the lane-T claim are committed separately from the merge.

Records: [exact STATUS diff](m6-t3b-lane-t/status-after-merge.diff),
[comparison and prerequisites](m6-t3b-lane-t/rule5-reading.json).
The required foreground root command ran once after the STATUS edit and
before this separate commit: PASS, exit 0, W164.604 s, no output and no
M6-flake3 stop. [Result](m6-t3b-lane-t/rule5-root.json).

The separate commit is `4b1f24bc6`; its mandatory hook t0 passed,
W7.2/180 s, C8.1/f1.03, judged 7.8/240.0 CPU s, Q4/1.
[Hook table](m6-t3b-lane-t/rule5-t0-table.txt),
[commit/hook output](m6-t3b-lane-t/rule5-commit.log.gz).

## Gate: red at the stored evidence comparison

One foreground `make gate` on **`4b1f24bc6`**, 2026-10-21 06:58:42 UTC,
make exit **2**, underlying failed step exit **1**. No rerun or repair.
The only failed row is:

```text
evidence --all                               FAILED (1)         25.6   1568.3     70.7
```

**Owner: triage.** The stored result
`tests/fixtures/expected/evidence/kotlinc/review/M4/KRejects.evidence.json`,
line 13, still records `review.KRejectsKt#copyDefault(Lreview/KRPair;)I` as
REJECT/REJECTED; the current result and the reviewer's committed M6 header
are ACCEPT/ACCEPTED. This is the one stale result the reviewer routed to
triage and triage left outside its preceding companion-only brief. No other
stored result differs: 1,955 equal, one differs, zero missing. Evidence
itself reports 12,428 methods judged and passed, zero pending/fail, 87 stops,
10,122 differential results read. The diagnostic is preserved
[verbatim](m6-t3b-lane-t/gate-evidence-stop.txt).

The table has 21 ok rows, one failed, three cancelled (Gradle build,
review/M3-T13a, review/M5-F3b), and two accounting rows. W262.0/1800 s,
C785.4/f1.03, judged 756.6/2400.0 CPU s, Q4/1. No step ended by a cap or wall
limit; this is a stored-result failure within the budget. The known F1/F2
remain for round 1; this gate did not reach a verdict on them.

The gate's starting 1-minute load was 12.85; an intermediate reading was
25.61, and the post-run reading 16.49. Its own probe readings below determine
the CPU judgment. Resources stayed at nproc 4, cpuset `0,2,4,6`, four-core
quota; no other timed command ran beside it in this session.

Full [output](m6-t3b-lane-t/gate.log.gz),
[command result](m6-t3b-lane-t/gate.json),
[table](m6-t3b-lane-t/gate-table.txt):

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.6        -        -
install the achates command                  ok                  0.1   1797.2      0.3
achates fixtures lint                        ok                  0.3   1795.9      0.5
achates fixtures build                       ok                  1.0   1795.5      2.0
achates fixtures list                        ok                  0.5   1794.5      0.7
no forbidden keyword in AchatesExec          ok                  0.0   1793.9      0.0
mutation runner self-test                    ok                 45.2   1793.9     54.9
deep verdict judge self-test                 ok                  0.7   1748.7      1.3
make check-promise                           ok                  0.0   1747.9      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.7      0.0
evidence --all                               FAILED (1)         25.6   1568.3     70.7
gradle build                                 cancelled             -        -        -
review fixtures: M1-T1d                      ok                 17.6   1574.6     17.4
review fixtures: M2-T1d                      ok                 15.6   1650.2     20.9
review fixtures: M2-T1e                      ok                 15.4   1668.5     19.9
review fixtures: M2-T3b                      ok                 19.1   1668.6     22.2     1.10     20.0         8/5ms
review fixtures: M3-T13a                     cancelled             -        -        -
review fixtures: M5-F3b                      cancelled             -        -        -
review fixtures: M6-T4b                      ok                 65.8   1634.3     44.3     1.20     36.7       81/37ms
build of generated code                      ok                 34.2   1668.6     45.9
conformance --profile quick                  ok                  2.7   1653.0      4.0
determinism check (extract, lean twice, cmp) ok                 70.9   1649.4     95.6
diff --profile quick, fixtures + generated   ok                 59.6   1634.3     97.1
coverage rule (achates coverage)             ok                  1.0   1793.9      0.9
licenses of the public fixtures (achates licenses check) ok                  2.5   1793.9      2.3
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -    283.6
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.03
  at    131.4  took   0.8  cpu   0.9  factor 1.10
  at    152.2  took   1.3  cpu   1.0  factor 1.20
  at    173.5  took   1.8  cpu   1.0  factor 1.20
  at    195.4  took   3.4  cpu   1.1  factor 1.37
  at    218.9  took   1.4  cpu   1.1  factor 1.40
  at    240.3  took   1.6  cpu   0.9  factor 1.16
total FAILED wall=262.0 budget=600 limit=1800.0 C=785.4 f=1.03 judged=756.6 Q=4/1 S=2400.0
make: *** [Makefile:22: gate] Error 1
```

## Stop and next owner

Recorded under this task in STATUS's Tasks in progress and in the existing
`status: requested` review request (`main...M6-T3b`). No Done line, fixture,
golden, product or waiting-line change. Round 1, dry run, activation, round 2,
affected deep and merge remain later steps. Triage owns the stored-result
update; the operator resumes the gate step afterwards.

The builder-trusted allowlist excludes `docs/runs/**`. A ready
[run-record insertion patch](m6-t3b-lane-t/runs-entry.patch) is provided for
triage to apply to `docs/runs/M6.md`; the canonical table and output are
committed here. No file outside this role's allowlist was edited.

The final foreground item 11 command ran after the stop-record STATUS edit,
before the final commit: PASS, exit 0, W0.780 s, no output and no M6-flake3
stop. [Result](m6-t3b-lane-t/final-root.json). All three foreground root
commands passed without the known stop. The final commit is guarded by the
normal mandatory `make t0` hook.
