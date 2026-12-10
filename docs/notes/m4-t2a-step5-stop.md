# M4-T2a step 5: activation stopped before evidence judgment

2026-10-07, builder-trusted. Activation baseline: b15dce5c, after the
separate nine-file / 14-method pre-activation evidence refresh. Round 4
approved the trusted repair at c327de5b. Main b976acc4 is already merged:
merge-tree is clean and git merge main says Already up to date.

## Commands and allowed output before the stop

The exact acceptance command
./gradlew :frontend:lift:test :frontend:structure:test --console=plain
passes (2.775 s wall, Gradle 2 s; 459 lift / 305 structure tests, reused
from the build cache). No product code changes in this session.

In the working tree, removed exactly the 258 waiting lines whose task
set is the ten pipeline tasks, plus their obsolete M4-plan comment.
Preserved the section heading, first syntax comment, all 22 lines that
also name M4-T16e and the M4-R2 line. Wrote provisional M4-T1c/M4-T2a
Done lines, not committed.

| Foreground command | Result | Wall seconds |
|---|---|---:|
| fixtures build --out build/fixtures | 1,409 built, 151 waiting parts, zero errors; 1,356 compile memos, zero compiled | 4.474 |
| fixtures golden --update | 1,409 IR / 1,409 manifests / 7,045 Lean modules; 2,919 new files | 29.506 |
| evidence --all --update | exit 1; unchecked open-class shape exception, no results written | 16.971 |

The newly active set has 1,274 parts and 417 (fixture, compiler) pairs. The 2,919 golden
files are exactly seven per pair. All 7,936 pre-existing expected files
are byte-for-byte unchanged (SHA-256 inventory), and porcelain lists only
untracked additions under expected/. Evidence aborts before its judgment
loop, so completeness including evidence is not claimed.

## A1: reviewer-owned header

Newly active tests/fixtures/review/M4-T1c/FieldRules.java:8 declares
review.FieldRules#both(Lreview/Shadow;)I ACCEPT with diff+monitor under
javac and ECJ. Both generated manifests reject it with
UNSUPPORTED_TYPE:Lreview/Shadow;. The IR declares review.Shadow of kind
class with super review.Plain; Plain is kind class, super Object, and has
the analysed subclass Shadow. docs/ownership.md section 3 requires a
leaf's superclass to be Object, regardless of how few subclasses it has.
Shadow therefore is open, and the parameter is unsupported. The checker
agrees with the text. The existing L32 field-resolution IR pin can still
stand: lifting a method is not accepting its ownership.

Owner: reviewer on this branch; derive the header again from the type
rule, preserving its independent lifter pin. No fixture or pin edited.

## A2: builder-owned harness diagnostic

The failing command prints:

    java.lang.IllegalStateException: achates.value.ValueFormatException:
    unsupported-type: class review.Shadow is not read in achates-value/0.1:
    the class is not in the table
        at achates.cli.DiffUnits.shapes(DiffUnits.java:234)
        at achates.cli.DiffUnits.fixtures(DiffUnits.java:188)
        at achates.cli.EvidenceCommand.call(EvidenceCommand.java:146)

DiffUnits.fixtures selects ids from the ACCEPT header; shapes prepares
every selected lifted reference method, even when its manifest rejects.
HarnessShapes.of correctly excludes OPEN class records from the value
table, then parses the descriptor using that table (line 36).
ValueType.read refuses a descriptor not in the table (line 179).
The codec refusal is sound; the uncaught preparation error prevents
evidence from reporting the header/manifest contradiction as promised
by fixture-format sections 3.2 and 6.2 / PLAN 9.4.

Owner: builder in frontend/cli on this branch. Preserve exact verdict
comparison and refusal; report the failed verdict before preparing an
unsupported differential. No harness or codec edit in this role.

## Stop and restoration

