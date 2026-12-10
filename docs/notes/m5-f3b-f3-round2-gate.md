# M5-F3b-f3 — gate after round 2 (builder-trusted, 2026-10-12)

This is the final gate-only continuation on `b0f7d112`, with main still
`dd54dd5c`. No trusted source, mutation patch, fixture, golden, evidence,
manifest, verdict or review pin changes in this session. The authoritative
plan is M5-F3b-f3, including “Round 1's repair”, read on M5-F3b-f2 at
`6c0b09a4`. The operator placed this gate after reviewer round 2, and
explicitly requires leaving `docs/reviews/M5-F3b-f3.md` as the reviewer wrote
it. It remains `status: approved`, blob
`f2e7627feca690f32e8b0c352f23c08b8f3656f4`.

## M5-F3b-f3 — acceptance gate after round 2 (2026-10-12)

One **foreground `make gate`**, one blocking shell command, in the operator's
four-core priority slot, without a load wait. Shell redirection retains its
complete output in `docs/notes/m5-f3b-f3-data/round2-gate.log`; the shell never
backgrounds the command. The gate's own pool is its unchanged implementation.

**Verdict: FAILED only over the total CPU budget, make exit 2; accepted under
the person's budget-only rule.** Every one of **106 check rows** is `ok`,
including **84 review sets (71 fresh, 13 memoized)**. No check failure, set over
cap, cancellation, unstarted step or wall-clock-limit termination. W **778.5 /
1800 s**; raw C and judged C/f **2438.7 / 2400.0 CPU s**, f **1.00**, Q **4/1**.
The excess is 38.7 CPU s. This is not a green gate. Its complete table is
retained and the gate is **not rerun**. The operator's merge gate still must
be green before merge.

**Nothing on record moved in this gate.**
- Goldens: **1,884 IR documents, 1,884 manifests, 9,732 Lean modules equal**;
  no missing result or failure.
- Evidence: **12,239 / 12,239 methods pass**, **all 1,884 stored results
  equal**, no pending, failed, stale or missing result; 9,936 differential
  results read.
- Quick differential: **14,157 / 14,157 methods**, **2,797,659 rows**, all
  memoized; zero mismatches, errors, timeouts or crashes.
- Conformance: **125 / 125 operations**. Determinism: **1,227 / 1,227 fixtures**,
  1,884 IR documents, 1,884 manifests and 10,685 package files identical
  in two runs. JDK closure's fresh listing equals the stored one.
- `review/M5-F3b-f3` passes whole, its census plants and F1 through the CLI
  included; every other review row is `ok` against its current pins.
