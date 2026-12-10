# M6-T3a: the text of the approved redesign (builder-trusted, 2026-10-13)

Inputs: decision "M6-T3a, the redesign" (`933bdb71`); `plan/M6-tasks.md`, "Task 3: the design" and "Every text task", item 2;
`docs/notes/m6-t3a-redesign.md`; reviewer step 0, round 2 (`c6964354`, `docs/reviews/M6-T3a.md`), with N10 to N17.
This session writes text only. M6-T3b implements it; no product, fixture, golden, promise or governance file changes.
No merge of main's later C1 changes. Lane S has no gate or review request; the operator continues the task on lane T.

## 1. API and specification readings

Read the pinned Java SE 21 specification and API before relying on the following points:

- [JVMS 2.6.1, Local Variables](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-2.html#jvms-2.6.1) numbers argument slots
  from 0 for static methods and from 1 after an instance receiver; `long` and `double` occupy two consecutive slots.
- [JVMS 6.5, Instructions](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5) specifies the local loads,
  stores, `iinc` and `ret`, with short and `wide` forms. The marker scan reads every instruction and excludes two-slot accesses
  beginning one slot before the marker too. That preserves KD3's closed form, including its cautious exclusion of a harmless store.
- [ClassLoader.loadClass](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/ClassLoader.html#loadClass(java.lang.String,boolean))
  checks an already loaded class, delegates to the parent, then calls `findClass`. Overriding only `findClass` cannot implement
  N10's chosen order. L38.4 now answers D and C from their indexed bytes before delegation; all other names delegate or fail.
- [JVMS 5.3 and 5.3.4](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.3) use the referring class's loader
  and impose constraints to keep descriptor types consistent across loaders. D and C have one defining loader.
- [JVMS 4.10.1.2, Verification Type System](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.10.1.2)
  makes `null` assignable to a class verification type without a hierarchy lookup. Read from Oracle's page with `urllib` after
  the browser's open of chapter 4 failed. The existing major-50 exclusion is applied to C as well as D before either definition.
- [JVMS 5.4.3.3, 5.4.5 and 5.4.6](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.4.3.3) resolve and select
  instance methods by name and descriptor. KD4 reads those and the instance flag; it deliberately also excludes a private method
  with the same signature. A static function does not match it.
- [JVMS 5.5, Initialization](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.5) includes superinterface
  initialization and the assertion query. The C admitted here has no superinterface or initializer; its two closed constructors
  are the only C code the production runs. Other methods can still cause verification to ask for an unavailable unit class.

N11's examples and counts are the reviewer's measurements, not new runs in this session: `K17`, `K18`, `K20`, `K21`'s casts
avoid loading their unit result classes; `K19`, `K23`'s exception checks need a unit class and refuse; `K22`, `K24` use a platform
exception. The 126-production library census has six otherwise in-form initializers, five at major 50 and one taken. These are
coverage observations, not permission to define a third class. N10's `jdk/internal/misc/Unsafe` probe chooses the unit's bytes;
the program side still has the existing resolution and `clinit_ok` conditions. Neither note changes the approved form.

## 2. Text choices and reasons

| Design | Text |
|---|---|
| KD1 | ownership.md 3: ordinary class records and existing value/owned tests, constructors, `copy` and `componentN`; no metadata exemption |
| KD2 | ir-spec.md L38.3: one consecutive production and all conditions on C's indexed bytes; L38.4: N(D)-before-delegation, both version checks, both verifiers and no reflective member enumeration; L38.5: grammar, then versions, then extraction, then walk |
| KD3 | optional final param `kind: "marker"`, full descriptor retained, both flags false, no state value or class record; L40: the source form and consecutive null push; 10e: declaration/use/call/type rules and `example-m6-default` |
| KD3's model | no Lean argument or `Unit`; S* is the callable closure, accepted entries are its unmarked members; internal callable information supplies the helper's name, writes and result, never its rejected manifest |
| KD4 | ownership.md 6: `object-methods`; `OBJECT_METHOD` with no detail, offset or line; callers use the existing `UNKNOWN_EXTERNAL` closure reason |

No ordinary declaration gets a `kind` member. The marker kind is an assertion about the source form; a validator reading only IR
checks its consequences, and the lifter checks `ACC_SYNTHETIC`, slot accesses and the call's bytecode. The `m6-default` fence and
10e rows are separate from the fences and rule sections the existing IR tests read; M6-T3b extends that reader. The old 31 IR
example documents, 172 named violation patches, three ownership JSON examples and 11 naming Lean fences remain byte for byte
equal to `c6964354`. The marker declaration does not change ordinary source classification or type rules for an analysed
lookalike class of that name.

The marker entry keeps `UNSUPPORTED_TYPE:<its descriptor>` without an offset or line. This is the one entry-only reason;
other own or missing-callee reasons remain too. It is added after computing S* and never used to remove a callable method.
An invalid marker argument form has `UNKNOWN_EXTERNAL:<callee id>` at the invocation in lifter step 4; the marker callee can
still be lifted. No additional marker-call code is needed. KD4's own reason does remove its method from S. Its report is combined
with other checker reasons and sorted by the ordinary no-line/code/detail order; a lifter refusal still bypasses the checker.

N12's correction is in ownership.md: `review.H#hashCode()I` and `Probe3cKt#hh` are accepted review pins today and move at M6-T3b;
the stored golden manifests have no accepted override. N13 distinguishes Kotlin inline value classes' static helpers from KD4's
instance signatures. N14's null form protects argument evaluation, not independence alone. N15 does not restrict the companion
constructor to an initializer caller. N16 describes the production's code directly instead of requiring a lifted verdict for it.
N17 distinguishes a lifter refusal, an own-judgement failure, a failed callable closure, and the marker's entry-only rejection;
the call's soundness sentence applies the body and summary checks to the ordinary arguments.

**Required code-table row (architect to arrange; untrusted builder or human paths).** `agents/paths.toml` does not allow builder-trusted to change
`docs/fixture-format.md`. Its current allowlist is untrusted `builder` (and `human`), not `architect` or `test-writer`;
the architect must arrange the edit by its allowed owner, or obtain an explicit narrow authorization for an architect or test writer. Add this row to its section 6.1 before deriving headers that name the new code or activating M6-T3b:

```text
| `OBJECT_METHOD` | `none` | cautious rule: an instance method with an Object-method signature (`docs/ownership.md` section 6) |
```

No existing evidence row is weakened. The exact row and the path restriction are recorded under STATUS's "Needs a human";
no fixture or code here emits the new reason yet. `UNSUPPORTED_TYPE` and `UNKNOWN_EXTERNAL` already have evidence `none`.

## 3. Written fixtures whose constructs these rules read

These are inputs for their owners to derive headers or pins again from the text, never instructions to make a header match code.
The architect's 42 initializer count and 43 marker-constructor count include unjudged methods; they are not counts of entries
that must turn accepted. The original census prints at most six examples per row. The source inventory below names the written
files containing companions, including controls outside the production; D1 to D5 still judge each read. The review sets' owners
retain and re-pin their own files. No file on this list is edited in this session.

The inventory is appended below, followed by the validation and lane hand-off.

**Kotlin spec companions.**

- `tests/fixtures/kotlin/spec/CallCha.kt`
- `tests/fixtures/kotlin/spec/CallFinalMethod.kt`
- `tests/fixtures/kotlin/spec/CallInstance.kt`
- `tests/fixtures/kotlin/spec/CallInterfaceSingle.kt`
- `tests/fixtures/kotlin/spec/CallLeaf.kt`
- `tests/fixtures/kotlin/spec/CallNarrowArgs.kt`
- `tests/fixtures/kotlin/spec/CallPrivate.kt`
- `tests/fixtures/kotlin/spec/CtorChain.kt`
- `tests/fixtures/kotlin/spec/ImmutableValue.kt`
- `tests/fixtures/kotlin/spec/KtStaticCompanion.kt`
- `tests/fixtures/kotlin/spec/NamesOverloadClass.kt`
- `tests/fixtures/kotlin/spec/ObjNewGet.kt`
- `tests/fixtures/kotlin/spec/StaticInterfaceTable.kt`
- `tests/fixtures/kotlin/spec/StaticNestedClass.kt`
- `tests/fixtures/kotlin/spec/UnsupInterfaceMulti.kt`

**Kotlin ownership companions.**

- `tests/fixtures/kotlin/ownership/OwnDispatchFinalMethod.kt`
- `tests/fixtures/kotlin/ownership/OwnDispatchInterfaceOne.kt`
- `tests/fixtures/kotlin/ownership/OwnDispatchLeaf.kt`
- `tests/fixtures/kotlin/ownership/OwnFieldAllPaths.kt`
- `tests/fixtures/kotlin/ownership/OwnKtValNonNull.kt`
- `tests/fixtures/kotlin/ownership/OwnTypeImmutableNested.kt`
- `tests/fixtures/kotlin/ownership/OwnTypeImmutableValue.kt`
- `tests/fixtures/kotlin/ownership/OwnTypeLeafField.kt`
- `tests/fixtures/kotlin/ownership/OwnTypeLeafValue.kt`
- `tests/fixtures/kotlin/ownership/OwnTypeNonFinal.kt`

**Kotlin tricky and pitfall companions.**

- `tests/fixtures/kotlin/pitfall/PitObjDefensiveCopy.kt`
- `tests/fixtures/kotlin/pitfall/PitObjEqualsLike.kt`
- `tests/fixtures/kotlin/tricky/ObjectBuilderStyle.kt`
- `tests/fixtures/kotlin/tricky/ObjectMethodCalls.kt`

**Reviewer sources with companions.**

- `tests/fixtures/review/M4-T16c/tools/shapes/KShapes.kt`
- `tests/fixtures/review/M4-T6/tools/probes/KtCalls.kt`
- `tests/fixtures/review/M4/KAccepts.kt`
- `tests/fixtures/review/M5-T1d-d3/probes/KReaders.kt`
- `tests/fixtures/review/M6-T3a/kt/Probe3a.kt`
- `tests/fixtures/review/M6-T3a/kt/Probe3b.kt`
- `tests/fixtures/review/M6-T3a/kt/Probe3c.kt`

**Defaults and data-class methods.** `tests/fixtures/review/M4/KAccepts.kt` (`KAPt`, its constructor, `copy`, `componentN`,
`copy$default`, `defaultArg$default` and the ordinary full-argument calls) and `KRejects.kt` (`KRPair`, `copyDefault`,
companions and `KRSeal`'s marker constructor) are read by KD1 and KD3. KD4 reads their instance `hashCode` methods too.
KD4 also reads `tests/fixtures/java/ownership/OwnRecordEquals.java`,
`tests/fixtures/java/ownership/OwnRecordHashCode.java` and `tests/fixtures/java/ownership/OwnRecordToString.java`,
whose Object-method entries remain refused with `INVOKEDYNAMIC` and the ordinary type rows, and
`tests/fixtures/public/jpf-regression/ExDarkoFalse/ExDarkoFalse.java` and
`tests/fixtures/public/jpf-regression/ExDarkoTrue/ExDarkoTrue.java`, whose `MyInteger.equals` entries remain refused with
`UNSUPPORTED_TYPE` and `UNSUPPORTED_INSN:instanceof`. The ten stored golden entries are all lifter-refused; none moves.
The unmarked-unused-parameter controls stay refused: `OwnTypeObject`, `OwnTypeString`, `OwnTypeBoxed`, `UnsupCollection`, `UnsupDoubleArray`,
`CallInterfaceSingle`, and review sets' `Refuse`, `RefArgument`, `NamesUnwritableSubclass` (the census's 72 nonsynthetic cases).

**M5 extraction sets.** `tests/fixtures/review/M5-T1a/`, `M5-T1b/`, `M5-T1c/`, `M5-T1d/` pin the old closed form and its
companion refusal. Their owners read the new L38.3/L38.4 before M6-T3b re-pins those cases. The source inventory includes
`M5-T1d-d3/probes/KReaders.kt`; the ordinary nonfinal/static-read rules remain unchanged.

**The M6-T3a set.** `tests/fixtures/review/M6-T3a/kt/Probe3a.kt`, `Probe3b.kt`, `Probe3c.kt`, and `tools/Probe3a.java` (loader
and ASM probes). `entries.txt`, `expected/reading.md` (especially "Round 2"), `expected/verdicts.txt` and
`expected/probes.txt` are the reviewer's existing readings, retained unchanged. KD2 reads the named/private companions,
superinterfaces, initializer controls, versions 49 to 51, unavailable verification classes, platform-name collision,
attributes, constructor access flags and shared C in separate batches. KD3 reads the markers, masks, private and vararg forms,
open/interface forwarders and the ASM `Caller3c.plain`/`effect` contrast. KD4 reads H and its caller, the static controls,
super calls, open receivers, records and W's differently named statics. M6-T3b's re-pin moves the 24 entries of the redesign
note to accepted where other rules permit, plus round 2's three new marker callers; H and hh move the other way. Marked own
entries remain rejected. No claim that the review pins have no accepted override is carried forward from the older census.

## 4. Validation and remaining lane T work

The acceptance for the text on lane S is the ordinary `make t0` and the pre-commit hook's T0. No `make gate`, review-set run,
fixture build, input-count increase or product test change in this session. The new example's JSON, parameter counts and erased
call shape are checked as text; its implementation tests belong to M6-T3b. All older example JSON and violation patches are
checked for byte equality to the pre-text head, so the existing T0 readers have their original inputs.

T0 results are recorded below before the hand-off commit. The operator continues M6-T3a on lane T for one foreground gate,
records its table via the permitted role, then writes the Done line and the text review request. The new fixture-code row needs
an authorized edit of fixture-format.md; no code or fixture that uses it is activated on this branch. The existing step-0
reviews remain in docs/reviews/M6-T3a.md until the lane T review request is made.

**First foreground T0: all checks ok, budget-only failure (exit 2).** No step exceeded its wall limit or stopped making progress.
The run is not treated as a passing commit check. Lane S's task instruction forbids waiting for the host's load reading;
rerun the ordinary T0 without changing a budget, share, limit or check.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.2        -        -
gradle test (excluding deep, gate)           ok                 85.7    176.1      0.9
install the achates command                  ok                  0.1     89.7      0.2
achates fixtures lint                        ok                  0.4     89.5      0.6
achates fixtures build (--affected)          ok                  0.5     89.0      0.8
achates fixtures list                        ok                  0.5     88.5      0.7
golden IR and Lean of the fixtures (--affected) ok                  0.5     88.0      0.8
lake build AchatesExec                       ok                  0.1    177.7      0.0
achates diff --affected --profile smoke      ok                  0.3     87.4      0.5
gradle daemons                               accounting            -        -    237.7
the gate's own shell                         accounting            -        -      6.7
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   0.9  cpu   1.4  factor 1.00
  at     93.6  took   0.9  cpu   1.4  factor 1.00
total FAILED, over budget wall=93.6 budget=60 limit=180.0 C=249.1 f=1.00 judged=249.1 Q=4/1 S=240.0 (wall over the budget)
```

**Second foreground T0: PASS, exit 0.** Every check completed ok; W73.9/180 s, C/f215.6/240 CPU s,
Q4/1, f1.00. The wall time is over the nominal budget but the judged CPU is below the share, so the tier passes.
The ordinary commit hook enforces T0 again. No host-load wait or limit change.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.2        -        -
gradle test (excluding deep, gate)           ok                 66.1    176.1      0.8
install the achates command                  ok                  0.1    109.3      0.2
achates fixtures lint                        ok                  0.4    109.2      0.6
achates fixtures build (--affected)          ok                  0.5    108.7      0.8
achates fixtures list                        ok                  0.5    108.2      0.7
golden IR and Lean of the fixtures (--affected) ok                  0.5    107.6      0.8
lake build AchatesExec                       ok                  0.1    177.7      0.0
achates diff --affected --profile smoke      ok                  0.3    107.1      0.5
gradle daemons                               accounting            -        -    204.6
the gate's own shell                         accounting            -        -      6.3
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   0.9  cpu   1.4  factor 1.00
total ok wall=73.9 budget=60 limit=180.0 C=215.6 f=1.00 judged=215.6 Q=4/1 S=240.0 (wall over the budget)
```

## 5. Lane-T continuation and completion (builder-trusted, 2026-10-13)

Sections 1 to 4 above are the lane-S hand-off; this continuation completes
its text acceptance, gate and review-request work. The operator explicitly
directs this session to leave the fixture-format row recorded, so the row's
addition does not block completing the text task. Its exact text stays in
section 2; STATUS assigns the architect to arrange it within the file owner's
paths, or with explicit narrow authorization for architect or test writer.

**PASS, exit 0:** one foreground `make gate` on NEW (`wy-home-dual`), lane T,
cpuset `0,2,4,6`, `cpu.max=400000 100000` (Q4/1), in the operator-provided gap
between C1's runs. The operator reports the other builder on the same cores
between its timed steps, building its sandbox item. No host-load wait, budget,
share, cap, probe, input-count or wall-limit change; no second gate.

Text head `e36a506f`; diff range `main...M6-T3a`; decision "M6-T3a, the redesign".
All **110 check rows / 87 review sets** ok (49 fresh sets, 38 memoized); no set
over cap, cancellation, unstarted step or wall-limit end. W **196.7/1800 s**;
raw and judged C/f **687.6/2400.0 CPU s**, f **1.00**, Q **4/1**. The task's
review set passes fresh (W5.6 s, CPU5.7 s). Normal memoization is retained.

Acceptance before the gate: foreground `make t0` **PASS, exit 0**,
W4.0/180 s, C/f4.6/240 CPU s, f1.00, Q4/1. Completion T0 and the normal
pre-commit hook enforce T0 again on the final records.

Outputs: full goldens equal (**1,884 IR + 1,884 manifests + 9,732 Lean**);
quick differential **14,157/14,157 methods**, **2,797,659 rows**, zero mismatches,
errors, timeouts or crashes; conformance **125/125**, zero failures, timeouts or
crashes; evidence **12,239/12,239**, all **1,884 stored results equal**;
determinism **1,227/1,227 fixtures**. Raw stdout, complete tables and probe
readings: `docs/notes/m6-t3a-lane-t/acceptance-t0.log` and `gate.log`.

The `OBJECT_METHOD` row remains recorded in `docs/notes/m6-t3a-text.md` section 2
and STATUS's "Needs a human". The architect is asked to arrange its addition;
`agents/paths.toml` currently holds `docs/fixture-format.md` in untrusted `builder`
and `human` paths, not in `builder-trusted`, `architect` or `test-writer`.
It is required before headers name that code or the implementation activates.

Text review is requested; both step-0 rounds are retained. Merge waits for
C1's close, the text reviewer's approval, and the operator's green merge gate.
The milestone token stays M5. This continuation records the text's validation;
no product, fixture, golden or promise changes, no main merge, no push.

`docs/runs/**` belongs to triage under `agents/paths.toml`. The create patch
`docs/notes/m6-t3a-lane-t-runs.patch` provides the T1 outputs, timings and full
acceptance/gate tables for `docs/runs/M6.md`; this role does not edit that path.
The task moves to a line starting `M6-T3a` under "Done this milestone" and
requests text review of `main...M6-T3a`, citing decision "M6-T3a, the redesign"
and the implemented text sections. Both step-0 rounds stay byte for byte
in the review file. Final-records T0 PASS, W4.2/180 s, C/f4.8/240 CPU s,
f1.00, Q4/1 (`docs/notes/m6-t3a-lane-t/final-records-t0.log`); the ordinary
commit hook enforces T0 again.
