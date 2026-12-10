# M4-T2a step-5 activation, fifth attempt

2026-10-08 UTC, builder-trusted, baseline `4f70ab93` on M4-T2a.
Round-4 trusted code approval is `c327de5b`; the nine-file evidence
refresh remains `b15dce5c`. Reviewer owner repairs `f2a0e82c`/`4f70ab93`
close A11–A13 and repair the M1-S1 reading and M3-T6 plant. Their scratch
activation passes 53 of 54 sets; the last, M3-T13a, passes on the branch
and fails only where the ignored scratch root has no git listing.

## Activation scope and inspected outputs

Main `d9594d82` is already merged at `28e634ee`. The merge-tree check is
conflict-free and `git merge main` reports already up to date. No new
product, fixture, promise, governance or comparison change is made.

Saved SHA-256 hashes of all 7,936 existing expected files and baseline
STATUS in `build/m4-t2a-s5-fifth/`. Inserted provisional Done lines for
M4-T1c/M4-T2a; removed exactly 258 waiting lines whose task lists are the
ten pipeline tasks, plus their obsolete comment. Kept the heading,
first comment and all 23 other waiting lines (M4-R2, and the 22 also
naming M4-T16e).

Before/after fixture inventories select 1,274 newly active parts,
417 new pairs and 2,201 method entries: 144 javac, 144 ECJ, 122 kotlinc,
seven assembler. No previously active pair changes its selected ids.
Generation adds 417 IR documents, 417 manifests, 2,085 Lean modules and
417 evidence results: exactly 3,336 files. All 7,936 old hashes hold.
Every pair has all eight files; each manifest digest matches its IR;
every selected method has a manifest/evidence row and the same verdict.

Read every new file through the output audit: parsed the IR, manifests
and evidence, read all Lean bytes, and compared all 3,336 byte for byte
to the reviewer's independently checked scratch activation
`build/rv2a5/root/`. All equal. Inspected representative bodies:
FieldOps constructor moves a fresh zero-length array into fA and field
operations return the updated receiver; OwnArgsDisjoint passes the
summary's disjoint footprints and writes its returned tree back;
NamesOverloadArray quotes array-descriptor overload names. These follow
IR L19/L30–L39/7.1, ownership call/field rules, and naming's M4 calls,
overloads and dependency order. The selected manifest entries are
1,659 ACCEPTED and 542 REJECTED. New evidence has 2,201 passes:
1,659 diff+monitor, 353 none, 132 monitor, 29 shared-vs-copied,
28 static-write. IdentityHashCode's shared/copied witness and the
repaired ALIAS_ARGS witnesses report observable violations; record
calls retain INVOKEDYNAMIC and their refused closure records.

The activation setup initially matched task ids in attribution text
as well as in task lists, and its count assertion stopped before any
STATUS edit. The unchanged baseline build/golden commands then ran
and passed. The corrected setup reads only the task-list column;
all assertions and the explicit activation commands above pass.

## Foreground verification

Logs and command timing JSON: `build/m4-t2a-s5-fifth/`.
T1/T2 tables are recorded here for triage to transfer to
`docs/runs/M4.md`, outside builder-trusted's allowed paths.

| Command | Result | Wall seconds |
|---|---|---:|
| ./gradlew :frontend:lift:test :frontend:structure:test --console=plain | lift/structure acceptance pass | 80.778 |
| bin/achates fixtures build --out build/fixtures | 1,409 pairs, zero errors | 5.239 |
| bin/achates fixtures golden --update | 2,919 new goldens, old files unchanged | 7.96 |
| bin/achates evidence --all --update | 9,866 pass; 417 new evidence results | 157.105 |
| bin/achates fixtures golden | 1,409 IR/manifests, 7,045 Lean modules equal | 7.027 |
| bin/achates evidence --all | 1,409 results equal; 9,866 pass, zero pending/fail | 125.163 |
| bin/achates fixtures lint | 965 valid; 151 permitted waiting parts, zero errors | 0.894 |

The waiting audit confirms all 151 waiting parts are in the 23
permitted paths; none is outside M4-R2 or an M4-T16e line.

## Single foreground gate and affected deep

The single foreground `make gate` exits 2 at **604.1/600 s**, only
over budget: every completed step ok, no assertion failure or OVER CAP.
M3-T3c passes its six checks on all 1,409 documents / 9,866 entries.
M3-T12, full Gradle build, runtime/proofs/conformance build, coverage
725/725 and licenses pass. Probe factors 3.50–3.97. Gate not rerun.

