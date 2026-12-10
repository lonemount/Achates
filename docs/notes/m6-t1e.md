# M6-T1e — checker, validator and emission

## Sources inspected

The implementation follows `docs/ownership.md` sections 4, 5.0, 5.1 and 9,
`docs/ir-spec.md` V-FLAG-1, and `plan/M6-tasks.md` KN4/KN5.

The [JVMS 21 instruction descriptions](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html)
were inspected on 2026-10-19, specifically `ifnull`, `ifnonnull`, `aastore`
and `putfield` (6.5). Null branches test the reference value itself, with no
heap dereference. Both reference stores replace the slot even when their
value is null. A later use of an old local still observes its saved reference;
following the newly written slot instead would be wrong. Therefore every
store must invalidate paths and slot holds before the move/copy effect,
with operands classified from the state before the write.

## Prerequisite branch

Read `M6-T1b` at `d0d36d58` without merging it. Its ownership changes are
reason-detail sanitization and the class-name condition in `TypeClasses`;
this task must preserve those changes when main is merged after that branch.
Its metadata module produces facts only; the lifter activation comes later.

## Validation and handoff

Lane S: module tests and the ordinary commit hook only. Gate, planting,
affected deep, fixture header re-derivation and reviewer set updates are
later steps, not records claimed by this builder session.

## Implementation

`State` stores one binding per immutable group, indexing its locals and held
slots separately. Joins intersect both relations and drop a slot unless both
incoming states hold it, including a slot whose group has no locals. An
internal duplicate local or held slot fails closed. The same invalidation
operation stales a group's binding and removes affected holds. Conditional
moves rebind only the moved local's group and stale independent aliases of
the allocation site.

`SlotFlags.nullable` is the checker's sole reader of IR nullable flags.
`MethodAnalysis.write` is the sole store/callee-write invalidation path. Store
operands are classified before that write. Constructor DA uses only unflagged
reference fields. The diagnostic class-flow pass retains finite nullness
markers rather than growing paths through unsupported field cycles.

Emission retains snapshots for tests. At nullable boundaries it uses a
conditional monadic expression to read a path only in the present case;
write-back through an absent argument is skipped. A method with an M use
initializes needed allocation-root variables to typed `none` placeholders,
so branches and loops can carry them before the allocation runs. Methods
without an M use retain their existing prologue.

The [Lean reference on do notation](https://lean-lang.org/doc/reference/latest/Functors___-Monads-and--do--Notation/Syntax/)
was inspected on 2026-10-19. Semicolons separate statements within a do
expression; the nested do in the conditional's present arm sequences path
reads/updates and returns the resulting tree. The generated package test
checks this syntax with the pinned toolchain, including `partial_fixpoint`.

## Tests and remaining steps

New module cases cover flag positions and mixed/refused compiler records;
copy splitting, independent equal bindings, slot-only groups and one-sided
writes at joins; nullable parameters/results/calls/fields; `prev`, `aliasK`,
`nullStore`, `clearV`, `clearThenUse`, rereads and `storeBack`; nullable value
copies; independence with M arguments; and conditional-move alias invalidation.
The generated package runs null/present cases, mutable write-back through a
nullable argument and field, a conditional allocation and a loop with a
zero-allocation path. R11 compares every emitted file of three named committed
packages: `OwnParamReadOnly`, `OwnMoveSlotLen` and `StaticTableRead`.

The old module tests whose only rejection was a guarded M use now expect
acceptance under the approved rule. Generic rejected-callee tests use an
explicit forbidden null-row store instead; a separate test preserves the
original guarded callee and confirms both it and its caller are accepted.
The swap test now observes the universal write invalidating the row saved
before its first refused store.

The test writer must still rederive fixture headers from ownership 6.2's
ledger. The seven reviewer sets listed in the task need their owner step.
No verdict fixture, promise file, runtime definition or governance file was
edited. The consumer branch inspected above is still a merge prerequisite.

## Lane S validation, 2026-10-19

- Required root command before the claim commit: PASS, exit 0. Claim commit
  `24e3dcad` passed its ordinary T0 hook (W12.7 s; C/f8.9/240 CPU s,
  f1.69, Q4/1).
- `./gradlew -q :frontend:ir:test :frontend:own:test :frontend:emit:test`:
  PASS on the final implementation, 730 tests, zero failures/errors/skips
  (IR 168, ownership 435, emitter 123, emitter gate-tagged 4).
- Required root command after the handoff STATUS edit:
  `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`:
  PASS, exit 0, wall 278.326 s. No native-trace stop.

The implementation commit's normal T0 hook follows these runs. No lane-T
record is claimed by the module acceptance or this root prewarm command.

## Golden diff read before the implementation commit

The first implementation hook stopped at the expected golden differences,
not an outside-task failure or a time limit. Its table is
`m6-t1e-t0-initial.txt`: W22.1 s, C/f23.0/240 CPU s, f1.66, Q4/1.
All 1,910 IR documents were identical. Exactly 45 manifests and 135 Lean
modules differed (Funs, Bridge, Main for each package); no Types or Consts
changed. The artifact update was limited to the 26 source paths named by
those differences, through `fixtures golden --update`, as the task requires
in the same commit that moves the models. No fixture source was edited.

`m6-t1e-manifest-changes.json` holds every changed method/compiler record,
before and after: 107, all REJECTED to ACCEPTED. Their old reasons are only
NULL_ELEMENTS at the now-permitted tests/checks, or UNKNOWN_EXTERNAL through
one of those methods. Every manifest's new reads/writes, return, assumptions,
callees, externals and hazards was read (62 distinct records after compiler
duplicates). No already accepted manifest or still rejected manifest moved,
confirming the universal-write census's prediction on this record.

Every Lean diff was read structurally: an existing function body and existing
Bridge/registry entry is unchanged; deleted function text consists only of
the newly accepted methods' refusal comments. The 35 distinct added function
hunks (1,217 lines after removing only compiler/line-comment duplicates)
were read in full, including null branches, explicit snapshot checks,
allocation-root placeholders, loops and the newly admitted caller closure.
The null reference still throws at its explicit check. Bridge/Main add just
the newly accepted entries. This is the implementation's artifact diff;
the test writer still derives the headers independently, and evidence
artifacts and the reviewer sets remain part of the later steps.

After the STATUS line recorded the measured golden census, the required
root Gradle command passed again, exit 0, wall 277.624 s; no native-trace stop.
The ordinary hook is retried with the reviewed golden artifacts staged.


## Step-1 handoff committed

Implementation commit: `99ca91d3`. Its unchanged ordinary T0 hook passed,
exit 0, with every row ok: W60.0 s, C155.6/f1.69 = 91.6 judged CPU s of
240, Q4/1, limit 180 s; wall just over the budget, CPU within its share.
Table: `m6-t1e-t0-pass.txt`. The hook compared all 1,910 IR documents,
1,910 manifests and 9,870 Lean modules equal, then its affected smoke run
passed 4,423 methods in 54 units, 199,481 rows, zero mismatches, timeouts,
crashes, stopped batches or unmodeled methods (4,221 methods memoized).
No hook was bypassed; no limit or count changed.

STATUS's ready-for-test-writer line is the handoff. This is not a Done line:
the independent header re-derivation, reviewer-set owner step, round 1,
planting, Lane T gate and affected deep remain. The branch still merges
after its prerequisite consumer and then merges main as instructed.
