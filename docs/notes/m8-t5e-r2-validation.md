# M8-T5e: round-2 validation

Builder-trusted, 2026-10-26, branch `M8-T5e`, repairing reviewer round 1
at `25de193f2`. Implementation and inspected Lean APIs:
`docs/notes/m8-t5e.md`, "Repair after reviewer round 1".

No fixture changed. The four schema byte strings and fingerprint entries
are identical to those at the rejected head (compared as exact source
blocks). The reviewer fixtures' six attack modules are refused by their
`achates_theorem` commands; `Controls.lean` builds. Module tests additionally
pin exact types for context-sensitive outer and inner binders, reject a
reference to the first member of the model's own mutual block (review O2),
and accept an independent model's mutual implementation.

## Checks before the gate

Each command ran in the foreground with output below `build/`.

| Command | Result | Wall seconds |
|---|---|---:|
| `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` | exit 0 | 2.8 |
| `env -C lean lake build AchatesProof` | exit 0, 63 jobs | 0.8 |
| `tests/fixtures/review/M8-T5e/run.sh` | exit 0, all attacks refused and controls pass | 3.7 |
| `make proofs` | exit 0; 1,297 declarations audited, 768 standard, 21 native dependencies separately | 25.0 |
| `bash scripts/check-proof-statements.sh` | exit 0 on checkout | 0.0 |

The audit admits only the existing standard and separately listed native
axioms. The unit tests have no new forbidden declaration or admitted proof.

## Three-prover snapshot

Reconstructed under `build/m8-t5e-r2-snapshot`, inside this worktree;
no worktree or branch created. Sources, resolved before extraction:

- `main`: `38b38fd0c9781f3e6acd2bc11df0f209e07de056`
- `M8-T3a`: `9d034924e2aa27c42c7060fa11442cb1ad0b16d6`
- `M8-T3b`: `132a3b71ee58fefa2b816ed46a0d8db642d8441d`
- `M8-T3c`: `c8f261e6e0f015c04062986ab9e5f57be85f9889`
- `M8-T5`: `e3c97d33cca6d214cc39c427b0360da5c463a552`

Reproduction: extract `git archive <main ref> lean scripts docs/promise
Makefile` into that directory, then overlay `git archive <prover ref>
lean/ProofRegression` for each prover above. Replace `lean/AchatesProof/`
with this worktree's directory and copy `lean/.lake` as a build cache.
Write `git show <M8-T5 ref>:docs/promise/proof-templates.md` to the
snapshot's corresponding path. Run the commands below from the snapshot
(the Lake commands from its `lean/`). Enumerate the library and suite
modules as `scripts/proofs.sh` does for the axiom listing.

| Command | Result | Wall seconds |
|---|---|---:|
| `lake build AchatesProof ProofRegression` | exit 0 | 8.5 |
| `bash scripts/check-proof-statements.sh --doc docs/promise/proof-templates.md` | exit 0, 12 statements and 12 witnesses | 3.8 |
| `lake env lean --run ../scripts/print_axioms.lean <all library and suite modules>` | exit 0 | 26.3 |
| `bash scripts/audit-axioms.sh build/m8-t5e-r2/axioms.log` | exit 0; 1,506 declarations, 945 standard, 24 native separately | < 0.1 |

**No refusal on M8-T3a, M8-T3b or M8-T3c.** No prover session is opened.

## Gate

**Accepted over budget only; no rerun.** Run on this container's existing allocation: affinity `8,10`,
`cpu.max = 200000 100000` (two cores), rather than the plan's nominal lane
T (`0,2,4,6`). No affinity, quota, budget, share, limit or probe setting
was changed. No other test command ran beside this gate in this session.
The command is `make gate > build/m8-t5e-r2-gate.log 2>&1`, in a foreground
Python `subprocess.run` wrapper that records start/end UTC, load, allocation
and exit code in `build/m8-t5e-r2-gate.json`.

The builder's gate record belongs in its STATUS line under the plan's
run-record rule. This note supplies the complete table and evidence for
the operator/triage hand-off to `docs/runs/M8.md`.

