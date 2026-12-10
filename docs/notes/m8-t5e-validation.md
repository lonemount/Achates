# M8-T5e: validation and acceptance

2026-10-26, lane T, affinity `0,2,4,6`, four-core CPU quota. Base
`38b38fd0c` (`Merge M8-T4c`); claim commit `882d9e683`. Implementation
is described in `docs/notes/m8-t5e.md`. This records T1/T2 evidence for the
operator/triage to carry to `docs/runs/M8.md` (outside this role's paths).

## Acceptance checks completed

- The required first foreground root command,
  `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, exit 0.
  `make t0` and the claim commit's hook both passed. Final `make t0` first
  finished every step ok but exceeded its CPU share (wall 176.7 s, judged
  CPU 279.7 of 240 s). Under the explicit t0 budget-only rule,
  retried after the 1-minute load fell below 1: **pass**, wall 5.8 s,
  judged CPU 7.1 of 240 s. No step limit or functional failure on either run.
- `env -C lean lake build AchatesProof`, exit 0, including all template,
  witness, imported-metadata and negative-guard test modules (63 jobs).
- `make proofs`, exit 0 (65 jobs): 1,283 declarations audited, 759 use only
  standard axioms; the 21 existing native dependencies listed separately.
  Four honest schema instances have no axioms (`#print axioms` guards).
- `scripts/check-proof-statements.sh`, exit 0 on the checkout (the suite
  is empty). Also exit 0 with `--doc build/proof-templates.md`, extracted
  from M8-T5 `e3c97d33c`: four unchanged schema copies match that draft.
- The gate's forbidden-keyword check passed. No executable runtime or
  promise-package file changed. No observed M6-flake3 occurrence.

## Three-prover snapshot

Source snapshot under `build/m8-t5e-snapshot`, never another worktree:
main `38b38fd0c9781f3e6acd2bc11df0f209e07de056`; suite overlays from
M8-T3a `9d034924e2aa27c42c7060fa11442cb1ad0b16d6`,
M8-T3b `132a3b71ee58fefa2b816ed46a0d8db642d8441d`,
M8-T3c `c8f261e6e0f015c04062986ab9e5f57be85f9889`;
the new library sources and M8-T5 `e3c97d33cca6d214cc39c427b0360da5c463a552`'s
`proof-templates.md`.

| Check | Result | Wall seconds |
|---|---|---:|
| `lake build AchatesProof ProofRegression` | exit 0, 103 jobs | 3.4 |
| statement check with the branch's doc | exit 0, 12 statements, 12 witnesses | 3.9 |
| `print_axioms.lean`, every library/suite module | exit 0, 1,492 declarations | 26.0 |
| `audit-axioms.sh` | exit 0; 936 standard, 24 native separately | < 0.1 |

**No refusal on M8-T3a, M8-T3b or M8-T3c; no prover session 3 needed.**

Reconstruct the snapshot by extracting `git archive <main ref> lean scripts
 docs/promise Makefile` into a directory under `build/`, then extracting
`git archive <prover ref> lean/ProofRegression` over it for each ref above.
Replace its `lean/AchatesProof/` with this branch's source directory (including
removal of the old `TemplatesTest/Models/Funs.lean`); copy this worktree's
`lean/.lake` as a build cache. Write the draft with
`git show <M8-T5 ref>:docs/promise/proof-templates.md` to its corresponding
path. From its `lean/`, run `lake build AchatesProof ProofRegression`;
from its root run `bash scripts/check-proof-statements.sh --doc
 docs/promise/proof-templates.md`. Enumerate the modules under
`lean/AchatesProof/` and `lean/ProofRegression/` and `AchatesProof.lean` as
`scripts/proofs.sh` does; pass them to `lake env lean --run
 ../scripts/print_axioms.lean`, then pass that listing to
`bash scripts/audit-axioms.sh`.

The round-2 probes were run separately in that snapshot, each as
`lake env lean ProofRegression/T5eProbe.lean`, removing that scratch file
after each run. Sources: `M8-T5:tests/fixtures/review/M8-T7-r2/*.lean`;
P1 (A), (B), (C) are the scenarios in
`M8-T5:docs/reviews/promise-final-r2.md`, F8/F9.

- Controls build; `BinderBad`, `PreBad`, `FalseBad` refuse at the binder,
  reach and `decide` checks respectively.
- Each `ReviewWitness` input tested separately: the discarded model let
  refuses with `hole reach rule: reaches model declaration
  tricky.AlgoPopCount.popTricks`; the boxed input refuses with
  `coercions are not allowed`.