Cancelled steps: M3-T4a, M2-T6a, generated-code build (JOBS=3),
M2-T2b and M4-T4b (the last has no slice). Each runs once alone,
in the foreground, before affected deep.

```text
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.4        -        -
install the achates command                  ok                  0.2    598.0      0.3
achates fixtures lint                        ok                  0.8    597.1      0.8
achates fixtures build                       ok                  6.2    596.2      6.6
achates fixtures list                        ok                  0.7    589.9      0.9
no forbidden keyword in AchatesExec          ok                  0.0    589.2      0.0
mutation runner self-test                    ok                  7.2    589.2      9.6
make check-promise                           ok                  0.0    581.9      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    598.5      0.0
review fixtures: M3-T4a                      OVER BUDGET       505.4    504.7    147.7
review fixtures: M2-T6a                      OVER BUDGET       110.6    110.1     32.3
build of generated code                      OVER BUDGET       506.8    506.4    277.8
review fixtures: M2-T2b                      OVER BUDGET       175.3    174.9     18.5
gradle build                                 ok                  6.2    597.1      1.0
review fixtures: M3-T12                      ok                395.1    506.3     67.9     3.50     19.3 3950/674994ms
review fixtures: M3-T3c                      ok                330.6    506.1    115.9     3.50     33.0 3305/561182ms
review fixtures: M4-T4b                      OVER BUDGET         0.0      0.0      0.0
coverage rule (achates coverage)             ok                  6.7    589.2      4.3
licenses of the public fixtures (achates licenses check) ok                  0.8    589.2      0.4
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     93.6  took  18.6  cpu   7.3  factor 3.73
  at    132.3  took  17.3  cpu   7.2  factor 3.67
  at    169.7  took  17.3  cpu   7.5  factor 3.81
  at    207.1  took  19.5  cpu   7.8  factor 3.97
  at    246.6  took  18.4  cpu   7.1  factor 3.63
  at    285.0  took  17.2  cpu   7.6  factor 3.84
  at    322.2  took  17.5  cpu   7.5  factor 3.79
  at    359.7  took  22.1  cpu   6.9  factor 3.50
  at    401.8  took  23.2  cpu   7.3  factor 3.72
  at    445.0  took  25.1  cpu   7.8  factor 3.96
  at    490.2  took  21.6  cpu   7.2  factor 3.65
  at    531.8  took  28.0  cpu   7.5  factor 3.80
  at    579.8  took  21.7  cpu   7.1  factor 3.60
total                                        FAILED, over budget    604.1    600.0
```

The 9,999-program scale generator is the person's step
(M4-genrun1/M4-genrun2), never this task's. The affected inventory
includes generated units, so the existing ignored task CLI wrapper
uses gen-step's documented ACHATES_CLI override to refuse only that
scale invocation with exit 125 and an explicit NOT RUN message.
All required checks keep their commands, inputs and comparisons.

## Cancelled steps alone

The gate's C1 JVM options and ACHATES_NO_REBUILD=1 are retained.
Commands run sequentially in the foreground, once each.

| Command | Result | Wall seconds |
|---|---|---:|
| bash tests/fixtures/review/M2-T6a/run.sh . | pass | 25.166 |
| bash tests/fixtures/review/M3-T4a/run.sh . | pass | 33.288 |
| bash tests/fixtures/review/M2-T2b/run.sh . | pass | 26.183 |
| bash tests/fixtures/review/M4-T4b/run.sh . | pass | 25.957 |

The four review sets pass: M2-T6a (1,409 goldens, four new plants),
M3-T4a (1,409 packages, random documents and plants), M2-T2b
(structure comparisons and plants), M4-T4b (bridge formats, heap
semantics, random objects and power checks). Generated-code build
passes at JOBS=3: 903 packages, 256 recorded passes, 647 built
without warnings; every executable lists its registry, planted faults pass.
Wall time 787.045 s. All five cancelled steps pass once alone.
The gate is not rerun.

Review sets with no reported gate outcome (48):

M0-T3b, M0-T4, M0-T5, M0-T6, M1-S1, M1-S2, M1-T1a, M1-T1d, M1-T2, M1-T3, M1-T4b, M1-T6, M2-S1, M2-T1a, M2-T1c, M2-T1d, M2-T1e, M2-T2a, M2-T3a, M2-T3b, M3-D2spike, M3-R2, M3-S1, M3-T11, M3-T13a, M3-T16b, M3-T18, M3-T1a, M3-T1c, M3-T2, M3-T3a, M3-T3b, M3-T6, M4-T15a, M4-T15b, M4-T16b, M4-T16c, M4-T16d, M4-T1a, M4-T1c, M4-T1d, M4-T1e, M4-T2a, M4-T2b, M4-T3a, M4-T4a, M4-T6, M4-T8e.

