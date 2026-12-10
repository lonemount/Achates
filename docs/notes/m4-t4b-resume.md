# M4-T4b continuation after the reviewer step

## Merge blocker

Attempted `git merge main` first, at main cfcfe100 and task f4de9757. It
conflicted only in review/M4-T2b/README.md: branch naming/emission updates and
main's emptied leaf-rule notes group occupy the same two table rows. Keeping
both passes the document's intent, but `scripts/check-role-paths.sh --staged
builder-trusted` refuses this conflict resolution: `path not allowed
tests/fixtures/review/M4-T2b/README.md`. No role rule or hook was bypassed.
The merge was aborted before proceeding with the fixes on f4de9757.
A reviewer or human must merge main and preserve both sets of README updates.

During the attempted merge, main's M4-T16d activates readLone in the sixth
specification example: 24 accepted methods and 144 comparison rows, instead
of 23 and 138. The merged test must additionally pin readLone's closed_world
and readBase's refusal. That integration adjustment was discarded with the
aborted merge; this branch's acceptance still uses 23 and 138. Its concrete
patch is saved in docs/notes/m4-t4b-merge-integration.patch, for builder-trusted
to apply after a reviewer or human completes the merge. The earlier merged
standalone Gradle run verified that adjustment.

The first merge-check t0 exceeded only its Gradle budget: hash ok 1.5 s; Gradle
over budget 57.7 s; AchatesExec ok 0.2 s; total 60.7/60 s. The standalone full
Gradle tests exposed the old 23-method pin; after the integration adjustment
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passed. A second
merge-check t0 passed Gradle, all goldens and AchatesExec, then exceeded its
smoke slice: hash 1.1 s, Gradle 1.0, install 0.3, lint 0.6, fixture build 1.5,
list 0.7, goldens 7.4, runtime 0.1, smoke 45.9 s; total 60.0/60 s. No limit or
input count changed. These runs describe the aborted merged tree.

## Inspected semantics and repairs

Inspected [JVMS 21 invokespecial](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.invokespecial),
including the non-native call's frame creation. The receiver is local zero and
the arguments follow; reference arguments retain the referred-to objects.
Constructor writes through a declared reference argument are therefore visible
to its caller just as other method writes are. Ownership section 8 explicitly
includes them in writes/updated, excluding only the constructed receiver.
Naming's one-component sentence contradicted this admitted behavior.

F2 takes PLAN 6.3 and ownership section 8: a constructor returns its receiver
then all written declared parameters. Heap.returned makes all these roots live
through returns and regions; Heap.callWrites names their argument positions,
including the receiver first; the existing call write-back preserves their
whole trees. Bridge entries omit the receiver from inputs/posts and encode the
built receiver as ok, with declared-parameter writes in post. The existing
specification comparison helper now also accounts for constructor posts.
No assumption vocabulary or promise file changed.

Inspected IrValidator's id parser and IR 2.2: parentheses are excluded from name
components, so the first closing parenthesis ends the parameter descriptor of
a validated target. F1 reads the result type there when scanning a dropped
call; every reference result consumes an allocation number, also in unreachable
code. No binding/root needs to be retained for that discarded result.

Conservative constructor refusal was considered but would reject the existing
accepted ValueLeaveRoutes constructors pinned by review/M4-T2b. The repair
keeps that coverage. The independent Reemit4's writtenPositions,
rootsMentioned, result rendering and bridge entry still select a constructor's
receiver alone. A reviewer must derive the additional declared-parameter
components from the amended naming text; builders cannot edit that set.

## Acceptance before the gate

`./gradlew :frontend:emit:test :frontend:own:test --console=plain` passes:
106 emitter tests and 374 ownership tests, 0 failed/errors/skipped. The final
incremental acceptance run takes 5 s; the earlier emitter run passed in the
69-second invocation that caught the invalid new ownership test. The corrected
numbering test uses a definitely-null check to reach bottom; no statement
follows a syntactic return. Its statement addresses include the size checks
that the existing test builder inserts.

`bin/achates fixtures golden` passes: 992 IR documents, 992 manifests and
4,960 Lean modules equal, none missing or different. No golden changed.

`bash tests/fixtures/review/M4-T4b/run.sh .`, unchanged, fails checks 1 and 2
(about 14 s wall, from the log's creation/last-write timestamps):

- Check 1 now reports `pins same 17, differ 0, until M4-T16d 2`: every one of
  the 17 documents matches its approved pin (or the checker-facts reading for
  the two leaf documents). DropCall has the approved #A1. The script accepts
  only `16, differ 0, until ... 2` or `18, differ 0, until ... 0`; its fixed
  count cannot accept 17. Flow.pins increments same for the leaf documents
  too, so the two leaf cases are included in 17. No count/comparison changed.
- Check 2 reports 178 same, 9 different, 1 invalid, 2 product refusals. The
  differences are Funs/Bridge on d15_value_leaves_after_its_fields,
  CtorChainBefore, ValueCtorLeak, ValueFinalWrites, ValueInitOrder,
  ValueLeaveRoutes, g00017, g00020 and g00021. Reemit4 still emits its old
  constructor shape; a reviewer must derive the return, liveness, write-back
  and bridge components from the amended naming text.
- Check 3 catches both planted alternative readings, unchanged.
- Check 4 (F2) passes: both constructors and both callers build and all four
  bridge lines equal the JVM; 4 rows run, 0 unfinished. Pt.use now answers
  303 with w.n = 3, and both constructors preserve the written parameter.

The new module test also exercises two written parameters (an array and an
object), parameter-order posts, a this(...) chain, sibling paths of one caller
root, and the unchanged exception output for an empty array. The test writer
should add this exact multi-argument/chaining combination if no waiting fixture
contains it. Review/F2 already covers straight-line and loop constructors with
one written object parameter.

No reviewer fixture, pin, driver, governance file or promise file was changed.
The required foreground gate ran once; its full table follows. Deep
acceptance is deferred until the merge and reviewer-set blockers are closed:
the earlier task deep run stopped in its gate prefix, and running another
whole tier cannot repair this missing independent reading. Generator at scale
remains not run (plan/M4-tasks.md line 64). Run tables stay in this note because
docs/runs/** is outside builder-trusted's allowlist.

## Foreground gate result

`make gate` ran once on the F1/F2 repair based on f4de9757: **budget-only
failure, 603.5/600 s**. Every completed step passed; no assertion or CPU-cap
failure. M3-T3c and M2-T1a timed out, and M2-T1d/M3-T13a got only 0.0/5.0 s of
remaining budget. Other queued checks were not reached, including M4-T4b,
conformance, evidence, the gate golden check and check-roles. Not rerun.

The quick differential passes all 8,169 methods in 864 units, 1,777,166 rows,
0 mismatches, 0 errors, 0 unmodeled methods; 7,703 memoized. The normal Gradle
build, generated code, determinism, runtime/proofs/conformance build and all
ten completed review sets pass (M4-T2b and M4-T4a included). The task's review
set was run independently above, so its outstanding reader/count failures
remain explicit despite not being reached by the gate.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.6        -        -
install the achates command                  ok                  0.6    597.6      0.4
achates fixtures lint                        ok                  1.8    595.8      1.0
achates fixtures build                       ok                  6.5    594.0      2.5
achates fixtures list                        ok                  2.5    587.4      1.1
no forbidden keyword in AchatesExec          ok                  0.0    584.6      0.0
mutation runner self-test                    ok                  7.6    584.5      3.7
make check-promise                           ok                  0.4    576.8      0.0
lake build AchatesExec AchatesProof conformance ok                 12.2    598.3      4.8
review fixtures: M3-T3c                      OVER BUDGET       100.8    100.8     23.5
review fixtures: M2-T1a                      OVER BUDGET        68.4     68.4     23.8
gradle build                                 ok                134.2    595.9      0.9
review fixtures: M1-T6                       ok                123.2    128.5     36.1     1.00     36.1   214/10434ms
review fixtures: M2-T1d                      OVER BUDGET         0.0      0.0      0.0
review fixtures: M3-D2spike                  ok                110.0    334.4     40.3     1.00     40.3   314/14791ms
review fixtures: M3-R2                       ok                126.6    442.2     37.7     1.00     37.7   305/15983ms
review fixtures: M3-T12                      ok                107.5    442.5     16.9     1.00     16.9   266/14186ms
review fixtures: M3-T13a                     OVER BUDGET         5.0      5.0      1.3
review fixtures: M3-T16b                     ok                101.4    304.9     29.0     1.00     28.9   364/21351ms
review fixtures: M3-T3b                      ok                134.3    202.9     37.4     1.00     37.4   189/10276ms
review fixtures: M3-T4a                      ok                164.5    442.8     45.4     1.00     45.4   418/20841ms
review fixtures: M4-T1d                      ok                 68.1     68.2     20.3     1.00     20.3    182/9232ms
review fixtures: M4-T2b                      ok                148.5    278.1     33.6     1.00     33.6   457/28251ms
review fixtures: M4-T4a                      ok                154.2    223.4     35.4     1.00     35.4   328/21241ms
build of generated code                      ok                 68.7    443.8     22.4
determinism check (extract, lean twice, cmp) ok                213.9    315.5     84.2
diff --profile quick, fixtures + generated   ok                 69.9    374.9     27.5
coverage rule (achates coverage)             ok                  6.6    584.6      1.5
licenses of the public fixtures (achates licenses check) ok                  1.1    584.6      0.3
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    157.2  took   4.7  cpu   1.9  factor 1.00
  at    181.9  took   5.0  cpu   2.0  factor 1.03
  at    207.2  took   8.1  cpu   2.0  factor 1.00
  at    235.3  took   6.2  cpu   2.0  factor 1.00
  at    261.4  took   5.1  cpu   1.9  factor 1.00
  at    286.6  took   4.6  cpu   1.9  factor 1.00
  at    311.2  took   6.0  cpu   2.1  factor 1.05
  at    337.2  took   6.7  cpu   2.0  factor 1.01
  at    364.0  took   7.4  cpu   2.0  factor 1.00
  at    391.5  took   8.9  cpu   2.0  factor 1.00
  at    420.7  took   9.6  cpu   1.9  factor 1.00
  at    450.4  took   9.3  cpu   1.9  factor 1.00
  at    479.7  took   7.7  cpu   2.1  factor 1.04
  at    507.5  took  11.6  cpu   2.0  factor 1.02
  at    539.2  took   6.9  cpu   2.0  factor 1.00
  at    566.1  took   6.8  cpu   2.0  factor 1.00
  at    592.9  took   5.6  cpu   1.9  factor 1.00
total                                        FAILED, over budget    603.5    600.0
make: *** [Makefile:21: gate] Error 1
```

## Commit validation

`make t0` passes in **23.6/60 s**: 1,305 selected methods in 15 units,
76,992 smoke rows, all pass, zero mismatches/errors/unmodeled methods, all
1,305 memoized. All active goldens remain equal. The staged builder-trusted
role check and `make check-roles` pass. The normal commit hook runs t0 again.

```
tier t0: step                                result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.4        -        -
gradle test (tag fast)                       ok                  2.2     57.7      0.7
install the achates command                  ok                  0.4     54.8      0.3
achates fixtures lint                        ok                  0.9     54.3      0.9
achates fixtures build (--affected)          ok                  2.5     53.3      2.5
achates fixtures list                        ok                  1.2     50.7      1.0
golden IR and Lean of the fixtures (--affected) ok                  3.5     49.5      3.1
lake build AchatesExec                       ok                  0.2     58.4      0.0
achates diff --affected --profile smoke      ok                  9.2     45.8      7.8
total                                        ok                 23.6     60.0
```

Stopped after the authorized fixes and validation, with M4-T4b still under
Tasks in progress and review status requested. The merge conflict and unchanged
review-set reader/count failures require a reviewer or human for the affected
paths. No push; no fixture or governance edit; no gate rerun.