- `ReviewFakeModel` builds. `ReviewFakeClaim` refuses its unknown option;
  without that line it refuses with `model module rule`, not at its proof.
- P1 (A) refuses with `model prefix rule`, naming
  `tricky.AlgoBinSearch.search.loop1`. P1 (B)/(C) refuse the unknown option;
  with the option line removed they refuse at the model-module and
  fn-module rules respectively. Their proof bodies need not run: the
  probes assert the rule's diagnostic, not merely a nonzero exit.
- The round-2 driver's `Names.java` was compiled, extracted, checked and
  emitted unchanged. Its Types/Consts/Funs were copied to
  `ProofRegression.Models.ReviewNames` with imports rewritten. `NameBad.lean`
  now builds: an actual emitted method named `loop1` is admitted.

All expected refusals and controls passed. The listing/schema-value probes
belong to M8-T5f and were not claimed as fixed here.

## Initial foreground lane-T gate (blocked)

Command: `make gate > build/m8-t5e-gate.log 2>&1`.
Started 2026-10-26T08:15:29Z; finished 08:25:57Z; make exit 2.

**Not accepted.** Its only FAILED row is the named exception,
`review fixtures: M8-T1b`: `Shadow.lean:13` and `ShadowDef.lean:9` report
`Unknown option achates.modelModules`. But fail-fast also cancels
`gradle build`, `review fixtures: M5-T1c`, and `build of generated code`.
The table has 40 ok rows, one failed row, three cancelled rows and two
accounting rows; no cap or wall-limit stop. Unstarted queued steps do not
acquire a passing result. The task entry requires **"every other step green
or over budget only; any other red is a failure"**. The cancelled steps do
not meet that clause, so the task remains in progress. No second gate run.

The Gradle stall diagnostic says `under 1 CPU second in 120 seconds` and
shows its wrapper waiting; it does not name `MutationNativeTraceTest`, so
this was not classified as another M6-flake3 occurrence. The gate's total
also exceeds its judged CPU share (2425.9 > 2400 seconds); that alone would
be countable under the budget rule, but the unfinished steps prevent it.