The task's A stop rule applies at step 5.3. Evidence did not produce
a summary or any result file. Restored STATUS exactly to the committed
refresh baseline and removed exactly the 2,919 new golden files, using
the pre-attempt inventory; all 7,936 existing files still match.
No activation product/output, Done or waiting change is committed.
The activation check 4, activation gate, affected deep, activation
commit and round-2 activation request are unstarted. The generator step
is the person's and was not run.

Ignored diagnostic files remain within this worktree under build/:
m4-t2a-s5-{before,active}-list.json, before-expected.json,
removed-waiting.json, new-pairs.json, created-files.json,
candidate-status.md, FieldRules-{javac,ecj}.{ir,manifest}.json;
logs are m4-t2a-s5-{modules,build,golden-update,evidence-update}.log.
No other worktree or checkout was changed, no push.

The separately committed refresh is preserved. Its unchanged reviewer
judge passes all methods; reviewer confirmation of that refresh and
the A1 header prerequisite are requested before retrying activation.
Restored-tree acceptance, one handoff gate and final T0 follow below.
T1/T2 output is recorded in this role's allowed notes path for triage
to transfer to docs/runs/M4.md.

## Restored-tree acceptance and single handoff gate

After restoring activation, the exact golden/evidence/lint acceptance
chain exits 0: 992 IR documents, 992 manifests and 4,960 Lean modules
equal; 992 evidence files equal, all 7,665 methods pass, zero pending,
fail or stale/missing result; lint has 965 valid files, zero errors and
1,425 waiting parts. Golden comparison takes 7.183 s wall. This checks
the separately committed refresh and the restored inactive fixtures;
it does not validate activation.

One foreground make gate on the restored tree exits 2 at 603.7/600 s:
**not budget-only**, because M1-S1 and M3-T4a exceed their 60 CPU-second
caps. M1-S1: 131.6 CPU s, factor 2.08, 63.2 judged, throttled
2,440 periods / 398,951 ms. Its 4,530 checks pass, zero failed;
142 object forms agree. M3-T4a: 91.2 CPU s, factor 1.00, 91.2 judged,
throttled 2,907 periods / 445,026 ms; all assertions pass. Every other
completed assertion passes. Recorded for triage/operator, not treated
as a green gate and not rerun.

Gradle and generated code builds pass. Quick differential passes
all 8,203 methods / 1,784,377 rows, zero mismatch/error/not-modeled,
all memoized.

Cut at remaining slices: M2-T6a, M2-T3b, M3-T6, M2-T1a.
M3-T3a receives zero time. The 35 unstarted sets are:

M0-T3b, M0-T4, M0-T5, M0-T6, M1-S2, M1-T1a, M1-T1d, M1-T2, M1-T3, M1-T4b, M2-S1, M2-T1c, M2-T1d, M2-T1e, M2-T2a, M2-T3a, M3-S1, M3-T11, M3-T13a, M3-T16b, M3-T18, M3-T1a, M3-T1c, M3-T2, M4-T15a, M4-T15b, M4-T16b, M4-T16c, M4-T1a, M4-T1c, M4-T1d, M4-T1e, M4-T2a, M4-T3a, M4-T6.

Other unstarted steps: full golden comparison, check-roles, quick
conformance, determinism and evidence --all. The full acceptance and
unchanged M3-T6 were already run separately, as recorded above. This is
the restored-tree refresh handoff gate after activation stopped, not
step 5's activation gate. No cancelled step is repeated.