Started **2026-10-26T09:40:34.560759+00:00**, finished **2026-10-26T10:08:38.326742+00:00**, make exit **2**.
All **170 step rows ok**, **146 review sets**, **65 memoized rows**;
no set over its cap, no cancellation and no wall-clock limit stop.
All 44 Gradle Test tasks were accounted for: **42 executed, two no-source**.
`proofs`, `review fixtures: M8-T1b` and `review fixtures: M8-T5e` passed.
No M6-flake3 occurrence. The only failure is the budget total, so this counts
under the session's CLAUDE.md / AGENTS.md rule and is not rerun.

Wall **1682.3 s**, CPU **3286.1 s**, lowest probe factor **1.00**, judged
CPU **3286.1 s** against the unchanged share **1200.0 s**; wall limit
**1800.0 s**. Probe readings range from **1.00 to 1.09**. Allocation and
budget were read by the gate as `Q=2/1`, budget 600 s. Host load before:
`1.03 0.69 1.17 1/1161 1800`; after: `3.90 4.74 4.67 1/1164 446199`. Observed one-minute load during
the run reached **7.21**, while compiler/test processes continued to finish.
The two-core allocation differs from the plan's nominal lane T; it was
recorded rather than changed.

Complete step table, accounting, probe readings and deciding total:

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  1.6   1798.0      1.6
achates fixtures lint                        ok                  0.5   1796.4      0.5
achates fixtures build                       ok                  2.1   1795.9      2.1
achates fixtures list                        ok                  1.0   1793.7      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.2   1792.6      0.0
mutation runner self-test                    ok                 55.1   1792.3     44.4
deep verdict judge self-test                 ok                  1.1   1737.2      1.0
make check-promise                           ok                  0.0   1736.0      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1798.5      0.0
gradle build                                 ok               1107.5   1796.4      3.0
golden IR and Lean of the fixtures           ok                  2.4    146.6      2.4
JDK/Kotlin model closure (49 roots)          ok                  2.3    143.9      2.2
make check-roles                             ok                  0.2    158.3      0.1
proofs                                       ok                  0.2    483.2      0.1
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
review fixtures: C1-N1                       ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok (memoized)       0.0        -        -
review fixtures: C1-S5-f1                    ok                 19.2    330.0     18.6     1.06     17.5       14/10ms
review fixtures: M0-T3b                      ok                  2.3    153.7      1.7     1.06      1.6         1/0ms
review fixtures: M0-T4                       ok                  4.0    157.8      4.1     1.06      3.9         1/0ms
review fixtures: M0-T5                       ok                 10.0    439.5      9.2     1.00      9.1       15/16ms
review fixtures: M0-T6                       ok                 10.7    490.7     10.4     none     10.4         4/3ms
review fixtures: M1-S1                       ok                 14.1    430.3     14.0     none     14.0       15/12ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.1    512.1      0.1
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok                  6.4    318.5      5.9     none      5.9         3/2ms
review fixtures: M1-T6                       ok                 20.4    607.8     17.5     1.07     16.3       34/25ms
review fixtures: M2-S1                       ok                 18.9    458.5     21.2
review fixtures: M2-T1a                      ok                  0.4    688.8      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.1    592.8      0.1
review fixtures: M2-T1e                      ok                  0.2    597.6      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok                  8.8    327.5      7.9     1.06      7.4        10/7ms
review fixtures: M2-T3b                      ok                 24.6    688.1     20.0     1.03     19.3       14/13ms
review fixtures: M2-T6a                      ok                 15.6    293.3     16.4     1.05     15.6       31/25ms
review fixtures: M3-D2spike                  ok                 22.9    391.4     22.6     1.06     21.2       21/15ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                 12.0    170.4     10.3     none     10.3       18/13ms
review fixtures: M3-T11                      ok                 18.5    222.2     10.1     1.08      9.3       42/29ms
review fixtures: M3-T12                      ok                 23.5    565.5     10.4     1.06      9.8       15/14ms
review fixtures: M3-T13a                     ok                 55.4    663.3     29.3     1.06     27.7      129/91ms
review fixtures: M3-T16b                     ok                 18.0    251.4     12.4     1.05     11.8       37/25ms
review fixtures: M3-T18                      ok                  0.2    137.8      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                  0.1    137.5      0.1
review fixtures: M3-T1c                      ok                 12.6    170.1     13.6     none     13.6       18/13ms
review fixtures: M3-T3a                      ok                  0.1    137.6      0.1
review fixtures: M3-T3b                      ok                 38.7    557.1     33.8     1.06     31.6       38/32ms
review fixtures: M3-T3c                      ok                 24.5    416.0     23.2
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok                 25.2    392.2     22.5     1.03     21.9       25/17ms
review fixtures: M4-F2                       ok                  0.3    138.0      0.3
review fixtures: M4-F4                       ok                 10.5    190.7     10.1
review fixtures: M4                          ok                  0.2    138.0      0.1
review fixtures: M4-T15a                     ok                  0.1    138.3      0.1
review fixtures: M4-T15b                     ok                  0.1    138.3      0.1
review fixtures: M4-T16b                     ok                  0.1    138.6      0.1
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.1    138.6      0.1
review fixtures: M4-T1c                      ok                  0.1    138.8      0.1
review fixtures: M4-T1d                      ok                  0.1    139.0      0.1
review fixtures: M4-T1e                      ok                  4.5    151.2      4.3     none      4.3         4/3ms
review fixtures: M4-T2a                      ok                  0.4    139.3      0.4
review fixtures: M4-T2b                      ok                  0.1    139.3      0.1
review fixtures: M4-T3a                      ok                 16.1    296.6     13.1     1.05     12.5       28/23ms
review fixtures: M4-T3b                      ok                  3.4    147.5      3.2     none      3.2         5/6ms
review fixtures: M4-T4a                      ok                 17.1    310.5     17.2     1.05     16.3        17/9ms
review fixtures: M4-T4b                      ok                 24.1    482.7     22.7     1.06     21.4        16/9ms
review fixtures: M4-T6                       ok                  0.1    139.5      0.1
review fixtures: M4-T8e                      ok                  0.1    139.6      0.1
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok                 15.2    312.0     13.2     1.05     12.5        16/8ms
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                  1.3    141.6      1.3
review fixtures: M5-t0warm                   ok                  3.2    150.7      1.3     none      1.3         3/3ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok                  9.2    179.8      8.3     1.06      7.8        10/9ms
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok                 13.4    277.5     12.7     none     12.7        11/8ms
review fixtures: M5-T1d-d3                   ok                  9.6    180.0      9.0     1.06      8.4        10/9ms
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  0.1    139.8      0.1
review fixtures: M5-T2a                      ok                  0.1    139.8      0.1
review fixtures: M5-T2b                      ok                  6.4    157.4      5.6     1.06      5.3         2/1ms
review fixtures: M5-T2c                      ok                 29.4    541.7     26.3     1.06     24.8       39/31ms
review fixtures: M5-T2d                      ok                  0.1    140.1      0.1
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok                  0.0    140.1      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  2.0    143.9      2.0     none      2.0         2/0ms
review fixtures: M6-F1b                      ok (memoized)       0.0        -        -
review fixtures: M6-F1                       ok (memoized)       0.0        -        -
review fixtures: M6-F2                       ok (memoized)       0.0        -        -
review fixtures: M6-F4                       ok (memoized)       0.0        -        -
review fixtures: M6-F5                       ok (memoized)       0.0        -        -
review fixtures: M6-F6b                      ok (memoized)       0.0        -        -
review fixtures: M6-F6                       ok (memoized)       0.0        -        -
review fixtures: M6-F7                       ok (memoized)       0.0        -        -
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake6                   ok (memoized)       0.0        -        -
review fixtures: M6-flake7                   ok (memoized)       0.0        -        -
review fixtures: M6-flake8                   ok                 19.8    350.0     18.7     1.06     17.5       20/16ms
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok (memoized)       0.0        -        -
review fixtures: M6-G4-r                     ok (memoized)       0.0        -        -
review fixtures: M6-G4                       ok (memoized)       0.0        -        -
review fixtures: M6-G5                       ok (memoized)       0.0        -        -
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-p7                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1                    ok (memoized)       0.0        -        -
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-S1-f2                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f4                    ok                 21.6    587.3     12.0     1.08     11.0       18/13ms
review fixtures: M6-T1a                      ok                  0.1    140.3      0.1
review fixtures: M6-T1b                      ok (memoized)       0.0        -        -
review fixtures: M6-T1c                      ok (memoized)       0.0        -        -
review fixtures: M6-T1d                      ok                 29.4    459.9     24.2     1.00     24.1       52/43ms
review fixtures: M6-T1e                      ok                  8.6    188.6      8.4     none      8.4         8/4ms
review fixtures: M6-T2a                      ok                 27.4    518.2     25.4     1.04     24.2       32/24ms
review fixtures: M6-T2b                      ok                 12.5    264.0     11.4     1.03     11.1        11/9ms
review fixtures: M6-T2c                      ok                 16.9    344.7     16.3     none     16.3       16/12ms
review fixtures: M6-T2d-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T2d                      ok (memoized)       0.0        -        -
review fixtures: M6-T2f                      ok                 19.9    412.1     18.7     1.04     17.9        19/9ms
review fixtures: M6-T2g                      ok                 14.7    203.6     10.3     1.09      9.4       28/16ms
review fixtures: M6-T2h                      ok (memoized)       0.0        -        -
review fixtures: M6-T3a                      ok                 14.6    280.2     14.2     none     14.2       15/11ms
review fixtures: M6-T3b                      ok (memoized)       0.0        -        -
review fixtures: M6-T4a                      ok (memoized)       0.0        -        -
review fixtures: M6-T4b-f1                   ok                 17.3    366.8     16.6     1.03     16.1        15/8ms
review fixtures: M6-T4b                      ok                 35.3    592.6     33.6     1.06     31.7       32/29ms
review fixtures: M6-T4c                      ok                 14.9    265.5     13.2     1.03     12.7        11/9ms
review fixtures: M6-T4e                      ok                 17.0    429.3     15.5     none     15.5       22/14ms
review fixtures: M6-T5                       ok (memoized)       0.0        -        -
review fixtures: M6-T6-act                   ok                 18.0    368.2     16.9     1.03     16.4       18/10ms
review fixtures: M6-T6                       ok                 28.6    511.9     27.3     1.04     26.0       27/21ms
review fixtures: M7-T1b                      ok (memoized)       0.0        -        -
review fixtures: M7-T8                       ok (memoized)       0.0        -        -
review fixtures: M8-F1                       ok                  0.0    140.6      0.0     none      0.0         0/0ms
review fixtures: M8-T1b                      ok                 10.7    233.1      6.2     none      6.2        17/8ms
review fixtures: M8-T5e                      ok                  4.3    349.2      3.5     1.06      3.3         5/4ms
build of generated code                      ok                964.3   1635.2   1027.1
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  4.0    597.1      3.7
determinism check (extract, lean twice, cmp) ok                 19.9    479.9     18.4
near-miss quick (11 programs, all compilers) ok                  0.7    141.4      0.7
diff --profile quick, fixtures + generated   ok                 72.9    670.7     93.5
evidence --all                               ok                 59.5    250.3     75.8
coverage rule (achates coverage)             ok                  3.0   1792.6      0.9
licenses of the public fixtures (achates licenses check) ok                  7.7   1792.6      2.3
review fixtures: M1-T4b                      ok                 14.1    133.1     14.7     none     14.7         6/7ms
review fixtures: M3-T2                       ok                  5.0    133.5      4.2     none      4.2         6/7ms
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -      7.3
the gate's own shell                         accounting            -        -   1193.7
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=200000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.6  cpu   0.8  factor 1.01
  at   1111.2  took   1.6  cpu   0.9  factor 1.09
  at   1132.9  took   1.2  cpu   0.8  factor 1.03
  at   1154.1  took   1.3  cpu   0.8  factor 1.06
  at   1175.5  took   1.6  cpu   0.9  factor 1.06
  at   1197.1  took   1.5  cpu   0.9  factor 1.07
  at   1218.7  took   1.2  cpu   0.9  factor 1.08
  at   1240.0  took   1.2  cpu   0.8  factor 1.06
  at   1261.3  took   1.4  cpu   0.9  factor 1.06
  at   1282.7  took   1.4  cpu   0.9  factor 1.06
  at   1304.2  took   1.2  cpu   0.8  factor 1.04
  at   1325.4  took   1.1  cpu   0.8  factor 1.06
  at   1346.6  took   1.5  cpu   0.9  factor 1.07
  at   1368.2  took   1.2  cpu   0.8  factor 1.00
  at   1389.4  took   1.3  cpu   0.8  factor 1.04
  at   1410.7  took   1.1  cpu   0.9  factor 1.06
  at   1431.9  took   1.2  cpu   0.8  factor 1.03
  at   1453.2  took   1.2  cpu   0.9  factor 1.06
  at   1474.4  took   1.4  cpu   0.9  factor 1.06
  at   1495.9  took   1.2  cpu   0.8  factor 1.05
  at   1517.2  took   1.1  cpu   0.8  factor 1.05
  at   1538.3  took   1.2  cpu   0.8  factor 1.03
  at   1559.6  took   1.5  cpu   0.8  factor 1.05
  at   1581.1  took   1.7  cpu   0.9  factor 1.08
  at   1602.9  took   1.7  cpu   0.9  factor 1.09
  at   1624.6  took   1.3  cpu   0.9  factor 1.06
  at   1646.0  took   1.2  cpu   0.9  factor 1.06
  at   1682.3  took   0.6  cpu   0.8  factor 1.00
