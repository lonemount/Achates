# M6-flake-f1: errno captured at the syscall

Scope: `docs/runs/M6.md`, “M6-flake”, “Owner and fix”, items 1–4
(`f6015a8b`); PLAN §9.6 and §10.3. Lane S1, cores 12–15, Q4/1.

## API reading

Read the [Java 21 Linker.Option API](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/foreign/Linker.Option.html#captureCallState(java.lang.String...))
on 2026-10-19. `captureCallState("errno")` saves the native state before
the Java runtime can overwrite it. It adds a `MemorySegment` parameter to
the bound downcall handle. The segment must match `captureStateLayout()`;
its named `errno` field can be read with the layout's var handle. This is
Java 21's preview API, already used by the mutation helpers.

The implementation passes a separate capture segment for each Java
thread to every arity of the syscall downcall. `errno()` reads that
segment without a native call. An automatic arena keeps the segment alive
while the thread's state is reachable, without an arena per syscall.

`NativeTrace.link` already copies `errno()` into a local integer before
calling `unreadable`. That method uses the integer in the primary
`errno=` field while its separate diagnostic stat can report its own
errno in `fd-owner`. No tolerance, retry or diagnostic format needs to
change.

## Validation

`MutationNativeDomainTest` compiles the helper and a Java 21 preview probe
in its temporary directory, then runs that probe in a child with native
access enabled. For each arity 0–6, Linux syscall number -1 gives ENOSYS
(38). A separately linked `close(-1)` gives EBADF (9), verified from its
own capture segment, before `NativeDomain.errno()` is read. The latter
must still be 38, and `require` must print 38. A second Java thread then
makes its own failing syscall and checks 9 while the first thread keeps
38. Thread completion orders the reads without timing or retries.

The same plant on the pre-fix helper fails at arity 0 with saved errno 9;
on the fixed helper all seven arities and thread isolation pass. The
pre-fix helper's git blob is `c43b6315b802f6d302497b051dccb7cd55613899`,
identical in `main` and the branch's base. No production source is
replaced or hidden for validation or a hook.

The run record is `docs/runs/M6.md`, “M6-flake-f1”. The gate belongs to
lane T by this task's explicit lane instruction.

## Lane T gate, 2026-10-19

Continuation on `51f81808d5fa98b812a9de5d7de13cd487615656`, main
`e63f2d49d7c99f206682b4552aeb848f6abfbab3`. First checks passed:
`nproc=4`, cpuset `0,2,4,6`, cpu.max `400000 100000`, memory.max
`7516192768` (7 GiB). No other timed work ran alongside the gate.

One foreground `make gate`, 16:18:26–16:25:39 UTC: **PASS, exit 0**,
all 120 check rows / 97 review sets ok (19 memo hits). Wall 433.1/600 s;
C1234.3/f1.02 = 1210.1/2400 CPU s, Q4/1, limit 1800 s. No set over
its cap, cancellation or wall-limit end. No second gate. Host load
1/5/15-minute readings: start `13.68 12.57 10.45`, end
`8.16 11.93 11.08`. Full output:
`docs/runs/M6-flake-f1/gate-lane-t.log.gz`.

Exact gate table (including probe readings and accounting):

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.5        -        -
install the achates command                  ok                  4.6   1796.5      1.8
achates fixtures lint                        ok                  0.5   1790.3      0.5
achates fixtures build                       ok                  0.9   1789.7      1.8
achates fixtures list                        ok                  0.5   1788.7      0.6
no forbidden keyword in AchatesExec          ok                  0.0   1788.2      0.0
mutation runner self-test                    ok                 25.7   1788.2     52.7
deep verdict judge self-test                 ok                  0.6   1762.5      1.3
make check-promise                           ok                  0.0   1761.8      0.0
lake build AchatesExec AchatesProof conformance ok                  7.8   1797.6     26.3
gradle build                                 ok                201.8   1790.3      3.8
golden IR and Lean of the fixtures           ok                  2.1   1432.0      2.2
JDK model closure (35 roots)                 ok                  1.0   1423.7      1.0
make check-roles                             ok                  0.1   1469.5      0.1
review fixtures: C1-codecache-f1             ok                 49.0   1592.7     25.6     1.03     24.7       26/11ms
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok                  7.1   1440.7      7.5     1.16      6.5         2/1ms
review fixtures: C1-S5-f1                    ok                 20.5   1537.9     19.5     1.13     17.2         8/3ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 10.0   1629.0     10.6     1.11      9.5         1/0ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.1   1665.9      0.0
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 23.7   1587.7     21.5     1.03     20.7         2/0ms
review fixtures: M2-S1                       ok                  1.9   1564.1      1.6
review fixtures: M2-T1a                      ok                  0.4   1588.4      0.2
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.1   1687.7      0.1
review fixtures: M2-T1e                      ok                  0.1   1692.9      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 20.8   1692.9     26.2     1.04     25.0         0/0ms
review fixtures: M2-T6a                      ok                 13.4   1444.8     11.6     1.16     10.0         4/2ms
review fixtures: M3-D2spike                  ok                 22.8   1539.9     20.8     1.13     18.4         9/3ms
review fixtures: M3-R2                       ok                 13.1   1469.5     11.2     1.13      9.9         1/0ms
review fixtures: M3-S1                       ok                  7.8   1435.6     10.3     none     10.3         1/0ms
review fixtures: M3-T11                      ok                 17.4   1456.4     10.6     none     10.6        13/7ms
review fixtures: M3-T12                      ok                 38.0   1584.6     12.4     1.03     12.0         2/0ms
review fixtures: M3-T13a                     ok                 45.1   1671.9     28.1     1.11     25.2       88/43ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2   1422.5      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                  0.5   1564.8      0.1
review fixtures: M3-T1c                      ok                  9.3   1455.9     14.7     none     14.7        12/7ms
review fixtures: M3-T3a                      ok                  0.1   1482.1      0.0
review fixtures: M3-T3b                      ok                 17.1   1499.5     19.5     none     19.5         5/2ms
review fixtures: M3-T3c                      ok                  1.3   1665.5      1.3
review fixtures: M3-T4a                      ok                 33.1   1628.2     23.9     1.29     18.4       73/35ms
review fixtures: M3-T6                       ok                 21.9   1543.5     21.7     1.12     19.2         8/3ms
review fixtures: M4-F2                       ok                  0.7   1432.9      0.2
review fixtures: M4-F4                       ok                  0.9   1500.6      0.2
review fixtures: M4                          ok                  0.1   1433.1      0.0
review fixtures: M4-T15a                     ok                  0.1   1427.2      0.0
review fixtures: M4-T15b                     ok                  0.1   1429.6      0.1
review fixtures: M4-T16b                     ok                  0.2   1429.4      0.1
review fixtures: M4-T16c                     ok                  9.3   1438.9      7.9     1.16      6.8         3/1ms
review fixtures: M4-T16d                     ok                 14.0   1475.5     13.3     none     13.3         2/0ms
review fixtures: M4-T1a                      ok                  0.2   1427.7      0.2
review fixtures: M4-T1c                      ok                  0.1   1433.3      0.1
review fixtures: M4-T1d                      ok                  0.3   1482.3      0.1
review fixtures: M4-T1e                      ok                  4.8   1430.9      4.4     none      4.4         0/0ms
review fixtures: M4-T2a                      ok                  0.4   1517.0      0.4
review fixtures: M4-T2b                      ok                  0.2   1540.4      0.2
review fixtures: M4-T3a                      ok                 19.0   1501.2     13.1     1.09     12.0         5/2ms
review fixtures: M4-T3b                      ok                  3.3   1429.1      3.0     none      3.0         0/0ms
review fixtures: M4-T4a                      ok                 19.6   1521.1     18.7     1.13     16.4         9/2ms
review fixtures: M4-T4b                      ok                 21.3   1562.0     20.5     1.12     18.2         3/1ms
review fixtures: M4-T6                       ok                  0.1   1540.6      0.1
review fixtures: M4-T8e                      ok                  0.1   1521.3      0.0
review fixtures: M5-deeprow-f1               ok                 11.3   1461.3      9.3     1.13      8.2        10/6ms
review fixtures: M5-diffmemo                 ok                 15.9   1485.6     13.0     1.15     11.3         9/4ms
review fixtures: M5-F3a                      ok                 14.8   1481.8     12.5     1.15     10.8         8/3ms
review fixtures: M5-F3b-f1                   ok                  3.1   1425.7      3.0     none      3.0         0/0ms
review fixtures: M5-F3b-f2                   ok                 14.5   1490.1     19.0     1.15     16.5        11/4ms
review fixtures: M5-F3b-f3                   ok                 23.6   1525.6     22.8     1.13     20.1        14/5ms
review fixtures: M5-F3b                      ok                 27.8   1592.7     22.5     1.22     18.4       24/11ms
review fixtures: M5-F4                       ok                  2.1   1595.0      1.1
review fixtures: M5-t0warm                   ok                  3.6   1427.0      1.4     none      1.4         0/0ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok                 15.3   1517.2     12.9     none     12.9         7/1ms
review fixtures: M5-T1a                      ok                 11.2   1456.1      8.9     none      8.9        12/7ms
review fixtures: M5-T1b                      ok                  3.1   1429.4      3.2     none      3.2         0/0ms
review fixtures: M5-T1c                      ok                 15.9   1501.6     13.4     1.09     12.3         4/2ms
review fixtures: M5-T1d-d3                   ok                 10.8   1446.5      7.9     1.16      6.8         3/1ms
review fixtures: M5-T1d                      ok                 11.5   1501.9     11.0     1.09     10.1         1/1ms
review fixtures: M5-T1-f1                    ok                 35.7   1664.0     26.0     1.11     23.3       88/43ms
review fixtures: M5-T1-f2                    ok                  0.1   1449.8      0.1
review fixtures: M5-T2a                      ok                  0.1   1665.7      0.1
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 33.6   1626.6     26.6     1.29     20.5       73/35ms
review fixtures: M5-T2d                      ok                  0.2   1431.1      0.1
review fixtures: M5-T2-f1                    ok                 10.6   1466.8     10.5     1.13      9.3         1/0ms
review fixtures: M5-T7b                      ok                  0.0   1422.6      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  2.2   1426.0      2.1     none      2.1         0/0ms
review fixtures: M6-F1                       ok                 13.2   1469.3     13.1     1.13     11.6         1/0ms
review fixtures: M6-P1-f1-mw                 ok                  0.6   1423.0      0.6     none      0.6         0/0ms
review fixtures: M6-P1-f1-p7                 ok                 20.3   1546.1     17.1     1.12     15.2         3/1ms
review fixtures: M6-P1-f1                    ok                 25.8   1563.9     20.4     1.03     19.7         4/1ms
review fixtures: M6-T1a                      ok                  0.1   1546.4      0.0
review fixtures: M6-T3a                      ok                  8.6   1449.6      8.3     none      8.3         3/0ms
review fixtures: M6-T4a                      ok                 15.5   1516.3     15.0     1.09     13.7         7/1ms
review fixtures: M6-T5                       ok                  2.7   1426.0      2.5     none      2.5         0/0ms
build of generated code                      ok                 27.4   1692.9     41.4
keys: the proof's reading of the reports     ok                 12.1   1481.8     11.1
conformance --profile quick                  ok                  4.7   1692.6      5.4
determinism check (extract, lean twice, cmp) ok                 21.4   1687.5     17.6
near-miss quick (11 programs, all compilers) ok                  0.7   1423.2      0.8
diff --profile quick, fixtures + generated   ok                 36.0   1665.3     84.3
evidence --all                               ok                 34.1   1618.9     69.0
coverage rule (achates coverage)             ok                  1.0   1788.2      0.9
licenses of the public fixtures (achates licenses check) ok                  2.8   1788.2      2.4
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 51.9   1419.5     22.3     none     22.3         0/0ms
gradle daemons                               accounting            -        -    102.7
the gate's own shell                         accounting            -        -     92.7
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.02
  at    107.0  took   0.7  cpu   0.8  factor 1.04
  at    127.8  took   1.2  cpu   1.0  factor 1.19
  at    149.1  took   1.5  cpu   1.0  factor 1.19
  at    170.6  took   1.1  cpu   0.9  factor 1.11
  at    191.7  took   2.3  cpu   1.0  factor 1.29
  at    214.0  took   1.3  cpu   1.0  factor 1.22
  at    235.3  took   1.0  cpu   0.8  factor 1.03
  at    256.4  took   1.2  cpu   0.9  factor 1.12
  at    277.7  took   1.1  cpu   0.9  factor 1.13
  at    298.9  took   1.1  cpu   0.9  factor 1.09
  at    320.1  took   1.2  cpu   0.9  factor 1.15
  at    341.4  took   1.1  cpu   0.9  factor 1.13
  at    362.5  took   1.0  cpu   0.9  factor 1.16
total ok wall=433.1 budget=600 limit=1800.0 C=1234.3 f=1.02 judged=1210.1 Q=4/1 S=2400.0
```

Decision M4-S3 item 11's required foreground root command after the
STATUS change: `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`,
**PASS, exit 0**, wall 2.457 s (16:26:42–16:26:45 UTC, incremental).
Log: `docs/runs/M6-flake-f1/root-lane-t.log`. The first wrapper launch
exited 127 because `/usr/bin/time` is absent and never started Gradle;
the shell's `time` keyword measured the one actual root invocation.

Standalone `make t0` before the lane-T record commit: **PASS**, exit 0,
W6.1/60 s, C/f7.4/240 CPU s, f1.00, Q4/1. Full output:
`docs/runs/M6-flake-f1/t0-lane-t.log`. The normal commit hook remains
required; no bypass, budget change or source hiding.
