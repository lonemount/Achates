# M6-S1-f3 — builder's round-2 implementation

2026-10-19, builder on lane S2. Implements the approved U′ form in
`m6-s1-f3-form.md` sections 2 and 7 (step 0 round 2, `2882b23d`).

`NativeDomain.execute` marks descriptors 3 and above with
`CLOSE_RANGE_UNSHARE | CLOSE_RANGE_CLOEXEC` at both labelled steps. It checks
0–2 again on `/proc/thread-self/fd` between those steps. The pre-link loop
is removed. No descriptor is closed before exec; the existing argv,
environment, Landlock and syscall errno capture stay as they were.

`mutation/DomainTablePlants.java` compiles a copy of the source supplied to
it, inserting by unique labels. One planted copy selects its action at run
time with `TABLE_PLANT`. Two latches order the outside-domain thread's action;
there is no timer or sleep in that ordering. The command's output and the
outside file are checked, as well as the helper's exit and diagnostic. p6
runs an unmodified helper on a real ELF file copied inside the denied store.
The tests never assert that main's old outcomes are desirable.

The fast module case invokes p1, p2a, p6 and a census with both a directory
and jar class path. The jar census must show that the JVM still holds the
helper jar; each descriptor above 2 must have O_CLOEXEC, with no fixed count
of descriptors or tasks. `MutationDomainTest` also runs the existing
38-attempt inherited-200 domain probe through each class-path form.

A census detail learned while testing: `Files.list` uses directory stream
descriptors, and its duplicate can lack O_CLOEXEC. The first census included
its own live stream and reported an unmarked descriptor 5. The final census
collects the names, closes the directory streams, then reads the remaining
links and fdinfo. It ignores only names that are now absent. Every remaining
descriptor above 2 must be marked; it does not exclude a fixed range. The
reads of fdinfo close before the next link is inspected. The measured
directory census has the runtime image above 2; the jar case additionally
holds the helper jar, both marked. This is observation A's clean-table
invariant with observation B's extra descriptor.

The standalone module run used 6.614 CPU s (6.224 user + 0.390 system),
2.884 s wall. The full two-helper plant record used 14.336 CPU s, 13.138 s
wall. Counts, outputs and commands are in `docs/runs/M6.md`, M6-S1-f3, and
`docs/runs/M6-S1-f3/`. The reviewer still owns p4 (seccomp notification).
No gate or affected deep runs on this lane.

Main (`53511791`, including the errno repair) was merged automatically at
the start. `git diff main -- STATUS.md` was read: only this branch's own
lines were added, and no line main removed was restored. The automatic
merge commit preceded the mandated root Gradle command; that command was
started immediately afterward, before the first builder edit commit.

## Lane-T continuation, 2026-10-19

Continued `4279f6b3` without source changes. Before any timed work,
`nproc` was 4, `cpuset.cpus.effective` was `0,2,4,6`, and `cpu.max` was
`400000 100000` (Q4/1). The self-test and gate ran sequentially in the
foreground, with no other timed work launched beside either. No gate rerun.

`scripts/gate.sh --self-test` completed with exit 1, W88.125 s,
U45.166 + S7.071 = 52.237 shell CPU s. Both CPU-0 checks that failed on S2
passed: "the probe JVM flags stay equal under a one-CPU mask" and "the caller
CPU mask cannot raise Q". Its sole failure was "a daemon ending mid-tier
retains its final own CPU in the daemon row"; the diagnostic says
`daemon-own-us=0`, `daemon final-us=0`. This is the daemon tick case fixed
on branch `M6-flake2-f1`, acceptance commit `eef74e86`, not merged here.
That branch changes the daemon stand-in to wait for positive `/proc` CPU
ticks; it changes no production supervisor code. Recorded against that
known task as instructed, with no local repair or rerun. All other
assertions passed. Full output: `docs/runs/M6-S1-f3/gate-self-test-lane-t.log`.