- After the gate, `git diff --exit-code b0f7d112 -- docs/reviews/M5-F3b-f3.md
  tests/fixtures conformance/cases docs/promise docs/runs/M5.md` passes.
  The expected and promise trees also have no diff from main.
  All **15,384 tracked expected files** retain aggregate SHA256
  `c9109b622f47ca5b15a7e4f0dd826fef72858654c3bb50ecd457684f8fb8a74b`
  (path + NUL + each file's SHA256), equal to step 1c's saved value.

**The accepted state, without repeating earlier commands.**
- Step 1's four failure types and all 28 sites of K: `5bd6a34b`,
  `16a7a485`, with L10's original-object preservation/handoff `ac8e2d19`.
  Step 1c's V1 to V3 and tests: `5404c6f2`.
- First builder refresh: five patches, `dcca7ecb`; one check 31/31, and a
  copied-main check establishes equality of all 31 exact changed-part sets.
- First gate: `45c4727d` records F3-F1 at L1. The reviewer disposes that
  cause-class pin as incidental and brings its and three other sets' pins
  to the approved form at `7df02292`. That historical stopped gate remains
  in its original notes and run-table patch; it is not accepted retroactively.
- Round 1 rejected on F1 (`60fff5e6`): D in `java.*` became a tool failure
  instead of `CLINIT_SIDE_EFFECT`. Step 1r repairs the class by the five
  isolated calls at L13, an OnlyD with no override, L11's use of that loader,
  and the census where-check: `fd8175f1`, `87b513ad`, `6d4c82f1` (handoff
  `fc772e51`). The final five-module acceptance command passes **1,595
  normal + 24 gate-tag tests**, zero failures/errors/skips; the F1/package
  neighbour CLI probe passes. These retained checks are on the unchanged
  trusted source of this gate.
- Second builder refresh: the two loader patches at `b8fbd5c8`; one
  rule-selected check **31 apply/compile/count, zero stale, uncompilable or
  dump/control failures**. All counts equal the first refresh; the two exact
  changed-part sets remain three StaticTableLinksOther compiler parts and
  zero, equal to the saved main comparison. The post-gate selection still
  equals `builder-1b2-patch-ids.txt` byte for byte. No patch check is repeated.
- Reviewer round 2 re-plants and pins at `e6bcc900`, approves with no finding
  at `b0f7d112`. All 84 sets passed alone before the gate; the task's set has
  108 product checks and 92 plants, all caught, and its `--prove-reads` passes.
  This gate supplies acceptance of that final state, including steps 1, 1c,
  1r and both builder refreshes.

The decisions are “M5-F3b-f3” and “M5-F3b-f3, the value sites”, plus round
1's repair decision “M5-F3b-f3, round 1's F1”, read at `6c0b09a4`. The
person's exception to C1's freeze is in their words: **“I want it earlier”**;
their extension to V1 to V3 is **“include them”**. After the operator's merge,
C1-S1b records the new trees/tags, then C1's eight-hour deep run runs on them.
That run waits for this gate, the merge and the tags. No deep run belongs
to this continuation.

**Run-table handoff for triage.** This role does not write `docs/runs/M5.md`.
The complete table and probe readings below are an exact append patch at
`docs/notes/m5-f3b-f3-round2-gate-runs.patch`, beside the first gate's unchanged
`docs/notes/m5-f3b-f3-gate-runs.patch`. Triage applies the patches with their
stated bases/context. Raw final table: `m5-f3b-f3-data/round2-gate.table`;
raw full output: `m5-f3b-f3-data/round2-gate.log`. No resource, budget, cap,
wall limit, quiet-probe value or input count changes, no hook bypass or push.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.9        -        -
install the achates command                  ok                  0.2   1796.1      0.3
achates fixtures lint                        ok                  0.5   1794.3      0.7
achates fixtures build                       ok                  1.9   1793.7      3.6
achates fixtures list                        ok                  0.8   1791.7      1.1
no forbidden keyword in AchatesExec          ok                  0.0   1790.8      0.0
mutation runner self-test                    ok                 14.5   1790.8     26.9
deep verdict judge self-test                 ok                  1.0   1776.3      2.4
make check-promise                           ok                  0.0   1775.2      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1796.9      0.0
gradle build                                 ok                 84.6   1794.3      0.9
golden IR and Lean of the fixtures           ok                  3.5   1194.4      4.3
JDK model closure (35 roots)                 ok                  1.8   1182.8      1.7
make check-roles                             ok                  2.7   1207.8      1.5
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 29.3   1397.2     20.4     1.00     20.4         0/0ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok                 26.5   1417.8     23.6     1.00     23.6         0/0ms
review fixtures: M1-T1d                      ok                 26.8   1433.5     23.7
review fixtures: M1-T2                       ok                 24.5   1302.7     20.7     1.00     20.7         0/0ms
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok                 57.0   1570.5     38.9     1.00     38.9         0/0ms
review fixtures: M2-S1                       ok                 36.6   1219.6     40.3
review fixtures: M2-T1a                      ok                  0.6   1571.3      0.1
review fixtures: M2-T1c                      ok                 10.8   1256.2     13.2     1.00     13.2         0/0ms
review fixtures: M2-T1d                      ok                 32.7   1480.8     35.7
review fixtures: M2-T1e                      ok                 32.1   1513.3     31.0
review fixtures: M2-T2a                      ok                 23.9   1498.7     22.9     1.00     22.9         0/0ms
review fixtures: M2-T2b                      ok                 41.4   1700.5     32.1     1.00     32.1         0/0ms
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok                 76.6   1648.2     45.0     1.00     45.0         0/0ms
review fixtures: M2-T6a                      ok                 23.0   1242.8     22.2     1.00     22.2         0/0ms
review fixtures: M3-D2spike                  ok                 61.6   1544.9     40.5     1.00     40.5         0/0ms
review fixtures: M3-R2                       ok                 39.8   1337.6     23.3     1.00     23.3         0/0ms
review fixtures: M3-S1                       ok                 17.6   1240.5     20.5     1.00     20.5         0/0ms
review fixtures: M3-T11                      ok                 25.2   1356.9     20.2     1.00     20.2         0/0ms
review fixtures: M3-T12                      ok                 70.5   1468.0     22.4     1.00     22.4         0/0ms
review fixtures: M3-T13a                     ok                 43.0   1447.8     26.0     1.00     26.0         0/0ms
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.4   1108.8      0.3     none      0.3         0/0ms
review fixtures: M3-T1a                      ok                 18.6   1108.2     35.0
review fixtures: M3-T1c                      ok                 31.0   1297.5     27.4     1.00     27.4         0/0ms
review fixtures: M3-T3a                      ok                 19.9   1108.3     22.5
review fixtures: M3-T3b                      ok                 41.8   1406.5     37.8     1.00     37.8         0/0ms
review fixtures: M3-T3c                      ok                 48.6   1197.0     42.8
review fixtures: M3-T4a                      ok                107.7   1658.9     47.2     1.00     47.2         0/0ms
review fixtures: M3-T6                       ok                 36.0   1338.9     28.0     1.00     28.0         0/0ms
review fixtures: M4-F2                       ok                  0.4   1109.2      0.3
review fixtures: M4-F4                       ok                 19.5   1180.9     17.4
review fixtures: M4                          ok                  8.3   1112.1      8.1
review fixtures: M4-T15a                     ok                  7.3   1116.7      6.7
review fixtures: M4-T15b                     ok                 10.0   1118.5      8.8
review fixtures: M4-T16b                     ok                  8.1   1120.5      7.2
review fixtures: M4-T16c                     ok                 20.6   1243.1     15.7     1.00     15.7         0/0ms
review fixtures: M4-T16d                     ok                 28.5   1354.5     25.2     1.00     25.2         0/0ms
review fixtures: M4-T1a                      ok                  5.1   1123.7      4.8
review fixtures: M4-T1c                      ok                  7.8   1131.7      6.9
review fixtures: M4-T1d                      ok                 23.6   1140.5     21.9
review fixtures: M4-T1e                      ok                  9.1   1206.3      8.2     1.00      8.2         0/0ms
review fixtures: M4-T2a                      ok                 25.9   1182.4     22.5
review fixtures: M4-T2b                      ok                 40.5   1148.0     35.9
review fixtures: M4-T3a                      ok                 34.1   1391.1     24.7     1.00     24.7         0/0ms
review fixtures: M4-T3b                      ok                  7.4   1201.9      6.6     none      6.6         0/0ms
review fixtures: M4-T4a                      ok                 40.8   1474.6     35.5     1.00     35.5         0/0ms
review fixtures: M4-T4b                      ok                 51.8   1700.4     39.4     1.00     39.4         0/0ms
review fixtures: M4-T6                       ok                 16.5   1148.5     15.9
review fixtures: M4-T8e                      ok                  0.2   1149.0      0.1
review fixtures: M5-deeprow-f1               ok                 22.9   1266.1     17.0     1.00     17.0         0/0ms
review fixtures: M5-diffmemo                 ok                 16.2   1222.7     14.3     1.00     14.3         0/0ms
review fixtures: M5-F3a                      ok                 26.7   1364.5     23.7     1.00     23.7         0/0ms
review fixtures: M5-F3b-f1                   ok                  7.9   1197.9      5.5     none      5.5         0/0ms
review fixtures: M5-F3b-f3                   ok                 65.1   1331.5     48.3     1.00     48.3         0/0ms
review fixtures: M5-F3b                      ok                 65.0   1483.0     44.8     1.00     44.8         0/0ms
review fixtures: M5-F4                       ok                 40.5   1189.7     36.0
review fixtures: M5-t0warm                   ok                  6.8   1204.9      2.5     none      2.5         0/0ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok                 15.9   1222.2     15.5     1.00     15.5         0/0ms
review fixtures: M5-T1a                      ok                 22.1   1245.2     16.9     1.00     16.9         0/0ms
review fixtures: M5-T1b                      ok                  8.1   1190.7      5.1     1.00      5.1         0/0ms
review fixtures: M5-T1c                      ok                 28.6   1367.7     25.1     1.00     25.1         0/0ms
review fixtures: M5-T1d-d3                   ok                 14.9   1223.0     14.1     1.00     14.1         0/0ms
review fixtures: M5-T1d                      ok                 37.3   1277.9     21.7     1.00     21.7         0/0ms
review fixtures: M5-T1-f1                    ok                 82.5   1550.9     50.1     1.00     50.1         0/0ms
review fixtures: M5-T1-f2                    ok                 15.1   1155.9     13.4
review fixtures: M5-T2a                      ok                 35.6   1156.2     31.5
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok                 49.9   1404.6     37.8     1.00     37.8         0/0ms
review fixtures: M5-T2d                      ok                  0.2   1156.2      0.1
review fixtures: M5-T2-f1                    ok                 23.3   1266.4     19.5     1.00     19.5         0/0ms
review fixtures: M5-T7b                      ok                  0.1   1156.5      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  4.1   1206.2      4.0     none      4.0         0/0ms
build of generated code                      ok                 91.0   1700.5     88.5
conformance --profile quick                  ok                 11.0   1509.9      7.1
determinism check (extract, lean twice, cmp) ok                155.3   1700.5    169.3
near-miss quick (11 programs, all compilers) ok                  4.5   1161.2      3.7
diff --profile quick, fixtures + generated   ok                 99.2   1609.2    141.8
evidence --all                               ok                 69.4   1325.8    112.3
coverage rule (achates coverage)             ok                  2.1   1790.9      1.5
licenses of the public fixtures (achates licenses check) ok                  6.5   1790.8      4.2
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok                 62.4   1085.2     43.7     none     43.7         0/0ms
gradle daemons                               accounting            -        -    152.8
the gate's own shell                         accounting            -        -    143.1
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   1.0  cpu   1.5  factor 1.00
  at     99.5  took   2.3  cpu   1.7  factor 1.00
  at    121.8  took   3.7  cpu   1.8  factor 1.00
  at    145.6  took   2.2  cpu   1.8  factor 1.00
  at    167.8  took   4.3  cpu   1.9  factor 1.01
  at    192.2  took   5.2  cpu   1.8  factor 1.00
  at    217.5  took   5.8  cpu   1.8  factor 1.00
  at    243.4  took   3.5  cpu   1.8  factor 1.00
  at    267.0  took   3.3  cpu   1.8  factor 1.00
  at    290.3  took   4.1  cpu   1.8  factor 1.00
  at    314.5  took   3.1  cpu   1.8  factor 1.00
  at    337.7  took   3.4  cpu   1.7  factor 1.00
  at    361.1  took   2.4  cpu   1.8  factor 1.00
  at    383.6  took   2.9  cpu   1.8  factor 1.00
  at    406.6  took   2.8  cpu   1.8  factor 1.00
  at    429.4  took   3.5  cpu   1.8  factor 1.00
  at    452.9  took   2.1  cpu   1.7  factor 1.00
  at    475.1  took   3.0  cpu   1.8  factor 1.00
  at    498.2  took   3.6  cpu   1.8  factor 1.00
  at    521.8  took   4.3  cpu   1.8  factor 1.00
  at    546.2  took   2.6  cpu   1.8  factor 1.00
  at    568.8  took   2.7  cpu   1.8  factor 1.00
  at    591.6  took   2.1  cpu   1.7  factor 1.00
  at    613.7  took   2.7  cpu   1.7  factor 1.00
  at    636.5  took   2.4  cpu   1.7  factor 1.00
  at    658.9  took   2.2  cpu   1.8  factor 1.00
  at    681.2  took   2.1  cpu   1.7  factor 1.00
  at    703.4  took   1.8  cpu   1.6  factor 1.00
  at    778.5  took   1.0  cpu   1.6  factor 1.00
total FAILED, over budget wall=778.5 budget=600 limit=1800.0 C=2438.7 f=1.00 judged=2438.7 Q=4/1 S=2400.0 (wall over the budget)
```

## Completion verification

Required foreground **`make t0` PASS, exit 0**: **W9.6/180 s**, judged
**C/f10.8/240.0 CPU s**, Q **4/1**, f **1.00**; every row ok. No fixture or
method is affected since the reviewed HEAD, and the memoized Gradle test row
passed on this source tree. This verifies the records for the normal commit;
it does not rerun the gate or turn its budget-only failure green.
Full output/table: `docs/notes/m5-f3b-f3-data/round2-completion-t0.log`.
The normal commit hook enforces T0 again. The triage append patch passes
`git apply --check` against this branch's unchanged `docs/runs/M5.md`.