Host 1-minute load: 0.35 before, sampled up to 12.90 during, 9.20 at the
end. Probe factors in the table below: 1.00–1.15. No budget, CPU share,
wall limit, probe constant, fixture or gate setting was changed.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  0.1   1798.1      0.2
achates fixtures lint                        ok                  0.3   1797.9      0.5
achates fixtures build                       ok                  1.1   1797.5      2.0
achates fixtures list                        ok                  0.5   1796.4      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.1   1795.9      0.0
mutation runner self-test                    ok                 46.2   1795.7     51.7
deep verdict judge self-test                 ok                  1.0   1749.4      1.2
make check-promise                           ok                  0.0   1748.3      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1798.6      0.0
review fixtures: M8-T1b                      FAILED (1)          2.4   1184.2      1.4
gradle build                                 cancelled             -        -        -
proofs                                       ok                  0.4   1475.9      0.1
review fixtures: C1-S5-f1                    ok                 27.9   1436.2     20.1     1.13     17.7       44/23ms
review fixtures: M0-T5                       ok                 19.0   1475.3      9.5     1.15      8.2       24/16ms
review fixtures: M0-T6                       ok                 25.6   1489.9     12.0     1.15     10.3       38/20ms
review fixtures: M1-T1d                      ok                  0.3   1525.7      0.1
review fixtures: M1-T3                       ok                  9.6   1376.5      6.6     none      6.6       21/11ms
review fixtures: M2-S1                       ok                  1.4   1185.8      1.0
review fixtures: M2-T1d                      ok                  0.4   1611.3      0.1
review fixtures: M2-T1e                      ok                  0.3   1618.2      0.1
review fixtures: M2-T3a                      ok                 19.7   1456.1      8.6     1.12      7.7       17/10ms
review fixtures: M2-T3b                      ok                 31.7   1650.1     21.3     1.05     20.2       58/32ms
review fixtures: M3-D2spike                  ok                 37.9   1326.5     24.2     1.12     21.5       74/41ms
review fixtures: M3-T13a                     ok                 67.9   1650.1     29.8     1.05     28.3      119/67ms
review fixtures: M3-T16b                     ok                 20.3   1253.5     13.3     1.11     11.9       37/22ms
review fixtures: M4-T3a                      ok                 25.3   1366.8     14.0     1.10     12.7       47/28ms
review fixtures: M4-T4a                      ok                 25.0   1219.5     18.5     1.10     16.7       36/17ms
review fixtures: M4-T4b                      ok                 36.3   1408.1     24.0     1.12     21.3       66/37ms
review fixtures: M5-T1c                      cancelled             -        -        -
review fixtures: M5-T2c                      ok                 46.4   1464.1     27.9     1.12     24.8       53/32ms
review fixtures: M6-T1d                      ok                 40.8   1417.5     25.5     1.12     22.6       75/42ms
review fixtures: M6-T2a                      ok                 56.0   1581.9     27.0     1.11     24.3      133/70ms
review fixtures: M6-T2b                      ok                 20.7   1206.7     12.0     1.12     10.7       21/10ms
review fixtures: M6-T2c                      ok                 26.0   1233.0     17.3     1.10     15.6       41/16ms
review fixtures: M6-T2f                      ok                 34.8   1288.4     20.1     1.07     18.7       80/44ms
review fixtures: M6-T3a                      ok                 23.8   1268.7     15.4     1.12     13.7       52/28ms
review fixtures: M6-T4b-f1                   ok                 25.0   1244.8     17.7     1.11     15.9       37/18ms
review fixtures: M6-T4b                      ok                 64.7   1610.6     35.9     1.11     32.3      140/78ms
review fixtures: M6-T4c                      ok                 41.6   1341.3     23.6     1.12     20.9       66/41ms
review fixtures: M6-T4e                      ok                 55.5   1545.6     30.8     1.11     27.6       85/43ms
review fixtures: M6-T6-act                   ok                 30.7   1299.5     18.0     1.07     16.7       72/40ms
review fixtures: M6-T6                       ok                 44.9   1371.6     28.9     1.10     26.1       76/47ms
build of generated code                      cancelled             -        -        -
conformance --profile quick                  ok                  6.1   1617.7      3.9
determinism check (extract, lean twice, cmp) ok                 49.2   1525.2     22.0
coverage rule (achates coverage)             ok                  1.7   1795.9      0.9
licenses of the public fixtures (achates licenses check) ok                  5.2   1795.9      2.3
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -   1833.6
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    149.8  took   1.3  cpu   0.8  factor 1.05
  at    171.2  took   2.1  cpu   0.9  factor 1.12
  at    193.4  took   1.8  cpu   0.9  factor 1.11
  at    215.2  took   1.8  cpu   0.9  factor 1.11
  at    237.1  took   1.9  cpu   0.9  factor 1.11
  at    259.1  took   1.7  cpu   0.9  factor 1.11
  at    280.8  took   2.1  cpu   0.9  factor 1.14
  at    302.9  took   1.9  cpu   0.9  factor 1.15
  at    324.9  took   2.0  cpu   0.9  factor 1.15
  at    347.0  took   2.0  cpu   0.9  factor 1.12
  at    369.1  took   1.6  cpu   0.9  factor 1.13
  at    390.7  took   1.4  cpu   0.9  factor 1.13
  at    412.1  took   1.6  cpu   0.9  factor 1.12
  at    433.8  took   1.4  cpu   0.9  factor 1.10
  at    455.3  took   1.6  cpu   0.9  factor 1.10
  at    476.9  took   1.7  cpu   0.9  factor 1.13
  at    498.7  took   1.7  cpu   0.9  factor 1.12
  at    520.5  took   1.3  cpu   0.9  factor 1.07
  at    541.9  took   1.6  cpu   0.9  factor 1.12
  at    563.6  took   1.4  cpu   0.9  factor 1.11
  at    585.0  took   1.5  cpu   0.9  factor 1.10
  at    606.6  took   1.6  cpu   0.9  factor 1.12
  at    626.1  took   0.5  cpu   0.8  factor 1.01