```text
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.1        -        -
install the achates command                  ok                  0.2    598.4      0.3
achates fixtures lint                        ok                  0.9    597.6      0.9
achates fixtures build                       ok                  1.7    596.6      2.4
achates fixtures list                        ok                  0.8    594.8      1.0
no forbidden keyword in AchatesExec          ok                  0.0    594.0      0.0
mutation runner self-test                    ok                  2.9    594.0      3.6
make check-promise                           ok                  0.0    591.0      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    598.8      0.0
review fixtures: M2-T6a                      OVER BUDGET         5.6      5.5      0.4
review fixtures: M2-T3b                      OVER BUDGET        12.9     12.7      3.8
review fixtures: M3-T6                       OVER BUDGET        18.0     17.8      7.5
review fixtures: M2-T1a                      OVER BUDGET        75.0     74.9     38.8
gradle build                                 ok                  1.5    597.6      0.7
review fixtures: M1-S1                       OVER CAP          247.0    530.3    131.6     2.08     63.2 2440/398951ms
review fixtures: M1-T6                       ok                 72.7    215.3     35.2     1.00     35.2   403/44513ms
review fixtures: M2-T2b                      ok                 67.6    270.0     30.2     1.00     30.2   657/71494ms
review fixtures: M3-D2spike                  ok                 98.1    197.4     41.1     1.00     41.1   453/49079ms
review fixtures: M3-R2                       ok                115.5    228.1     39.1     1.00     39.1   701/77087ms
review fixtures: M3-T12                      ok                260.5    530.6     42.0     2.08     20.1 2527/405044ms
review fixtures: M3-T3a                      OVER BUDGET         0.0      0.0      0.0
review fixtures: M3-T3b                      ok                 66.7    141.9     37.1     1.00     37.1   421/45068ms
review fixtures: M3-T3c                      ok                 67.6    283.0     28.4     1.00     28.4   608/61634ms
review fixtures: M3-T4a                      OVER CAP          300.5    529.0     91.2     1.00     91.2 2907/445026ms
review fixtures: M4-T16d                     ok                 80.8     99.1     32.5     1.00     32.5   754/99460ms
review fixtures: M4-T2b                      ok                106.0    119.2     40.6     1.00     40.6  914/117828ms
review fixtures: M4-T4a                      ok                 82.7    202.1     35.3     1.00     35.3   388/41990ms
review fixtures: M4-T4b                      ok                 90.2    287.9     38.6     1.00     38.6   810/83844ms
review fixtures: M4-T8e                      ok                106.1    112.1     35.6     1.00     35.6  917/115063ms
build of generated code                      ok                185.1    530.7     79.2
diff --profile quick, fixtures + generated   ok                 56.8    344.9     24.3
coverage rule (achates coverage)             ok                  2.3    594.0      1.5
licenses of the public fixtures (achates licenses check) ok                  0.6    594.0      0.3
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     69.4  took  18.2  cpu   6.8  factor 3.47
  at    107.6  took  20.5  cpu   7.1  factor 3.62
  at    148.2  took  19.2  cpu   7.1  factor 3.60
  at    187.4  took  13.1  cpu   4.1  factor 2.08
  at    220.6  took  20.9  cpu   7.0  factor 3.58
  at    261.6  took  20.5  cpu   6.8  factor 3.46
  at    302.1  took   9.7  cpu   4.1  factor 2.10
  at    331.8  took   4.8  cpu   1.9  factor 1.00
  at    356.6  took   4.8  cpu   1.8  factor 1.00
  at    381.4  took   4.9  cpu   1.9  factor 1.00
  at    406.3  took   4.5  cpu   1.9  factor 1.00
  at    430.8  took   5.1  cpu   2.0  factor 1.01
  at    455.9  took   5.0  cpu   2.0  factor 1.03
  at    480.9  took   5.4  cpu   1.9  factor 1.00
  at    506.4  took   4.7  cpu   1.9  factor 1.00
  at    531.1  took   4.2  cpu   1.9  factor 1.00
  at    555.3  took  10.8  cpu   4.7  factor 2.38
  at    586.2  took   4.3  cpu   1.9  factor 1.00
total                                        FAILED, over budget    603.7    600.0
```

Final explicit make t0 passes **7.1/60 s**, all steps ok; no changed
executable/fixture file affects a smoke result. make check-roles passes.
The normal commit hook remains enabled. Ignored logs:
build/m4-t2a-s5-restored-acceptance.log,
build/m4-t2a-s5-restored-gate.log, build/m4-t2a-s5-final-t0.log.
