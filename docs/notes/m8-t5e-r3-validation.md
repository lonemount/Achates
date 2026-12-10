# M8-T5e: round-3 validation

Builder-trusted, 2026-10-26, branch `M8-T5e`, repairing reviewer round 2
at `8896f77a2` (reviewed implementation `989082c1a`). Implementation and
inspected Lean APIs: `docs/notes/m8-t5e.md`, "Repair after reviewer round 2".

Extra reach roots now belong to the model's own implementation module.
The package's separate `Types` and `Consts` remain available to holes and
witnesses. The mutual implementation remains forbidden, as do all model
names and their descendants. Schema bytes and fingerprints are unchanged.
No fixture changed.

The unchanged reviewer set passes: `Controls` and `F4Objects` build, and
all six F1–F3 attack modules are refused inside their attack commands.
Library tests additionally prove exception freedom of an object setter
and correctness of a getter over a separate generated type, with object
witness inputs, and pin `_root_` binder refusals for exnFree and loopInv.

## Checks before the gate

Commands ran in the foreground, with raw logs under `build/m8-t5e-r3/`.

| Command | Result | Wall seconds |
|---|---|---:|
| `env -C lean lake build AchatesProof` | exit 0, module tests pass | 0.8 |
| `tests/fixtures/review/M8-T5e/run.sh` | exit 0, all controls and attack refusals pass | 4.4 |
| `make proofs` | exit 0; 1,318 declarations audited, 770 standard, 21 native dependencies separately | 24.6 |
| `bash scripts/check-proof-statements.sh` | exit 0 on checkout | < 0.1 |
| `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` | exit 0 | 2.8 |

The first library build caught an extra `rfl` after `simp only` had already
proved the new getter case. Removing that redundant tactic made the build
pass; no production rule or expected diagnostic was changed to satisfy it.

## Three-prover snapshot

Reconstructed under `build/m8-t5e-r3-snapshot`, inside this worktree;
no worktree or branch created. Source commits:

- `main`: `38b38fd0c9781f3e6acd2bc11df0f209e07de056`
- `M8-T3a`: `9d034924e2aa27c42c7060fa11442cb1ad0b16d6`
- `M8-T3b`: `132a3b71ee58fefa2b816ed46a0d8db642d8441d`
- `M8-T3c`: `c8f261e6e0f015c04062986ab9e5f57be85f9889`
- `M8-T5`: `e3c97d33cca6d214cc39c427b0360da5c463a552`