total FAILED wall=626.1 budget=600 limit=1800.0 C=2425.9 f=1.00 judged=2425.9 Q=4/1 S=2400.0 (wall over the budget)
```

## Resumed acceptance on the reviewer-repaired tree

2026-10-26. Reviewer commit `e51513cd2` removes the two obsolete option
lines and amends the comments of `review/M8-T1b`; its assertions and layout
are unchanged. The trusted implementation remains `ae9cf6ebf`. The person
explicitly resumed acceptance and required every step green or over budget
only, with no named fixture exception.

The foreground commands on that tree all passed before the gate:

| Command | Result |
|---|---|
| `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` | exit 0 |
| `env -C lean lake build AchatesProof` | exit 0, 63 jobs, including the test modules |
| `make proofs` | exit 0, 65 jobs; 1,283 declarations audited, 759 standard; 21 existing native dependencies separately |
| `scripts/check-proof-statements.sh` | exit 0 on the checkout |
| `scripts/check-proof-statements.sh --doc build/m8-t5e-resume-proof-templates.md` | exit 0 with the unchanged M8-T5 draft |

The draft was extracted with `git show M8-T5:docs/promise/proof-templates.md`.
The three-prover snapshot and the round-2 probes above remain valid: the
reviewer repair changed no library or prover source. **No refusal on any
prover branch; no session 3 needed.**

**One resumed foreground gate on the changed tree, accepted over budget
only; no rerun.** Command: `make gate > build/m8-t5e-resume-gate.log 2>&1`
(run by a foreground Python `subprocess.run` wrapper that records the head,
UTC start/end, load, affinity and unchanged CPU quota in the metadata file).
Started 2026-10-26T08:45:58.894487+00:00; finished 2026-10-26T09:07:06.347864+00:00; make exit 2.
All **169 step rows ok**, including **145 review sets**, with **65 memoized
rows**; no set over its cap, no cancellation, no wall-limit stop. The
`gradle build` row passed and its outcome check reports **44 Test tasks:
42 executed, 2 no-source**. `proofs` and `review/M8-T1b` passed. No
M6-flake3 occurrence.

The deciding total is over budget only: wall **1266.0 s**, judged CPU
**4694.4 s** against the unchanged four-core share **2400.0 s**; limit
**1800.0 s**, lowest probe factor **1.00**. Probe readings ranged from
**1.00 to 1.14**. Host load before:
`0.38 1.20 2.53 1/1164 538`; after: `5.21 6.13 6.26 1/1159 500472`. During the run,
observed 1-minute readings reached 11.42. The all-ok table meets the
person's resumed acceptance rule and CLAUDE.md's budget-only rule.
No fixture, governance file, budget, share, limit or probe setting was
changed by this continuation.

Complete table, accounting rows, probe readings and deciding total:

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  1.5   1798.1      1.7
achates fixtures lint                        ok                  0.3   1796.5      0.5
achates fixtures build                       ok                  1.1   1796.1      2.1
achates fixtures list                        ok                  0.6   1795.0      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.1   1794.2      0.0
mutation runner self-test                    ok                 46.8   1794.1     52.7
deep verdict judge self-test                 ok                  1.0   1747.2      1.2
make check-promise                           ok                  0.0   1746.1      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1798.6      0.0
gradle build                                 ok                780.8   1796.5      3.0
golden IR and Lean of the fixtures           ok                  4.6   1082.3      2.6
JDK/Kotlin model closure (49 roots)          ok                  3.9   1077.4      2.3
make check-roles                             ok                  0.3   1136.1      0.0
proofs                                       ok                  0.2   1450.3      0.1
review fixtures: C1-codecache-f1             ok (memoized)       0.0        -        -
review fixtures: C1-N1                       ok (memoized)       0.0        -        -
review fixtures: C1-S2-f2                    ok (memoized)       0.0        -        -
review fixtures: C1-S4-f1                    ok (memoized)       0.0        -        -
review fixtures: C1-S4                       ok (memoized)       0.0        -        -
review fixtures: C1-S5-f1                    ok                 30.1   1324.9     20.0     1.11     18.0       77/42ms
review fixtures: M0-T3b                      ok                  3.6   1100.7      1.8     none      1.8         4/1ms
review fixtures: M0-T4                       ok                  7.3   1135.7      4.7     1.14      4.1        13/9ms
review fixtures: M0-T5                       ok                 15.3   1411.8      9.5     1.10      8.5       24/11ms
review fixtures: M0-T6                       ok                 15.2   1478.9     11.3     1.10     10.2       28/16ms
review fixtures: M1-S1                       ok                 25.6   1396.4     14.7     1.12     13.0       48/24ms
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok                  0.2   1479.1      0.1
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok                 11.5   1336.7      6.5     none      6.5       28/17ms
review fixtures: M1-T6                       ok                 27.5   1015.5     19.5     1.13     17.1       35/16ms
review fixtures: M2-S1                       ok                 37.8   1174.1     22.8
review fixtures: M2-T1a                      ok                  0.1   1015.5      0.1
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok                  0.4   1561.9      0.1
review fixtures: M2-T1e                      ok                  0.2   1580.5      0.1
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok                 16.7   1337.5      8.7     1.12      7.7       42/26ms
review fixtures: M2-T3b                      ok                 31.4   1649.4     21.8     1.12     19.3       72/36ms
review fixtures: M2-T6a                      ok                 23.9   1206.8     17.4     1.14     15.3       32/20ms
review fixtures: M3-D2spike                  ok                 32.7   1442.1     23.8     1.10     21.5       46/21ms
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok                 13.5   1086.4     11.1     1.14      9.7       22/11ms
review fixtures: M3-T11                      ok                 19.1   1134.8     10.6     1.14      9.2       40/23ms
review fixtures: M3-T12                      ok                 50.4   1015.2     11.5     1.11     10.4       76/37ms
review fixtures: M3-T13a                     ok                 68.6   1649.3     29.9     1.08     27.6      131/68ms
review fixtures: M3-T16b                     ok                 21.2   1218.1     13.4     1.08     12.4       33/18ms
review fixtures: M3-T18                      ok                  0.4   1035.7      0.2     none      0.2         0/0ms
review fixtures: M3-T1a                      ok                  0.1    942.3      0.1
review fixtures: M3-T1c                      ok                 13.9    964.7     14.2     1.10     12.8       24/12ms
review fixtures: M3-T3a                      ok                  0.2    942.5      0.1
review fixtures: M3-T3b                      ok                 49.8   1015.5     35.3     1.11     31.7       76/37ms
review fixtures: M3-T3c                      ok                 35.2   1063.8     24.6
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok                 33.4   1240.3     23.9     1.08     22.0       62/25ms
review fixtures: M4-F2                       ok                  0.6   1061.3      0.3
review fixtures: M4-F4                       ok                 16.6   1052.5     10.6
review fixtures: M4                          ok                  0.2   1052.9      0.1
review fixtures: M4-T15a                     ok                  0.1   1053.2      0.1
review fixtures: M4-T15b                     ok                  0.2   1053.6      0.1
review fixtures: M4-T16b                     ok                  0.2   1053.9      0.1
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok                  0.2   1054.4      0.1
review fixtures: M4-T1c                      ok                  0.3   1054.8      0.1
review fixtures: M4-T1d                      ok                  0.1   1055.1      0.1
review fixtures: M4-T1e                      ok                  7.3   1072.8      4.4     1.14      3.9        10/5ms
review fixtures: M4-T2a                      ok                  0.9   1062.3      0.5
review fixtures: M4-T2b                      ok                  0.2   1055.5      0.1
review fixtures: M4-T3a                      ok                 23.6   1263.6     13.9     1.13     12.3       56/27ms
review fixtures: M4-T3b                      ok                  6.2   1070.3      3.3     1.14      2.9        11/6ms
review fixtures: M4-T4a                      ok                 26.8   1289.9     18.6     1.13     16.5       42/19ms
review fixtures: M4-T4b                      ok                 39.4   1409.1     24.3     1.12     21.5       68/33ms
review fixtures: M4-T6                       ok                  0.2   1056.0      0.1
review fixtures: M4-T8e                      ok                  0.2   1056.4      0.1
review fixtures: M5-deeprow-f1               ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok                 27.9   1182.6     14.0     1.11     12.6       33/17ms
review fixtures: M5-F3b-f1                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f2                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b-f3                   ok (memoized)       0.0        -        -
review fixtures: M5-F3b                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok                  2.7   1065.3      1.3
review fixtures: M5-t0warm                   ok                  7.7    950.5      1.4     none      1.4        13/8ms
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T10b-port                ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok                 14.4   1097.0      8.9     1.14      7.8       24/12ms
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok                 22.4   1196.7     14.0     1.14     12.3       36/20ms
review fixtures: M5-T1d-d3                   ok                 14.7   1101.4      9.6     1.14      8.5        22/9ms
review fixtures: M5-T1d                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok                  0.2   1056.9      0.1
review fixtures: M5-T2a                      ok                  0.2   1057.3      0.1
review fixtures: M5-T2b                      ok                 10.7   1111.7      6.1     1.13      5.3       20/11ms
review fixtures: M5-T2c                      ok                 46.3   1525.6     28.4     1.11     25.4       57/29ms
review fixtures: M5-T2d                      ok                  0.2   1057.7      0.1
review fixtures: M5-T2-f1                    ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok                  0.0   1058.0      0.0     none      0.0         0/0ms
review fixtures: M5-T8-f1                    ok                  3.0   1073.5      2.1     none      2.1         3/1ms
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
review fixtures: M6-flake8                   ok                 31.4    965.3     19.7     1.10     17.8       52/25ms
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
review fixtures: M6-S1-f4                    ok                 50.7    987.7     13.4     1.10     12.1       91/46ms
review fixtures: M6-T1a                      ok                  0.3   1058.4      0.2
review fixtures: M6-T1b                      ok (memoized)       0.0        -        -
review fixtures: M6-T1c                      ok (memoized)       0.0        -        -
review fixtures: M6-T1d                      ok                 37.9   1449.9     25.3     1.11     22.7       51/23ms
review fixtures: M6-T1e                      ok                 14.1   1115.6      9.1     1.13      8.0       28/14ms
review fixtures: M6-T2a                      ok                 43.2   1575.2     26.9     1.10     24.4       70/30ms
review fixtures: M6-T2b                      ok                 21.6   1239.8     12.1     1.12     10.8       43/17ms
review fixtures: M6-T2c                      ok                 30.6   1320.6     18.7     1.11     16.8       74/41ms
review fixtures: M6-T2d-f1                   ok (memoized)       0.0        -        -
review fixtures: M6-T2d                      ok (memoized)       0.0        -        -
review fixtures: M6-T2f                      ok                 33.8   1370.7     20.2     1.10     18.2       71/42ms
review fixtures: M6-T2g                      ok                 16.4   1128.2     10.9     none     10.9       36/17ms
review fixtures: M6-T2h                      ok (memoized)       0.0        -        -
review fixtures: M6-T3a                      ok                 22.5   1262.9     15.3     1.13     13.5       56/27ms
review fixtures: M6-T3b                      ok (memoized)       0.0        -        -
review fixtures: M6-T4a                      ok (memoized)       0.0        -        -
review fixtures: M6-T4b-f1                   ok                 31.0   1294.6     19.3     1.13     17.0       54/26ms
review fixtures: M6-T4b                      ok                 55.9   1617.8     35.4     1.08     32.6       83/42ms
review fixtures: M6-T4c                      ok                 21.1   1463.4     13.9     1.11     12.5       36/16ms
review fixtures: M6-T4e                      ok                 35.3   1561.2     16.6     1.10     15.0       59/26ms
review fixtures: M6-T5                       ok (memoized)       0.0        -        -
review fixtures: M6-T6-act                   ok                 31.6   1369.4     17.9     1.10     16.2       68/40ms
review fixtures: M6-T6                       ok                 42.0   1492.5     28.7     1.10     25.9       82/43ms
review fixtures: M7-T1b                      ok (memoized)       0.0        -        -
review fixtures: M7-T8                       ok (memoized)       0.0        -        -
review fixtures: M8-F1                       ok                  0.0   1058.7      0.0     none      0.0         0/0ms
review fixtures: M8-T1b                      ok                 19.1   1154.1      6.6     1.14      5.7       26/15ms
build of generated code                      ok               1047.6   1649.4   2311.7
keys: the proof's reading of the reports     ok (memoized)       0.0        -        -
conformance --profile quick                  ok                  4.7   1580.1      3.9
determinism check (extract, lean twice, cmp) ok                 39.2   1531.8     20.9
near-miss quick (11 programs, all compilers) ok                  1.5   1060.4      1.0
diff --profile quick, fixtures + generated   ok                 26.6    601.6     92.4
evidence --all                               ok                 21.0    574.8     76.0
coverage rule (achates coverage)             ok                  2.0   1794.3      0.9
licenses of the public fixtures (achates licenses check) ok                  4.8   1794.2      2.3
review fixtures: M1-T4b                      ok                 13.4    550.4     15.7     none     15.7         0/0ms
review fixtures: M3-T2                       ok                  3.9    550.9      4.1     none      4.1         0/0ms
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-T10b                     ok (memoized)       0.0        -        -
gradle daemons                               accounting            -        -     13.9
the gate's own shell                         accounting            -        -   1248.7
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    150.5  took   1.4  cpu   0.9  factor 1.12
  at    172.0  took   2.0  cpu   0.9  factor 1.13
  at    194.0  took   1.5  cpu   0.9  factor 1.08
  at    215.6  took   1.7  cpu   0.9  factor 1.08
  at    237.3  took   1.6  cpu   0.9  factor 1.10
  at    259.0  took   1.5  cpu   0.9  factor 1.10
  at    280.6  took   1.7  cpu   0.9  factor 1.12
  at    302.4  took   1.6  cpu   0.9  factor 1.11
  at    324.0  took   1.4  cpu   0.9  factor 1.10
  at    345.4  took   1.5  cpu   0.9  factor 1.11
  at    367.0  took   1.6  cpu   0.9  factor 1.11
  at    388.6  took   1.4  cpu   0.9  factor 1.10
  at    410.1  took   1.5  cpu   0.9  factor 1.12
  at    431.7  took   1.6  cpu   0.9  factor 1.13
  at    453.4  took   1.4  cpu   0.9  factor 1.10
  at    474.8  took   1.9  cpu   0.9  factor 1.12
  at    496.8  took   1.7  cpu   0.9  factor 1.11
  at    518.5  took   1.6  cpu   0.9  factor 1.13
  at    540.2  took   1.5  cpu   0.9  factor 1.13
  at    561.8  took   1.6  cpu   0.9  factor 1.12
  at    583.4  took   1.5  cpu   0.9  factor 1.08
  at    604.9  took   1.4  cpu   0.9  factor 1.14
  at    626.4  took   1.7  cpu   0.9  factor 1.11
  at    648.2  took   1.6  cpu   0.9  factor 1.14
  at    669.9  took   1.6  cpu   0.9  factor 1.14
  at    691.5  took   1.5  cpu   0.9  factor 1.13
  at    713.0  took   1.4  cpu   0.9  factor 1.14
  at    734.5  took   1.8  cpu   0.9  factor 1.14
  at    756.4  took   1.5  cpu   0.9  factor 1.11
  at    777.9  took   1.0  cpu   0.9  factor 1.11
  at    798.9  took   1.5  cpu   0.9  factor 1.13
  at    820.5  took   1.3  cpu   0.9  factor 1.11
  at    841.9  took   1.6  cpu   0.9  factor 1.10
  at    863.5  took   1.2  cpu   0.9  factor 1.11
  at    884.7  took   0.8  cpu   0.9  factor 1.07
  at    905.6  took   0.9  cpu   0.9  factor 1.11
  at    926.5  took   0.8  cpu   0.9  factor 1.07
  at    947.4  took   0.9  cpu   0.9  factor 1.07
  at    968.3  took   0.9  cpu   0.9  factor 1.10
  at    989.2  took   1.0  cpu   0.9  factor 1.07
  at   1010.3  took   0.9  cpu   0.9  factor 1.10
  at   1031.3  took   0.8  cpu   0.9  factor 1.08
  at   1052.1  took   1.0  cpu   0.9  factor 1.10
  at   1073.1  took   0.9  cpu   0.9  factor 1.11
  at   1094.1  took   0.8  cpu   0.9  factor 1.09
  at   1114.9  took   0.9  cpu   0.9  factor 1.11
  at   1135.9  took   0.8  cpu   0.9  factor 1.09
  at   1156.8  took   0.8  cpu   0.9  factor 1.06
  at   1177.6  took   0.9  cpu   0.9  factor 1.13
  at   1198.5  took   0.5  cpu   0.8  factor 1.00
  at   1219.1  took   1.1  cpu   0.9  factor 1.08
  at   1240.3  took   1.1  cpu   0.9  factor 1.08
  at   1266.0  took   0.5  cpu   0.8  factor 1.01
total FAILED, over budget wall=1266.0 budget=600 limit=1800.0 C=4694.4 f=1.00 judged=4694.4 Q=4/1 S=2400.0 (wall over the budget)
make: *** [Makefile:22: gate] Error 1
```

