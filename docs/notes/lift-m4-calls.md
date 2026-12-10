# M4-T2a — calls and the complete class-path index

Current continuation: **2026-10-07, step 1 retry after scanner repair `28c04395`**.
The source/spec/test candidate is applied, and both no-dialect overloads now
use M4. Current goldens are regenerated, not copied from the saved patch.
Validation and the independent-step handoff are recorded at the end of this
note; earlier blocked/default-restored entries below are historical.

Builder-trusted, 2026-10-06. Resume from the initial merge `7f81454f`.
The normal hook on that commit passed t0; the earlier budget-only stop was
host load, as the person clarified, not an outside-task failure.

## Sources inspected

- [JVMS 21 5.4.3.3 and 5.4.3.4](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.4.3.3):
  class resolution searches the superclass chain, then superinterfaces;
  interface resolution also considers public Object methods. Private and
  static interface methods do not participate in inherited defaults.
- [JVMS 21 5.4.5 and 5.4.6](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.4.5):
  selection follows overriding, including transitive package access;
  maximally specific abstract interface declarations shadow defaults.
- [JVMS 21 invokespecial and invokeinterface](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.invokespecial):
  ACC_SUPER can start special lookup at the direct superclass; interface
  invocation also checks implementation and selected-method access.
  Argument slots do not narrow int values into narrow parameter ranges.
