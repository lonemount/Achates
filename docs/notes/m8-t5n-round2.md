# M8-T5n round 2: census import coverage

Review round 1 F1 (`docs/reviews/M8-T5n.md`) found that the census's
environment omitted 30 modules that a suite file may import. The repair
adds explicit imports of every other `AchatesProof` submodule to
`AchatesProof.ScanTest`. Their transitive closure already contains every
`AchatesExec` and `Init` module. The census still reads every type and value,
including opaque and theorem values, and compares the measured components
with the same four names in both directions. No admission rule or fixture
changes.

Explicit imports matter for incremental builds: a changed library module
must rebuild the census, rather than merely being discovered by a census
that Lake can reuse. New modules must be added to the imports; the review
set checks the test's import closure against all admitted built modules.

Pinned Lean v4.34.1 sources inspected under
`/cache/elan/toolchains/leanprover--lean4---v4.34.1/src/lean/`:

- `lake/Lake/Build/Module.lean:30` (`Module.recFetchInput`) parses a module's
  import header. `recParseImports` at line 55 resolves its local module
  dependencies; `fetchImportInfo` at line 392 folds the header and fetches
  each imported module's export information (line 423), incorporating its
  trace through `ModuleImportInfo.addImport`. The explicit header imports
  therefore participate in Lake's dependency tracking.
- `Lean/Environment.lean:2182` propagates `importAll` when importing at
  `.private` level, so the ordinary non-module test sees imported private
  declarations as well.
- `Lean/Declaration.lean:483` (`ConstantInfo.value?`) returns theorem and
  opaque bodies with `allowOpaque := true`. The existing census keeps
  that argument.

Validation (2026-10-27, all exit 0):

| Command | Wall seconds | Result |
| --- | ---: | --- |
| `make t0` | 10.370 | Tier total ok, 9.6 s wall; 10.5 CPU s |
| `env -C lean lake build AchatesProof` | 13.960 | 66 jobs; `ScanTest` rebuilt |
| `bash tests/fixtures/review/M8-T5n/run.sh` | 15.476 | Leaf, Census, BuildConfig pass |
| `bash tests/fixtures/review/M8-T5n/tools/plants.sh "$PWD" build/m8-t5n-r2-plants` | 70.466 | Null edit passes; all five scan weakenings caught; both library plants caught |

The review's Census check verifies that all 713 admitted modules are in
`ScanTest`'s import closure, and that their union still measures exactly the
four names. For both `CommonSpecs` and `Array`, the freshly compiled
`ScanTest` fails with `native reduction census changed` and names
`reviewM8T5nNative`. The independent review census also names that constant.
The scan's unchanged admission of the alias probe shows why this library
guard is needed.

## Gate (one run, recorded under the busy-host wall-limit rule)

`make gate > build/m8-t5n-r2-gate.log 2>&1`, foreground, 2026-10-27.
The provided container has CPUs 8,10 and quota `200000 100000` (two cores);
no quota, budget or limit was changed. Exit 2 at the fixed wall limit:
wall 1,800.7 s; CPU/judged 3,549.1 s; minimum factor 1.00; share 1,200 CPU s.
29 rows ran and passed; 63 were memoized; two were ended by the limit;
76 were not started. No assertion failure or set-cap failure was reported.
Gradle passed: 44 Test tasks, 42 executed, two no-source. The Lean build,
proofs, keyword check, coverage and licenses also passed.

The limit ended `build of generated code` and `review fixtures: M5-T2c`.
Both were making progress on the busy host, so this run counts by the
session's CLAUDE.md/AGENTS.md rule and is not rerun. This is not a complete
green gate: the table explicitly retains the unstarted checks, including
M8-T5n (which passed independently above).

Progress and load evidence:

- At 11:20:00 UTC, `/proc/loadavg` was `6.92 6.75 6.14`; the gate's final
  host load was 7.22. Earlier observations also showed new compilation
  processes and test workers throughout the run.
- Generated-code compilation advanced from ECJ through javac to Kotlin;
  at 11:20:00 it was compiling `kotlinc/kotlin/spec/LookupSwitch`,
  `NamesOverloadArray` and `NamesOverloadClass`, with child processes only
  zero to one seconds old. The limit diagnostic records 202,637 CPU ticks
  on that step's root; its table row accounts for 2,026.3 CPU seconds.
