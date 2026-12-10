# M5-T1b: extracted constants and static ownership

## Spec reading

Read `docs/ir-spec.md` 2.7, 3.1, 9a and `docs/ownership.md` 6
(`statics`) before implementation. Consulted the primary JVMS SE 21:
[4.5](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.5),
[5.4.3.2](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.4.3.2),
and [getstatic](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.getstatic).
A field's name and descriptor together distinguish declarations within a class;
resolution can find a declaration above the referenced class. The IR key therefore
uses the declaring class, name and exact descriptor. Narrow static reads have
access type I; arrays retain their descriptor. This task trusts validated extraction
records and does not implement field resolution or run initialization (M5-T1d).

## Records handoff to M5-T1c

`Ir.Document` gains `constants()` with the existing one- and two-argument
constructors preserved. `Ir.Constant` has `key()`; `ScalarConstant` holds a string
value, and `ArrayConstant` holds root id and a flat list of `ConstantArray` nodes.
Each node holds its id, exact `ArrayType` and `ConstantElement` list;
`ScalarElement` holds a canonical string, `ArrayElement` an earlier child id.
`FieldKey` holds `className`, `name`, `type`, with `accessType()` for narrow loads.
Lists are copied, as for existing IR records. Validation, not record construction,
establishes scalar ranges and postorder/tree invariants.

The records commit temporarily refuses a non-empty constant document in the writer
with `NodeNotHandled` naming M5-T1b; the next implementation commit adds JSON
support and removes that guard. No lifter or golden changes are planned.

## Implementation

The records commit is `1ca70fc6`. `Ir.StaticPlace` holds a `FieldKey`.
The reader and writer now support the extension; constants, their flat nodes and
static places are compact, in section 9's member order. An absent constants member
retains the old document bytes. The writer's temporary guard is removed.

`ConstantValidation` implements V-CST-1 through V-CST-4. Keys use UTF-8 comparison
component by component and include the descriptor. Values use exact integers at
the field/leaf width. Class totals use BigInteger. Every graph edge is checked
before traversal; the iterative reverse-postorder walk then requires each id to
occur once, in order, visiting the last child first. This rejects cycles, sharing,
unused nodes and noncanonical sibling order without expanding a graph.
V-STATIC-1 and V-HEAP-1 restrict reads to whole assignments; stores and checks
cannot name a static. The existing CLINIT_SIDE_EFFECT code is admitted without a
detail and requires `at`. The IR has no bytecode to verify that an offset actually
names getstatic; that remains the lifter's correspondence obligation (review
M5-T1a R2T-N2).

The ownership root preserves the old P/A constructor and accessors, adding an
optional constant triple and explicit `frozen()` / `allocation()` queries.
S(F) has no meaningful numeric index; it cannot pass an allocation/move check.
Copies and row loads retain its identity, while existing joins and index
invalidation continue to apply. Stores through it reject STATIC_ARRAY_WRITE;
escaping it rejects ALIAS_STORE or ALIAS_RETURN. Callee writes reject at the call.
Read-only static arguments also reject ALIAS_ARGS when any reference-valued static
is read in the callee's transitive closure. Scalar static reads do not cause that
conflict. Textual read sets include dead statements and outlines and reach a fixed
point over callee-first SCCs before flow analysis. Those same closure sets decide
extracted_constants, once immediately after clinit_ok, for accepted methods.

The emitter refuses nonempty constants with NodeNotHandled naming M5-T1c.
Other exhaustive place switches explicitly handle the new leaf or refuse it in
older test interpreters; no lifter writes it. The holder is not an object-class
seed. No runtime, promise word, fixture source or expected golden changes.

## Historical module cases

M5-T1a defines static; the module tests still pinned its reserved status. The
unknown-place patch in 10c now uses `global`, as documented in 9a, and the matching
invalid module document changes with it. Two hand-written corpus cases are renamed
to retain an unknown-place V-KIND-1 case and a forbidden static-store V-STORE-1
case. ObjectsTest now requires V-STATIC-1 for static reads without records and
for static stores. None of these cases is a verdict fixture or a lifted golden.
The new ConstantsTest separately tests every 9a row, all six primitive widths,
255 flat dimensions, UTF-8 ordering, exact class totals and the full field triple.