Other checks without a gate outcome: full golden comparison,
check-roles, quick conformance, determinism, quick differential and
evidence --all. Golden/evidence/lint acceptance passes separately;
these unreported gate outcomes are not claimed green. Affected deep
is still to run and includes its own whole-check gate portion.

## Affected deep run

Ran `AFFECTED=1 make deep` once in the foreground, with only the
explicitly excluded scale generator routed through gen-step's
ACHATES_CLI override. The whole-check portion runs fresh and has no
600-second tier budget; lifter/structurer and other affected module
deep tests, deep conformance and deep differential follow. No review
set's optional --deep part is selected in affected mode.

## Disallowed deep result and mandatory stop

The single foreground affected deep run exits 2 at **1,956.7 s**,
not budget-only. It fails in its gate portion: reviewer M3-T13a
check 6 fails, and M1-S1, M2-T3b, M3-T3b and M4-T2b exceed their
60 CPU-second caps, with all assertions passing. No tier rerun.
This is step 5.6's stop; no activation change is committed.

**A14, reviewer:** the actual branch passes check 8 (git listing and
build script keys). The failed check is tools/det-tools.sh's reuse
control. tier_deep invokes GATE_FRESH=1 tier_gate, and determinism.sh
lines 14/81 explicitly ignore records under that flag. det-tools.sh
sets its own stub CLI/cache but never resets the inherited flag for
its cache-reuse control. Run 4 expects four total stub calls and a
recorded pass; fresh mode makes eight calls. Run 5 expects eight total
after the changed jar; fresh mode makes twelve. Two control FAIL lines
and the set's misleading summary about a pass with no jar produce
one set failure. All 19 runtime-key probes, pack/fresh test, perimeter,
failed-unzip tests, locking tests and check 8 pass.

After restoration, diagnostic of **this failed check alone**, unchanged:
GATE_FRESH=1 reproduces exit 1 in 0.247 s, twelve total stub calls;
GATE_FRESH=0 passes in 0.229 s, eight total stub calls. No tier or whole
set is repeated, no product or fixture changes, no comparison relaxed.
The tool itself overrides ACHATES_CLI, so the task's scale-exclusion
wrapper does not cause this failure. The reviewer derives isolation
of the memo-reuse control from docs/testing.md section 8, preserving
both the explicit fresh-mode checks and changed-jar invalidation.
Never clear freshness for the real deep tier. No product or golden
finding established.

**A15, triage/operator:** these caps remain disallowed red. No cap,
probe, input count, comparison or JVM setting is changed, and none of
these sets is retried after the failed deep tier. The normal deep JVM
settings are those of scripts/gate.sh (the short_jvm comment explicitly
leaves deep at its defaults); standalone gate follow-ups used the gate's
C1 settings. The table, factors and throttle deltas are the evidence
for diagnosis, not permission to relax a cap.

| Set | CPU seconds | Factor | Judged seconds | Throttled periods/ms |
|---|---:|---:|---:|---|
| M1-S1 | 167.6 | 1.22 | 136.4 | 3723/695225ms |
| M2-T3b | 127.8 | 1.22 | 104.0 | 2349/436335ms |
| M3-T3b | 139.8 | 2.31 | 60.5 | 3185/600459ms |
| M4-T2b | 115.3 | 1.22 | 93.8 | 3830/717269ms |