The single foreground `make gate` on `4279f6b3` passed, exit 0:
**all 121 check rows / 98 review sets ok, 18 memoized review sets**.
W450.1/600 s, C1285.8 / f1.04 = judged 1229.2/2400 CPU s; Q4/1,
limit 1800 s. No cap failure, cancellation or wall-limit end. The mutation
runner self-test passed again inside this gate. Host load samples during
the run included `7.75 7.30 6.64`, `13.55 9.62 7.57` and
`13.75 10.78 8.19`; active compiler/test processes continued to make
progress. Shell time W450.685 s, U1132.619 + S165.692 CPU s; the gate's
container accounting above determines the budget. Full output:
`docs/runs/M6-S1-f3/gate-lane-t.log.gz`.

The builder acceptance is complete with the instructed attribution of the
known self-test defect. The earlier plants, module cases and mutation
self-test remain recorded above and in `docs/runs/M6.md`. Review status
stays requested on `main...M6-S1-f3`; the reviewer owns the implementation
step and p4. The earlier architect and step-0 status entries are historical
at `4279f6b3:STATUS.md`; the form and both review rounds remain in their
notes/review files. No new API or spec was inspected in this continuation.

Gate table (verbatim):

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  3.1        -        -
install the achates command                  ok                  0.5   1795.0      0.3
achates fixtures lint                        ok                  1.1   1791.0      0.5
achates fixtures build                       ok                  1.8   1789.8      1.8
achates fixtures list                        ok                  0.4   1788.0      0.6
no forbidden keyword in AchatesExec          ok                  0.0   1787.5      0.0
mutation runner self-test                    ok                 24.3   1787.5     50.3
deep verdict judge self-test                 ok                  0.4   1763.1      1.1
make check-promise                           ok                  0.0   1762.6      0.0
lake build AchatesExec AchatesProof conformance ok                  8.1   1796.2     25.8
gradle build                                 ok                190.4   1791.0      3.8
golden IR and Lean of the fixtures           ok                  1.8   1432.7      2.2
JDK model closure (35 roots)                 ok                  1.3   1424.4      1.1
make check-roles                             ok                  0.2   1471.5      0.1
review fixtures: C1-codecache-f1             ok                 35.7   1625.7     25.4     1.04     24.3       83/55ms
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok                  8.9   1436.7      7.8     none      7.8         5/3ms
review fixtures: C1-S5-f1                    ok                 18.0   1582.1     20.1     1.25     16.0         4/2ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok                 11.1   1683.3      9.5     1.10      8.6         6/3ms
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 17.2   1671.9     10.9     1.11      9.8       60/44ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.1   1696.3      0.0
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 19.1   1599.9     19.8     1.04     18.9         0/0ms
review fixtures: M2-S1                       ok                 17.2   1505.5     21.0
review fixtures: M2-T1a                      ok                  0.3   1600.4      0.2
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.1   1696.5      0.0
review fixtures: M2-T1e                      ok                  0.1   1700.2      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 16.7   1700.2     21.5     1.14     18.8         1/0ms
review fixtures: M2-T6a                      ok                 10.5   1444.0     11.9     1.15     10.3         9/5ms
review fixtures: M3-D2spike                  ok                 37.1   1566.8     23.2     1.18     19.5         6/5ms
review fixtures: M3-R2                       ok                 15.4   1501.2     11.4     1.17      9.6       15/14ms
review fixtures: M3-S1                       ok                  8.3   1437.5     10.6     none     10.6         5/3ms
review fixtures: M3-T11                      ok                 14.7   1474.4     10.7     1.19      8.9       17/14ms
review fixtures: M3-T12                      ok                 60.1   1599.1     12.8     1.04     12.2         8/5ms
review fixtures: M3-T13a                     ok                 40.0   1696.1     26.5     1.10     24.0       62/46ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.2   1421.3      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                  0.1   1471.2      0.1
review fixtures: M3-T1c                      ok                  9.8   1453.3     14.6     1.15     12.6         6/5ms
review fixtures: M3-T3a                      ok                  0.1   1471.5      0.0
review fixtures: M3-T3b                      ok                 15.5   1529.5     19.9     1.18     16.8         7/4ms
review fixtures: M3-T3c                      ok                 19.7   1424.6     25.9
review fixtures: M3-T4a                      ok                 25.1   1607.3     23.0     1.04     22.0       30/19ms
review fixtures: M3-T6                       ok                 23.5   1545.0     22.4     1.18     18.8         5/4ms
review fixtures: M4-F2                       ok                  0.3   1433.1      0.2
review fixtures: M4-F4                       ok                 11.8   1471.3     10.0
review fixtures: M4                          ok                  0.0   1428.3      0.0
review fixtures: M4-T15a                     ok                  0.1   1425.9      0.0
review fixtures: M4-T15b                     ok                  0.1   1428.7      0.0
review fixtures: M4-T16b                     ok                  0.1   1428.5      0.0
review fixtures: M4-T16c                     ok                 10.7   1447.5      8.2     1.15      7.1        10/6ms
review fixtures: M4-T16d                     ok                 15.6   1487.2     13.5     1.17     11.5         9/6ms
review fixtures: M4-T1a                      ok                  0.1   1426.1      0.0
review fixtures: M4-T1c                      ok                  0.1   1429.0      0.0
review fixtures: M4-T1d                      ok                  0.1   1464.0      0.1
review fixtures: M4-T1e                      ok                  4.6   1430.8      4.4     none      4.4         1/0ms
review fixtures: M4-T2a                      ok                  0.6   1488.0      0.4
review fixtures: M4-T2b                      ok                  0.1   1421.3      0.1
review fixtures: M4-T3a                      ok                 14.8   1510.4     13.0     1.13     11.4         0/0ms
review fixtures: M4-T3b                      ok                  3.1   1427.6      3.0     none      3.0         0/0ms
review fixtures: M4-T4a                      ok                 17.3   1513.9     18.8     1.13     16.5         0/0ms
review fixtures: M4-T4b                      ok                 38.9   1580.6     23.9     1.25     19.0         8/5ms
review fixtures: M4-T6                       ok                  0.0   1453.5      0.1
review fixtures: M4-T8e                      ok                  0.2   1563.7      0.0
review fixtures: M5-deeprow-f1               ok                 11.0   1458.6      9.6     none      9.6         4/2ms
review fixtures: M5-diffmemo                 ok                 14.0   1515.3     12.8     1.13     11.3         2/2ms
review fixtures: M5-F3a                      ok                 16.4   1495.4     12.7     1.17     10.7       15/14ms
review fixtures: M5-F3b-f1                   ok                  3.1   1428.0      3.0     none      3.0         0/0ms
review fixtures: M5-F3b-f2                   ok                 14.8   1478.9     19.1     1.19     16.0       17/14ms
review fixtures: M5-F3b-f3                   ok                 21.9   1496.5     23.4     1.17     19.9       15/14ms
review fixtures: M5-F3b                      ok                 22.8   1589.8     22.4     1.25     17.8         4/2ms
review fixtures: M5-F4                       ok                  1.2   1422.6      1.1
review fixtures: M5-t0warm                   ok                  4.3   1432.9      1.4     none      1.4         2/0ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok                 15.2   1459.3     13.4     1.15     11.6         8/5ms
review fixtures: M5-T1a                      ok                 11.4   1459.5      9.1     none      9.1         4/2ms
review fixtures: M5-T1b                      ok                  3.2   1428.2      3.3     none      3.3         0/0ms
review fixtures: M5-T1c                      ok                 15.6   1521.3     14.0     1.13     12.3         4/3ms
review fixtures: M5-T1d-d3                   ok                  9.9   1447.9      8.2     1.15      7.1        10/6ms
review fixtures: M5-T1d                      ok                 13.6   1524.1     11.7     none     11.7         4/3ms
review fixtures: M5-T1-f1                    ok                 29.9   1655.8     24.9     1.10     22.6       30/17ms
review fixtures: M5-T1-f2                    ok                  0.1   1437.7      0.1
review fixtures: M5-T2a                      ok                  0.0   1421.5      0.0
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 34.5   1642.2     27.0     1.10     24.5       65/44ms
review fixtures: M5-T2d                      ok                  0.1   1428.5      0.1
review fixtures: M5-T2-f1                    ok                 10.0   1463.8     10.6     none     10.6         2/0ms
review fixtures: M5-T7b                      ok                  0.0   1421.5      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  2.1   1424.8      2.1     1.15      1.8         0/0ms
review fixtures: M6-F1                       ok                 13.8   1485.5     13.3     none     13.3         9/6ms
review fixtures: M6-flake-f1                 ok                  1.3   1422.9      1.4     1.15      1.2         0/0ms
review fixtures: M6-P1-f1-mw                 ok                  0.6   1422.4      0.6     none      0.6         0/0ms
review fixtures: M6-P1-f1-p7                 ok                 23.3   1538.9     17.9     1.18     15.1         7/5ms
review fixtures: M6-P1-f1                    ok                 17.9   1563.1     20.4     1.36     14.9         4/2ms
review fixtures: M6-T1a                      ok                  0.1   1422.6      0.0
review fixtures: M6-T3a                      ok                 10.2   1443.3      8.6     none      8.6         9/5ms
review fixtures: M6-T4a                      ok                 17.1   1541.5     15.6     1.18     13.1         5/4ms
review fixtures: M6-T5                       ok                  2.8   1425.7      2.5     1.15      2.2         0/0ms
build of generated code                      ok                 24.1   1700.3     38.6
keys: the proof's reading of the reports     ok                 12.3   1471.0     11.3
conformance --profile quick                  ok                  3.2   1700.0      4.0
determinism check (extract, lean twice, cmp) ok                 22.1   1654.4     17.2
near-miss quick (11 programs, all compilers) ok                  0.6   1421.3      0.8
diff --profile quick, fixtures + generated   ok                 33.7   1676.0     81.3
evidence --all                               ok                 32.8   1632.0     69.0
coverage rule (achates coverage)             ok                  0.9   1787.5      0.9
licenses of the public fixtures (achates licenses check) ok                  2.6   1787.5      2.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 51.9   1402.5     22.2     none     22.2         0/0ms
gradle daemons                               accounting            -        -     98.1
the gate's own shell                         accounting            -        -     91.9
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.05
  at     99.7  took   0.9  cpu   0.9  factor 1.14
  at    120.7  took   1.1  cpu   0.9  factor 1.10
  at    141.9  took   1.4  cpu   0.9  factor 1.11
  at    163.3  took   0.9  cpu   0.9  factor 1.10
  at    184.2  took   1.8  cpu   1.0  factor 1.18
  at    206.0  took   1.2  cpu   0.8  factor 1.04
  at    227.3  took   1.1  cpu   1.0  factor 1.25
  at    248.5  took   1.2  cpu   1.1  factor 1.36
  at    269.7  took   0.9  cpu   1.0  factor 1.18
  at    290.7  took   1.2  cpu   0.9  factor 1.13
  at    311.9  took   1.3  cpu   0.9  factor 1.17
  at    333.2  took   1.5  cpu   1.0  factor 1.19
  at    354.8  took   1.2  cpu   0.9  factor 1.15
  at    376.0  took   1.1  cpu   0.9  factor 1.15
total ok wall=450.1 budget=600 limit=1800.0 C=1285.8 f=1.04 judged=1229.2 Q=4/1 S=2400.0
```

Required foreground root Gradle command before the STATUS.md commit:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` **PASS**,
exit 0, W2.570 s, shell U0.745 + S0.057 CPU s. No test failure or
native-trace stop. Output: `docs/runs/M6-S1-f3/root-gradle-lane-t.log`.
The standalone `make t0` and mandatory commit hook follow.

Standalone pre-commit `make t0`: **PASS**, exit 0, all rows ok;
W7.0/60 s, C7.5/f1.03 = judged 7.3/240 CPU s, Q4/1, limit 180 s;
no cap or wall-limit failure. Shell time W7.515 s. Full output:
`docs/runs/M6-S1-f3/t0-lane-t.log`. The normal commit hook must also pass.
