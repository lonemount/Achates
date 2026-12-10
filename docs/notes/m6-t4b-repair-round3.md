# M6-T4b — F5 repair, round 3 next

2026-10-19, builder-trusted, lane S1, continuing `a6a33d17` (round 2
rejected, F5; F1 to F4 accepted). The session stays in this worktree.
Resources observed: nproc 4, effective cpuset `12-15`, cpu.max
`400000 100000`, memory.max `7516192768`. Checks run one at a time.
These are light-lane checks, not a lane-T gate or affected-deep record.

## Contract and choice

Read M6-T4a's text on `main` (`754dccb7`), which is byte for byte the
branch's text in `docs/ir-spec.md`, `docs/ownership.md`, and
`docs/naming.md`. In particular:

- ir-spec 10f's V-NARROW-1 checks 3.3's marked downward assignment
  against 6.1's must-analysis. A sibling narrowing is legal in an arm
  whose test can never hold for this concrete root.
- ownership 3.1, Flow and narrowing, says "The emitter projects only
  there." Its first boundary form (KS7) gives every root and reference
  field a concrete boundary type; nodes are local views. A narrowing
  preserves the root/path and the object's owner.
- ownership 4, Paths and Join, compares field steps by name alone. This
  is needed at the live join where the variant fields have the same
  name and type (F2); declaring-class metadata must not change equality.
- naming, Closed class trees, Projection, chooses none as the total
  fallback in a dead narrowing; that fallback is never used on an
  execution in A. Existing unreachable statements use typed snapshots
  and perform no root reconstruction.

Choose the review's **(b), the unreachable-statement form**. No new
projection is justified at an arbitrary field step. Missing fields and
incompatible field types under a concrete root contradict a live path;
converting that root to a sibling at each step is unnecessary. Preserve
concrete descent wherever the path exists, including F2's live join.
No checker rule, path equality, assumption, promise or boundary changes.

Re-read [JVMS 6.5 instanceof](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.instanceof)
and [getfield](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.getfield).
An instanceof of a non-null class instance succeeds only for that class
or a superclass in this class-only subset; null gives zero. getfield
reads the resolved field, whose identity includes its name and descriptor
and the class in which resolution finds it. Equal names in unrelated
final variants do not give an object the other variant's field. Thus the
sibling arm is dead on the JVM even when its field name exists on the
concrete class with another type. This supports the existing checked
narrowing contract; it is not another ownership or hierarchy rule.

## Implementation and invariant

`ObjectTypes.hasPathView` checks the whole path from its concrete root
without emitting operations. Index steps require an array; field steps
require a class declaring that field. The endpoint must have the local's
exact type or permit the specified injection into an ancestor node.
A missing step, incompatible kind or endpoint type has no live access.
The ordinary `fieldType` lookup still diagnoses an unexpected absent
field; no exception is caught and suppressed.

`Heap.access` uses the existing `Own(local)` snapshot form for a path
without that view. The checker still conservatively judges the arm and
keeps its reads/writes. This decision happens before both `Flow` and
`Translator` consume the access, so they agree: liveness passes the
snapshot into a loop/outline, descent reads it at its declared type,
stores discard their unreachable result, and lifted/JDK call write-backs
do not reconstruct an impossible root. The root retains its concrete
representation. No change to Translator, field-step equality or the
checker's resolution is needed.

Why this is sound in this first boundary form: a usable binding on a
live execution names the same object as its root/path (ownership 2/4).
Root types and reference-field types fix that object's concrete class;
ordinary class flows only inject. The validator permits a downward view
only under its proved test. Therefore a path missing from that concrete
tree, or ending at an incompatible type, cannot denote the local's object
on a live execution. Using its snapshot and discarding its updates there
has the same justification as the existing unreachable statement form.
This does not mark the checker state bottom or drop any ownership report.

## Validation

Results and commands are recorded below when completed. No gate or deep
runs on S1. Keep the rejected round-2 review status until lane T's gate
and request for round 3; all previous rounds stay in the review record.