```text
tier deep: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.4        -        -
install the achates command                  ok                  0.3     none      0.5
achates fixtures lint                        ok                  0.6     none      1.2
achates fixtures build                       ok                  3.8     none      7.5
achates fixtures list                        ok                  1.3     none      2.4
no forbidden keyword in AchatesExec          ok                  0.0     none      0.0
mutation runner self-test                    ok                 15.6     none     15.1
make check-promise                           ok                  0.1     none      0.1
lake build AchatesExec AchatesProof conformance ok                  0.1     none      0.0
review fixtures: M3-T13a                     FAILED (1)        210.4     none     74.6
review fixtures: M0-T5                       cancelled             -        -        -
review fixtures: M1-S1                       OVER CAP          373.6     none    167.6     1.22    136.4 3723/695225ms
review fixtures: M1-T1d                      ok                121.7     none     50.2     1.29     38.9 1197/197077ms
review fixtures: M1-T2                       cancelled             -        -        -
review fixtures: M2-T1a                      ok                312.0     none    111.3     3.49     31.8 3111/565045ms
review fixtures: M2-T1d                      ok                242.9     none    113.8     2.31     49.2 2420/456023ms
review fixtures: M2-T1e                      ok                200.6     none     90.8     2.31     39.3 1997/374386ms
review fixtures: M2-T2a                      ok                 93.2     none     35.9     1.29     27.7  922/149780ms
review fixtures: M2-T2b                      ok                312.1     none    111.8     2.99     37.3 3116/534693ms
review fixtures: M2-T3b                      OVER CAP          236.1     none    127.8     1.22    104.0 2349/436335ms
review fixtures: M2-T6a                      ok                264.3     none     93.0     2.99     31.0 2639/454009ms
review fixtures: M3-D2spike                  ok                364.3     none    134.7     3.34     40.2 3633/651866ms
review fixtures: M3-R2                       ok                608.7     none    170.3     3.25     52.2 6073/1055242ms
review fixtures: M3-T1a                      ok                 88.6     none     51.4     1.29     39.8  875/138607ms
review fixtures: M3-T3a                      ok                280.8     none     83.8     3.46     24.2 2807/531518ms
review fixtures: M3-T3b                      OVER CAP          319.4     none    139.8     2.31     60.5 3185/600459ms
review fixtures: M3-T4a                      ok                627.4     none    169.7     2.99     56.7 6266/1071698ms
review fixtures: M3-T6                       ok                207.7     none     65.9     1.22     53.6 2065/382024ms
review fixtures: M4-T16c                     cancelled             -        -        -
review fixtures: M4-T1d                      ok                174.4     none     74.0     3.14     23.5 1744/328202ms
review fixtures: M4-T2b                      OVER CAP          384.3     none    115.3     1.22     93.8 3830/717269ms
review fixtures: M4-T3a                      ok                182.1     none     62.5     1.29     48.3 1810/318397ms
review fixtures: M4-T4b                      ok                431.2     none    138.8     3.25     42.6 4308/735617ms
build of generated code                      ok                416.2     none    264.5
conformance --profile quick                  ok                 49.3     none     27.8
diff --profile quick, fixtures + generated   ok                586.4     none    340.6
coverage rule (achates coverage)             ok                 15.3     none     14.2
licenses of the public fixtures (achates licenses check) ok                  2.6     none      1.7
review fixtures, left-out paths and --deep   skipped (AFFECTED)        -        -        -
near-miss suite                              skipped (M4)          -        -        -
mutation analysis                            skipped (M5)          -        -        -
real-world corpora                           skipped (M7)          -        -        -
proof regression (make proofs)               skipped (M8)          -        -        -
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    100.5  took  18.7  cpu   6.9  factor 3.51
  at    139.2  took  27.4  cpu   7.6  factor 3.84
  at    186.6  took  23.3  cpu   7.5  factor 3.82
  at    230.0  took  17.0  cpu   6.3  factor 3.21
  at    266.9  took  25.3  cpu   7.3  factor 3.70
  at    312.2  took  18.5  cpu   7.0  factor 3.54
  at    350.8  took  13.6  cpu   5.9  factor 2.99
  at    384.4  took  19.9  cpu   6.8  factor 3.45
  at    424.4  took  20.8  cpu   6.9  factor 3.53
  at    465.1  took  21.0  cpu   6.8  factor 3.46
  at    506.1  took  18.6  cpu   6.7  factor 3.39
  at    544.8  took  17.1  cpu   6.8  factor 3.44
  at    581.9  took  21.5  cpu   7.3  factor 3.73
  at    623.4  took  17.2  cpu   6.4  factor 3.25
  at    660.7  took  19.3  cpu   7.2  factor 3.65
  at    700.1  took  21.0  cpu   7.2  factor 3.67
  at    741.1  took  16.8  cpu   6.6  factor 3.34
  at    777.9  took  19.0  cpu   6.6  factor 3.37
  at    817.0  took  19.5  cpu   7.5  factor 3.79
  at    856.5  took  30.0  cpu   6.9  factor 3.49
  at    906.5  took  18.6  cpu   7.0  factor 3.57
  at    945.2  took  28.8  cpu   7.4  factor 3.75
  at    994.1  took  20.0  cpu   7.0  factor 3.54
  at   1034.2  took  22.4  cpu   7.1  factor 3.59
  at   1076.7  took  24.6  cpu   7.3  factor 3.71
  at   1121.4  took  17.5  cpu   6.1  factor 3.08
  at   1159.0  took   8.9  cpu   2.4  factor 1.22
  at   1187.9  took  31.4  cpu   7.7  factor 3.90
  at   1239.3  took  24.1  cpu   7.5  factor 3.81
  at   1283.5  took  18.2  cpu   6.2  factor 3.15
  at   1321.7  took  17.2  cpu   6.8  factor 3.45
  at   1359.0  took  18.3  cpu   7.3  factor 3.72
  at   1397.3  took  21.3  cpu   7.5  factor 3.80
  at   1438.7  took  24.8  cpu   7.2  factor 3.66
  at   1483.6  took  20.8  cpu   7.2  factor 3.67
  at   1524.4  took  46.7  cpu   7.2  factor 3.67
  at   1591.2  took  17.9  cpu   6.8  factor 3.46
  at   1629.2  took  15.3  cpu   4.5  factor 2.31
  at   1664.5  took  20.6  cpu   6.3  factor 3.20
  at   1705.1  took   8.4  cpu   2.5  factor 1.29
  at   1733.5  took  10.4  cpu   3.8  factor 1.92
  at   1764.0  took  16.9  cpu   6.9  factor 3.53
  at   1800.9  took  18.2  cpu   7.4  factor 3.75
  at   1839.1  took  15.9  cpu   7.1  factor 3.59
  at   1875.0  took  15.9  cpu   6.5  factor 3.33
  at   1910.9  took  16.3  cpu   6.2  factor 3.14
total                                        FAILED           1956.7     none
```

