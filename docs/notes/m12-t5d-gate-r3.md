# M12-T5d gate after the round-2 response (2026-11-10)

The gate does **not** qualify for round 3. Its real failure is outside the
trusted builder's paths, so no repair or gate repeat was attempted. The
review remains byte-identical at `status: rejected, round 2`, and M12-T5d stays
under Tasks in progress. The cold-build, budget-only and M6-flake3 exceptions
do not apply to this assertion failure.

Opened clean at `c4ae5d80e`, lane T, cores 0,2,4,6, 16 GB. Merged the only
missing main commit `6fbdc3300` (operator image only) as `6e2036bd6`, without
conflicts. No source, golden, fixture, assumption, comparison, coverage, limit
or heartbeat change. The final-source F2/F3 and whole-cost acceptance already
recorded under the round-2 response remains unchanged.

Each command ran in the foreground, alone. Standalone `make proofs` ran once:
18.847 wall / 28.836 waited-child CPU s, exit 0; nine models match the emitter,
axiom audit passes, and the statement audit reports 12 statements / 12 witnesses /
4 templates / 54 IR entries / 54 Sem.tv theorems. No stale-product refusal.

One `make gate`: 776.178 wrapper wall / 3042.271 waited-child CPU s, exit 2.
Tier wall 775.0 s, CPU/judged 3022.0 s, factor 1.00, Q=4/1, share 2400.0 s,
wall limit 1800 s. Start/end host load: 0.65 / 8.61. There is a real failed row,
so the aggregate budget excess does not make this an accepted budget-only run.

The failed row is `gradle build` (760.8 s). Its sole test failure is
`achates.cli.MutationDomainTest.thirtyEightAttemptsMatchTheApprovedKernelOutcomesAndIpcIsCleaned`
at `frontend/cli/src/test/java/achates/cli/MutationDomainTest.java:71`:
`STOP: domain probe failed: java.io.IOException: domain probe rows 52`;
expected exit 0, got 2. `mutation/DomainProbe.java:120` refuses a count other
than 38. The CLI task reports 636 tests, one failed. Owner: **builder, frontend/cli
and mutation domain-probe support**. No cause beyond that evidence is inferred.
It is not a MutationNativeTraceTest stop; no M6-flake3 occurrence is claimed.

The gate's `proofs` row passes. Three rows were cancelled after the failure:
`review fixtures: M6-F6b`, `review fixtures: M6-T2d`, and `build of generated code`.
All other displayed check rows pass; this stopped gate does not establish the
remaining queued review sets or a complete generated-code build. No step was
stopped by the wall limit. No review request or Done transition is authorized.

Commands, wrapper timing and raw-evidence sizes/SHA-256 hashes are in
[m12-t5d-gate-r3.json](m12-t5d-gate-r3.json). Reproduce on lane T with
`taskset -c 0,2,4,6 make proofs`, then `taskset -c 0,2,4,6 make gate`;
raw output stays under `build/m12-t5d-gate-r3/`. The Python subprocess wrapper
uses monotonic wall time and RUSAGE_CHILDREN user+system CPU; it changes no
command, environment, limit, worker count or option.

Commit validation: explicit foreground `make t0` passes at low load (0.86):
32.469 wrapper wall / 36.835 waited-child CPU s; tier wall 31.9 s,
CPU/judged 35.6 of 240.0 s, factor 1.00, limit 180 s. Its Gradle test row is
`ok (memoized)`: this does not supersede the gate's real test failure.
No cold-Gradle cure or M6-flake3 stop. The ordinary commit hook runs t0 again.