- M5-T2c had completed its validator/templates checks (185 ok, zero failed),
  probes and six template plants (11 ok, zero failed), and its F1/F2/F4
  checks. It had reached section 10, the resource probes, and printed
  `ran: review.DeepDefaults dst[0] = 7 (65025 bytes)`. The limit ended its
  52.2 s run, with 25.0 CPU seconds. There was no prior idle/stall report.
- The two diagnostic blocks both say `reason: wall-clock limit`; the
  "STALL DIAGNOSTIC" heading is the supervisor's generic diagnostic label.

The table and probe readings below are copied unchanged, omitting only
those two interleaved process/lock diagnostic blocks. Raw evidence stays
under `build/` and is not committed.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled


content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  1.6   1798.0      1.7
achates fixtures lint                        ok                  0.5   1796.4      0.5
achates fixtures build                       ok                  2.0   1795.9      2.1
achates fixtures list                        ok                  0.7   1793.8      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.1   1793.0      0.0
mutation runner self-test                    ok                 54.4   1792.8     44.0
deep verdict judge self-test                 ok                  0.9   1738.3      0.9
make check-promise                           ok                  0.0   1737.3      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1798.5      0.0
build of generated code                      OVER LIMIT       1632.4   1632.4   2026.3
review fixtures: M5-T2c                      OVER LIMIT         52.2     52.1     25.0
gradle build                                 ok               1235.2   1796.4      3.2
proofs                                       ok                 15.1    102.8      5.2
review fixtures: M0-T6                       ok                 23.3    182.7     11.0     1.10     10.0       34/25ms
coverage rule (achates coverage)             ok                  1.8   1793.0      0.9
licenses of the public fixtures (achates licenses check) ok                  6.7   1793.0      2.3
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
golden IR and Lean of the fixtures           not started           -        -        -
JDK/Kotlin model closure (49 roots)          not started           -        -        -
make check-roles                             not started           -        -        -
review fixtures: M8-T5n                      not started           -        -        -
review fixtures: M8-T5l                      not started           -        -        -
review fixtures: M8-T5j                      not started           -        -        -
review fixtures: M8-T5i                      not started           -        -        -
review fixtures: M8-T5e                      not started           -        -        -
review fixtures: M8-T1b                      not started           -        -        -
review fixtures: M8-F1                       not started           -        -        -
review fixtures: M7-T8                       ok (memoized)       0.0        -        -
review fixtures: M7-T1b                      ok (memoized)       0.0        -        -
review fixtures: M6-T6                       ok                 54.4    283.7     28.1     1.08     26.0             -
review fixtures: M6-T6-act                   not started           -        -        -
review fixtures: M6-T5                       ok (memoized)       0.0        -        -
review fixtures: M6-T4e                      ok                 35.1     87.4     16.0     1.09     14.6             -
review fixtures: M6-T4c                      not started           -        -        -
review fixtures: M6-T4b                      ok                 69.8    437.1     34.4     1.08     31.8             -
review fixtures: M6-T4b-f1                   not started           -        -        -
review fixtures: M6-T4a                      ok (memoized)       0.0        -        -
review fixtures: M6-T3b                      ok (memoized)       0.0        -        -
review fixtures: M6-T3a                      not started           -        -        -
review fixtures: M6-T2h                      ok (memoized)       0.0        -        -
review fixtures: M6-T2g                      not started           -        -        -
review fixtures: M6-T2f                      not started           -        -        -
review fixtures: M6-T2d                      ok (memoized)       0.0        -        -
review fixtures: M6-T2d-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T2c                      not started           -        -        -
review fixtures: M6-T2b                      not started           -        -        -
review fixtures: M6-T2a                      ok                 53.5    561.1     26.0     1.07     24.1             -
review fixtures: M6-T1e                      not started           -        -        -
review fixtures: M6-T1d                      ok                 56.2    159.1     24.8     1.09     22.7             -
review fixtures: M6-T1c                      ok (memoized)       0.0        -        -
review fixtures: M6-T1b                      ok (memoized)       0.0        -        -
review fixtures: M6-T1a                      not started           -        -        -
review fixtures: M6-S1-f3                    ok (memoized)       0.0        -        -
review fixtures: M6-S1-f2                    ok (memoized)       0.0        -        -
review fixtures: M6-r12-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1                    ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-p7                 ok (memoized)       0.0        -        -
review fixtures: M6-P1-f1-mw                 ok (memoized)       0.0        -        -
review fixtures: M6-G7                       ok (memoized)       0.0        -        -
review fixtures: M6-G5                       ok (memoized)       0.0        -        -
review fixtures: M6-G4                       ok (memoized)       0.0        -        -
review fixtures: M6-G4-r                     ok (memoized)       0.0        -        -
review fixtures: M6-G3                       ok (memoized)       0.0        -        -
review fixtures: M6-flake-f1                 ok (memoized)       0.0        -        -
review fixtures: M6-flake7                   ok (memoized)       0.0        -        -
review fixtures: M6-flake5                   ok (memoized)       0.0        -        -
review fixtures: M6-flake3-f1                ok (memoized)       0.0        -        -
review fixtures: M6-flake2-f1                ok (memoized)       0.0        -        -
review fixtures: M6-F7                       ok (memoized)       0.0        -        -
review fixtures: M6-F6                       ok (memoized)       0.0        -        -
review fixtures: M6-F6b                      ok (memoized)       0.0        -        -
review fixtures: M6-F5                       ok (memoized)       0.0        -        -
review fixtures: M6-F4                       ok (memoized)       0.0        -        -
review fixtures: M6-F2                       ok (memoized)       0.0        -        -
review fixtures: M6-F1                       ok (memoized)       0.0        -        -
review fixtures: M6-F1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T8-f1                    not started           -        -        -
review fixtures: M5-T7b                      not started           -        -        -
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T2d                      not started           -        -        -
review fixtures: M5-T2b                      not started           -        -        -
review fixtures: M5-T2a                      not started           -        -        -
review fixtures: M5-T1-f2                    not started           -        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1d-d3                   not started           -        -        -
review fixtures: M5-T1c                      not started           -        -        -
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      not started           -        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-F4                       not started           -        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      not started           -        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M4-T8e                      not started           -        -        -
review fixtures: M4-T6                       not started           -        -        -
review fixtures: M4-T4b                      not started           -        -        -
review fixtures: M4-T4a                      not started           -        -        -
review fixtures: M4-T3b                      not started           -        -        -
review fixtures: M4-T3a                      not started           -        -        -
review fixtures: M4-T2b                      not started           -        -        -
review fixtures: M4-T2a                      not started           -        -        -
review fixtures: M4-T1e                      not started           -        -        -
review fixtures: M4-T1d                      not started           -        -        -
review fixtures: M4-T1c                      not started           -        -        -
review fixtures: M4-T1a                      not started           -        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16b                     not started           -        -        -
review fixtures: M4-T15b                     not started           -        -        -
review fixtures: M4-T15a                     not started           -        -        -
review fixtures: M4                          not started           -        -        -
review fixtures: M4-F4                       not started           -        -        -
review fixtures: M4-F2                       not started           -        -        -
review fixtures: M3-T6                       not started           -        -        -
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T3c                      not started           -        -        -
review fixtures: M3-T18                      not started           -        -        -
review fixtures: M3-T16b                     not started           -        -        -
review fixtures: M3-T13a                     ok                 75.5    366.6     29.8     1.05     28.2             -
review fixtures: M3-T11                      not started           -        -        -
review fixtures: M3-S1                       not started           -        -        -
review fixtures: M3-D2spike                  not started           -        -        -
review fixtures: M2-T6a                      not started           -        -        -
review fixtures: M2-T3b                      ok                 34.2    507.0     20.3     1.07     18.9             -
review fixtures: M2-T3a                      not started           -        -        -
review fixtures: M2-T1e                      ok                  0.3    367.0      0.1
review fixtures: M2-T1d                      ok                  0.3    284.1      0.1
review fixtures: M2-S1                       not started           -        -        -
review fixtures: M1-T3                       not started           -        -        -
review fixtures: M1-T1d                      ok                  0.4    229.1      0.1
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       not started           -        -        -
review fixtures: M0-T5                       not started           -        -        -
review fixtures: M0-T4                       not started           -        -        -
review fixtures: M0-T3b                      not started           -        -        -
review fixtures: C1-S5-f1                    not started           -        -        -
review fixtures: C1-S4                       ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-N1                       ok (memoized)       0.0        -        -
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  6.7    291.0      3.7
determinism check (extract, lean twice, cmp) ok                 45.6    228.4     20.0
near-miss quick (11 programs, all compilers) not started           -        -        -
review fixtures: M6-S1-f4                    not started           -        -        -
review fixtures: M6-flake8                   not started           -        -        -
review fixtures: M6-flake6                   ok (memoized)       0.0        -        -
review fixtures: M5-t0warm                   not started           -        -        -
review fixtures: M3-T3b                      not started           -        -        -
review fixtures: M3-T3a                      not started           -        -        -
review fixtures: M3-T1c                      not started           -        -        -
review fixtures: M3-T1a                      not started           -        -        -
review fixtures: M3-T12                      not started           -        -        -
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1a                      ok                  0.3    507.4      0.1
review fixtures: M1-T6                       ok                 35.3    472.6     17.8     1.07     16.6             -
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
diff --profile quick, fixtures + generated   not started           -        -        -
evidence --all                               not started           -        -        -
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=200000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at   1238.8  took   1.8  cpu   0.9  factor 1.07
  at   1260.7  took   1.9  cpu   0.9  factor 1.09
  at   1282.6  took   1.9  cpu   0.9  factor 1.09
  at   1304.6  took   2.0  cpu   0.9  factor 1.10
  at   1326.7  took   2.0  cpu   0.9  factor 1.07
  at   1348.7  took   2.9  cpu   0.9  factor 1.11
  at   1371.7  took   2.5  cpu   0.9  factor 1.09
  at   1394.2  took   2.4  cpu   0.9  factor 1.11
  at   1416.6  took   2.3  cpu   0.9  factor 1.08
  at   1439.0  took   1.8  cpu   0.9  factor 1.07
  at   1460.9  took   1.8  cpu   0.9  factor 1.09
  at   1482.8  took   2.0  cpu   0.9  factor 1.09
  at   1504.8  took   1.9  cpu   0.8  factor 1.05
  at   1526.8  took   2.0  cpu   0.9  factor 1.08
  at   1548.9  took   2.0  cpu   0.9  factor 1.08
  at   1570.9  took   2.2  cpu   0.9  factor 1.12
  at   1593.2  took   1.8  cpu   0.9  factor 1.10
  at   1615.1  took   2.1  cpu   0.9  factor 1.09
  at   1637.2  took   2.3  cpu   0.9  factor 1.10
  at   1659.6  took   1.9  cpu   0.9  factor 1.10
  at   1681.6  took   2.3  cpu   0.9  factor 1.09
  at   1705.4  took   2.4  cpu   0.9  factor 1.10
  at   1727.9  took   2.1  cpu   0.9  factor 1.09
  at   1750.0  took   2.4  cpu   0.9  factor 1.08
  at   1772.4  took   2.2  cpu   0.9  factor 1.09
  at   1794.7  took   2.2  cpu   0.9  factor 1.09
total FAILED, wall-clock limit wall=1800.7 limit=1800 C=3549.1 f=1.00 judged=3549.1 Q=2/1 S=1200.0 tier=gate host-load=7.22
```

## Raw evidence

| Log under `build/` | Bytes | SHA-256 |
| --- | ---: | --- |
| `m8-t5n-r2-library.log` | 34090 | `40dbdf067fa4776ef040ac2c715372e98dc1aef9b853b2086637de1cc3343772` |
| `m8-t5n-r2-review.log` | 106 | `53b8200b8f82d96305944d37d7838bfdd02a636a0e9d4ead67960265ebb15971` |
| `m8-t5n-r2-plants.log` | 862 | `b6dbd59e28999fd2966666ccf4abc310e66e81569c0a4e1e02dc191399a29bd0` |
| `m8-t5n-r2-gate.log` | 1241108 | `abe830660a652b8ac5181948dbde0c9d3e9f116ad2d3af4279f670650dfc2a89` |
| `m8-t5n-r2-t0.log` | 2170 | `3729ecbb65baf85913a16b09bab3c0e15c646c0aaa37bd0f04f96bbc30a358ed` |