Final explicit `make t0 > build/m8-t5e-resume-t0.log 2>&1` passed:
wall **5.6 s**, judged CPU **6.9 s** against share **240.0 s**; every
step ok, no limit stop. The commit hook must also pass its own `make t0`.

Raw resumed evidence remains under `build/`, outside git. These are the
commands' complete logs, not committed dumps:

| Path | Bytes | SHA-256 |
|---|---:|---|
| `build/m8-t5e-resume-warmup.log` | 0 | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `build/m8-t5e-resume-library.log` | 33315 | `f7712829cbc3439b15d37a239dbffbba697d35d6e715cdf356a715cdcf1ce5e6` |
| `build/m8-t5e-resume-proofs.log` | 35787 | `63830168fce6a4101cd447bf370b9af913e3b6c32fc0361ecd33b68fad082641` |
| `build/m8-t5e-resume-statements.log` | 96 | `4fbe061560ad7af33ed90d32c7213979f69d3962097345b70454b8f6a8dec4fa` |
| `build/m8-t5e-resume-statements-draft.log` | 96 | `4fbe061560ad7af33ed90d32c7213979f69d3962097345b70454b8f6a8dec4fa` |
| `build/m8-t5e-resume-gate.log` | 1671477 | `d36c3f80b988191f55f432ebc7ad638869bbd90e3257ef7554572888108698a7` |
| `build/m8-t5e-resume-gate-meta.json` | 370 | `740223730e03daeac4500abd6369b8a953cdec0bd58c13a7d490a12acddb6cd0` |
| `build/m8-t5e-resume-t0.log` | 2187 | `3c67fc6d4908a590eb5fc912f240e4d0230b0145d84c1e9f6b98c2c535fbd7e5` |

