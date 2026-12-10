# M5-T1b: round-2 repair

Builder-trusted, 2026-10-09; starting head `375c8dbc`, rejected round 1.
No review fixture or verdict is changed.

The trusted repair implements `docs/ir-spec.md` 3.1 and 9a. The V-USE-2
walk now calls its local-use check only for a `local` load; `elem` and
`field` loads still walk their base and index expressions. A `static`
place names a field triple, so its field name must not participate in
local definite assignment. The schema's `store` alternatives are again
only `elemPlace` and `fieldPlace`, matching 3.1 and 3.3.

Specification inspected: [JVMS SE 21, section 6.5,
getstatic](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.getstatic).
The instruction resolves a symbolic field reference and pushes that
field's value. It takes no local-variable operand. This supports keeping
the field name separate from IR local-use validation; existing linking,
initialization, constant-validation and frozen-ownership rules still
apply independently.

The reviewer also supplied three mutation patch rebases in
`tests/fixtures/review/M5-T1b/mutation-rebase/`. They are outside the
builder-trusted role's paths. A separate builder authorization was
requested; none is installed by the trusted repair.

## Validation

- `./gradlew :frontend:ir:test :frontend:own:test :frontend:cli:installDist
  --console=plain`: exit 0, 37 s; 159 IR and 409 ownership tests, zero
  failures, errors or skips.
- `tests/fixtures/review/M5-T1b/run.sh --deep .`: exit 0, 68.518 s wall,
  28.513 s user + 2.583 s system. All 179 validator/round-trip probes,
  34 ownership documents (52 pinned entries), record/schema/CLI checks
  and all 19 planted faults pass; 12 aggregate checks, zero baseline FAIL
  lines. The fault-injection FAIL lines are the required catches, not
  failures of the product's baseline run.
- `bin/achates fixtures golden`: exit 0, 57.275 s wall,
  47.457 s user + 3.866 s system. 1,690 IR documents, 1,690 manifests
  and 8,450 Lean modules equal their existing goldens.
- `tests/fixtures/review/M3-T18/run.sh .`: exit 1; the eight patch-check
  failures are all the three stale rebases described by the reviewer.
  This read-only check confirms the separately owned blocker; no patch
  was installed.
- Gate: one foreground `make gate`, exit 2, 605.1/600 s, failed only over budget. Every completed step passed. T0 passed on the lower-load retry, 49.9/60 s; both attempts are recorded below.

T1/T2 run tables are recorded here because `docs/runs/**` is outside this
role's allowlist; triage should copy them to `docs/runs/M5.md`.

## Gate (round 2)

Command: `make gate`, foreground, no rerun. The full Gradle build passed.
Cancelled at the budget: review/M3-T4a, generated-code build, review/M3-T3c
and review/M3-R2. No final row for goldens, role checks, JDK closure,
determinism, differential, conformance, evidence, near-miss or the other
review sets. In particular, M5-T1b's set was not reached in the gate; its
separate passing run is recorded above. The eight known M3-T18 patch
failures remain an independent blocker, not a gate result from this run.

The gate's own table:

```text
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.6        -        -
install the achates command                  ok                  0.7    596.3      0.5
achates fixtures lint                        ok                  1.2    593.3      0.9
achates fixtures build                       ok                 11.5    592.1      3.8
achates fixtures list                        ok                  3.6    580.6      1.3
no forbidden keyword in AchatesExec          ok                  0.0    576.2      0.0
mutation runner self-test                    ok                 11.0    576.2      5.1
make check-promise                           ok                  0.1    565.0      0.0
lake build AchatesExec AchatesProof conformance ok                  0.3    597.2      0.0
review fixtures: M3-T4a                      OVER BUDGET       103.3    103.2     28.0
build of generated code                      OVER BUDGET       103.8    103.8     34.2
review fixtures: M3-T3c                      OVER BUDGET       101.2    101.2     31.3
review fixtures: M3-R2                       OVER BUDGET       102.2    102.2      2.4
gradle build                                 ok                371.4    593.3      1.0
coverage rule (achates coverage)             ok                  8.9    576.8      1.7
licenses of the public fixtures (achates licenses check) ok                 19.8    576.5      4.4
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    496.8  took   7.3  cpu   2.1  factor 1.05
  at    524.1  took   5.3  cpu   2.2  factor 1.11
  at    549.5  took   6.2  cpu   2.1  factor 1.07
  at    575.7  took   4.1  cpu   2.2  factor 1.10
  at    599.8  took   2.4  cpu   2.2  factor 1.09
total                                        FAILED, over budget    605.1    600.0
```

Shell timing: 605.131 s wall, 259.422 s user, 71.463 s system.
The operator's merge gate must complete green after the separate builder
step. Original affected-deep acceptance has not run: its gate prerequisite
still meets that known patch blocker. No whole gate/deep retry, scale run,
budget change, fixture edit or patch installation is performed here.

## T0, first attempt

Foreground `make t0`: exit 2, failed only over budget, 60.4/60 s.
Every completed step passed. The smoke differential selected 2,571 methods
in 15 units but was cancelled at its 35.1 s remaining budget; no passing
comparison total is claimed from this attempt. The 1-minute host load was
about 12.5. Per AGENTS.md, wait for lower load and retry at the unchanged
60 s budget; T0 must pass before the commit.

```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.6        -        -
gradle test (excluding deep, gate)           ok                  2.3     54.5      0.7
install the achates command                  ok                  0.5     51.1      0.4
achates fixtures lint                        ok                  1.0     50.5      0.9
achates fixtures build (--affected)          ok                  7.2     49.3      4.0
achates fixtures list                        ok                  2.1     42.1      1.2
golden IR and Lean of the fixtures (--affected) ok                  4.6     39.9      4.4
lake build AchatesExec                       ok                  0.3     57.3      0.0
achates diff --affected --profile smoke      OVER BUDGET        35.5     35.1     26.0
total                                        FAILED, over budget     60.4     60.0
```

## T0, lower-load retry

After waiting for the 1-minute load to fall from about 13 to 9.42,
foreground `make t0` passed: exit 0, 49.9/60 s. The budget, files, profiles,
counts and comparisons were unchanged. All 2,571 affected methods in 15
units passed, 131,700 rows, zero mismatches, timeouts, not-modeled results
or errors; 2,571 comparisons memoized. Every golden remained equal.

```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  3.7        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.7     52.1      0.4
achates fixtures lint                        ok                  1.2     51.3      0.9
achates fixtures build (--affected)          ok                  6.5     50.0      4.0
achates fixtures list                        ok                  1.8     43.5      1.2
golden IR and Lean of the fixtures (--affected) ok                  6.8     41.6      4.4
lake build AchatesExec                       ok                  0.2     56.1      0.0
achates diff --affected --profile smoke      ok                 24.1     34.5     25.3
total                                        ok                 49.9     60.0
```

Staged role-path and whitespace checks passed. This session changed only
STATUS.md, this note, the review request, the validator and its schema.
The container assigned to this repair reports four CPUs (`cpu.max`
`400000 100000`) and 10 GiB (`memory.max` `10737418240`); no resource limit
was changed and no original affected-deep run was started.
