# M6-T4b — F6 repair, round 4 next

2026-10-20, builder-trusted, continuing `bf000772` in this worktree.
**Round 4, allowed by the person:** permission given to the operator on
2026-10-19 at about **18:08 -0700**, as the session instruction records
(RUNBOOK section 6, a review rejected three times). Earlier rounds stay.

First resource check: `nproc` 4, effective cpuset `12-15`: lane S,
not lane T. `cpu.max` is `400000 100000`, `memory.max` `7516192768`.
Commands run sequentially in the foreground. No gate or affected deep
runs on this lane. Resources and check logs are in
`m6-t4b-repair-round4/` beside this note.

## Contract and the two-line repair

Read M6-T4a's approved text on main: ir-spec 3.3, 4.1, 6.1 and 10f
(`V-NARROW-1`); ownership 3.1's Flow and narrowing and section 4's
root/path rules; naming, Closed class trees, Projection. The checked
narrowing preserves identity and ownership, but its unreachable sibling
case has the local's typed `none` fallback. A store must use that value,
not substitute the fresh root at a different variant type. KS7 still
requires concrete roots and reference fields; M6-T4e's wider boundary
remains separate (round 3's O17).

Re-read [JVMS 6.5 putfield](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.putfield)
and [instanceof](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.instanceof).
A reference field store requires a value compatible with its descriptor.
For a non-null class instance, a class test succeeds only for its own
class or a superclass. Thus a fresh A cannot reach a sibling B arm, and
that arm's projected value must still have B's representation in the
generated code. This is an inference under the existing checked class-tree
contract, with no new JVM or promise assumption.

Apply exactly round 3's suggested filter in both consumers:

- `Translator.store` keeps `heap.moved(st)` only when the stored local's
  `heap.access` is `Heap.Via`; otherwise `array` reads its typed snapshot.
- `Flow.uses` applies the same filter, keeping that snapshot live where
  a loop or outline needs it. Emission and liveness follow the same
  existing access decision.

Live moves retain the concrete root, and the checker, path equality,
validator, boundary and assumption vocabulary are unchanged. No review
set, fixture, patch, golden or comparison is edited or ported.

## Module regression

`ClosedTreesTest.deadSiblingMovesUseTheNarrowedValueAndLeaveTheDestinationUnchanged`
adds six hand-written methods to a real generated package: a call's fresh
A into a B field through a dead narrowing, a `new A` through the same
shape, and a fresh B through the intermediate node M and then A into an
A field. Each has a direct store and a store inside a loop. The latter
requires liveness to pass the narrowed snapshot into the loop function.
Every method is validated and accepted before emission; every model must
build, return 0 and preserve the destination's exact post-state. Existing
live moves and write-backs remain covered by the earlier tests.

Two initial drafts of this module document failed validation before
emission: the loop's `check.nonnull(h)` was outside its statement array
(`V-NN-1`), then the intermediate local was declared after its target
(`V-LOC-1`). The final document puts the check inside the loop and declares
locals in first-assignment order. No validation rule or assertion changed.
The focused class passes (five tests), W10.232 s. The first timing wrapper
also found `/usr/bin/time` absent before running Gradle; subsequent commands
use bash `time`.

## Validation and hand-off

The five-module command passed, exit 0, W136.535 s:

```
./gradlew -q :frontend:ir:test :frontend:own:test :frontend:emit:test :frontend:lift:test :frontend:structure:test :frontend:cli:installDist
```

Regular tests: ir 177, own 428, emit 126, lift 579, structure 312
(**1,622**); gate-tagged tests: emit 4, lift 20 (**24**).
Zero failures/errors/skips. The shell's Gradle client CPU excludes the
daemon's CPU, so only elapsed time is reported for module commands.

Unchanged `review/M6-T4b` alone passed, exit 0, W31.594 s,
user39.221 + sys9.351 = **48.572 CPU s**:

```
ACHATES_NO_REBUILD=1 JAVA_OPTS='-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData' bash tests/fixtures/review/M6-T4b/run.sh .
```

96 documents, 256 expectations, 12 + 44 model outcomes. The raw judge
pin agrees byte for byte; all 64 valid documents agree
with the independent canonical writer. All three g01 methods build and
run with exactly their expected results and unchanged post-states.
**`STALE F6 g01-dead-move`**, no FAIL; the set ends `all ok`.
b03/b03c remain the separate M6-T1e nullable-refinement notes.

Selected planting passed, exit 0, W221.933 s,
user550.105 + sys58.958 = 609.063 CPU s:

```
bin/achates mutate --check-planting --targets emit --only emit-return-entry-this,emit-call-no-writeback-this,emit-ctor-result-zero-object,emit-jdk-arraycopy-no-writeback,emit-jdk-arraycopy-equal-path-reads-after-rebind,emit-jdk-fill-narrow-no-conversion,emit-jdk-copyof-writes-back-source --tier quick
```

The selection is every catalog java-patch whose patch touches Flow or
Translator (the changed product files). All seven apply, compile and
change their dumps: respectively 111, 66, 354, 42, 27, 24 and 28.
No newly broken or not-applicable plant, no patch port. `status=survived`
is the planting-only dump check's label, not a mutation-suite verdict.
Snapshot `cb2a46175aa0a723c6afd1bd823f7a3c12caeb79c1eecd3dee4963856fd50646`;
the exact selection and output are retained in the artifact directory.

STATUS now says
**M6-T4b · ready for its gate on lane T (round 4 next)**.
The earlier Done line moved to Earlier branch validation. The gate and
the review request are lane T's continuation;
the existing review verdict remains until then. That request must name
the F6 repair commit, `main...M6-T4b`, the permission and its time, and
retain every earlier round. The reviewer removes g01's finding line.
The task's affected deep remains a stack's (M6-W<n>).

## Commit preparation

After the final STATUS edit, decision M4-S3 item 11's required once-only
foreground root command passed, exit 0, W290.573 s:

```
./gradlew -q -Pachates.t0=true test :frontend:cli:installDist
```

No MutationNativeTraceTest stop occurred. No build file changed.
The root command's log and timing are retained in the artifact directory.
Foreground `make t0` passed, exit 0:

```text
total ok wall=29.1 budget=60 limit=180.0 C=55.6 f=1.82 judged=30.4 Q=4/1 S=240.0
```

All affected IR, manifest and Lean goldens agree. Smoke: 4,221 methods,
190,569 rows, all pass and memoized; zero mismatches, timeouts or crashes.
Full output and timing: `t0.log.gz` / `t0.time` in the artifact directory.
The unchanged normal pre-commit hook also runs make t0 and decides the
commit. No hook bypass; no gate, deep or review request on lane S.
