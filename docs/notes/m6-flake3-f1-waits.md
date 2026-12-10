# Held-descriptor probe waits and guard evidence

M6-flake3-f1, builder, 2026-10-19. Base `7977ad8a`; task claim
`c46f6ebc`. Implements the fix in `docs/runs/M6.md`, "M6-flake3".
Only `mutation/NativeTraceProbe.java` and the CLI module's tests change code.

## Interfaces inspected

The Linux [FIFO interface](https://man7.org/linux/man-pages/man7/fifo.7.html)
allows a read-only nonblocking open without a writer. The outside driver now
uses that open and retains the reader until the writer reaches its tracing
stop. It supplies the missing FIFO endpoint without blocking the driver or
closing the endpoint before the observed stop. The tracee still performs its
original blocking `openat` with flags 65; its asserted syscall, flags, descriptor,
path, type, row count and completion status are unchanged.

The [poll interface](https://man7.org/linux/man-pages/man2/poll.2.html) uses
`int fd; short events; short revents` and a millisecond timeout. The held
descriptor tracee polls stdin for its go byte with its remaining diagnostic
time, then reads the one byte. There is one consumer of that pipe. Timeout,
EOF and syscall errors fail; none restarts the operation.

The [stat state field](https://man7.org/linux/man-pages/man5/proc_pid_stat.5.html)
is field 3, after the parenthesized command name: `S` denotes an interruptible
sleep, `T` a signal stop, and `t` a tracing stop. The
[syscall file](https://man7.org/linux/man-pages/man5/proc_pid_syscall.5.html)
can contain a syscall and registers, `-1` plus registers, or `running`;
permission to read it depends on a ptrace access check. The guard preserves
that text rather than interpreting it as a syscall number. Disappearing or
unreadable proc files are recorded as unavailable with the exception; they do
not discard the other evidence. It enumerates every task of the root and
each live descendant before cleanup, including every tracer JVM thread.

## Ordering and deadlines

The outside held driver has one monotonic 20-second deadline shared by its
readiness line, FIFO syscall observation, tracer task stop, observer action
line, tracee stop, output EOF and process exit. Pipe lines arrive through a
queue from a dedicated reader; a missing line or newline no longer blocks
the driver. State conditions poll with a 1 ms sleep and that deadline; the
sleep does not establish a passing observation. The held descriptor tracee
also has one 20-second deadline for observer readiness, descriptor discovery,
the go byte and observer completion. Its blocking FIFO open waits on the
kernel event; the outside driver's deadline owns and kills that process if
the event never arrives. Cleanup of a killed tracer has a 2-second deadline.
No test-harness guard, tier budget, share, cap or limit is raised.

**The latent hazard is removed.** The observer's `psi-held-acted` line orders
the descriptor action, but does not order the main thread's syscall exit
stop. The driver now waits for that thread to reach `t`, while its tracer
is still signal-stopped, then applies the same expected-`openat` check.
It no longer samples the state once immediately after the observer's line.

This fixes the protocol's unbounded waits and that independent ordering
hazard. It does not establish which wait caused the original occurrence;
the original guard saved no evidence.

## Tests

The new gate-tagged stdin plant starts a JVM owning a `cat` child, retains
the child's stdin without writing, and produces no output. It exercises
the real, unchanged 60-second guard and checks the empty-output marker,
both leaders' states and syscall registers, the child's sleeping `read(0)`
and cleanup. A fast test checks partial output without a newline, all JVM
tasks, and an unavailable proc read. A second gate-tagged test gives the
held driver a tracee that never prints readiness and checks the named
20-second diagnostic failure, before the guard. Gate tagging keeps the
deliberate 60-second wait out of the inner loop; the plant runs explicitly
on S2 and is included in the ordinary gate tests.

Acceptance results and the lane-T/two-core remainder are in
`docs/runs/M6.md`, "M6-flake3-f1".

## L1 two-core continuation, 2026-10-19

Continuation base `c4072cc3`, implementation `51d67ab7`. The person's
continuation brief calls for the exact root command twice on L1, sequentially
in the foreground, no other test commands or code/test changes, then the
normal commit checks. The ready-for-lane-T line remains in progress; the
gate and reviewer step remain for their continuations.

Lane checked before the runs: nproc **2**, cpuset **8,10**, cpu.max
**200000 100000**, memory.max **7516192768**. No Java option environment
overrides were present. Each command is:

```sh
./gradlew -q -Pachates.t0=true test :frontend:cli:installDist
```

| Run (UTC) | Exit | Wall seconds | `/proc/loadavg` before | `/proc/loadavg` after | Native-trace report |
|---|---|---|---|---|---|
| 1, 18:34:16–18:34:19 | 0 | 2.820 | `4.05 7.08 6.45 1/1282 259` | `3.97 7.02 6.43 1/1308 368` | 60 tests, 0 failures/errors/skips, class 81.345 s; XML timestamp `2026-10-19T18:29:40` |
| 2, 18:34:57–18:34:58 | 0 | 0.665 | `5.36 6.97 6.44 5/1540 389` | `5.36 6.97 6.44 6/1554 458` | 60 tests, 0 failures/errors/skips, class 81.345 s; XML timestamp `2026-10-19T18:29:40` |

Both runs reused the existing report: its timestamp is from the preceding S2
session and did not change. This records the requested invocations and the
report's result; it does not establish a fresh native-trace execution on two
cores. No test task was forced or output removed. Scratch log and copied
report: `build/m6-flake3-f1/l1/run-1.log` and
`run-1-MutationNativeTraceTest.xml` in the same directory. Wall time is
measured with shell timestamps around the command. Run 2's log and report
use the corresponding `run-2` names. Neither command printed a stop, so
there is no new guard evidence to transcribe. The two saved XML reports
are byte for byte equal.

An initial timing-wrapper launch at 18:34:06 exited 127 because this image
has no `/usr/bin/time`; Gradle was never launched. It is not one of the two
root runs. Its log is `build/m6-flake3-f1/l1/launch-attempt.log`; its copied
XML is explicitly named `pre-run-MutationNativeTraceTest.xml`.

Per the person's instruction, run 2 counts as decision "M4-S3", item 11
before this commit. The task remains ready for its gate on lane T; the
two-core class execution has not been established by these cached runs.
No gate runs on L1, and no code or tests change in this continuation.

Pre-commit explicit `make t0`: **PASS, exit 0**, every row ok;
W7.7/180 s (budget 60 s), C/f8.7/120 CPU s, f1.00, Q2/1.
Its Gradle row was memoized. The normal commit hook is still required.

## Lane-T once-only gate, 2026-10-19

Continuation base `e2dc1679c5d362cc8dc19563e97e6178419cff6e`.
First check passed: nproc **4**, cpuset **0,2,4,6**; cpu.max
**400000 100000**. No other test command ran beside this gate.
One foreground `make gate`, 21:31:59–21:36:16 UTC: **FAILED, exit 2**.
Its own table reports wall **256.7 s**, budget 600 s, limit 1800 s;
CPU **768.4 s**, factor **1.00**, judged **768.4 / 2400 CPU s**, Q4/1.
Host load before: `2.31 5.59 5.86 2/1333 276`; after:
`8.78 7.68 6.66 3/1296 176192`. No cap or wall-limit failure.
Scratch full output: `build/m6-flake3-f1/lane-t/gate.log`.

The failure is the reviewer-owned old-taker plant, not the held protocol:
the seven unplanted free/held checks passed before planting failed.
`tools/plant5.py` replaces `heldDescriptor` with its pinned old body, which
contains the stdin read. The new `heldGo` helper retains that same read.
The later `taker-held` edit searches the whole source, so its required
exact-once match now finds both statements. Gate output:

```text
== review fixtures: C1-S5-f1 (ran in the background)
== 1. the CLI: the classifier, the records, real runs before any run (tools/Parts5.java)
   diff IOException run: exit 1; first lines: java.lang.IllegalStateException: pipeline aborted | 	at achates.cli.PipelineFailures.root(PipelineFailures.java:30)
   evidence IOException run: exit 1; first lines: java.lang.IllegalStateException: pipeline aborted | 	at achates.cli.PipelineFailures.root(PipelineFailures.java:30)
Parts5 plain: all ok
Parts5 guard: all ok
== 2. the runner: its readings of those runs, and item 9 on planted trees (tools/Judge5.java with mutation/RunCatalog.java)
Judge5: all ok
== 3. item 10: K (b) at a base that already holds R2 (tools/Paths5.java, tools/base/)
Paths5: all ok
ok   ChangedPaths reads no property and no variable
ok   no helper restates R0, R2 or the rule
== 4. item 11: the descriptor race (tools/Psi5.java, tools/plant5.py, tools/old/)
   changed 10 taker 7 open100 8 open0 7
ok   free gone
   changed 8 taker 8 open100 9 open0 8
ok   free file
   changed 9 taker 9 open100 10 open0 9
ok   free pipe
   held gone descriptor 8 taker 7
ok   held gone
   held gone-nested descriptor 10 taker 9
ok   held gone-nested
   held file descriptor 9 taker 8
ok   held file
   held pipe descriptor 10 taker 9
ok   held pipe
plant5: edit matches 2 times, not once: '        if(NativeDomain.call(0,0,input.address(),1)!=1) thro'
FAIL the old-taker plant does not build
ok   free gone is red
ok   free gone is red
C1-S5-f1 review fixtures: FAIL
```

The reviewer must align the plant with the intended method, retaining the
exact-once requirement and the existing checks. Builders cannot edit
`tests/fixtures/review/**` (CLAUDE.md; `agents/paths.toml`). This continuation
changes only records. No gate rerun, source workaround or fixture edit.
The task stays under Tasks in progress; review remains requested.
A fresh two-core class execution remains unestablished: L1's two root
invocations reused S2 reports, as recorded above.

The gate cancelled `gradle build`, `review fixtures: M3-D2spike` and
`review fixtures: M3-T4a`. Every other completed check row was ok.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  6.4        -        -
install the achates command                  ok                  4.1   1791.6      1.8
achates fixtures lint                        ok                  0.3   1786.3      0.4
achates fixtures build                       ok                  0.9   1785.9      1.7
achates fixtures list                        ok                  0.4   1785.0      0.6
no forbidden keyword in AchatesExec          ok                  0.0   1784.4      0.0
mutation runner self-test                    ok                 24.2   1784.4     50.2
deep verdict judge self-test                 ok                  0.4   1760.1      1.1
make check-promise                           ok                  0.0   1759.7      0.0
lake build AchatesExec AchatesProof conformance ok                  6.4   1792.6     21.4
review fixtures: C1-S5-f1                    FAILED (1)         15.8   1563.5     17.8
gradle build                                 cancelled             -        -        -
review fixtures: C1-codecache-f1             ok                 26.6   1627.0     24.3     1.05     23.0       47/27ms
review fixtures: M1-S1                       ok                 13.7   1680.8     11.2     1.17      9.5         2/1ms
review fixtures: M1-T1d                      ok                  0.1   1693.6      0.0
review fixtures: M2-T1d                      ok                  0.1   1693.8      0.1
review fixtures: M2-T1e                      ok                  0.1   1697.3      0.1
review fixtures: M2-T3b                      ok                 16.5   1697.3     21.5     1.06     20.1         1/0ms
review fixtures: M3-D2spike                  cancelled             -        -        -
review fixtures: M3-T13a                     ok                 39.5   1693.4     26.6     1.13     23.5       42/21ms
review fixtures: M3-T3c                      ok                  2.0   1653.7      1.3
review fixtures: M3-T4a                      cancelled             -        -        -
review fixtures: M3-T6                       ok                 17.3   1593.1     20.8     1.06     19.6         2/0ms
review fixtures: M4-T2b                      ok                  0.2   1564.4      0.1
review fixtures: M4-T4a                      ok                 15.9   1565.0     17.9     1.05     16.9         1/0ms
review fixtures: M4-T4b                      ok                 19.2   1600.2     19.6     1.06     18.5         2/0ms
review fixtures: M5-F3b-f3                   ok                 14.6   1602.0     21.3     1.06     20.1         1/0ms
review fixtures: M5-F3b                      ok                 20.3   1613.4     21.2     1.05     20.1         1/0ms
review fixtures: M5-F4                       ok                  1.1   1548.8      1.1
review fixtures: M5-T10b-port                ok                 10.3   1575.6     12.4     1.04     11.8         0/0ms
review fixtures: M5-T1-f1                    ok                 35.9   1666.9     24.9     1.13     22.0       76/35ms
review fixtures: M5-T2a                      ok                  0.1   1563.7      0.0
review fixtures: M5-T2c                      ok                 28.7   1630.9     26.1     1.05     24.7       56/31ms
review fixtures: M6-P1-f1-p7                 ok                 16.3   1580.8     16.1     1.04     15.4         0/0ms
review fixtures: M6-P1-f1                    ok                 17.8   1587.1     19.9     1.04     19.0         1/0ms
review fixtures: M6-T1a                      ok                  0.1   1563.9      0.0
build of generated code                      ok                 24.4   1697.4     39.1
conformance --profile quick                  ok                  3.1   1697.1      3.9
determinism check (extract, lean twice, cmp) ok                 24.2   1651.5     17.0
diff --profile quick, fixtures + generated   ok                 32.1   1672.9     79.2
evidence --all                               ok                 27.1   1640.7     66.2
coverage rule (achates coverage)             ok                  1.0   1784.4      0.8
licenses of the public fixtures (achates licenses check) ok                  2.8   1784.4      2.3
gradle daemons                               accounting            -        -     68.6
the gate's own shell                         accounting            -        -    107.8
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    102.6  took   0.8  cpu   0.9  factor 1.06
  at    123.4  took   1.3  cpu   0.9  factor 1.17
  at    144.8  took   1.5  cpu   0.9  factor 1.13
  at    166.3  took   1.6  cpu   0.9  factor 1.14
  at    188.0  took   0.8  cpu   0.8  factor 1.05
  at    208.9  took   1.0  cpu   0.8  factor 1.06
  at    229.9  took   0.8  cpu   0.8  factor 1.04
  at    250.8  took   0.7  cpu   0.8  factor 1.05
total FAILED wall=256.7 budget=600 limit=1800.0 C=768.4 f=1.00 judged=768.4 Q=4/1 S=2400.0
```

Pre-commit checks for this records-only continuation:

- Required foreground `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`
  once: **PASS, exit 0**, 21:37:32–21:37:34 UTC. Loads before/after:
  `4.03 6.44 6.30` / `3.79 6.35 6.28`. This short warm invocation
  is not evidence of a fresh class run. Log:
  `build/m6-flake3-f1/lane-t/root-before-commit.log`.
- Explicit `make t0`: **PASS, exit 0**, W5.8/180 s (budget 60),
  C/f7.2/240 CPU s, f1.00, Q4/1; all check rows ok, Gradle memoized.
  Log: `build/m6-flake3-f1/lane-t/t0-before-commit.log`.
- The normal pre-commit hook is still required. An outside-task failure
  there stops the session; no hook bypass.
