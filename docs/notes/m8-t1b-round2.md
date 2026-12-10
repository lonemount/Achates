# M8-T1b round 2: keep the checked witness target

Round 1 (`2e8bcf930`) found that the witness attribute could name a
different declaration from the one whose precondition was checked.
`elabWitness` had resolved the target, but `mkIdent thm` left attribute
elaboration free to resolve its name again in the current namespace.

## Pinned Lean API inspection

Read in Lean v4.34.1, under the toolchain's `src/lean/`:

- `Init/Meta/Defs.lean:730–756`: `mkCIdent` calls `mkCIdentFrom`, which
  stores `[.decl c []]` in the syntax identifier's pre-resolved names and
  gives its spelling a reserved macro scope to prevent capture.
- `Lean/ResolveName.lean:146–150`: ordinary name resolution searches the
  current namespace before its parents, even for a fully qualified name
  without `_root_`.
- `Lean/ResolveName.lean:382–402,456–457`:
  `resolveGlobalConstNoOverload` respects identifier syntax;
  `preprocessSyntaxAndResolve` returns a pre-resolved `.decl n []`
  directly instead of invoking namespace lookup.

The generated attribute now uses `mkCIdent thm`, preserving exactly the
declaration whose precondition was checked. Fresh witness declaration
names still use `mkIdent`: those identifiers introduce declarations.
The four statement schemas, fingerprint constants, precondition
comparison and `decide` checks are unchanged.

## Validation

All commands run in this worktree, in the foreground. This container's
cpuset is `8,10` and CPU quota is `200000 100000` (two cores); lane T's
`0,2,4,6` is unavailable (`taskset` returns `Invalid argument`). No
resource, time budget or test input count was changed.