## Monitor boundary and missing fixture

HeapMonitor lives in frontend/jvmrun, outside this role's allowlist. The checker
owns no monitor implementation. Its conservative ALIAS_RETURN covers static
table/row freshness; the JVM monitor's analysed-class walk remains with its owner.
The planned M5-F2 fixtures are still waiting. A missing independent fixture worth
adding is a constant row passed to a read-only helper whose recursive/dead call
closure reads a reference static; the hand-written ownership tests cover it here.

## Validation in progress

- Claim T0: passed 37.5/60 s; claim hook passed 6.9/60 s.
- Records T0: initial budget-only cut 61.2/60 s; foreground Gradle preparation
  passed; retry passed 47.0/60 s; records hook passed 32.1/60 s. All 1,690 IR,
  1,690 manifests and 8,450 Lean modules equal. Smoke differential passed.
- Initial targeted constants/ownership tests passed after extending the module
  schema tester with maxItems; the first full IR run exposed the four historical
  reserved-static expectations above. Corrected full IR/ownership acceptance
  passed in 18 s. The final IR/ownership run and emitter guard test passed in 66 s,
  including the outline and canonical-layout cases. No fixture comparison changed.
- Full foreground Gradle preparation passed. The standalone golden command passed:
  1,690 IR documents, 1,690 manifests and 8,450 Lean modules equal. CLI check
  accepted a hand-written scalar constant with extracted_constants; CLI lean
  exited 2, printed exactly one line naming M5-T1c, and created no package.
- Implementation T0 initially ended only over budget (60.5/60 s), with every
  completed check green. The host 1-minute load fell from about 16 to 10.73
  before the required retry. Raw table follows. Gate and affected deep checks
  remain; docs/runs is triage-owned, so triage should copy these tier records.

```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.7        -        -
gradle test (excluding deep, gate)           ok                  2.0     55.0      0.7
install the achates command                  ok                  0.4     52.0      0.4
achates fixtures lint                        ok                  1.0     51.5      0.8
achates fixtures build (--affected)          ok                  5.2     50.4      3.8
achates fixtures list                        ok                  1.6     45.1      1.2
golden IR and Lean of the fixtures (--affected) ok                  4.6     43.5      4.2
lake build AchatesExec                       ok                  0.2     57.2      0.0
achates diff --affected --profile smoke      OVER BUDGET        39.3     38.8     30.6
total                                        FAILED, over budget     60.5     60.0
make: *** [Makefile:19: t0] Error 1
```

The implementation retry passed, 33.1/60 s, with 2,571 smoke methods and
131,700 rows passing without a mismatch (all 2,571 methods memoized).

```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.8        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.3     55.9      0.4
achates fixtures lint                        ok                  0.7     55.6      0.8
achates fixtures build (--affected)          ok                  3.9     54.8      3.7
achates fixtures list                        ok                  1.3     50.9      1.2
golden IR and Lean of the fixtures (--affected) ok                  3.3     49.5      4.1
lake build AchatesExec                       ok                  0.1     58.1      0.0
achates diff --affected --profile smoke      ok                 18.8     46.1     23.8
total                                        ok                 33.1     60.0
```

## Gate blocker and continuation

Implementation commit `a36f06e1`; its hook T0 passed 37.0/60 s.
The one standalone `make gate` ended FAILED (1), 359.3/600 s. This was
a real compile failure, not a time-budget cut:

```text
review/M2-T2b: the tools do not compile
tests/fixtures/review/M2-T1d/tools/Blocks.java:271:
  error: the switch expression does not cover all possible input values
```