Cancelled: M0-T5, M1-T2 and M4-T16c. Because the tier has disallowed
red, the budget-only follow-up rule does not apply and they are not
rerun. Review sets with no deep-tier outcome (30):

M0-T3b, M0-T4, M0-T6, M1-S2, M1-T1a, M1-T3, M1-T4b, M1-T6, M2-S1, M2-T1c, M2-T3a, M3-S1, M3-T11, M3-T12, M3-T16b, M3-T18, M3-T1c, M3-T2, M3-T3c, M4-T15a, M4-T15b, M4-T16b, M4-T16d, M4-T1a, M4-T1c, M4-T1e, M4-T2a, M4-T4a, M4-T6, M4-T8e.

Other unreported deep gate checks: full Gradle build, full golden
comparison, check-roles, determinism and evidence --all. All acceptance
checks and full Gradle build already pass separately/in the original
gate; unreported deep outcomes are not claimed green. Quick conformance
passes. Quick differential passes 9,862 methods in 1,124 units,
2,083,650 rows, zero mismatches/errors or not-modeled methods, all memoized.
The generated-code build passes (416.2 s), coverage is 725/725, licenses pass.

**Not started:** affected module deep tests (CLI, emit, lift, own,
structure), deep conformance, deep differential and the scale generator.
The generator's task wrapper was not reached; no check was skipped by it.

## Restoration and handoff

Saved the final activation STATUS and output audits in the ignored run
directory, then deleted only the exact 3,336 audited additions. Restored
all provisional Done/waiting edits from the baseline STATUS. All 7,936
baseline expected files have their original hashes; expected-tree diff
is empty. M4-T2a stays under Tasks in progress. A14 is a reviewer step
on this branch; A15 needs triage/operator diagnosis under the fixed
rules. Final Done, activation commit and round-2 request remain blocked.
The continuation restarts step 5 after these owners close the findings.
Restored acceptance and final T0 are recorded below when completed.

## Restored acceptance and final checks

| Command | Result | Wall seconds |
|---|---|---:|
| bin/achates fixtures golden | 992 IR/manifests, 4,960 Lean modules equal | 6.45 |
| bin/achates evidence --all | 992 results equal, 7,665 methods pass, zero pending/fail | 16.604 |
| bin/achates fixtures lint | 965 valid, zero errors; original waiting parts restored | 1.091 |

Final foreground `make t0` passes **5.5/60 s** (5.557 s command wall),
all steps ok. `make check-roles` passes (4.253 s). The handoff
commit uses the normal hooks; no bypass.
No source, fixture, expected output, promise or governance change is
left by this session. Only STATUS, this handoff, its exact findings
and the review prerequisite handoff are committed. Never push.

```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.1        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.2     57.9      0.3
achates fixtures lint                        ok                  0.6     57.7      0.8
achates fixtures build (--affected)          ok                  0.6     57.0      0.9
achates fixtures list                        ok                  0.7     56.4      1.0
golden IR and Lean of the fixtures (--affected) ok                  0.6     55.6      0.9
lake build AchatesExec                       ok                  0.1     58.8      0.0
achates diff --affected --profile smoke      ok                  0.3     54.9      0.5
total                                        ok                  5.5     60.0
```