- Required root warm-up:
  `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, exit 0;
  raw output `build/m8-t1b-r2-warmup.log`.
- Before repair, `tests/fixtures/review/M8-T1b/run.sh` exits 1 and
  reproduces all four failure lines: shadow theorem metadata, its real
  lister line, the missing root witness, and the refused root witness
  beside a shadowing ordinary definition. Raw output
  `build/m8-t1b-r2-before.log`.
- After repair, the exact same command exits 0: `M8-T1b review: ok`.
  It builds `AchatesProof`, imports both review modules, checks the
  persisted metadata and the real statement lister, and retains the
  false-precondition rejection control. Raw output
  `build/m8-t1b-r2-review.log`. No fixture was changed.
- `make proofs`, exit 0: all template check modules build, the
  proof-support audit checks 281 theorems (one existing native dependency,
  bit-level examples only), and the full axiom audit checks 1,210
  declarations and passes. The regression library on this branch has no
  models or statements. Raw output `build/m8-t1b-r2-proofs.log`.

The reviewer's O1 about hand-written attribute tags remains assigned to
M8-T4/M8-T5b as in the rejection; this repair addresses F1.

`make t0` passes before commit: wall 6.4 s, CPU/judged 7.6 s, two-core
share 120.0 s. Raw output: `build/m8-t1b-r2-t0.log`. The commit hook also
runs its required `make t0`. `git diff --check` and the fixture diff are
clean; no fixture, promise-package file or governance file changed.


## Statement-check acceptance

Using the draft from `git show M8-T5:docs/promise/proof-templates.md`
and the real `scripts/check_statements.lean` lister:

- `AchatesProof.TemplateWitnessChecks` is accepted by
  `scripts/check-proof-statements.sh --doc <draft> --listing <listing>`:
  `ok (6 statements, 8 witnesses, 4 templates in the doc)`.
- The unchanged review `ReviewM8T1b.Shadow` module is compiled with
  `lake env lean -R tests/fixtures/review/M8-T1b/lean -o <scratch olean>`.
  Its real listing is refused by the same checker, exit 1:
  `theorem ReviewM8T1b.rv1b_t has no witness`. The checked root theorem
  has both witnesses; the vacuous shadow gets none.

Scratch modules, listings, the draft and checker output are under
`build/m8-t1b-r2-statements/`. For the positive lister check, use
`TemplateWitnessChecks`: `TemplateChecks` includes the intentionally
rejected `wrong_hash` attribute test, whose untagged declaration the
statement checker correctly refuses. Lake and the imported-metadata
checks validate both modules.

## Foreground gate (2026-10-25)

Command: `make gate`, 21:56:45 to 22:25:01 UTC, cpuset `8,10`, quota two
cores, nothing else timed alongside it. **Accepted, over budget only:**
all 169 check rows ok (65 memoized), including 145 reviewer sets; every
step finished, no set over its cap, no wall-clock stop. Shell exit 2
because make reports the tier's over-budget exit 1. No rerun, per the
repository rule.

Wall 1694.9 s is below the 1800.0 s limit. Judged CPU 3302.6 s exceeds
the 1200.0 s share (600 s times two cores). Load before was
`0.65 0.65 1.86`, after `3.84 4.64 4.82`; sampled one-minute readings
during the run included 8.22. The exact probe readings follow the table.

The Gradle build passed all 44 Test tasks (42 executed, 2 no-source).
The generated-code build compiled 1,637 packages with no warning and
reused one recorded pass. All proof, statement, conformance,
differential, evidence, coverage, role-path and promise checks passed.
`review fixtures: M8-T1b` passed in 5.9 s wall, 5.6 CPU s.

Raw output stays out of git: `build/m8-t1b-r2-gate.log`, 1,669,507 bytes,
SHA-256 `2e2621fceb7cf00b904140b7c253a1e53775a3e11bb2134aa836399552c9cc34`.
The command above reproduces it; start/end load and exit metadata are in
`build/m8-t1b-r2-gate-meta.txt`. This role cannot edit `docs/runs/`;
operator/triage can copy this record to `docs/runs/M8.md`.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  1.6   1798.0      1.7
achates fixtures lint                        ok                  0.5   1796.4      0.5
achates fixtures build                       ok                  2.1   1795.8      2.1
achates fixtures list                        ok                  1.0   1793.7      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.1   1792.6      0.0
mutation runner self-test                    ok                 55.9   1792.5     44.4
deep verdict judge self-test                 ok                  1.2   1736.6      0.9
make check-promise                           ok                  0.0   1735.3      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1798.5      0.0
gradle build                                 ok               1120.1   1796.4      3.1
golden IR and Lean of the fixtures           ok                  2.3    153.4      2.4
JDK/Kotlin model closure (49 roots)          ok                  2.3    150.4      2.2
make check-roles                             ok                  0.1    168.2      0.0
proofs                                       ok                  0.2    431.2      0.0
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
review fixtures: C1-N1                       ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok (memoized)       0.0        -        -
review fixtures: C1-S5-f1                    ok                 19.1    333.8     18.6     1.04     17.8       16/12ms
review fixtures: M0-T3b                      ok                  2.4    160.8      1.7     1.06      1.6         3/1ms
review fixtures: M0-T4                       ok                  4.1    168.0      4.1     none      4.1         3/1ms
review fixtures: M0-T5                       ok                  9.6    415.9      9.0     none      9.0        10/7ms
review fixtures: M0-T6                       ok                 11.4    442.8     10.5     1.05      9.9         9/4ms
review fixtures: M1-S1                       ok                 17.1    406.1     14.1     1.08     13.1       18/11ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.1    443.1      0.1
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok                  6.7    333.8      5.9     1.04      5.7         3/2ms
review fixtures: M1-T6                       ok                 17.7    571.5     17.3     1.06     16.3       20/12ms
review fixtures: M2-S1                       ok                 19.3    198.5     21.3
review fixtures: M2-T1a                      ok                  0.3    676.1      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.1    518.5      0.1
review fixtures: M2-T1e                      ok                  0.1    549.9      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok                  8.4    342.4      8.0     none      8.0         6/4ms
review fixtures: M2-T3b                      ok                 27.1    621.3     19.8     1.08     18.2       64/40ms
review fixtures: M2-T6a                      ok                 23.8    234.3     16.7     1.06     15.6       56/29ms
review fixtures: M3-D2spike                  ok                 22.2    407.6     22.6     1.08     21.0       28/16ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                  9.6    208.2     10.3     1.07      9.5        13/8ms
review fixtures: M3-T11                      ok                 18.2    266.4     10.1     none     10.1       31/17ms
review fixtures: M3-T12                      ok                 23.8    515.4     10.4     1.06      9.7        12/7ms
review fixtures: M3-T13a                     ok                 54.2    675.6     29.2     1.05     27.5       83/49ms
review fixtures: M3-T16b                     ok                 13.2    295.7     12.2     1.06     11.5       18/11ms
review fixtures: M3-T18                      ok                  0.2    129.0      0.1     none      0.1         0/0ms
review fixtures: M3-T1a                      ok                  0.2    128.3      0.1
review fixtures: M3-T1c                      ok                 10.8    179.1     13.6     none     13.6        12/8ms
review fixtures: M3-T3a                      ok                  0.1    128.5      0.1
review fixtures: M3-T3b                      ok                 34.3    477.1     33.7     1.03     32.6       42/25ms
review fixtures: M3-T3c                      ok                 22.0    146.1     22.8
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok                 22.9    518.3     22.5     1.06     21.0        12/7ms
review fixtures: M4-F2                       ok                  0.3    129.4      0.3
review fixtures: M4-F4                       ok                 10.9    140.4     10.0
review fixtures: M4                          ok                  0.2    140.8      0.1
review fixtures: M4-T15a                     ok                  0.1    141.1      0.1
review fixtures: M4-T15b                     ok                  0.1    141.3      0.1
review fixtures: M4-T16b                     ok                  0.1    141.5      0.1
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.1    141.7      0.1
review fixtures: M4-T1c                      ok                  0.1    142.0      0.1
review fixtures: M4-T1d                      ok                  0.1    142.2      0.1
review fixtures: M4-T1e                      ok                  4.7    158.1      4.3     none      4.3         3/2ms
review fixtures: M4-T2a                      ok                  0.5    142.8      0.5
review fixtures: M4-T2b                      ok                  0.1    143.0      0.1
review fixtures: M4-T3a                      ok                 14.0    326.8     13.0     none     13.0       14/10ms
review fixtures: M4-T3b                      ok                  3.2    150.9      3.1     none      3.1         4/4ms
review fixtures: M4-T4a                      ok                 17.2    312.7     17.2     1.04     16.5        16/8ms
review fixtures: M4-T4b                      ok                 23.1    430.8     22.3     1.06     21.0       27/18ms
review fixtures: M4-T6                       ok                  0.1    143.3      0.1
review fixtures: M4-T8e                      ok                  0.1    143.5      0.1
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok                 20.7    188.3     13.2     1.07     12.3       33/22ms
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                  1.3    147.5      1.3
review fixtures: M5-t0warm                   ok                  3.6    154.2      1.3     none      1.3         5/2ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok                 13.7    248.2      8.4     1.09      7.7       42/25ms
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok                 13.6    280.2     12.7     1.05     12.0        15/7ms
review fixtures: M5-T1d-d3                   ok                  9.3    163.7      9.0     1.06      8.5         9/5ms
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  0.1    143.7      0.1
review fixtures: M5-T2a                      ok                  0.1    143.9      0.1
review fixtures: M5-T2b                      ok                  6.4    167.4      5.7     none      5.7         8/3ms
review fixtures: M5-T2c                      ok                 28.4    471.6     26.3     1.03     25.4       32/20ms
review fixtures: M5-T2d                      ok                  0.1    144.2      0.1
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok                  0.0    144.4      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  2.0    148.0      2.0     none      2.0         1/0ms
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
review fixtures: M6-flake8                   ok                 20.0    371.4     19.0     1.10     17.1       28/17ms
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
review fixtures: M6-S1-f4                    ok                 19.5    491.4     11.9     1.03     11.5       17/10ms
review fixtures: M6-T1a                      ok                  0.2    144.8      0.1
review fixtures: M6-T1b                      ok (memoized)       0.0        -        -
review fixtures: M6-T1c                      ok (memoized)       0.0        -        -
review fixtures: M6-T1d                      ok                 26.5    442.6     24.3     1.05     23.0       29/18ms
review fixtures: M6-T1e                      ok                  8.6    197.1      8.4     none      8.4        15/7ms
review fixtures: M6-T2a                      ok                 28.2    578.2     25.6     1.06     24.2       28/17ms
review fixtures: M6-T2b                      ok                 12.6    282.4     11.5     none     11.5        18/8ms
review fixtures: M6-T2c                      ok                 18.7    314.6     16.3     1.04     15.6        17/9ms
review fixtures: M6-T2d-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T2d                      ok (memoized)       0.0        -        -
review fixtures: M6-T2f                      ok                 20.9    363.4     19.3     1.10     17.4       24/15ms
review fixtures: M6-T2g                      ok                 13.0    210.3     10.2     1.07      9.5       22/14ms
review fixtures: M6-T2h                      ok (memoized)       0.0        -        -
review fixtures: M6-T3a                      ok                 14.9    295.3     14.1     1.06     13.2       22/12ms
review fixtures: M6-T3b                      ok (memoized)       0.0        -        -
review fixtures: M6-T4a                      ok (memoized)       0.0        -        -
review fixtures: M6-T4b-f1                   ok                 17.3    351.2     16.7     none     16.7       16/11ms
review fixtures: M6-T4b                      ok                 35.0    553.6     33.5     1.02     32.6       27/18ms
review fixtures: M6-T4c                      ok                 15.6    385.3     13.3     1.06     12.5       26/15ms
review fixtures: M6-T4e                      ok                 17.8    495.1     15.5     1.03     14.9         8/6ms
review fixtures: M6-T5                       ok (memoized)       0.0        -        -
review fixtures: M6-T6-act                   ok                 17.2    388.7     16.7     1.06     15.7       30/17ms
review fixtures: M6-T6                       ok                 30.0    545.6     27.5     1.02     26.7       21/12ms
review fixtures: M7-T1b                      ok (memoized)       0.0        -        -
review fixtures: M7-T8                       ok (memoized)       0.0        -        -
review fixtures: M8-F1                       ok                  0.0    145.0      0.0     none      0.0         0/0ms
review fixtures: M8-T1b                      ok                  5.9    369.5      5.6     none      5.6        11/7ms
build of generated code                      ok                977.7   1634.7   1041.6
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  4.0    549.7      3.6
determinism check (extract, lean twice, cmp) ok                 22.2    593.9     18.4
near-miss quick (11 programs, all compilers) ok                  0.7    145.9      0.7
diff --profile quick, fixtures + generated   ok                 78.5    656.8     95.0
evidence --all                               ok                 61.1    269.5     76.1
coverage rule (achates coverage)             ok                  3.1   1792.7      0.9
licenses of the public fixtures (achates licenses check) ok                  6.8   1792.6      2.3
review fixtures: M1-T4b                      ok                 14.0    120.3     14.6     none     14.6         9/6ms
review fixtures: M3-T2                       ok                  4.9    120.8      4.1     none      4.1         9/6ms
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -      3.9
the gate's own shell                         accounting            -        -   1201.8
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=200000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.6  cpu   0.8  factor 1.00
  at   1123.8  took   1.7  cpu   0.9  factor 1.08
  at   1145.6  took   1.3  cpu   0.9  factor 1.06
  at   1167.0  took   1.5  cpu   0.8  factor 1.05
  at   1188.5  took   1.6  cpu   0.9  factor 1.08
  at   1210.1  took   1.5  cpu   0.9  factor 1.07
  at   1231.7  took   1.4  cpu   0.8  factor 1.06
  at   1253.2  took   1.5  cpu   0.9  factor 1.06
  at   1274.7  took   1.3  cpu   0.8  factor 1.02
  at   1296.1  took   1.2  cpu   0.9  factor 1.06
  at   1317.4  took   1.1  cpu   0.8  factor 1.03
  at   1338.5  took   1.4  cpu   0.8  factor 1.03
  at   1360.0  took   1.3  cpu   0.8  factor 1.05
  at   1381.3  took   1.2  cpu   0.8  factor 1.06
  at   1402.6  took   1.3  cpu   0.9  factor 1.08
  at   1424.0  took   1.2  cpu   0.8  factor 1.06
  at   1445.3  took   1.4  cpu   0.9  factor 1.10
  at   1466.7  took   1.3  cpu   0.8  factor 1.04
  at   1488.0  took   1.2  cpu   0.8  factor 1.04
  at   1509.3  took   1.3  cpu   0.9  factor 1.06
  at   1530.7  took   1.3  cpu   0.8  factor 1.05
  at   1552.0  took   1.9  cpu   0.9  factor 1.09
  at   1573.9  took   1.7  cpu   0.9  factor 1.06
  at   1595.7  took   2.6  cpu   0.9  factor 1.07
  at   1618.4  took   1.8  cpu   0.9  factor 1.07
  at   1640.3  took   1.1  cpu   0.9  factor 1.06
  at   1661.5  took   1.2  cpu   0.8  factor 1.02
  at   1694.9  took   0.6  cpu   0.8  factor 1.01
total FAILED, over budget wall=1694.9 budget=600 limit=1800.0 C=3302.6 f=1.00 judged=3302.6 Q=2/1 S=1200.0 (wall over the budget)
```