That exhaustive place renderer needs a StaticPlace arm. A read-only search also
found the same incomplete switch in `review/M3-T3b/tools/Judge.java:479`; the
gate did not reach it, so this is a source inspection finding, not a second
observed compile failure. Both paths are reviewer-owned and outside the
builder-trusted allowlist. No review fixture was edited and no IR node was
removed or hidden to make the legacy consumer compile. The reviewer should
extend these consumers or make them explicitly refuse the new construct,
keeping their existing verdicts and comparisons.

The gate cancelled M1-S1, M3-T4a, build of generated code and determinism.
Its remaining review sets, goldens, JDK closure, role check, quick conformance,
quick differential, near-miss and evidence did not complete/start after the
failure. Full Gradle build, Lean runtime/proof/conformance build, fixture
lint/build/list, mutation self-test, promise, coverage and licenses passed.
The standalone full goldens had already passed. No complete gate is claimed.

```text
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  4.0        -        -
install the achates command                  ok                  3.3    592.5      0.4
achates fixtures lint                        ok                  6.2    579.2      0.9
achates fixtures build                       ok                 19.1    573.0      4.0
achates fixtures list                        ok                  8.9    553.7      1.3
no forbidden keyword in AchatesExec          ok                  0.0    544.5      0.0
mutation runner self-test                    ok                 19.1    544.1      4.0
make check-promise                           ok                  1.0    524.8      0.0
lake build AchatesExec AchatesProof conformance ok                 74.0    595.9     45.8
review fixtures: M2-T2b                      FAILED (1)         15.7    262.0      4.3
gradle build                                 ok                190.4    579.3      0.9
review fixtures: M1-S1                       cancelled             -        -        -
review fixtures: M3-T4a                      cancelled             -        -        -
build of generated code                      cancelled             -        -        -
determinism check (extract, lean twice, cmp) cancelled             -        -        -
coverage rule (achates coverage)             ok                 14.9    544.7      1.6
licenses of the public fixtures (achates licenses check) ok                 26.5    544.6      4.3
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    338.0  took   6.6  cpu   2.0  factor 1.00
total                                        FAILED            359.3    600.0
make: *** [Makefile:21: gate] Error 1
```

M5-T1b remains in Tasks in progress; acceptance is incomplete. AFFECTED=1
make deep has not been run: its fresh gate prerequisite reaches the same
reviewer compile blocker before deep checks. Resume after the reviewer step,
validate the repaired sets individually (do not rerun the whole standalone
gate), then run affected deep once against `58194ec0`. Modules selected now:
cli, emit, ir, lift, own, structure. The ignored wrapper
`build/m5-t1b-deep-cli` uses gen-step's documented ACHATES_CLI override: it
delegates all commands except the exact 9,999-program scale command, which
prints NOT RUN and exits 125 before launching Achates. This follows the
plan's explicit task exclusion and the prior M4-T2a acceptance note; the raw
deep tier must retain that exclusion as a failed row, never count it as pass.
If that row prevents the 50-program fresh-seed near-miss check from starting,
run only that residual command separately and record it. Keep all limits
and profiles unchanged. Resources: existing 2 CPUs (`cpu.max 200000 100000`),
7 GiB (`memory.max 7516192768`); no merge gate beside the deep run.

Then record deep results here for triage to copy into docs/runs/M5.md, move
M5-T1b to Done only after its scoped acceptance passes, update its requested
review with the completion evidence, run T0 and commit. Constants fixtures
stay waiting for M5-T1d; missing independent fixture and monitor ownership
remain as documented above.

The blocker/review handoff T0 passed 17.1/60 s; no trusted code changed
after the implementation commit.

```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  3.7        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.5     52.4      0.4
achates fixtures lint                        ok                  1.2     51.8      0.9
achates fixtures build (--affected)          ok                  1.7     50.5      1.1
achates fixtures list                        ok                  2.7     48.8      1.2
golden IR and Lean of the fixtures (--affected) ok                  1.5     46.1      1.1
lake build AchatesExec                       ok                  0.1     56.2      0.0
achates diff --affected --profile smoke      ok                  1.1     44.4      0.6
total                                        ok                 17.1     60.0
```