Reproduction: extract `git archive <main ref> lean scripts docs/promise
Makefile` there, then overlay each prover's `git archive <ref>
lean/ProofRegression`. Replace `lean/AchatesProof/` with this worktree's
library, copy `lean/.lake` as a build cache, and write the M8-T5 commit's
`docs/promise/proof-templates.md` to that path in the snapshot. Run the
commands below there (Lake commands from its `lean/`). Enumerate the
library and suite modules as `scripts/proofs.sh` does for the audit.

| Command | Result | Wall seconds |
|---|---|---:|
| `lake build AchatesProof ProofRegression` | exit 0 | 8.7 |
| `bash scripts/check-proof-statements.sh --doc docs/promise/proof-templates.md` | exit 0, 12 statements and 12 witnesses | 3.9 |
| `lake env lean --run ../scripts/print_axioms.lean <all library and suite modules>` | exit 0 | 27.0 |
| `bash scripts/audit-axioms.sh <snapshot-axioms.log>` | exit 0; 1,527 declarations, 947 standard, 24 native dependencies separately | < 0.1 |

**No refusal on M8-T3a, M8-T3b or M8-T3c.** No prover session is opened.

## Gate

The command is `make gate`, run in the foreground with output in
`build/m8-t5e-r3/gate.log`. A synchronous Python `subprocess.run` wrapper
records start/end UTC, load, allocation and exit code in the adjacent
`gate.json`. The existing allocation is affinity `8,10`, `cpu.max =
200000 100000` (two cores), differing from the plan's nominal lane T.
No affinity, quota, budget, share, limit or probe setting was changed,
and no other test command ran beside the gate in this session.

The builder's STATUS line and this note supply the complete accounting
for the operator/triage hand-off to `docs/runs/M8.md`; that path is outside
the builder-trusted allowlist.


**Accepted over budget only; no rerun.** Started
**2026-10-26T10:33:45.000591+00:00**, finished
**2026-10-26T11:00:19.873317+00:00**, make exit **2**.
All **170 step rows ok**, **146 reviewer sets**, **65 memoized rows**;
no set over its cap, no cancellation and no wall-clock limit stop.
All **42 applicable Gradle Test tasks executed**, two others no-source.
`proofs`, `review fixtures: M8-T1b` and `review fixtures: M8-T5e` pass.
No M6-flake3 occurrence.

The only failure is the total budget, which counts under CLAUDE.md /
AGENTS.md and is not rerun. Gate wall **1593.2 s**, CPU **3087.0 s**,
judged CPU **3071.6 s** against share **1200.0 s**; wall limit **1800.0 s**.
The table reports lowest probe factor **1.00**; recorded readings range
from **1.00 to 1.08**. Wrapper wall is 1594.9 s including outer setup.
Before load: `3.77 1.46 1.61 1/1185 1636`; after load:
`3.35 4.38 4.51 1/1175 433024`. Saved intermediate load samples are in
`build/m8-t5e-r3/load-samples.txt`; observed one-minute readings during
monitoring reached 7.26 while workers continued to complete.

Complete step table, accounting, probe readings and deciding total:

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  1.6   1798.0      1.7
achates fixtures lint                        ok                  0.5   1796.3      0.5
achates fixtures build                       ok                  2.2   1795.8      2.1
achates fixtures list                        ok                  1.1   1793.5      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.1   1792.3      0.0
mutation runner self-test                    ok                 56.8   1792.1     44.6
deep verdict judge self-test                 ok                  1.1   1735.2      0.9
make check-promise                           ok                  0.0   1734.0      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1798.4      0.0
gradle build                                 ok               1090.6   1796.3      3.1
golden IR and Lean of the fixtures           ok                  2.4    244.2      2.4
JDK/Kotlin model closure (49 roots)          ok                  2.3    233.6      2.2
make check-roles                             ok                  0.2    291.6      0.1
proofs                                       ok                  0.2    632.3      0.1
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
review fixtures: C1-N1                       ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok (memoized)       0.0        -        -
review fixtures: C1-S5-f1                    ok                 19.1    432.9     18.6     1.06     17.4        18/9ms
review fixtures: M0-T3b                      ok                  1.9    254.9      1.7     none      1.7         2/0ms
review fixtures: M0-T4                       ok                  4.3    279.6      4.2     none      4.2         2/0ms
review fixtures: M0-T5                       ok                 10.0    625.1      9.1     none      9.1       17/10ms
review fixtures: M0-T6                       ok                 11.7    636.9     10.5     1.05      9.9        12/6ms
review fixtures: M1-S1                       ok                 16.3    614.9     14.2     1.06     13.3       31/19ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.1    637.2      0.1
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok                  6.3    536.8      5.9     none      5.9         4/1ms
review fixtures: M1-T6                       ok                 20.8    705.3     17.4     1.08     16.1       29/19ms
review fixtures: M2-S1                       ok                 16.4    385.8     18.3
review fixtures: M2-T1a                      ok                  0.1    705.5      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.2    684.2      0.1
review fixtures: M2-T1e                      ok                  0.1    698.8      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok                  8.9    550.1      7.9     1.06      7.4         6/3ms
review fixtures: M2-T3b                      ok                 17.7    716.7     19.5     1.06     18.3       20/14ms
review fixtures: M2-T6a                      ok                 15.9    333.2     16.4     1.06     15.3       23/13ms
review fixtures: M3-D2spike                  ok                 23.1    463.4     22.7     1.06     21.4        14/9ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                  9.3    289.1     10.1     1.02      9.8         9/3ms
review fixtures: M3-T11                      ok                 10.9    396.2      9.8     1.02      9.6       14/10ms
review fixtures: M3-T12                      ok                 23.7    478.1     10.4     1.06      9.8         6/3ms
review fixtures: M3-T13a                     ok                 51.3    683.8     29.4     1.07     27.5      105/68ms
review fixtures: M3-T16b                     ok                 13.1    399.1     12.3     1.02     12.0       18/13ms
review fixtures: M3-T18                      ok                  0.2    227.1      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                  0.2    226.7      0.1
review fixtures: M3-T1c                      ok                 10.4    276.7     13.5     1.04     12.9        17/9ms
review fixtures: M3-T3a                      ok                  0.1    226.9      0.1
review fixtures: M3-T3b                      ok                 33.6    631.8     33.9     1.05     32.1       56/33ms
review fixtures: M3-T3c                      ok                 25.8    489.3     24.5
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok                 22.6    512.2     22.3     1.06     21.0       37/23ms
review fixtures: M4-F2                       ok                  0.3    227.4      0.3
review fixtures: M4-F4                       ok                 10.8    266.2     10.1
review fixtures: M4                          ok                  0.1    227.4      0.1
review fixtures: M4-T15a                     ok                  0.1    227.6      0.1
review fixtures: M4-T15b                     ok                  0.1    227.7      0.1
review fixtures: M4-T16b                     ok                  0.1    227.9      0.1
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.1    227.9      0.1
review fixtures: M4-T1c                      ok                  0.1    228.2      0.1
review fixtures: M4-T1d                      ok                  0.1    228.4      0.1
review fixtures: M4-T1e                      ok                  4.5    239.6      4.3     none      4.3         5/5ms
review fixtures: M4-T2a                      ok                  0.4    228.6      0.4
review fixtures: M4-T2b                      ok                  0.1    228.7      0.1
review fixtures: M4-T3a                      ok                 13.5    346.8     13.0     none     13.0        10/7ms
review fixtures: M4-T3b                      ok                  3.2    236.9      3.1     none      3.1         6/3ms
review fixtures: M4-T4a                      ok                 17.8    364.9     17.2     1.06     16.1       16/10ms
review fixtures: M4-T4b                      ok                 24.5    502.8     22.5     1.05     21.4       28/15ms
review fixtures: M4-T6                       ok                  0.1    228.9      0.1
review fixtures: M4-T8e                      ok                  0.1    228.9      0.1
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok                 15.7    334.0     13.2     1.06     12.4       23/13ms
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                  1.4    231.1      1.3
review fixtures: M5-t0warm                   ok                  3.0    234.9      1.3     none      1.3         3/1ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok                  8.8    255.3      8.3     none      8.3        12/6ms
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok                 13.2    302.4     12.7     none     12.7        14/8ms
review fixtures: M5-T1d-d3                   ok                  9.2    264.3      8.9     none      8.9         9/4ms
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  0.1    229.2      0.1
review fixtures: M5-T2a                      ok                  0.1    229.2      0.1
review fixtures: M5-T2b                      ok                  6.7    246.4      5.6     1.05      5.3         6/3ms
review fixtures: M5-T2c                      ok                 27.2    564.1     26.2     1.06     24.6       21/11ms
review fixtures: M5-T2d                      ok                  0.1    229.5      0.1
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok                  0.0    229.5      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  1.9    231.8      2.0     none      2.0         3/2ms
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
review fixtures: M6-flake8                   ok                 20.4    419.7     18.8     1.06     17.7        13/7ms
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
review fixtures: M6-S1-f4                    ok                 21.1    454.2     11.9     1.05     11.3       20/12ms
review fixtures: M6-T1a                      ok                  0.1    229.7      0.1
review fixtures: M6-T1b                      ok (memoized)       0.0        -        -
review fixtures: M6-T1c                      ok (memoized)       0.0        -        -
review fixtures: M6-T1d                      ok                 26.5    576.8     24.3     1.06     22.9       26/13ms
review fixtures: M6-T1e                      ok                  8.6    252.8      8.3     1.05      7.9        11/6ms
review fixtures: M6-T2a                      ok                 27.4    530.3     25.5     1.07     23.7       31/18ms
review fixtures: M6-T2b                      ok                 14.3    291.1     11.5     1.02     11.2        15/7ms
review fixtures: M6-T2c                      ok                 17.4    351.6     16.2     1.06     15.1       15/10ms
review fixtures: M6-T2d-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T2d                      ok (memoized)       0.0        -        -
review fixtures: M6-T2f                      ok                 20.1    440.1     18.7     1.05     17.8       22/11ms
review fixtures: M6-T2g                      ok                 10.7    302.4     10.2     none     10.2        10/5ms
review fixtures: M6-T2h                      ok (memoized)       0.0        -        -
review fixtures: M6-T3a                      ok                 14.5    317.2     14.1     1.04     13.5       20/11ms
review fixtures: M6-T3b                      ok (memoized)       0.0        -        -
review fixtures: M6-T4a                      ok (memoized)       0.0        -        -
review fixtures: M6-T4b-f1                   ok                 17.4    369.2     16.4     1.06     15.4        13/8ms
review fixtures: M6-T4b                      ok                 34.2    598.4     33.5     1.06     31.5       21/10ms
review fixtures: M6-T4c                      ok                 15.5    318.2     13.2     1.04     12.7       20/11ms
review fixtures: M6-T4e                      ok                 20.1    385.2     15.5     1.08     14.3       29/20ms
review fixtures: M6-T5                       ok (memoized)       0.0        -        -
review fixtures: M6-T6-act                   ok                 17.1    413.6     16.8     none     16.8        11/8ms
review fixtures: M6-T6                       ok                 28.8    541.1     27.4     1.07     25.4       20/11ms
review fixtures: M7-T1b                      ok (memoized)       0.0        -        -
review fixtures: M7-T8                       ok (memoized)       0.0        -        -
review fixtures: M8-F1                       ok                  0.0    229.7      0.0     none      0.0         0/0ms
review fixtures: M8-T1b                      ok                 10.6    275.1      6.1     1.04      5.8       20/11ms
review fixtures: M8-T5e                      ok                  4.7    241.7      4.3     none      4.3         4/3ms
build of generated code                      ok                823.0   1633.1    834.2
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  4.1    698.5      3.6
determinism check (extract, lean twice, cmp) ok                 21.0    598.0     18.5
near-miss quick (11 programs, all compilers) ok                  0.8    226.9      0.7
diff --profile quick, fixtures + generated   ok                 93.1    809.9     95.7
evidence --all                               ok                 57.0    694.2     75.5
coverage rule (achates coverage)             ok                  2.9   1792.3      0.9
licenses of the public fixtures (achates licenses check) ok                  7.5   1792.3      2.3
review fixtures: M1-T4b                      ok                 14.0    222.0     14.6     none     14.6         3/1ms
review fixtures: M3-T2                       ok                  4.9    222.5      4.1     none      4.1         3/1ms
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -      3.8
the gate's own shell                         accounting            -        -   1191.7
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=200000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.6  cpu   0.8  factor 1.02
  at   1083.2  took   1.4  cpu   0.8  factor 1.06
  at   1104.6  took   1.3  cpu   0.9  factor 1.08
  at   1126.0  took   1.8  cpu   0.9  factor 1.07
  at   1147.8  took   1.6  cpu   0.9  factor 1.08
  at   1169.5  took   1.2  cpu   0.8  factor 1.05
  at   1190.8  took   1.3  cpu   0.9  factor 1.06
  at   1212.1  took   1.4  cpu   0.9  factor 1.08
  at   1233.5  took   1.1  cpu   0.9  factor 1.06
  at   1254.7  took   1.1  cpu   0.9  factor 1.06
  at   1275.9  took   1.3  cpu   0.9  factor 1.07
  at   1297.2  took   1.3  cpu   0.8  factor 1.06
  at   1318.6  took   1.1  cpu   0.8  factor 1.05
  at   1339.8  took   1.3  cpu   0.8  factor 1.06
  at   1361.1  took   1.1  cpu   0.8  factor 1.05
  at   1382.3  took   1.5  cpu   0.9  factor 1.06
  at   1403.8  took   1.3  cpu   0.8  factor 1.02
  at   1425.1  took   2.4  cpu   0.9  factor 1.08
  at   1447.6  took   1.1  cpu   0.9  factor 1.06
  at   1468.8  took   1.5  cpu   0.9  factor 1.06
  at   1490.3  took   1.2  cpu   0.8  factor 1.04
  at   1511.6  took   1.1  cpu   0.8  factor 1.02
  at   1532.7  took   1.2  cpu   0.8  factor 1.04
  at   1554.0  took   1.2  cpu   0.8  factor 1.05
  at   1593.2  took   0.6  cpu   0.8  factor 1.00
total FAILED, over budget wall=1593.2 budget=600 limit=1800.0 C=3087.0 f=1.00 judged=3071.6 Q=2/1 S=1200.0 (wall over the budget)
```

