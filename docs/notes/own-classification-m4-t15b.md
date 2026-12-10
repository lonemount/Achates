# M4-T15b: the public ownership classification query

Builder-trusted, 2026-10-06, branch `M4-T15b`, starting at `b1aefa44`.
`git merge main` first reported already up to date (`main` at `e58d9493`).
This is the trusted prerequisite requested in
`docs/notes/harness-m4-t15b.md`, not the object runner integration.

## The query

```java
TypeClasses classes = OwnChecker.classify(doc.classes());
TypeClasses.Kind kind = classes.kind("p.Outer$Inner");
```

`TypeClasses`, `TypeClasses.Kind` and `kind(String)` are public. Construction
stays package-private; the factory returns a read-only snapshot. There is no
second enum or second implementation of the classification rules. The factory
copies the supplied list, refuses duplicate binary names (even identical
records), and constructs the same `TypeClasses` that `OwnChecker.run` uses.
`check`, the fixed-point algorithm, `plain`, the manifest writer and resolutions
are unchanged. The public query creates no manifest and judges no methods.

Pass the complete `classes` list of the validated IR document being checked.
The factory is not an IR validator: it neither checks the document's methods
nor establishes completeness of its analysed world. The existing
`OwnChecker.check` entry points still validate the entire document before
judging it. Missing class names, descriptors and internal names queried as
binary names yield OPEN; OPEN records are kept in the classifier.

## What the spec and existing APIs establish

- `docs/ownership.md` section 3 decides VALUE, OWNED and OPEN from all class
  records, with the first two as a least fixed point. Cycles and missing field
  dependencies stay OPEN. Final fields alone do not make a class a value:
  an array field makes it owned, and inherited state or an unsupported field
  type can make it open.
- `docs/ir-spec.md` 2.6 distinguishes binary class names in records (`p.C`,
  `p.Outer$Inner`) from field descriptors (`Lp/C;`). Records list declared
  instance fields, rather than inherited fields. Rule 4 includes subclasses
  even when no method names them; the harness must not filter the records
  before this query.
- `Ir.ClassRecord` copies its field list; its fields and their types are
  immutable records. `TypeClasses` copies class records into its private maps
  and computes the kinds at construction. Later changes to the caller's list,
  or a subsequent query with different records, cannot change an earlier
  classifier.
- `IrReader.read` validates first; `IrValidator` rejects an empty methods list
  (V-DOC-2) and class records unreachable from methods (V-CLS-2). Therefore a
  fabricated class-only document is not a way to validate a standalone list.
  The query takes records from the actual validated document instead.

M4-T16d has not landed on this branch: the existing checker still uses its
final-class condition. This step adds no leaf rule. When that task updates
`TypeClasses`, the public query will use its classifications directly, with no
harness change to the type rules.

## Module tests

`achates.own.api.TypeClassesApiTest` is deliberately outside `achates.own`, so
compilation checks that consumers can use the factory, return type, enum and
query without package-private access. Its six tests cover all three kinds and
name spellings, immutable and owned dependency chains in different orders,
cycles and missing dependencies, records and inherited state, snapshots after
input-list mutation and independent queries, and refusal of duplicate names
in both orders.

## Validation

`./gradlew :frontend:own:test --console=plain`: passed, Gradle 16 s;
379 tests in 28 suites, zero failures, errors or skipped tests. The six new
public API tests are included.