The gate table has 39 passing check rows, one failed row, three cancelled rows
and two accounting rows. Full table, including probe readings:

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.7   1799.3      1.1
content hash of the checkout                 ok                  0.9        -        -
install the achates command                  ok                  0.1   1797.1      0.2
achates fixtures lint                        ok                  0.3   1796.9      0.5
achates fixtures build                       ok                  1.2   1796.5      2.2
achates fixtures list                        ok                  0.5   1795.3      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.6   1794.7      0.5
semantics sentence citations                 ok                  0.1   1794.1      0.1
mutation runner self-test                    ok                 46.4   1793.9     53.0
deep verdict judge self-test                 ok                  1.1   1747.4      1.3
make check-promise                           ok                  0.0   1746.3      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.6      0.1
gradle build                                 FAILED (1)        760.8   1796.9      0.8
proofs                                       ok                 40.2   1293.9     23.9
review fixtures: M0-T6                       ok                 16.3   1113.0     11.3     none     11.3       18/12ms
review fixtures: M12-T4c                     ok                 35.1   1096.5     28.9     1.10     26.3       43/35ms
review fixtures: M12-T6a                     ok                 38.9   1123.5     25.1     1.10     22.9       45/31ms
review fixtures: M1-T1d                      ok                  0.2   1123.9      0.1
review fixtures: M2-T1d                      ok                  0.2   1346.8      0.1
review fixtures: M2-T1e                      ok                  0.2   1404.3      0.1
review fixtures: M2-T3b                      ok                 28.3   1462.6     25.3     1.10     23.0       57/42ms
review fixtures: M3-T13a                     ok                108.8   1571.7     41.8     1.09     38.2      150/81ms
review fixtures: M3-T3c                      ok                 52.5   1308.3     34.5
review fixtures: M3-T4a                      ok                 64.1   1468.6     36.9     1.08     34.1      115/84ms
review fixtures: M5-F3b                      ok                 48.2   1161.3     28.0     1.09     25.5       72/50ms
review fixtures: M5-T2c                      ok                 43.3   1167.5     28.5     1.09     26.0       71/46ms
review fixtures: M6-F6b                      cancelled             -        -        -
review fixtures: M6-G3                       ok                 46.7   1214.4     29.8     1.07     27.6       66/57ms
review fixtures: M6-G4-r                     ok                 44.6   1084.3     27.0     1.09     24.7       58/44ms
review fixtures: M6-T2a                      ok                 38.9   1253.6     27.1     1.09     24.9       71/48ms
review fixtures: M6-T2d-f1                   ok                 48.2   1209.7     40.8     1.07     37.9       71/57ms
review fixtures: M6-T2d                      cancelled             -        -        -
review fixtures: M6-T4b                      ok                 56.9   1403.9     43.0     1.10     38.9       89/65ms
review fixtures: M6-T6                       ok                 41.7   1350.1     28.7     1.08     26.4       71/46ms
review fixtures: M8-T5n                      ok                 65.3   1434.1     38.4     1.08     35.5       96/73ms
review fixtures: M8-T7-r5                    ok                 45.7   1255.7     28.6     1.09     26.3       83/57ms
review fixtures: M8-T7-r9                    ok                 52.3   1346.3     32.8     1.08     30.2       87/54ms
build of generated code                      cancelled             -        -        -
conformance --profile quick                  ok                 18.2   1368.5     24.3
determinism check (extract, lean twice, cmp) ok                102.9   1571.7    119.7
coverage rule (achates coverage)             ok                  0.9   1794.7      0.9
licenses of the public fixtures (achates licenses check) ok                  3.7   1794.7      2.3
gradle daemons                               accounting            -        -   1152.5
the gate's own shell                         accounting            -        -   1079.1
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    228.3  took   1.3  cpu   0.9  factor 1.09
  at    249.6  took   1.9  cpu   0.9  factor 1.13
  at    271.5  took   2.8  cpu   0.9  factor 1.17
  at    294.4  took   3.2  cpu   0.9  factor 1.17
  at    317.7  took   2.1  cpu   0.9  factor 1.12
  at    339.9  took   1.8  cpu   0.9  factor 1.14
  at    361.7  took   1.6  cpu   0.9  factor 1.10
  at    383.4  took   1.3  cpu   0.9  factor 1.08
  at    404.8  took   1.6  cpu   0.9  factor 1.12
  at    426.5  took   1.3  cpu   0.9  factor 1.10
  at    447.9  took   1.9  cpu   0.9  factor 1.11
  at    469.9  took   1.3  cpu   0.9  factor 1.08
  at    491.2  took   1.6  cpu   0.9  factor 1.10
  at    512.8  took   1.6  cpu   0.9  factor 1.12
  at    534.5  took   1.5  cpu   0.9  factor 1.11
  at    556.1  took   1.4  cpu   0.9  factor 1.12
  at    577.5  took   1.2  cpu   0.9  factor 1.09
  at    598.8  took   1.4  cpu   0.9  factor 1.09
  at    620.3  took   1.8  cpu   0.9  factor 1.07
  at    642.1  took   1.5  cpu   0.9  factor 1.12
  at    663.7  took   1.4  cpu   0.9  factor 1.09
  at    685.1  took   1.3  cpu   0.9  factor 1.10
  at    706.5  took   1.4  cpu   0.9  factor 1.10
  at    727.9  took   1.6  cpu   0.9  factor 1.10
  at    749.6  took   1.4  cpu   0.9  factor 1.09
  at    775.0  took   0.5  cpu   0.8  factor 1.00
total FAILED wall=775.0 budget=600 limit=1800.0 C=3022.0 f=1.00 judged=3022.0 Q=4/1 S=2400.0 (wall over the budget)
```