## Raw evidence

Raw logs remain under `build/` and are not committed. Commands are above;
these hashes identify the decisive evidence from this run.

| File | Bytes | SHA-256 |
|---|---:|---|
| `build/m8-t5e-r3/gate.log` | 1670335 | `65a44c71fe8bea1e011d535fcf2a3a17ae985ac783d6451cbe2567b6696dc4e9` |
| `build/m8-t5e-r3/gate.json` | 425 | `00c6c64e430cf882afa7a3568f108b9e8eef5f6365715639f8920834790e37a1` |
| `build/m8-t5e-r3/library.log` | 33320 | `9749ba7acf3b9c0c43f184bb6857abf67b759f6500c028a8d99257572b52e24d` |
| `build/m8-t5e-r3/review.log` | 18 | `024525d5c5453988e0d9f477f167d8638b9e2bcf4bcd4dfcb3e3db41ad98272d` |
| `build/m8-t5e-r3/proofs.log` | 35704 | `880b8bc35c5124d25561c80be7b653420cb6d847b67b09065a83a87cb058ba43` |
| `build/m8-t5e-r3/snapshot-results.json` | 4489 | `b01ea0a87aa78550a1572b0571fb4048e6c94aeb2a443a98d96fcc1041de62f4` |
| `build/m8-t5e-r3/snapshot-statements.log` | 81 | `30189466b2990240bac3e77de04a66a6d77c6be6b10a5ba94ba79e7a60be7290` |
| `build/m8-t5e-r3/snapshot-axioms.log` | 104182 | `b470b264d46b0fe88f77a72d6ae849bef0a71e02d45718bcad57f68d8d3936c5` |
| `build/m8-t5e-r3/snapshot-audit.log` | 2662 | `2d29c64ed64e0c1977ab5cc452fc7a086ad7efad156bc69bc7c9c34726d3a175` |
| `build/proofs/axioms.txt` | 74292 | `42c131d76684ee4a2c9b4b3a8867e13491c7f6e1bb91f5831c06aed9b8b854e4` |


## Final commit check

Final explicit `make t0`: **pass**, tier wall **6.5 s**, judged CPU
**7.7 s** against the unchanged share 120.0 s. The root Gradle warm-up
also passed after the final STATUS edit. The normal commit hook runs t0
again; it is not bypassed.

Raw t0 log: `build/m8-t5e-r3/t0.log`, 2168 bytes, SHA-256
`55658195d6ae34132aac1d94b1eb4cbd64bfa2cbca69ca3100d4affb5477b662`.