The task acceptance command
`./gradlew :frontend:jvmrun:test :frontend:diff:test :frontend:cli:test --console=plain`
passed: 310 tests in 37 suites, zero failures, errors or skipped tests;
92.268 s wall, 1.500 s user, 0.168 s system in the calling shell (the Gradle
daemon's CPU is separate). `jvmrun` and `diff` reused their passing results;
`cli` ran fresh. Log: `build/gate-logs/m4-t15b-classify-acceptance.log` (ignored).

`bin/achates fixtures golden` passed: 992/992 IR documents, 992/992 manifests
and 4,960/4,960 Lean modules equal, zero missing or failed. 24.794 s wall,
24.796 s user, 2.199 s system. Log:
`build/gate-logs/m4-t15b-classify-goldens.log` (ignored). No golden changed.

The first foreground `make t0` failed only over its unchanged time budget,
60.5 s of 60, at host one-minute load about 20. Gradle ran out of its 57.0 s
slice; no test failure was reported, and the runtime build passed. Log:
`build/gate-logs/m4-t15b-classify-t0.log` (ignored). Per the session rule for a
busy-host budget-only T0, retry once the one-minute load is low. No hook bypass.

```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.7        -        -
gradle test (tag fast)                       OVER BUDGET        57.0     57.0      0.0
lake build AchatesExec                       ok                  0.3     58.1      0.0
total                                        FAILED, over budget     60.5     60.0
```

### The one foreground gate

`make gate` failed only over budget: 610.2 s of 600, exit 2. Every completed
step passed; no review set exceeded its CPU cap. Host one-minute load was
16.64 near the start, 30.33 shortly before the end, and 32.55 just after it.
No gate rerun. Log: `build/gate-logs/m4-t15b-classify-gate.log` (ignored).

Cut at the budget: review sets M4-T3a, M2-T3b, M3-T3c, and the quick
differential. M3-T13a had no time to start. Golden IR/Lean, the role check,
conformance, evidence and the remaining queued review sets did not start.
The independent golden check above passed before the gate.

The other 33 unstarted review sets: `M0-T3b`, `M0-T4`, `M0-T5`, `M0-T6`, `M1-S1`, `M1-S2`, `M1-T1a`, `M1-T1d`, `M1-T2`, `M1-T3`, `M1-T4b`, `M2-S1`, `M2-T1c`, `M2-T1d`, `M2-T1e`, `M2-T2a`, `M2-T2b`, `M2-T3a`, `M2-T6a`, `M3-S1`, `M3-T11`, `M3-T16b`, `M3-T18`, `M3-T1a`, `M3-T1c`, `M3-T2`, `M3-T6`, `M4-T15a`, `M4-T16b`, `M4-T16c`, `M4-T1a`, `M4-T1d`, `M4-T1e`.


```text
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.3        -        -
install the achates command                  ok                  0.3    598.1      0.4
achates fixtures lint                        ok                  1.2    597.1      0.9
achates fixtures build                       ok                  4.0    595.8      2.4
achates fixtures list                        ok                  1.3    591.8      1.1
no forbidden keyword in AchatesExec          ok                  0.0    590.4      0.0
mutation runner self-test                    ok                  4.8    590.3      3.5
make check-promise                           ok                  0.0    585.4      0.0
lake build AchatesExec AchatesProof conformance ok                  0.2    598.6      0.0
review fixtures: M4-T3a                      OVER BUDGET        81.2     81.0     21.8
review fixtures: M2-T3b                      OVER BUDGET        31.8     31.1      3.8
review fixtures: M3-T3c                      OVER BUDGET        31.1     30.5      4.5
gradle build                                 ok                 93.9    597.1      0.8
review fixtures: M1-T6                       ok                114.5    234.9     35.7     1.00     35.7   503/40116ms
review fixtures: M2-T1a                      ok                 88.8    120.1     30.2     1.00     30.2   365/23615ms
review fixtures: M3-D2spike                  ok                123.5    358.6     35.9     1.00     35.9   569/45015ms
review fixtures: M3-R2                       ok                126.6    487.5     37.5     1.00     37.5   811/89805ms
review fixtures: M3-T12                      ok                126.7    360.5     16.5     1.00     16.5   595/47672ms
review fixtures: M3-T13a                     OVER BUDGET         0.0      0.0      0.0
review fixtures: M3-T3a                      ok                 72.2    103.7     22.9     1.00     22.9   313/20260ms
review fixtures: M3-T3b                      ok                105.1    309.1     37.4     1.00     37.4   600/48614ms
review fixtures: M3-T4a                      ok                128.4    487.7     36.9     1.00     36.9   828/91945ms
review fixtures: M4-T2b                      ok                129.5    233.4     33.6     1.00     33.6   538/42075ms
review fixtures: M4-T4a                      ok                122.2    203.8     35.2     1.00     35.2   434/33362ms
build of generated code                      ok                 45.9    488.0     21.9
determinism check (extract, lean twice, cmp) ok                178.3    487.8     84.8
diff --profile quick, fixtures + generated   OVER BUDGET       441.8    440.5    188.6
coverage rule (achates coverage)             ok                  3.4    590.5      1.5
licenses of the public fixtures (achates licenses check) ok                  0.7    590.4      0.3
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    112.3  took   4.8  cpu   1.9  factor 1.00
  at    137.3  took   4.3  cpu   1.9  factor 1.00
  at    161.7  took   6.0  cpu   1.9  factor 1.00
  at    187.8  took  10.4  cpu   1.9  factor 1.00
  at    218.2  took   7.4  cpu   2.0  factor 1.00
  at    246.1  took  10.3  cpu   2.0  factor 1.03
  at    276.4  took   5.6  cpu   1.9  factor 1.00
  at    302.1  took   6.3  cpu   2.0  factor 1.00
  at    328.4  took   6.3  cpu   1.9  factor 1.00
  at    354.7  took   6.8  cpu   1.9  factor 1.00
  at    381.5  took   5.2  cpu   1.9  factor 1.00
  at    406.9  took   5.9  cpu   2.0  factor 1.00
  at    432.8  took   8.1  cpu   1.9  factor 1.00
  at    461.1  took   7.8  cpu   1.9  factor 1.00
  at    489.1  took   6.3  cpu   1.9  factor 1.00
  at    515.4  took   6.2  cpu   2.0  factor 1.00
  at    541.6  took   6.4  cpu   1.9  factor 1.00
  at    568.1  took   6.5  cpu   1.9  factor 1.00
  at    594.6  took  10.3  cpu   2.0  factor 1.02
total                                        FAILED, over budget    610.2    600.0
```

### The foreground T0 retries

After waiting until the host one-minute load was 6.71, the first retry passed
Gradle in 54.7 s but ran out of its remaining time at the fixture list:
60.0 s of 60, budget-only, every completed step passing. No budget changed.
Log: `build/gate-logs/m4-t15b-classify-t0-retry.log` (ignored).

```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.3        -        -
gradle test (tag fast)                       ok                 54.7     57.9      0.7
install the achates command                  ok                  0.2      2.8      0.3
achates fixtures lint                        ok                  0.5      2.6      0.8
achates fixtures build (--affected)          ok                  1.4      2.0      2.3
achates fixtures list                        OVER BUDGET         0.6      0.6      0.0
lake build AchatesExec                       ok                  0.1     58.6      0.0
total                                        FAILED, over budget     60.0     60.0
```

At one-minute load 3.67, the next foreground `make t0` passed in 13.1 s of
60. The completed Gradle check was memoized; the affected golden comparison
and smoke differential passed: 1,305 selected methods of 8,169, 76,992 rows,
zero mismatches or errors; all 1,305 results memoized. Log:
`build/gate-logs/m4-t15b-classify-t0-retry2.log` (ignored). No hook bypass.

```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.2        -        -
gradle test (tag fast)                       ok (memoized)       0.0        -        -
install the achates command                  ok                  0.2     57.8      0.3
achates fixtures lint                        ok                  0.6     57.5      0.8
achates fixtures build (--affected)          ok                  1.4     56.9      2.4
achates fixtures list                        ok                  0.7     55.4      1.0
golden IR and Lean of the fixtures (--affected) ok                  1.9     54.6      2.9
lake build AchatesExec                       ok (memoized)       0.0        -        -
achates diff --affected --profile smoke      ok                  5.6     52.6      7.1
total                                        ok                 13.1     60.0
```


## Handoff

The builder can use `OwnChecker.classify(doc.classes())` to construct codec
class tables and the owned runtime-class set, taking fields from those same
records. VALUE objects may be shared; OWNED objects belong in footprints;
OPEN classes cannot be coded as supported owned/value classes. Preserve the
full record set through rewrites and package planning, including records of
subclasses. An absent class is OPEN, not a supported empty structure.

Runner execution, object shapes and inputs, the four differential monitor
checks, memo keys, and `docs/fixture-format.md`/`docs/testing.md` remain the
builder's integration work. M4-T15b stays in Tasks in progress until that work
and its acceptance are complete.