total FAILED, over budget wall=1682.3 budget=600 limit=1800.0 C=3286.1 f=1.00 judged=3286.1 Q=2/1 S=1200.0 (wall over the budget)
```

## Final commit checks

After the STATUS and review edits, root Gradle warm-up passed, then explicit
`make t0 > build/m8-t5e-r2-t0.log 2>&1` passed: wall **6.4 s**, judged CPU
**7.6 s** against share **120.0 s**. The commit hook runs its own `make t0`.
No fixture path changed, and `git diff --check` passes.

## Raw evidence retained under build/

These logs are not committed. Reproduce them with the commands above;
the gate is not rerun merely to reproduce a budget-only failure in this
session. The snapshot driver follows the archive/copy steps above and
runs its four commands with `subprocess.run`, recording wall time and exit.

| File | Bytes | SHA-256 |
|---|---:|---|
| `build/m8-t5e-r2-acceptance.log` | 136 | `eee8cd6706dd9ce7ec6b185c85e3a740ac70511be24d8603cee245878511e5c9` |
| `build/m8-t5e-r2-library.log` | 33320 | `6831776b4cc4cc0a63f891985bef811b3515935ed32b9be5a7e28df99013991a` |
| `build/m8-t5e-r2-review.log` | 18 | `024525d5c5453988e0d9f477f167d8638b9e2bcf4bcd4dfcb3e3db41ad98272d` |
| `build/m8-t5e-r2-proofs.log` | 35704 | `90f543f1127bb1b2f59918b1442cf6d73e0587dc1e91f3fe8e0943f99a3d9ae2` |
| `build/m8-t5e-r2-statements.log` | 96 | `4fbe061560ad7af33ed90d32c7213979f69d3962097345b70454b8f6a8dec4fa` |
| `build/m8-t5e-r2-snapshot.py` | 2004 | `e061a5ca166aa721adc269b9bfa79ede227a20c9a8f6f8738f9e4e5db4834e3f` |
| `build/m8-t5e-r2-snapshot.log` | 553 | `f31b23476b604826217335bfde1ab052bce19c25b4309f8e05132aa78b84d226` |
| `build/m8-t5e-r2-snapshot/build/m8-t5e-r2/refs.json` | 280 | `92056c61e53ea20f3715254055c5f4480a070edb1ad25647aa2fbf3486c6e921` |
| `build/m8-t5e-r2-snapshot/build/m8-t5e-r2/build.log` | 36785 | `240f9f104fdda71008e95dcad119a97cc0a38df4ba1048e4e3a3a793c3519d02` |
| `build/m8-t5e-r2-snapshot/build/m8-t5e-r2/statements.log` | 81 | `30189466b2990240bac3e77de04a66a6d77c6be6b10a5ba94ba79e7a60be7290` |
| `build/m8-t5e-r2-snapshot/build/m8-t5e-r2/axioms.log` | 104075 | `23922208ade4aefe4959717232965b1bd423888879f8a59563db1186174a3a95` |
| `build/m8-t5e-r2-snapshot/build/m8-t5e-r2/audit.log` | 2662 | `7082d7945e2689c4c4ee5d55521d99b424273f3030a604902f6d97e269b3102a` |
| `build/m8-t5e-r2-gate.log` | 1670507 | `1cb784492ff1214d422cf7fcedebe44314eac4632ea74979f3b25741c035de15` |
| `build/m8-t5e-r2-gate.json` | 362 | `08235ae1c1cf65e55892767bc4d1d3975b0ac015de276cfa546470d43ae12b5e` |
| `build/m8-t5e-r2-final-warmup.log` | 0 | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `build/m8-t5e-r2-t0.log` | 2168 | `6f6294fef7f2399c1d4a7fbd969736970ac826772187c9168cfec2b094ff8437` |
