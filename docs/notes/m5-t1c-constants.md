# M5-T1c: constant emission

## Dependency and specification reading

The worktree started at main `b9d9eabb`, rather than the records-only handoff.
The claim is `4403720f`. M5-T1b's records handoff is `1ca70fc6`; its JSON,
validation and ownership implementation is `a36f06e1`, on branch head
`57eb323a`. This branch imports that dependency so public emitter tests can
validate hand-written documents and obtain frozen S(F) paths from the checker.
M5-T1b must merge before M5-T1c; its outstanding reviewer step remains its own.

Read PLAN sections 3, 4, 6, 7 and 8; docs/ir-spec.md 2.7, 3.1 and 9a;
docs/naming.md "Extracted constants"; and docs/ownership.md's static rules.

Consulted the primary [Lean tactic API](https://lean-lang.org/doc/api/Init/Tactics.html)
and [propositions reference](https://lean-lang.org/doc/reference/latest/The-Type-System/Propositions/).
Ordinary `decide` reduces a Decidable instance and supplies a kernel-checked
proof; native evaluation adds compiler trust. Thus the literal-list bounds
use exactly `by decide`. Proposition proofs are erased from compiled code.
The pinned runtime is Lean 4.34.1; its JArray is a subtype of List with the
length bound 2147483647, and JArrayRef is Option of that subtype. Array nodes
must have JArray type, while child references and field roots use Option.some.

Consulted [JVMS SE 21 getstatic](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.getstatic).
Resolution identifies the field by class, name and descriptor and initializes
the declaring class before fetching its value. The emitter uses the validated
declaring-class triple; linking and initialization belong to L38 and the
existing manifest assumptions. No initialization step or reflection is emitted.

## Implementation

ConstantEmitter writes boundary scalar literals and one ordinary definition
per postorder array node, followed by the field's Option.some root. The names
encode each triple component separately with lowercase UTF-8 hex bytes. Only
nonempty Consts modules add maxRecDepth 16384 and literal-list `by decide`
proofs. The empty-module branch, imports and package roots stay unchanged.
No runtime or generated build/startup file reads are added.

Heap records a frozen root as a rooted global reference in its lookup map,
separately from the P/A roots carried as flow variables. Flow reads only the
index expressions of its descendants, and Translator descends from the global
value using the existing aaload operations. Consequently loops, outlines and
joins acquire no static root parameters or write-back components. The checker
still refuses static writes and escapes; Flow explicitly fails if its supplied
accepted resolution ever describes a frozen write.

The module tests use hand-written documents. Text tests cover all six boundary
types, negative extrema, UTF-8 names including supplementary and combining
characters, descriptor distinctions, exact postorder declarations, empty rows,
flat maximum-dimensional records, and the old empty module. Execution tests
build against the pinned runtime and invoke the actual achates run command.
They cover scalar extrema; array leaves at dimensions 1, 2 and 3; declarations
and outer lengths at dimension 255; 1024 long elements; 1024 empty rows; bounds
exceptions; frozen aliases through calls, loops, outlines and joins; snapshot
rebinding; P(0), A(0) and two different S(F) roots together; fresh scalar copies;
and parameter post-states. The path package runs in fixpoint and fuel modes.

The planned independent M5-F2 fixtures remain unwritten/waiting on this tree.
A useful missing verdict fixture is the mixed-root/rebinding case above;
ConstantsRunTest covers it as a module test without changing verdict fixtures.

## Validation

Claim T0 passed 12.8/60 s; claim commit hook passed 14.8/60 s.
Dependency commit hook passed 46.6/60 s (`d8f050ad`).
The six text tests passed in the targeted Gradle run (10 s).
The first executable run found V-LOC-1 in two hand-written path methods;
their local lists were corrected to first-assignment order. Its separate
width/dimension/bound case passed in 123.839 s. The corrected path case,
including fresh returned copies, then passed in an 11.492 s Gradle invocation.
Joins and parameter post-states were added before the full acceptance run.
Tier output belongs in docs/runs/M5.md, outside builder-trusted's allowlist;
triage should copy the exact tables recorded here.

Foreground Gradle preparation passed. Dependency T0 initially ended only over
budget (60.3/60 s), with every completed step green. The standalone smoke
comparison then passed: 2,571 methods, 131,700 rows, zero mismatches/errors.
The retry at lower host load passed 45.9/60 s; all smoke comparisons memoized.
All 1,690 IR documents/manifests and 8,450 Lean modules stayed equal.

```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.6        -        -
gradle test (excluding deep, gate)           ok                  2.0     55.4      0.8
install the achates command                  ok                  0.5     52.7      0.4
achates fixtures lint                        ok                  0.9     52.2      0.9
achates fixtures build (--affected)          ok                  3.2     51.2      3.5
achates fixtures list                        ok                  1.3     48.0      1.2
golden IR and Lean of the fixtures (--affected) ok                  4.0     46.7      4.3
lake build AchatesExec                       ok                  0.2     57.3      0.0
achates diff --affected --profile smoke      OVER BUDGET        42.9     42.5     51.7
total                                        FAILED, over budget     60.3     60.0
make: *** [Makefile:19: t0] Error 1

tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  3.1        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.5     54.2      0.4
achates fixtures lint                        ok                  1.0     53.6      0.9
achates fixtures build (--affected)          ok                  5.5     52.6      3.8
achates fixtures list                        ok                  2.5     47.1      1.2
golden IR and Lean of the fixtures (--affected) ok                  5.8     44.6      4.3
lake build AchatesExec                       ok (memoized)       0.0        -        -
achates diff --affected --profile smoke      ok                 24.2     38.7     25.2
total                                        ok                 45.9     60.0

```

## Full implementation acceptance

`./gradlew :frontend:emit:test --console=plain` passed in **267.300 s**.
The regular suite has 112 tests; gateTest has the two constant execution
tests. All 114 pass, with zero failures, errors or skips. The constant execution
cases take 136.558 s in that full run.

Foreground repository preparation (`./gradlew -q -Pachates.t0=true test
:frontend:cli:installDist`) passed in **53.568 s**. The standalone acceptance
`bin/achates fixtures golden`, using that install, passed in **57.150 s**:

```text
golden IR: 1690 document(s), 1690 equal, 0 missing (listed), 0 failure(s), milestone M5
golden manifests: 1690 manifest(s), 1690 equal, 0 missing (listed), 0 failure(s), milestone M5
golden Lean: 8450 module(s) in 1690 package(s), 8450 equal, 0 package(s) missing (listed), 0 failure(s), milestone M5
wall_seconds=57.150 exit=0
```

No expected golden or verdict fixture was edited. The one gate and its
reviewer-driver blocker are recorded below; affected deep has not started.

Implementation T0 initially cut only over budget, **60.0/60 s**, at the smoke
step; every completed step passed. The host load peaked above 21. The smoke
command completed independently in **38.952 s**: 2,571 methods and 131,700 rows,
zero mismatches/errors, all 2,571 comparisons memoized. Host 1-minute load fell
to 10.20 before the required T0 retry. No count, cap or budget changed.

```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  3.9        -        -
gradle test (excluding deep, gate)           ok                  2.9     53.1      0.7
install the achates command                  ok                  0.5     49.4      0.4
achates fixtures lint                        ok                  1.4     48.8      0.9
achates fixtures build (--affected)          ok                  6.9     47.3      4.0
achates fixtures list                        ok                  1.8     40.3      1.2
golden IR and Lean of the fixtures (--affected) ok                  7.7     38.5      4.4
lake build AchatesExec                       ok                  0.5     55.9      0.0
achates diff --affected --profile smoke      OVER BUDGET        30.3     30.3     16.3
total                                        FAILED, over budget     60.0     60.0
make: *** [Makefile:19: t0] Error 1
```

Implementation T0 retry passed **35.6/60 s**, every step green:

```text
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.5        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.4     54.8      0.4
achates fixtures lint                        ok                  1.0     54.3      0.9
achates fixtures build (--affected)          ok                  3.9     53.3      3.7
achates fixtures list                        ok                  1.2     49.3      1.2
golden IR and Lean of the fixtures (--affected) ok                  3.8     48.1      4.2
lake build AchatesExec                       ok (memoized)       0.0        -        -
achates diff --affected --profile smoke      ok                 19.4     44.2     24.8
total                                        ok                 35.6     60.0
```

Implementation commit `5b5407f4`'s hook passed **37.5/60 s**.

## Gate and exact continuation

One foreground `make gate` on `5b5407f4` ended **FAILED (1), 409.9/600 s**;
the command took **410.032 s**, make exit 2. This is a compile failure, not
a budget-only cut. M2-T2b compiles the inherited M2-T1d tool whose exhaustive
switch lacks the new StaticPlace:

```text
M2-T2b review: FAIL the tools do not compile:
tests/fixtures/review/M2-T1d/tools/Blocks.java:271: error: the switch expression does not cover all possible input values
        return switch (p) {
               ^
1 error
```

Every other completed step passed, including the full Lean build (66 jobs),
Gradle build, coverage and licenses. The exact raw tier table follows.

```text
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.7        -        -
install the achates command                  ok                  2.1    594.6      0.4
achates fixtures lint                        ok                  4.2    586.3      0.9
achates fixtures build                       ok                 24.3    582.0      3.9
achates fixtures list                        ok                 11.7    557.5      1.3
no forbidden keyword in AchatesExec          ok                  0.1    545.4      0.0
mutation runner self-test                    ok                 15.7    545.0      3.9
make check-promise                           ok                  0.1    529.2      0.0
lake build AchatesExec AchatesProof conformance ok                 72.0    597.1     48.7
review fixtures: M2-T2b                      FAILED (1)         22.4    228.6      4.5
gradle build                                 ok                192.0    586.5      0.9
review fixtures: M3-R2                       cancelled             -        -        -
review fixtures: M3-T4a                      cancelled             -        -        -
build of generated code                      cancelled             -        -        -
determinism check (extract, lean twice, cmp) cancelled             -        -        -
coverage rule (achates coverage)             ok                 14.9    545.5      1.7
licenses of the public fixtures (achates licenses check) ok                 25.1    545.4      4.4
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    371.4  took   6.4  cpu   2.0  factor 1.02
  at    397.9  took   6.5  cpu   2.1  factor 1.08
total                                        FAILED            409.9    600.0
make: *** [Makefile:21: gate] Error 1
command_wall_seconds=410.032 exit=2
```

Unreported steps are pending, including golden comparison in the tier, JDK
closure, role checks, quick conformance, quick differential, near-miss,
evidence and other review sets. The standalone golden comparison above passed;
the table does not imply these unreported steps ran. The gate was not rerun.

The current stopping point is the planned reviewer step before round 1:

- `tests/fixtures/review/M2-T1d/tools/Blocks.java:271`, used by M2-T2b,
  must extend/refuse StaticPlace. Read-only inspection also confirms the
  incomplete switch in `tests/fixtures/review/M3-T3b/tools/Judge.java:479`.
- `tests/fixtures/review/M3-D2spike/tools/ObjNames.java:41` gathers declarations
  only from Types and Funs, so it must account for the constant declarations
  when classifying rooted references.
- `tests/fixtures/review/M4-T4a/tools/Reemit4.java:1741` hardcodes empty Consts.
  Its independent reading must learn the constant record, boundary literals,
  postorder nodes, static loads and frozen global paths. The plan also calls
  for any other set that reads Consts or Funs to learn the read form.

These are reviewer-owned paths, unchanged here. Validate changed sets alone;
do not edit their verdicts or weaken their comparisons. Review request:
`docs/reviews/M5-T1c.md`. M5-T1b remains unmerged on head `57eb323a`; merge main
into this branch only after M5-T1b is in main, as the task requires, and remove
any stale STATUS lines resurrected by the union merge in its own commit.

Affected deep has **not run**: its fresh gate prerequisite would repeat the
same compile failure. After the reviewer step, run it once with `AFFECTED=1`
and `AFFECTED_SINCE=b9d9eabb` (the starting main revision), using the existing
2-CPU / 7-GiB limits, no merge gate alongside. Exclude only the 9,999-program
scale launch using gen-step's documented ACHATES_CLI override, as described
in `docs/notes/m5-t2b-runs.md` "Continuation after round-1 approval"; record
that launch as NOT RUN, 125, never as a passing check. Preserve all other
arguments and limits. Record the deep table, then finish any unstarted
required checks individually. Keep the constants' waiting lines for M5-T1d.
Only when scoped acceptance passes move this task to Done and commit.

The documentation/review handoff T0 passed **11.5/60 s** (11.883 s command
wall), all steps green, nothing affected since HEAD. Whitespace and staged
builder-trusted path checks passed before the handoff commit.
