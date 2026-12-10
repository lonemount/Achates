# M6-T5, review round 2: the repair of F1 and F2 and its gate (2026-10-18)

Round 1 (`docs/reviews/M6-T5.md`, reviewer, on `9c05b4df`) rejected the catalog with two findings, each a failing check of the
reviewer's set `tests/fixtures/review/M6-T5` (5 FAIL of 770 in `tools/catalog5.py`). This note records the repair and the gate.
No fixture was edited. No trusted source, golden, promise file or `assumes` word changed.

## What changed (on top of `6cbad37a`)

- **F1, `docs/notes/kotlin-intrinsics.md`.** The row `checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V` now records M6-T1a's
  text's outcome (KI3): class cell "adopted by M6-T1a's text (`check.nonnull`, L29's M6 row; M6-T1c lifts it; `UNKNOWN_EXTERNAL`
  on `main` until then)", standing-condition cell "1 (class); 2 (resolution, behaviour)". Section 2 defines the kind and quotes
  L29's M6 row from branch `M6-T1a`; its count sentence reads 3 modeled, 0 additional no-ops, 41 rejected, 1 task 2's, plus the
  adopted row. Section 5 records that the text decided the proposal. Section 8's count follows. Section 9 is new (the round).
- **F2, section 4.** The false sentence about 1.3.60/1.3.72 is replaced by what the class files say, read again by hand with
  `javap -c -p` on the jars under `build/m6-t5-review/history` (the reviewer's downloads; SHA256 in `history-sources.tsv`): in
  1.3.60 and 1.3.72 `checkNotNullParameter` and `checkNotNullExpressionValue` each allocate `java/lang/NullPointerException`,
  `checkNotNull(Object)` calls `throwJavaNpe()`, and only the legacy names `checkExpressionValueIsNotNull` and
  `checkParameterIsNotNull` keep `IllegalStateException` and `IllegalArgumentException` (the latter through
  `throwParameterIsNullException`). The "Needs a human" entry in `STATUS.md` cites this.
- **`docs/notes/kotlin-intrinsics/check.py`** expects the adopted row's two cells and prints `text-adopted=1 ... rejected=41`;
  `acceptance.txt` is its output on the pinned jar:

```text
class_method_count=46 catalog_rows=46 exact_descriptors=PASS filled_columns=PASS
classifications: modeled=3 text-adopted=1 no-op-under-assumptions-only=0 rejected=41 KU1-task2=1; census and oldest-release columns=PASS
```

## The reviewer's set, run alone (not the gate)

`tests/fixtures/review/M6-T5/run.sh .` after the repair: `catalog5.py` 773 checks ok (0 FAIL), `calls5.py` 96 ok (47 records:
3 `check.nonnull`, 44 refused with the exact callee id; the adopted row still `UNKNOWN_EXTERNAL` on this tree, as the pin allows
until M6-T1c), `Intrinsics.javap.txt` byte for byte, 15 plants caught, `history5.py` against `expected/history5.txt` byte for byte
(the jars were present under `build/m6-t5-review/history`, so check 5 ran here; the gate skips it). "M6-T5 review: all ok".

## The gate

One foreground `make gate` on the repaired tree, log `build/gate-logs/m6-t5-r2.txt` (git-ignored). Lane: cpuset `0,2,4,6`,
`cpu.max=400000 100000` (four cores), `memory.max=10737418240`, nproc 4; 1-minute load 0.17 at the start; 23:35:54 to 23:40:00 UTC.
**total ok**: wall 245.9 s against budget 600 and limit 1,800; C 550.0 CPU s, f 1.00, judged 550.0 against S 2,400 (Q 4/1). 113
check rows ok (62 ran, 51 memoized), 90 review sets (M6-T5's set ran: ok, 2.6 s wall, 2.1 CPU s), 2 accounting rows. No row
failed, no set over its cap, nothing cancelled or ended by the limit. Probe readings: quiet CPU 0.8; factors 1.00 to 1.13.

The table, verbatim:

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.5        -        -
install the achates command                  ok                  0.1   1797.4      0.1
achates fixtures lint                        ok                  0.2   1796.3      0.3
achates fixtures build                       ok                  0.7   1796.0      1.7
achates fixtures list                        ok                  0.3   1795.3      0.5
no forbidden keyword in AchatesExec          ok                  0.0   1794.9      0.0
mutation runner self-test                    ok                 17.4   1794.9     45.4
deep verdict judge self-test                 ok                  0.3   1777.4      1.0
make check-promise                           ok                  0.0   1777.1      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.8      0.0
gradle build                                 ok (memoized)       0.0        -        -
golden IR and Lean of the fixtures           ok                  3.0   1630.1      2.1
JDK model closure (35 roots)                 ok                  1.8   1623.1      0.9
make check-roles                             ok                  0.3   1643.9      0.2
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok (memoized)       0.0        -        -
review fixtures: C1-S5-f1                    ok                 28.8   1683.1     19.0     1.10     17.1       85/37ms
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok                 12.1   1717.5     10.5     1.07      9.7         1/0ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.3   1717.9      0.2
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok                 14.4   1658.6     16.6
review fixtures: M2-T1a                      ok                  0.2   1718.2      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.3   1718.0      0.2
review fixtures: M2-T1e                      ok                  0.1   1718.2      0.0
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok                 15.6   1674.5     11.1     1.10     10.0       43/19ms
review fixtures: M3-D2spike                  ok                 30.2   1690.2     20.3     1.10     18.4       89/37ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                  7.2   1658.8      9.4     1.05      9.0        12/3ms
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok                 42.8   1717.5     12.4     1.07     11.5       54/21ms
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok                  0.1   1618.2      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                  0.2   1617.9      0.0
review fixtures: M3-T1c                      ok                 15.2   1643.3     14.1     1.13     12.4       64/29ms
review fixtures: M3-T3a                      ok                  0.2   1618.1      0.2
review fixtures: M3-T3b                      ok                 22.0   1705.3     19.3     1.11     17.3        16/5ms
review fixtures: M3-T3c                      ok                 59.9   1623.8     22.8
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok                 19.2   1651.4     14.8     1.13     13.0       67/30ms
review fixtures: M4-F2                       ok                  0.2   1618.6      0.1
review fixtures: M4-F4                       ok                 11.9   1618.6      7.5
review fixtures: M4                          ok                  0.3   1618.6      0.1
review fixtures: M4-T15a                     ok                  0.0   1618.8      0.0
review fixtures: M4-T15b                     ok                  0.0   1618.8      0.0
review fixtures: M4-T16b                     ok                  0.0   1618.9      0.0
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.1   1619.1      0.1
review fixtures: M4-T1c                      ok                  0.2   1619.1      0.2
review fixtures: M4-T1d                      ok                  0.2   1619.1      0.2
review fixtures: M4-T1e                      ok (memoized)       0.0        -        -
review fixtures: M4-T2a                      ok                  1.0   1621.0      0.8
review fixtures: M4-T2b                      ok                  0.1   1619.3      0.1
review fixtures: M4-T3a                      ok                 16.4   1659.8     12.6     1.05     12.0       29/12ms
review fixtures: M4-T3b                      ok (memoized)       0.0        -        -
review fixtures: M4-T4a                      ok (memoized)       0.0        -        -
review fixtures: M4-T4b                      ok (memoized)       0.0        -        -
review fixtures: M4-T6                       ok                  0.1   1619.5      0.0
review fixtures: M4-T8e                      ok                  0.2   1619.6      0.1
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok                 15.8   1654.1     11.8     1.05     11.2       45/19ms
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                  3.9   1627.9      2.2
review fixtures: M5-t0warm                   ok                  7.8   1638.2      1.4     1.13      1.2       33/14ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok (memoized)       0.0        -        -
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok (memoized)       0.0        -        -
review fixtures: M5-T1d-d3                   ok                 12.0   1632.0      7.0     1.13      6.2       39/20ms
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  0.3   1619.6      0.2
review fixtures: M5-T2a                      ok                  0.1   1619.8      0.1
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2c                      ok (memoized)       0.0        -        -
review fixtures: M5-T2d                      ok                  0.2   1619.8      0.2
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok (memoized)       0.0        -        -
review fixtures: M5-T8-f1                    ok                  3.7   1627.0      2.1     none      2.1        12/5ms
review fixtures: M6-T5                       ok                  2.6   1715.0      2.1     none      2.1         0/0ms
build of generated code                      ok                 28.2   1718.2     37.4
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  2.9   1718.2      3.7
determinism check (extract, lean twice, cmp) ok                 22.0   1712.4     16.0
near-miss quick (11 programs, all compilers) ok                  0.3   1620.0      0.5
diff --profile quick, fixtures + generated   ok                 31.2   1689.8     59.9
evidence --all                               ok                 23.6   1643.5     47.5
coverage rule (achates coverage)             ok                  0.7   1794.9      0.7
licenses of the public fixtures (achates licenses check) ok                  2.2   1794.9      2.2
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -     20.6
the gate's own shell                         accounting            -        -     86.2
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at     81.7  took   0.9  cpu   0.9  factor 1.07
  at    102.7  took   1.4  cpu   0.9  factor 1.11
  at    124.2  took   1.7  cpu   0.9  factor 1.10
  at    146.0  took   1.0  cpu   0.8  factor 1.05
  at    167.0  took   2.3  cpu   0.9  factor 1.13
  at    189.3  took   7.8  cpu   0.8  factor 1.03
  at    217.2  took   4.7  cpu   0.8  factor 1.01
total ok wall=245.9 budget=600 limit=1800.0 C=550.0 f=1.00 judged=550.0 Q=4/1 S=2400.0
```