## Required reviewer step

Order step 6f on M8-T5, verbatim:

```markdown
   - 6f. **M8-T5e** (builder-trusted, S2, from `main`); its gate read as its entry says (`review/M8-T1b` red by rule, nothing else); then the **reviewer's round on `M8-T5e`** (`ops/finish -r M8-T5e`: the diff against `docs/notes/m8-t5b-binding.md` as amended; the two `set_option achates.modelModules` lines of `tests/fixtures/review/M8-T1b` removed and its comment amended, the set's layout being what the rule gives; fixtures under `tests/fixtures/review/M8-T5e/` as the reviewer will); then `ops/finish M8-T5e` (the merge gate green).
```

The reviewer performed the fixture amendment in `e51513cd2`, with the
assertions unchanged. The resumed gate above is accepted with no exception.
The blocker is marked answered in place in `STATUS.md`, M8-T5e is under
"Done this milestone", and `docs/reviews/M8-T5e.md` requests the remaining
reviewer round with this step quoted verbatim. The reviewer may add the
fixtures under `tests/fixtures/review/M8-T5e/` as the step provides.

## Raw evidence (not committed)

| Path | Bytes | SHA-256 |
|---|---:|---|
| `build/m8-t5e-warmup.log` | 0 | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `build/m8-t5e-library.log` | 33586 | `2f272bc22dee974d54f36ac3f545aed66adc612f17d4f697bf37fd91d319b9ef` |
| `build/m8-t5e-proofs.log` | 35704 | `09462ce833b4a32d4a18c0fe41fb558898b30c0e6e41a8e35a0adf34bd71a7c6` |
| `build/m8-t5e-statements.log` | 96 | `4fbe061560ad7af33ed90d32c7213979f69d3962097345b70454b8f6a8dec4fa` |
| `build/m8-t5e-statements-draft.log` | 96 | `4fbe061560ad7af33ed90d32c7213979f69d3962097345b70454b8f6a8dec4fa` |
| `build/m8-t5e-snapshot.py` | 1998 | `5e76e5c7b761af8d9d9f332bfa38017b5bc5b5343be88d622a0ba1d6569f43d6` |
| `build/m8-t5e-snapshot.log` | 529 | `db5553a8c488f13c412c54012bc2e42294e090141208a3dc0c9b1c1dd5bd2cc6` |
| `build/m8-t5e-probes.py` | 4823 | `ea1cc1498a0d236743ddb2f6a8b950dd6f6c251a5aa366e13dd4ef2fd7e02d8e` |
| `build/m8-t5e-probes.log` | 1488 | `bea3af932a9f1e078418c9f5d4995ed52558b7c4bae012687926755e6e632698` |
| `build/m8-t5e-snapshot/build/m8-t5e/build.log` | 34616 | `0c7d73375930e1b483982866b722f727b11ddd284ee5bd45beb720aca75926aa` |
| `build/m8-t5e-snapshot/build/m8-t5e/statements.log` | 81 | `30189466b2990240bac3e77de04a66a6d77c6be6b10a5ba94ba79e7a60be7290` |
| `build/m8-t5e-snapshot/build/m8-t5e/axioms.log` | 102629 | `3874784cd070079f849213b802713433a5dc984aefa815c63e79a7b2b8aff96d` |
| `build/m8-t5e-snapshot/build/m8-t5e/audit.log` | 2662 | `becc03230aee7fee1054631dbdba3c3430dc89aa0119a138f48ac7d9799b8af9` |
| `build/m8-t5e-gate.log` | 429378 | `08a696ddb9386696b37b0387085999befe511a782999d6bba20801bb61b8af5c` |
| `build/m8-t5e-final-t0.log` | 2300 | `5b688b3bc259acb0f0a93bd2d93b7d5d16ce4a069097a0c43611d35033fa5ac8` |
| `build/m8-t5e-final-t0-retry.log` | 2207 | `a375903e9bf2b8f4dcffc85af0a96f32121ee3912badf3efe744b5edb5aa9c91` |