The focused `ClosedTreesTest` passed (four tests, W10.219 s):
`./gradlew -q -Pachates.t0=true :frontend:emit:test --tests achates.emit.ClosedTreesTest`.
The new regression builds and runs six dead-path methods (three root
origins, missing versus differently typed same-named field), checking
both results and unchanged post-states. It includes a read, scalar write,
array element store, a lifted writer inside a loop, and a JDK array
writer. A seventh outcome verifies that the sibling's live same-named
field still reads and writes correctly. The existing live mutation and
fresh-call-result regressions also pass. An initial exploratory test
changed B.n's type while retaining the base document's scalar store;
V-STORE-1 refused that test document before emission. The final test
preserves the base scalar field and uses B.w versus A.w for the mismatch.

The five-module command passed, exit 0, W122.925 s:

```
./gradlew -q :frontend:ir:test :frontend:own:test :frontend:emit:test :frontend:lift:test :frontend:structure:test :frontend:cli:installDist
```

Regular tests: ir 177, own 428, emit 125, lift 579, structure 312
(**1,621**); gate-tagged module tests: emit 4 and lift 20 (**24**).
Zero failures/errors/skips. Gradle's daemon CPU is not included in the
client's shell timing, so the wall time is reported here.

The unchanged `review/M6-T4b` alone passed, exit 0, W28.692 s
(user35.177 + sys8.348 = 43.525 CPU s):

```
ACHATES_NO_REBUILD=1 JAVA_OPTS='-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData' bash tests/fixtures/review/M6-T4b/run.sh .
```

95 documents, 247 expectations, 12 + 41 model outcomes; the raw judge
pin agrees byte for byte and canonicalization agrees on all 63 valid
documents. F5's `f01-dead-arms` and `f02-dead-same-name` both print
**STALE**, with every package built and every expected outcome correct.
No FAIL. `b03` and `b03c` remain the recorded independent nullable
refinement notes, as round 2 assigns them; no new finding or repinning.
No review set, fixture, golden, patch or comparison was edited.

Selected planting passed, exit 0, W113.408 s:

```
bin/achates mutate --check-planting --targets emit --only emit-tuple-drop-this,emit-return-entry-this,emit-ctor-result-zero-object --tier quick
```

The selection is every catalog java-patch whose patch touches one of this
repair's changed product files (`Heap`, `ObjectTypes`, `LeanEmitter`).
All three apply, compile and change their dump: 111, 111, 354 respectively;
none stopped planting and no patch was ported. `status=survived` here is
the planting-only dump check's label, not a mutation-suite verdict.
Snapshot: `4836f30cc0e728a3db9f3d7af1d17f6852352d414b9915b59a7c3a1d708863e6`.
Full logs and exact selection: `m6-t4b-repair-round3/` beside this note.

STATUS now says **M6-T4b · ready for its gate on lane T (round 3 next)**.
No new Done line or review request on S1. Lane T next runs the gate and
requests round 3 in `docs/reviews/M6-T4b.md` (`main...M6-T4b`), preserving
the earlier rounds; its first line still records the round-2 rejection.
The independent activation fixture request for the loop/JDK dead sibling
shape is listed under this task; earlier asks remain in the consumer note.

## Commit preparation

The required once-only foreground root command passed, exit 0, W280.405 s:

```
./gradlew -q -Pachates.t0=true test :frontend:cli:installDist
```

No MutationNativeTraceTest stop occurred. No build file changed.
Foreground `make t0` passed, exit 0:

```text
total ok wall=28.0 budget=60 limit=180.0 C=53.4 f=1.74 judged=30.6 Q=4/1 S=240.0
```

All 1,910 IR documents and manifests and 9,870 Lean modules equal their
goldens. Smoke: 4,221 methods, 190,569 rows, all memoized and passing,
zero mismatches/timeouts/crashes. Logs: `root.log.gz` and `t0.log.gz` in
the artifact directory. The unchanged normal pre-commit hook still runs
make t0 and decides this commit. No gate, deep or review request on S1.