- [ASM MethodInsnNode](https://asm.ow2.io/javadoc/org/objectweb/asm/tree/MethodInsnNode.html):
  `itf` describes the symbolic owner's constant-pool reference, not the
  class that ultimately declares the selected method.
- [Java 21 Files](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/nio/file/Files.html):
  walk is lazy, needs closing, and can fail during traversal; following
  directory symlinks detects loops rather than omitting classes. mismatch
  returns -1 only for equal bytes.

## Implementation and decisions

`ClassPath.classes` enumerates the whole path in deterministic order.
Directory and archive paths retain first-hit lookup and origin, exclude
platform roots and multi-release metadata, and cannot silently replace an
unavailable enumeration with the entry closure. In-memory and chained paths
enumerate too. An arbitrary functional ClassPath that cannot enumerate
fails an M4 run; M3 remains usable with find alone.

`World.index` parses every analysed file, independently of calls, entries
and closure. Entry bytes already read are adopted first. module-info is
parsed but is not an analysed class. Unwritable classes stay in the index;
a refusal propagates up analysed superclasses, so omission cannot produce
a false leaf. `ClassSet` implements rule 4 from that same index.

Finding 13 of the M4-T1c review is fixed by treating duplicate instance
field names as unwritable, even with different descriptors. A field is
addressed by declaring class and name in the IR. Refusing these classes
preserves V-CLS-1; no reviewer fixture or promise word changes.

`Dispatch` separates resolution, selection and linking. L34 computes
exact or cha targets; uncertain and ambiguous selections refuse. Every
concrete analysed receiver counts, including unreachable classes and
unwritable implementors. Access uses the symbolic owner and resolved
method, while the selected target must have executable instance code.
The abstract interface declaration in m4-dispatch resolves to a concrete
selection: its target is Sq.area, as the handwritten example requires.
Nestmates and cross-package protected access remain outside the strict
linking form.

`CallRanges` computes each largest T-local invariant on the block form,
by removing locals whose assignments do not satisfy 3.2.3. This includes
joins, loops, conversions, masks, narrow call results, and narrow heap
reads. A raw out-of-range argument is refused rather than narrowed.
Identity hashes and record dynamic methods have their own reasons, without
UNKNOWN_EXTERNAL. Other instance calls enter the ordinary closure.

Copied jars with exactly the pinned Kotlin library's bytes are platform
roots too; a user's class named kotlin.* is still analysed. This resolves
M4-T1c's file-identity remark in the conservative direction.

The M4 dialect implements the calls, but the no-dialect entry points
remain M3 pending the checker prerequisite described below. Tests of
historical handwritten M1/M2/M3 documents now name M3 explicitly, in
preparation for that switch; their comparisons remain byte-for-byte.
All 33 methods and the class records of the six handwritten M4 examples
are compared as whole documents, without a pending-call exception.
Call-range checking uses the node at each exact bytecode offset, rather
than an ordinal among emitted calls: a refused exception constructor
may produce no call node, and must not shift a later site's argument check.

## Verification

The task's Gradle acceptance command
`./gradlew :frontend:lift:test :frontend:structure:test --console=plain`
passed on the final implementation in 81 seconds. Earlier runs passed
in 58 and 76 seconds; the focused calls/index/examples run passed in
50 seconds. The new JVM differential program uses the existing 120
inputs per method, under javac and ECJ, and checks instance/static calls,
heap writes, narrow boundaries, null receivers and recursion. No input
count or budget changed.

The first resumed `make t0` failed only over budget: Gradle was cancelled
at 57.9 seconds; Lake finished successfully. Host one-minute load rose
from 4.55 to 6.88 during the run. The person's instruction permits a
retry when that load is lower. The final t0 and gate results follow below.
Logs live in build/ and are git-ignored. docs/runs is outside
builder-trusted's allowlist, so this note retains the tables for triage
to transfer to the milestone run record.

| First resumed t0 step | Result | Wall seconds | Budget | CPU seconds |
| --- | --- | ---: | ---: | ---: |
| content hash of the checkout | ok | 1.4 | — | — |
| gradle test (tag fast) | OVER BUDGET | 57.9 | 57.9 | 0.0 |
| lake build AchatesExec | ok | 0.2 | 58.5 | 0.0 |
| total | FAILED, over budget | 61.1 | 60.0 | — |

The affected fixture build/golden checks and smoke differential were not
reached in that run. No file was moved, hidden or edited for verification.

## Changed active goldens and the step-1 blocker

**Changed pairs: none.** Fixture build completed:
946 from the compile store, 0 compiled; 992 built, 0 deferred,
941 waiting, 0 skipped, 0 errors (milestone M4).

With both no-dialect overloads temporarily switched to M4,
`bin/achates fixtures golden --update` failed before writing any golden:

```
achates.ir.NodeNotHandled: the checker does not handle a call of spec.CallStatic#pick(ZII)I, whose descriptor has an array, a narrow type or V in spec.CallStatic#callPick(II)I yet: M4-T2b handles it (decision "M4-plan", item 3; docs/ir-spec.md, M4 subset)
```

The stack reaches `M4Nodes.requireNoCalls` from `OwnChecker.run`.
This checkout lacks M4-T2b, which the consumer-first order requires
before calls become active. M4-T4b and the other step-5 consumers also
remain prerequisites; they were not tested by this failed golden attempt.
The two default overloads were restored to M3. The M4 implementation and
its module tests stay explicit. `git status --short --
tests/fixtures/expected` is empty; no golden or verdict fixture was edited.

**Resume:** bring the planned consumers into this branch through the
operator's normal workflow; then finish step 1's default switch and
active golden update. Read every diff and list each changed pair and
construct here. Steps 2 and 3 are separate test-writer and reviewer
sessions; step 4's evidence update and formal round 1 follow them.
Step 5's activation and Done lines still require round-1 approval and
all listed prerequisites. The review request of this partial handoff is
not approval to activate the pipeline.

## Single gate run, final implementation

`make gate` ran once in the foreground and exited 2 after **603.1 seconds
of 600**, solely over budget. Every completed step was ok. The four
cancelled review slices were **M1-T6, M3-D2spike, M2-T2b and M3-R2**;
no completed check reported a failure or exceeded its CPU cap. The run
counts under the task's budget-only rule and has not been rerun.

Gradle build passed. The quick differential passed **8,169 methods in
864 units**, all memoized: **1,777,166 rows, 0 mismatches, 0 errors**.
Conformance, determinism, generated-code build, coverage, promise and
seven review sets completed successfully. Host one-minute load reached
28.06 during the gate, then fell to 11.69 near completion.

Unreached gate steps: golden IR/Lean, make check-roles and evidence --all.
Unreached review sets: `M0-T3b`, `M0-T4`, `M0-T6`, `M1-S2`, `M1-T2`, `M1-T3`, `M1-T4b`, `M2-S1`, `M2-T1a`, `M2-T1c`, `M2-T1d`, `M2-T1e`, `M2-T2a`, `M2-T3a`, `M2-T3b`, `M2-T6a`, `M3-S1`, `M3-T11`, `M3-T12`, `M3-T13a`, `M3-T16b`, `M3-T18`, `M3-T1a`, `M3-T1c`, `M3-T2`, `M3-T3a`, `M3-T3b`, `M3-T6`, `M4-T16b`, `M4-T16c`, `M4-T1a`, `M4-T1c`, `M4-T1d`, `M4-T1e`.
No cancelled set or whole tier has been repeated to refresh this table.
The separate golden/evidence/lint acceptance command below is recorded
as a compatibility check with the retained M3 default.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.9        -        -
install the achates command                  ok                 10.5    595.3      1.3
achates fixtures lint                        ok                  5.0    581.9      1.0
achates fixtures build                       ok                 10.9    576.8      2.6
achates fixtures list                        ok                  5.5    565.8      1.1
no forbidden keyword in AchatesExec          ok                  0.0    560.1      0.0
mutation runner self-test                    ok                  6.7    560.0      3.9
make check-promise                           ok                  0.1    553.3      0.0
lake build AchatesExec AchatesProof conformance ok                 45.1    598.0     41.7
review fixtures: M1-T6                       OVER BUDGET        51.8     51.7     21.1
review fixtures: M3-D2spike                  OVER BUDGET        92.5     92.4     25.1
review fixtures: M2-T2b                      OVER BUDGET        10.7     10.6      1.6
gradle build                                 ok                507.5    581.9      1.1
review fixtures: M0-T5                       ok                 72.1    231.3     22.5     1.00     22.5   263/15483ms
review fixtures: M1-S1                       ok                 82.1    233.0     39.6     1.00     39.6   292/16677ms
review fixtures: M1-T1a                      ok                 61.4    293.3     22.6     1.00     22.6   270/16824ms
review fixtures: M1-T1d                      ok                 57.8    150.4     22.3     1.00     22.3   348/32010ms
review fixtures: M3-R2                       OVER BUDGET        72.5     72.4      4.6
review fixtures: M3-T3c                      ok                 87.9    381.6     28.7     1.00     28.7   503/45788ms
review fixtures: M3-T4a                      ok                148.5    382.1     38.3     1.00     38.3   769/62768ms
review fixtures: M4-T3a                      ok                106.9    159.0     29.8     1.00     29.8   776/95123ms
build of generated code                      ok                 68.9    382.2     21.9
conformance --profile quick                  ok                 17.1    213.7      6.3
determinism check (extract, lean twice, cmp) ok                184.6    195.4    109.0
diff --profile quick, fixtures + generated   ok                 99.0    312.8     31.4
coverage rule (achates coverage)             ok                  5.4    560.2      1.5
licenses of the public fixtures (achates licenses check) ok                  1.4    560.1      0.4
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    218.1  took   5.8  cpu   2.0  factor 1.03
  at    244.0  took   5.7  cpu   1.9  factor 1.00
  at    269.7  took   7.4  cpu   2.0  factor 1.00
  at    297.2  took   6.1  cpu   2.0  factor 1.03
  at    323.4  took   7.0  cpu   2.1  factor 1.06
  at    350.4  took   5.6  cpu   2.0  factor 1.00
  at    376.0  took   6.9  cpu   2.0  factor 1.02
  at    402.9  took   5.2  cpu   2.0  factor 1.02
  at    428.2  took   8.4  cpu   1.9  factor 1.00
  at    456.5  took   9.3  cpu   2.3  factor 1.14
  at    485.8  took   3.8  cpu   1.9  factor 1.00
  at    509.7  took   7.1  cpu   2.1  factor 1.06
  at    536.8  took  11.5  cpu   3.3  factor 1.67
  at    568.3  took   6.5  cpu   1.9  factor 1.00
  at    594.8  took   5.0  cpu   1.9  factor 1.00
total                                        FAILED, over budget    603.1    600.0
```

## Compatibility acceptance with the retained default

After the gate reinstalled the final CLI,
`bin/achates fixtures golden && bin/achates evidence --all &&
bin/achates fixtures lint` exited 0 in about 17 seconds (log creation to last write). All **992 IR documents**, **992
manifests** and **4,960 Lean modules** equal their existing goldens;
all **992 evidence results** match, with **7,665 methods judged and
7,665 pass** (6,864 differential results read). Lint: **885 files,
885 valid, 0 errors**, and **941 waiting parts**. No golden changed.
This verifies compatibility of the current M3 default, not M4 activation.

## Final t0 before commit

The retry started at one-minute load **6.03**, below the timeout run's
6.88 reading, and passed in **19.0 seconds of 60**. All steps passed;
the affected smoke differential had **1,305 methods, 76,992 rows,
0 mismatches, 0 errors**, all memoized. The pre-commit hook will run
normally on this same source tree. No verification file was hidden or
modified and no hook was bypassed.

```
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.4        -        -
gradle test (tag fast)                       ok                  1.3     57.8      0.7
install the achates command                  ok                  0.4     55.9      0.4
achates fixtures lint                        ok                  1.0     55.5      0.9
achates fixtures build (--affected)          ok                  2.1     54.4      2.5
achates fixtures list                        ok                  0.9     52.2      1.0
golden IR and Lean of the fixtures (--affected) ok                  2.2     51.3      3.0
lake build AchatesExec                       ok                  0.1     58.5      0.0
achates diff --affected --profile smoke      ok                  7.7     49.0      7.7
total                                        ok                 19.0     60.0
```

## Resume: merge of main after M4-T2b

The person routed finding 13 to this step and asked to resume the default
switch after M4-T2b merged on main (`acfd5f49`). Main at `e58d9493`
merged without conflicts. The initial explicit t0 on that merge failed
only over budget: Gradle was cancelled at 58.3 seconds, Lake passed in
0.1 seconds, total 64.5/60 seconds. No check completed with a failure.
The normal pre-commit hook remains enabled and must pass before the merge
commit can be made. The prior session's lower-load retry authorization
remains applicable; no budget or verification file changes.

```
tier t0: step                                result          seconds   budget      cpu
content hash of the checkout                 ok                  1.1        -        -
gradle test (tag fast)                       OVER BUDGET        58.3     58.3      0.0
lake build AchatesExec                       ok                  0.1     58.8      0.0
total                                        FAILED, over budget     64.5     60.0
```

The first normal hook also hit only the Gradle budget: 58.1 seconds
against its 58.0-second slice, total 62.5/60 seconds; Lake passed in
0.1 seconds. The foreground `./gradlew test :frontend:cli:installDist
--console=plain` then completed successfully in 1m 35s (147 tasks,
6 executed, 8 from cache, 133 up-to-date). This runs the unchanged fast
suite to completion; it hides no file and changes no count or budget.
The merge is committed only after the ordinary hook passes.

After the full fast suite passed, the normal hook passed Gradle, lint,
fixture build, golden (992 IR/manifests and 4,960 Lean modules equal),
and Lake. Its affected smoke selected all 8,169 methods because the
merge changes the checker and harness; that step alone hit its remaining
45.1-second slice (45.2 wall, 76.6 CPU). Total 60.1/60 seconds. The
cancelled `bin/achates diff --affected --profile smoke` is run once
alone, in the foreground, with the unchanged smoke profile, so that
its result can be inspected. No completed check has failed.

The cancelled smoke step alone passed: `bin/achates diff --method all
--affected --profile smoke`, 8,169 methods in 864 units, all 8,169 pass,
413,049 rows, 0 mismatches, 0 not modeled, 0 errors; 1,739 results were
memoized. Wall time about seven minutes. Its first standalone invocation
omitted the required `--method all` and returned a usage error without
running comparisons; the command above corrected it. This is the same
command and profile that the hook uses, with no input or timeout change.

## Resume result: the missing emitter consumer

The merge is `bd5b1c41` (main at `e58d9493`, including M4-T2b).
The normal merge hook passed t0 in 26.4/60 seconds: all steps ok;
8,169 smoke methods, 413,049 rows, 0 mismatches/errors, all memoized.
The successful standalone smoke took 445 seconds by the log's birth
and final-write times.

Both default overloads were switched to M4, then the exact step-1
commands were run. Fixture build passed: 992 built, 0 deferred,
1,031 waiting, 0 skipped, 0 errors; 946 compiler results from the store.
`bin/achates fixtures golden --update` passed the checker guard that
previously stopped it, then stopped at the emitter's M4-T4b guard:

```
achates.ir.NodeNotHandled: the emitter does not handle a call of spec.CallStatic#pick(ZII)I, whose descriptor has an array, a narrow type or V in spec.CallStatic#callPick(II)I yet: M4-T4b handles it (decision "M4-plan", item 3; docs/ir-spec.md, M4 subset)
```

The stack is `M4Nodes.requireNone` -> `LeanEmitter.emit` ->
`GoldenIr.extractUnit`. Main has M4-T4a's naming text, but no M4-T4b
emitter implementation. No golden was written (`git status --porcelain
-- tests/fixtures/expected/` empty). Step 1 therefore cannot carry its
default switch and goldens. Following the task's stop rule, the two
default overloads were restored; their diff is empty. **Changed active
pairs: none.** No fixture, promise, comparison, budget or governance
file was changed. The M4 implementation remains explicit.

The task acceptance `./gradlew :frontend:lift:test :frontend:structure:test
--console=plain` passed after restoration (Gradle 1s; 27 tasks,
3 executed, 1 from cache, 23 up-to-date). These exact-source test results
include the M4 calls/index tests; the merge's full fast suite passed above.

Resume after M4-T4b reaches main: merge main, finish the default/golden
update and read/list every changed pair. Also implement decision M4-S2
item 13, newly brought by this merge: a thrown exception whose class
name the value format cannot spell is not modeled (`docs/value-format.md`
section 7, ASCII binary names); this rule is still pending. The separate
test-writer step 2 and reviewer step 3 then run before step 4's scoped
evidence update, gate and formal round-1 request. Neither the activation
Done lines nor the deep activation run are due at this stop.

### Finding 13: fixed product, one unrelated stale review pin

The unedited foreground `tests/fixtures/review/M4-T1c/run.sh` reports
**121 ok, 1 FAIL, 0 OPEN**. Both finding-13 sets pass: TypeDup and TwoX
each have 0 lifted, 1 refused, 0 class records, and a valid document.
They have no expected documents yet (the reviewer pins them in step 3).
The duplicate-field validator stop is gone.

The one failure is the old call refusal in
`expected/assembler/NullField5.ir.json`: expected
`UNSUPPORTED_INSN:invokevirtual` at offset 7, actual
`UNKNOWN_EXTERNAL:review.VirtF5#m()I` at offset 7. The call implementation
now reaches selection and the ordinary callee-model closure rather than
refusing every invokevirtual. All of NullField5's JVM behavior checks
pass; this pin must be derived again by the reviewer under L34 and 7.1,
as step 3 requires for every set red for the call change. No pin or
fixture was changed here. The finding-13 routing question is answered by
the person and the product fix; the set's aggregate failure remains
explicit, owned by the reviewer step.

### Single foreground gate on the resumed, restored tree

`make gate` ran once and failed **only over budget, 610.3/600 seconds**;
every completed step was ok. Eighteen review sets completed. The quick
differential passed all 8,169 methods in 864 units, 1,777,166 rows,
0 mismatches, 0 not modeled, 0 errors (all memoized). Gradle, generated
build, conformance, determinism, coverage, licenses and promise passed.
No completed step failed or exceeded its CPU cap.

Cancelled review slices: **M2-T1e, M2-T2a, M4-T1d, M3-T13a**, and
**M1-T1d**, which received a zero-second slice. No cancelled slice or
whole tier is rerun. This counts under the budget-only rule; it does
not resolve the missing emitter or the standalone stale review pin.

Unreached non-review steps: golden IR/Lean, `make check-roles`, and
`evidence --all`. Unreached review sets: `M0-T3b`, `M0-T4`, `M0-T6`, `M1-S2`, `M1-T1a`, `M1-T2`, `M1-T3`, `M1-T4b`, `M2-S1`, `M2-T1c`, `M2-T3a`, `M2-T6a`, `M3-S1`, `M3-T11`, `M3-T16b`, `M3-T18`, `M3-T1c`, `M3-T2`, `M3-T6`, `M4-T15a`, `M4-T16b`, `M4-T16c`, `M4-T1a`, `M4-T1c`, `M4-T1e`.

The M4-T1c set was unreached in the gate; its separate 121 ok, 1 FAIL,
0 OPEN result above remains the evidence for finding 13 and the stale
NullField5 call pin. Activation and `AFFECTED=1 make deep` remain step 5,
after formal round 1 and every prerequisite. The generator step is
M4-genrun1/M4-genrun2's and was not run here.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.3        -        -
install the achates command                  ok                  0.2    598.2      0.3
achates fixtures lint                        ok                  0.8    597.4      0.9
achates fixtures build                       ok                  2.4    596.5      2.4
achates fixtures list                        ok                  0.9    594.0      1.0
no forbidden keyword in AchatesExec          ok                  0.0    593.0      0.0
mutation runner self-test                    ok                  3.8    592.9      4.0
make check-promise                           ok                  0.0    589.1      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    598.6      0.0
review fixtures: M2-T1e                      OVER BUDGET        46.3     46.1     20.6
review fixtures: M2-T2a                      OVER BUDGET        19.2     19.1      8.8
review fixtures: M4-T1d                      OVER BUDGET        53.1     53.0     12.1
gradle build                                 ok                  6.6    597.4      0.7
review fixtures: M0-T5                       ok                 71.3    296.7     22.6     1.00     22.6   388/34946ms
review fixtures: M1-S1                       ok                 72.0    233.5     38.6     1.00     38.6   226/11732ms
review fixtures: M1-T1d                      OVER BUDGET         0.0      0.0      0.0
review fixtures: M1-T6                       ok                 82.5    448.4     36.3     1.00     36.3   349/22568ms
review fixtures: M2-T1a                      ok                 74.7    300.5     30.9     1.00     30.9   404/35654ms
review fixtures: M2-T1d                      ok                 51.5    296.2     30.9     1.00     30.9   323/31699ms
review fixtures: M2-T2b                      ok                 81.3    445.4     30.1     1.00     30.1   339/22003ms
review fixtures: M2-T3b                      ok                 68.5    365.4     43.6     1.00     43.6   326/22614ms
review fixtures: M3-D2spike                  ok                106.0    406.8     37.0     1.00     37.0   540/38776ms
review fixtures: M3-R2                       ok                115.8    526.3     37.9     1.00     37.9   455/22270ms
review fixtures: M3-T12                      ok                130.0    363.9     17.2     1.00     17.2   684/56557ms
review fixtures: M3-T13a                     OVER BUDGET        62.4     62.0     11.5
review fixtures: M3-T1a                      ok                 68.2    114.5     33.8     1.00     33.8   311/19102ms
review fixtures: M3-T3a                      ok                 86.8    133.1     23.4     1.00     23.4   432/28216ms
review fixtures: M3-T3b                      ok                 91.7    225.4     38.2     1.00     38.2   355/23858ms
review fixtures: M3-T3c                      ok                110.2    225.0     28.6     1.00     28.6   480/33231ms
review fixtures: M3-T4a                      ok                121.1    528.6     37.4     1.00     37.4   460/22314ms
review fixtures: M4-T2b                      ok                113.8    410.3     34.4     1.00     34.4   563/39779ms
review fixtures: M4-T3a                      ok                106.9    160.3     25.3     1.00     25.3   580/41164ms
review fixtures: M4-T4a                      ok                 81.5    527.5     35.2     1.00     35.2   354/17364ms
build of generated code                      ok                 57.2    528.9     22.4
conformance --profile quick                  ok                 26.3     45.9      6.3
determinism check (extract, lean twice, cmp) ok                182.5    244.6     86.3
diff --profile quick, fixtures + generated   ok                 22.2    470.8     10.5
coverage rule (achates coverage)             ok                  3.2    593.0      1.8
licenses of the public fixtures (achates licenses check) ok                  1.5    593.0      0.7
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     71.5  took   5.4  cpu   2.0  factor 1.01
  at     96.9  took   4.4  cpu   1.9  factor 1.00
  at    121.3  took   5.8  cpu   1.9  factor 1.00
  at    147.1  took   5.8  cpu   2.0  factor 1.01
  at    173.1  took   6.0  cpu   1.9  factor 1.00
  at    199.3  took   4.4  cpu   2.0  factor 1.01
  at    223.7  took   5.7  cpu   2.1  factor 1.07
  at    249.4  took   7.4  cpu   1.9  factor 1.00
  at    276.8  took   9.4  cpu   2.0  factor 1.00
  at    306.2  took   4.6  cpu   1.9  factor 1.00
  at    330.8  took   7.4  cpu   2.0  factor 1.00
  at    358.2  took   5.0  cpu   2.0  factor 1.01
  at    383.2  took   5.7  cpu   1.9  factor 1.00
  at    408.9  took   6.9  cpu   2.0  factor 1.01
  at    435.8  took   7.4  cpu   2.1  factor 1.06
  at    463.2  took   7.2  cpu   1.9  factor 1.00
  at    490.4  took   7.7  cpu   2.0  factor 1.03
  at    518.2  took   4.9  cpu   2.0  factor 1.03
  at    543.3  took   7.1  cpu   1.9  factor 1.00
  at    570.4  took  10.6  cpu   1.9  factor 1.00
  at    601.1  took   4.8  cpu   2.0  factor 1.00
total                                        FAILED, over budget    610.3    600.0
```

### Final explicit t0 before the handoff commit

`make t0` passed in **7.9/60 seconds**, all steps ok. This handoff changes
only STATUS, this note and the review request, so affected fixture/golden
selection is 0 of 894 and the smoke step has nothing affected. The merge
hook and acceptance above validated the product tree. The final commit
still runs the normal hook; no verification file is hidden or modified.

```
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.4        -        -
gradle test (tag fast)                       ok (memoized)       0.0        -        -
install the achates command                  ok                  0.8     57.2      0.4
achates fixtures lint                        ok                  1.0     56.4      0.9
achates fixtures build (--affected)          ok                  0.8     55.3      0.9
achates fixtures list                        ok                  0.9     54.5      1.0
golden IR and Lean of the fixtures (--affected) ok                  0.8     53.5      0.9
lake build AchatesExec                       ok                  0.1     58.4      0.0
achates diff --affected --profile smoke      ok                  0.4     52.6      0.5
total                                        ok                  7.9     60.0
```

## Attempted step-1 default switch and active-golden list (2026-10-07)

The reviewer completed the required main merge as `20678e0a` (main
`01a7e8ba`, including M4-T4b); prior-session notes are committed in
`69467403`. The candidate switched both no-dialect overloads to M4 and
implemented M4-S2 item 13 in 2.6 and `World.modeledException`; its source
inspection and JVM-backed module tests are in
`docs/notes/m4-exception-names.md`. Mandatory t0 exposed the scanner
failure described in `docs/notes/m4-t2a-step1-scan.md`. The entire
step-1 product/spec/test/golden diff was restored, as the task requires.
It is preserved, unapplied, in `docs/notes/m4-t2a-step1-candidate.patch`
against `69467403`. The default remains M3; no golden is committed.

Commands, in the foreground: `bin/achates fixtures build --out
build/fixtures` (992 built, 1,422 waiting parts, zero errors); then
`bin/achates fixtures golden --update` (992 IR documents, 992 manifests,
4,960 Lean modules; **201 changed files in 49 pairs**: 49 IR, 49
manifest, 103 Lean). No new golden file or evidence result is written.

Every changed pair is listed below, with every changed method id (the
closure's added/removed methods included). All are among the planned
active families of `docs/notes/m4-plan.md` section 1. The estimate was
51; `kotlin/spec/KtIntrinsicsCheckNotNull` and
`kotlin/tricky/KtForInArray` remain byte-identical. Every other active
pair is byte-identical. There is no unrelated golden change.

I read the changed IR records, manifest records and Lean diffs. Identical
Lean code diffs across javac/ECJ were grouped for inspection; refusal
and label comments were inspected separately. Manifest digest changes
follow the changed IR. Changed refusals in manifests equal
the IR's reasons on both sides. Checker refusals of newly lifted
object cases (null returns, inherited types and ambiguous paths) remain
explicit. Platform callee removals in KtStep and Intrinsics implement
7.1, not a fixture-verdict change.

This list records the **attempted** golden set and supplies constructs
and parts, not new fixture headers. After the scanner repair and a
successful repetition of step 1, the test writer derives those from the
docs in step 2. Rebuild and regenerate the candidate goldens at that time.

| Fixture stem | Compiler | Changed methods | Construct |
| --- | --- | --- | --- |
| `review/M2-T1a/Refusals` | assembler | `review.Refusals#deadNotReported(I)I` | L35: dead athrow exposes the remaining dead-code refusal |
| `review/M2-T1e/AbsentRef` | assembler | `review.AbsentRef#arrayJoin(I)I`, `review.AbsentRef#arrayOfArrays(I)I`, `review.AbsentRef#arrayThrough(I)I`, `review.AbsentRef#arrayToCloneable(I)I` | L19: array and nested-array call arguments/results |
| `review/M2-T1e/Closure` | assembler | `review.Clo#callsVoid(I)I` | L19: void call now has a model |
| `review/M2-T1e/IrreducibleCaller` | assembler | `review.IrreducibleCaller#deadAndVoid(I)I`, `review.IrreducibleCaller#voidCallee(I)I` | L19: void call no longer external; irreducible/dead-code refusal remains |
| `review/M2-T1e/Shape` | assembler | `review.Shape#boolParamCaller(ZI)I`, `review.Shape#callBeforeCycle(I)I`, `review.Shape#dup2x2OverRefs(I)I`, `review.Shape#narrowResult(I)I`, `review.Shape#reducibleVoid(I)I`, `review.Shape#refAcrossBlocks(I)I`, `review.Shape#refDropped(I)I`, `review.Shape#twoVoidCalls(I)I`, `review.Shape#voidKeepsBlock(I)I` | L19: void, array and narrow calls; irreducible shapes remain refused |
| `review/M2-T2b/NopCallee` | assembler | `review.NopCallee#nopHeadedShape(I)I` | L19: void call no longer external beside the irreducible shape |
| `review/M3-T1c/Refusals` | assembler | `review.Refusals#acmp([I[I)I`, `review.Refusals#deadAfterReturn([I)I` | L37: identity; L36: checkcast; L35: dead athrow (as present in this pair) |
| `review/M3-T1c/Shapes` | assembler | `review.Shapes#arrayArgReducible([II)I`, `review.Shapes#arrayResultCycle(I)I`, `review.Shapes#arrayStoredCycle(I)I`, `review.Shapes#nullArgCycle(I)I` | L19: array call arguments/results; irreducible shapes remain refused |
| `java/spec/CallStatic` | ecj | `spec.CallStatic#callPick(II)I` | L19: boolean argument of callPick, proved in range from isPos |
| `java/spec/UnsupClassLiteral` | ecj | `spec.UnsupClassLiteral#classHash(I)I`, `spec.UnsupClassLiteral#classHashLong(J)J` | L37: Object.hashCode is IDENTITY beside the class-literal refusal |
| `java/spec/UnsupLambda` | ecj | `spec.UnsupLambda#addOne(I)I`, `spec.UnsupLambda#capture(II)I`, `spec.UnsupLambda#twoArgs(II)I` | L34/7.1: invokeinterface platform callee beside invokedynamic |
| `java/spec/UnsupMethodRef` | ecj | `spec.UnsupMethodRef#viaAbs(I)I`, `spec.UnsupMethodRef#viaSum(II)I` | L34/7.1: invokeinterface platform callee beside invokedynamic |
| `java/spec/UnsupStringConcat` | ecj | `spec.UnsupStringConcat#concatInt(I)I`, `spec.UnsupStringConcat#concatLong(JI)I` | L34/7.1: invokevirtual String.length beside invokedynamic |
| `java/spec/UnsupTryCatch` | ecj | `spec.UnsupTryCatch#safeDiv(II)I`, `spec.UnsupTryCatch#safeLongDiv(JJ)J`, `spec.UnsupTryCatch#safeRem(II)I` | L34/7.1/L37: exception/string instance calls beside handlers |
| `java/spec/UnsupTryFinally` | ecj | `spec.UnsupTryFinally#doubleInTry(I)I`, `spec.UnsupTryFinally#longInTry(JJ)J`, `spec.UnsupTryFinally#returnInTry(II)I` | L35: athrow no longer a step-1 refusal beside handlers |
| `java/spec/UnsupTryResources` | ecj | `spec.UnsupTryResources#useResource(I)I`, `spec.UnsupTryResources#useResourceLocal(I)I`, `spec.UnsupTryResources$Res#<init>()V`, `spec.UnsupTryResources$Res#close()V` | L31/L33/L34/L35: allocation, constructors, close calls, exception exits and selected-callee closure |
| `review/M3-T1a/Calls` | ecj | `review.Calls#caller1([I)I`, `review.Calls#caller2(I)I`, `review.Calls#caller3(I)I`, `review.Calls#caller4(I)I`, `review.Calls#caller6([I)I` | L19: void, array, byte and boolean calls and callers of newly modeled callees |
| `review/M3-T1a/Refusals` | ecj | `review.Refusals#cast(Ljava/lang/Object;)I`, `review.Refusals#ident([I[I)I` | L37: identity; L36: checkcast; L35: dead athrow (as present in this pair) |
| `review/M3-T1c/Deferred` | ecj | `review.Deferred#callsArr(I)I`, `review.Deferred#callsBoolOk(I)I`, `review.Deferred#callsRetShort(I)I`, `review.Deferred#callsV(I)I` | L19: void, array, short and boolean calls |
| `java/pitfall/PitNullFirst` | javac | `pitfall.PitNullFirst#nullFirst([I)I` | L37: null-first if_acmpne becomes nullcmp |
| `java/spec/CallStatic` | javac | `spec.CallStatic#callPick(II)I` | L19: boolean argument of callPick, proved in range from isPos |
| `java/spec/UnsupClassLiteral` | javac | `spec.UnsupClassLiteral#classHash(I)I`, `spec.UnsupClassLiteral#classHashLong(J)J` | L37: Object.hashCode is IDENTITY beside the class-literal refusal |
| `java/spec/UnsupLambda` | javac | `spec.UnsupLambda#addOne(I)I`, `spec.UnsupLambda#capture(II)I`, `spec.UnsupLambda#twoArgs(II)I` | L34/7.1: invokeinterface platform callee beside invokedynamic |
| `java/spec/UnsupMethodRef` | javac | `spec.UnsupMethodRef#viaAbs(I)I`, `spec.UnsupMethodRef#viaSum(II)I` | L34/7.1: invokeinterface platform callee beside invokedynamic |
| `java/spec/UnsupStringConcat` | javac | `spec.UnsupStringConcat#concatInt(I)I`, `spec.UnsupStringConcat#concatLong(JI)I` | L34/7.1: invokevirtual String.length beside invokedynamic |
| `java/spec/UnsupTryCatch` | javac | `spec.UnsupTryCatch#safeDiv(II)I`, `spec.UnsupTryCatch#safeLongDiv(JJ)J`, `spec.UnsupTryCatch#safeRem(II)I` | L34/7.1/L37: exception/string instance calls beside handlers |
| `java/spec/UnsupTryFinally` | javac | `spec.UnsupTryFinally#doubleInTry(I)I`, `spec.UnsupTryFinally#longInTry(JJ)J`, `spec.UnsupTryFinally#returnInTry(II)I` | L35: athrow no longer a step-1 refusal beside handlers |
| `java/spec/UnsupTryResources` | javac | `spec.UnsupTryResources#useResource(I)I`, `spec.UnsupTryResources#useResourceLocal(I)I`, `spec.UnsupTryResources$Res#<init>()V`, `spec.UnsupTryResources$Res#close()V` | L31/L33/L34/L35: allocation, constructors, close calls, exception exits and selected-callee closure |
| `review/M1-S1/Mixed` | javac | `review.Mixed#inst(I)I` | L30: instance receiver and class type; class-set record |
| `review/M1-T1a/Refuse` | javac | `review.Refuse#inst(Lreview/Refuse;)I` | L30: instance receiver and class parameters; class-set record |
| `review/M2-T1a/Calls2` | javac | `review.Calls2#useZ(I)I`, `review.Calls2#zArgJdk(I)I` | L19: in-range boolean argument and widened external descriptor |
| `review/M2-T1e/RefArgument` | javac | `review.RefArgument#exactType(I)I`, `review.RefArgument#make(I)Lreview/RefArgument$Thing;`, `review.RefArgument#makeSub(I)Lreview/RefArgument$Sub;`, `review.RefArgument#subToBase(I)I`, `review.RefArgument#toObject(I)I`, `review.RefArgument#useBase(Lreview/RefArgument$Base;)V`, `review.RefArgument#useThing(Lreview/RefArgument$Thing;)V` | L30/L19: object parameters/results/calls and class-set closure (rules 1 to 4) |
| `review/M2-T1e/RefJoin` | javac | `review.RefJoin#joinJdk(I)I`, `review.RefJoin#joinSame(I)I`, `review.RefJoin#joinTwo(I)I`, `review.RefJoin#make(I)Lreview/RefJoin$Thing;`, `review.RefJoin#makeOther(I)Lreview/RefJoin$Other;`, `review.RefJoin#useThing(Lreview/RefJoin$Thing;)V` | L30/L19: object parameters/results/calls and joins; class records |
| `review/M3-T1a/Calls` | javac | `review.Calls#caller1([I)I`, `review.Calls#caller2(I)I`, `review.Calls#caller3(I)I`, `review.Calls#caller4(I)I`, `review.Calls#caller6([I)I` | L19: void, array, byte and boolean calls and callers of newly modeled callees |
| `review/M3-T1a/Refusals` | javac | `review.Refusals#cast(Ljava/lang/Object;)I`, `review.Refusals#ident([I[I)I` | L37: identity; L36: checkcast; L35: dead athrow (as present in this pair) |
| `review/M3-T1c/Deferred` | javac | `review.Deferred#callsArr(I)I`, `review.Deferred#callsBoolOk(I)I`, `review.Deferred#callsRetShort(I)I`, `review.Deferred#callsV(I)I` | L19: void, array, short and boolean calls |
| `kotlin/spec/ArrLength` | kotlinc | `spec.ArrLengthKt#lenRows([[I)I` | L36: array checkcast with no possible throw |
| `kotlin/spec/ArrNested` | kotlinc | `spec.ArrNestedKt#fillAll([[II)V`, `spec.ArrNestedKt#rows([[I)I`, `spec.ArrNestedKt#sumAll([[I)I` | L36: array checkcast with no possible throw |
| `kotlin/spec/CallStatic` | kotlinc | `spec.CallStaticKt#callPick(II)I` | L19: boolean argument of callPick, proved in range from isPos |
| `kotlin/spec/UnsupClassLiteral` | kotlinc | `spec.UnsupClassLiteralKt#classHash(I)I`, `spec.UnsupClassLiteralKt#classHashLong(J)J` | L37: Object.hashCode is IDENTITY beside the class-literal refusal |
| `kotlin/spec/UnsupLambda` | kotlinc | `spec.UnsupLambdaKt#addOne(I)I`, `spec.UnsupLambdaKt#capture(II)I`, `spec.UnsupLambdaKt#twoArgs(II)I` | L34/7.1: invokeinterface platform callee beside invokedynamic |
| `kotlin/spec/UnsupMethodRef` | kotlinc | `spec.UnsupMethodRefKt#viaAbs(I)I`, `spec.UnsupMethodRefKt#viaSum(II)I` | L34/7.1: invokeinterface platform callee beside invokedynamic |
| `kotlin/spec/UnsupStringConcat` | kotlinc | `spec.UnsupStringConcatKt#concatInt(I)I`, `spec.UnsupStringConcatKt#concatLong(JI)I` | L34/7.1: invokevirtual String.length beside invokedynamic |
| `kotlin/spec/UnsupTryCatch` | kotlinc | `spec.UnsupTryCatchKt#safeDiv(II)I`, `spec.UnsupTryCatchKt#safeLongDiv(JJ)J`, `spec.UnsupTryCatchKt#safeRem(II)I` | L34/7.1/L37: exception/string instance calls beside handlers |
| `kotlin/spec/UnsupTryFinally` | kotlinc | `spec.UnsupTryFinallyKt#doubleInTry(I)I`, `spec.UnsupTryFinallyKt#longInTry(JJ)J`, `spec.UnsupTryFinallyKt#returnInTry(II)I` | L35: athrow no longer a step-1 refusal beside handlers |
| `kotlin/tricky/ArrEnhancedFor` | kotlinc | `tricky.ArrEnhancedForKt#countEmptyRows([[I)I`, `tricky.ArrEnhancedForKt#sumRows([[I)I`, `tricky.ArrEnhancedForKt#zeroFirst([[I)V` | L36: array checkcast in the enhanced row loops |
| `kotlin/tricky/ArrPrefixSum` | kotlinc | `tricky.ArrPrefixSumKt#prefixRows([[I)V` | L36: array checkcast in prefixRows |
| `kotlin/tricky/KtStep` | kotlinc | `kotlin.internal.ProgressionUtilKt#differenceModulo(III)I`, `kotlin.internal.ProgressionUtilKt#differenceModulo(JJJ)J`, `kotlin.internal.ProgressionUtilKt#getProgressionLastElement(III)I`, `kotlin.internal.ProgressionUtilKt#getProgressionLastElement(JJJ)J`, `kotlin.internal.ProgressionUtilKt#mod(II)I`, `kotlin.internal.ProgressionUtilKt#mod(JJ)J` | 7.1: remove platform ProgressionUtilKt callees and their closure |
| `review/M3-T1a/Intrinsics` | kotlinc | `kotlin.UByteArray#getSize-impl([B)I`, `review.IntrinsicsKt#callPriv([I)I` | L19/7.1: array callPriv lifted; platform UByteArray callee removed |


## Step-1 retry after scanner repair (2026-10-07)

Base: `28c04395`; main was merged in `20da4245` (`a63290b6`).
Applied only the saved source/spec/module-test hunks, then ran
`bin/achates fixtures build --out build/fixtures` and
`bin/achates fixtures golden --update` to generate the current goldens.
Build: 992 built, 1,422 waiting parts, 946 compilation-cache hits, zero
errors. Golden update: 992 IR documents, 992 manifests, 4,960 Lean modules;
201 changed files (49 IR, 49 manifest, 103 Lean), all already tracked.
No evidence result changed.

**Final changed-pair list:** the complete 49-row table in the preceding
section is also the current list. Each regenerated file's Git blob hash
matches the candidate's expected hash, and every pair's exact changed
method-id set matches that table. Of the 51 planned pairs,
`kotlin/spec/KtIntrinsicsCheckNotNull` and `kotlin/tricky/KtForInArray`
remain byte-identical. The other 943 pairs are also unchanged. The
changes comprise 29 pairs in 21 test-writer files and 20 reviewer pairs.
The source/spec hunks and changed IR, manifest and Lean diffs were
inspected against the recorded constructs.

The lift/structure acceptance command passes in 0.844s using cached
exact-input results: 446 lift tests / 38 suites and 305 structure tests /
17 suites, no failures/errors/skips. The 13 JVM-backed exception-name
tests from `docs/notes/m4-exception-names.md` are now applied.

### GoldenDocumentsTest's M3 scalar predicate

The first foreground T0 exhausted only its Gradle slice (60.5/60s).
Completing that fast Gradle command in the foreground exposed an in-task
module-test assumption: `GoldenDocumentsTest.scalar` called every type
that was not an array scalar. The new `UnsupTryResources$Res` constructor
therefore reached the primitive-only assertions, expecting `void`
instead of the specified `fresh`. Its instance `close` would likewise
reach the scalar assertion forbidding `nonnull(this)`.

Sources inspected: `Ir.Type.isReference`, `docs/ownership.md` section 8's
`reads`/`writes`, `returns` and `assumes` rows. They define reference
parameters as arrays or class types; a constructor's receiver is its
result and appears in none of those lists. The predicate now tests for
all reference types. Every primitive-only comparison is retained, and
accepted constructors additionally must return `fresh`, omit their
receiver from reads/writes/assumptions, and have updated equal writes.
The test requires at least one constructor to exercise these rules.
No checker rule or fixture changed. The focused existing test passes
in 7s on all 992 golden documents (two accepted constructors).

The independent test-writer step 2 and reviewer step 3 still follow
step 1, before scoped evidence updates, formal round 1 and activation.
Those steps derive headers from the specifications; this builder has
changed no verdict fixture or reviewer pin.


### Step-1 commit validation

The repaired complete fast Gradle command
`./gradlew -Pachates.t0=true test :frontend:cli:installDist --console=plain`
passes in 48s. The existing scanner suite has 16 tests with zero failures;
CLI fast results: 225 tests / 30 suites, zero failures/errors/skips.

The next T0 waited for the foreground Gradle command to release the
checkout build lock, then passed fast tests, fixture lint/build/list,
all golden comparisons and Lake. It exhausted the remaining 24.4s
slice of the smoke run: total 60.0/60s, no completed assertion failure.
The cancelled smoke command was completed once, alone in the foreground:
`bin/achates diff --method all --affected --profile smoke`. It passes
1,508 affected methods in 40 units, 86,195 rows, zero mismatches,
not modeled or errors (1,333 memoized). With those results memoized,
foreground T0 passes in 13.0/60s (all 1,508 smoke methods memoized).
No time budget, comparison or input count changed.

The unchanged tables below retain each T0 attempt; run records are
kept here for triage to transfer to `docs/runs/M4.md`, which is outside
this role's paths (see `docs/runs/README.md`).

Initial T0:

```
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.2        -        -
gradle test (excluding deep, gate)           OVER BUDGET        58.2     58.2      0.0
lake build AchatesExec                       ok                  0.1     58.7      0.0
total                                        FAILED, over budget     60.5     60.0
```

T0 after the module-test repair:

```
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.6        -        -
gradle test (excluding deep, gate)           ok                 27.1     57.6      0.7
install the achates command                  ok                  0.3     30.0      0.4
achates fixtures lint                        ok                  0.6     29.7      0.9
achates fixtures build (--affected)          ok                  1.6     29.0      2.5
achates fixtures list                        ok                  0.8     27.4      1.0
golden IR and Lean of the fixtures (--affected) ok                  2.1     26.5      3.1
lake build AchatesExec                       ok                  0.1     58.3      0.0
achates diff --affected --profile smoke      OVER BUDGET        24.4     24.4     43.3
total                                        FAILED, over budget     60.0     60.0
```

Passing T0:

```
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.1        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.2     57.8      0.3
achates fixtures lint                        ok                  0.6     57.5      0.8
achates fixtures build (--affected)          ok                  1.5     56.8      2.4
achates fixtures list                        ok                  0.7     55.3      1.0
golden IR and Lean of the fixtures (--affected) ok                  2.0     54.5      3.0
lake build AchatesExec                       ok                  0.1     58.7      0.0
achates diff --affected --profile smoke      ok                  5.4     52.5      7.2
total                                        ok                 13.0     60.0
```


### Fixture acceptance and single foreground gate after step 1

Step 1 is committed as `38b68236` (normal hook T0 passes in 15.8/60s).
Diff range: `main...M4-T2a`; the current main merge is `20da4245`
(main `a63290b6`). Calls/index implementation began after `7f81454f`.

Exact fixture acceptance command:
`bin/achates fixtures golden && bin/achates evidence --all && bin/achates fixtures lint`.
It exits 1 in 14.939s (25.794 CPU s). Golden comparison passes all 992
IR documents, 992 manifests and 4,960 Lean modules. Evidence judges
7,665 methods: 7,556 pass, 109 fail, no pending; 6,864 differential
results read. These are header/manifest disagreements at the M4
constructs of the changed-pair table, not differential mismatches.
Result comparison: 944 equal, 48 differ or stale, zero listed M4
results missing. The `&&` command does not reach its final lint; lint
passes in T0 and in the gate. No evidence result is updated here.

Owners: the test writer (step 2) derives changed Java/Kotlin part headers
from the specs and JVMS; the reviewer (step 3) does the same for review
fixtures and brings the independent tools and pins to M4. The 29
changed test-writer pairs in 21 files and 20 reviewer pairs are exactly
the final 49-row list above. Step 4 then handles findings and regenerates
evidence for those named fixtures, never `--all --update`.

`make gate` ran once in the foreground on `38b68236`: **FAILED,
250.1/600s, exit 2**. It fails only at the review set M2-T2b (87.1 wall s,
30.4 CPU s, no OVER CAP). Every other completed check passes, including
Gradle build, M2-T1a, runtime/proof/conformance build, coverage and
licenses. This is not a budget-only result and is not rerun.

The M2-T2b failure is the planned step-3 pin and second-reading update
of `NopCallee.asm`, `review.NopCallee#nopHeadedShape(I)I`: the pin and
independent reading still expect `UNKNOWN_EXTERNAL:review.NopCallee#voidCallee(I)V`
at 1 followed by `IRREDUCIBLE_CFG` at 9. The M4 document retains
`IRREDUCIBLE_CFG` at 9 alone. L19 now links the void call and 7.1 finds
its modeled callee, so the old external refusal no longer applies.
The set's other nop/strip/random/plant checks pass. Neither its fixture,
pin nor independent tool is a builder path; none was edited.

Cancelled at the failed set: `review/M1-T6`, `review/M4-T8e`, generated-code build and determinism.
Unstarted non-review checks: golden IR/Lean, `make check-roles`, quick
conformance, quick differential and `evidence --all`.
Unstarted review sets (48): `M0-T3b`, `M0-T4`, `M0-T5`, `M0-T6`, `M1-S1`, `M1-S2`, `M1-T1a`, `M1-T1d`, `M1-T2`, `M1-T3`, `M1-T4b`, `M2-S1`, `M2-T1c`, `M2-T1d`, `M2-T1e`, `M2-T2a`, `M2-T3a`, `M2-T3b`, `M2-T6a`, `M3-D2spike`, `M3-R2`, `M3-S1`, `M3-T11`, `M3-T12`, `M3-T13a`, `M3-T16b`, `M3-T18`, `M3-T1a`, `M3-T1c`, `M3-T2`, `M3-T3a`, `M3-T3b`, `M3-T3c`, `M3-T4a`, `M3-T6`, `M4-T15a`, `M4-T15b`, `M4-T16b`, `M4-T16c`, `M4-T16d`, `M4-T1a`, `M4-T1c`, `M4-T1d`, `M4-T1e`, `M4-T2b`, `M4-T3a`, `M4-T4a`, `M4-T4b`.
No cancelled/unstarted step is repeated after this substantive failure.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.4        -        -
install the achates command                  ok                  0.3    598.0      0.3
achates fixtures lint                        ok                  1.1    597.0      0.9
achates fixtures build                       ok                  3.2    595.9      2.5
achates fixtures list                        ok                  1.7    592.6      1.1
no forbidden keyword in AchatesExec          ok                  0.0    590.8      0.0
mutation runner self-test                    ok                  4.7    590.7      3.7
make check-promise                           ok                  0.1    585.9      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    598.5      0.0
review fixtures: M2-T2b                      FAILED (1)         87.1    445.3     30.4
gradle build                                 ok                149.8    597.0      0.9
review fixtures: M1-T6                       cancelled             -        -        -
review fixtures: M2-T1a                      ok                 74.3    445.8     30.6     1.00     30.6   567/62492ms
review fixtures: M4-T8e                      cancelled             -        -        -
build of generated code                      cancelled             -        -        -
determinism check (extract, lean twice, cmp) cancelled             -        -        -
coverage rule (achates coverage)             ok                  3.6    590.8      1.5
licenses of the public fixtures (achates licenses check) ok                  1.0    590.8      0.4
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    154.2  took   4.8  cpu   2.0  factor 1.00
  at    179.1  took   4.8  cpu   2.0  factor 1.01
  at    203.9  took   6.5  cpu   1.9  factor 1.00
  at    230.4  took  10.2  cpu   1.9  factor 1.00
total                                        FAILED            250.1    600.0
```

### Exact continuation

Step 1 is complete; the source/spec/unit-test and current active goldens
remain committed. Step 2 is next, in an independent test-writer session.
Step 3 then updates the listed reviewer sets (M1-S1, M1-T1a, M2-T1a,
M2-T1e, M2-T2b, M3-T1a, M3-T1c and the M4-T1c NullField5/TypeDup/TwoX
pins), any other set red for the change, and writes `review/M4-T2a/`.
The current handoff requests those steps, not formal round-1 readiness.

This task cannot move to Done yet: step 4 follows the independent steps,
and step 5's Done/waiting-line changes, activation goldens/results and
single affected deep run follow round-1 approval. No activation, Done,
waiting-line or deep change was made in this continuation. The scale
generator remains M4-genrun1/M4-genrun2's work.


### Final handoff T0

After recording the substantive gate/evidence failures and the
independent-step handoff, foreground `make t0` passes in 5.4/60s.
Only STATUS and notes/review text changed since the step-1 commit,
so zero fixtures/methods are affected; the product's 15.8s hook T0
and the complete smoke result above remain its validation.
The final documentation commit also uses the ordinary pre-commit hook.

```
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.1        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.2     57.9      0.3
achates fixtures lint                        ok                  0.6     57.7      0.8
achates fixtures build (--affected)          ok                  0.6     57.1      0.9
achates fixtures list                        ok                  0.7     56.4      1.0
golden IR and Lean of the fixtures (--affected) ok                  0.6     55.6      0.9
lake build AchatesExec                       ok                  0.1     58.8      0.0
achates diff --affected --profile smoke      ok                  0.3     55.0      0.5
total                                        ok                  5.4     60.0
```
