# M6-T1a text on lane S — 2026-10-13

Base: `3e9043ca`, after the architect's second redesign `2237e9ec` (decision
"M6-T1a-r2") and reviewer step 0 round 3, no finding. The user authorized the
text only, on lane S: no product code, fixture, golden or promise change; no gate
here and no merge of main's later C1 changes. The lane-T continuation owns the
gate, Done line and text review request on `main...M6-T1a`.

The text is `docs/ir-spec.md` 1, 2.6, 4, L29, 6a and V-FLAG-1, and
`docs/ownership.md` 2 to 7, 8's unchanged assumption vocabulary, 9, 10 and examples
6 to 8. KN1's member/value/model tables, KN2's guards and descriptor-decided
placement, KN3's direction, KN4's binding/groups/refinement/allocation/write and
slot boundary, KN5 and E1 to E3 are there. The new exact intrinsic row is described
as a JVM effect, and every flag/table/boundary row has its JVM meaning. No new
node, parameter kind, schema member, reason code, assumption word or comparison
rule is introduced. Naming's existing Option types remain; E1 to E3 are specified
in ownership 9 as the task requests.

## The five round-3 inputs

- **R3-N1, for the architect (open coverage question).** A constructor with an
  unsigned or Kotlin value-class parameter, boxed or not, can append
  `DefaultConstructorMarker`; KN1 has no value for it and KN2's arity refuses the
  **whole** fact. `KU(val u: UInt, val b: IntArray?)` has three descriptor
  parameters versus two metadata values: `b` loses its nullable flag too. The
  approved design gives that outcome, not a mapping or exception. The text names
  it in ir-spec 6a's hidden-marker paragraph and the N8 coverage list. The data
  class's ordinary `copy` keeps its own flags. Whether to cover the constructor
  and its neighboring nullable slot is still for the architect: the separate
  marker-parameter form does not change KN2's count, and this text invents no
  marker removal or extra list entry. Existing type/null argument refusals stay
  until a separately approved change. This does not block writing this design's
  text.
- **R3-N2.** KN1's model test includes `KmClass` and `KmPackage`, not just the
  seven value/member classes. Their declaration lists are walked; class-level
  `contextReceiverTypes`, `inlineClassUnderlyingType` and `supertypes` provide no
  extra member-list value. Older class context receivers are hidden constructor
  parameters (arity refuses) and fields the members read. The pinned compiler
  does not write the old form; no new refusal or order is guessed.
- **R3-N3.** A classifier `TypeParameter` bounded by UInt can erase to `I` and
  still has no unsigned flag. This coverage limit is explicit alongside
  nullable-bounded type parameters in ir-spec 6a.
- **R3-N4.** Ownership 4/5.0 reads the value's pre-store binding before
  `write(q)`. `storeBack` reports `ALIAS_STORE` from that binding; the write still
  stales later uses. It does not classify its own operand from the post-write
  state.
- **R3-N5.** A slot survives a join only when **both** states hold it, with joined
  binding, even when its group has no locals. `nullStoreJoin` therefore cannot
  preserve the unwritten arm's refined hold after a conditional null store.

## API and specification readings

The retained architect notes `m6-t1a-r1.md` and `m6-t1a-r2.md`, their library model
and seven signature outputs, and the review's recorded facts were read. A fresh,
seconds-long inspection of the pinned jar used `javap` on `KmClass`/`KmPackage`
and the architect's `SelfModel.java` with only those two class names substituted,
under `build/m6-t1a-text/SelfContainers.java`:

```sh
java -cp build/rv6t1a/lib/kotlin-metadata-jvm-2.4.20.jar:frontend/cli/build/install/achates/lib/kotlin-stdlib-2.4.20.jar build/m6-t1a-text/SelfContainers.java
```

It reads each class's own `kotlin.Metadata` with `readStrict`. The model has
metadata version 2.4.0; `KmClass.inlineClassUnderlyingType` is optional, whereas
`supertypes` and `contextReceiverTypes` are lists; both containers have function,
property and type-alias lists, and only `KmClass` has constructors. Type-alias
declarations provide no new JVM argument: KN1 already uses expanded value types.
The public [strict-read API reference](https://kotlinlang.org/api/kotlinx-metadata-jvm/kotlin-metadata-jvm/kotlin.metadata.jvm/-kotlin-class-metadata/-companion/read-strict.html)
confirms unsupported/corrupt metadata is refused; the pin and its retained probes
supply the exact version bounds, not the live website's version.

[JVMS 6.5 `putfield`](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.putfield)
and [`aastore`](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.aastore)
were inspected: storing a null reference replaces the slot just as storing a
non-null reference does. Thus a null store must end paths/holds and enter W.
[`ifnull`](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.ifnull)
reads the reference itself, which justifies snapshot tests rather than reading
contents through a path. Chapter 4's online descriptor page could not be fetched;
its descriptor forms were read from the approved tables and retained pinned
`javap`/fact outputs, not reconstructed from an unavailable page.

The intrinsics catalog was read at `M6-T5` head `c4f6270d`, without merging it.
`javap -c -p` on this worktree's pinned stdlib independently confirms
`checkNotNull(Object,String)V`: a non-null argument returns; null calls
`throwJavaNpe(String)V`, which throws `java.lang.NullPointerException`. The design's
N7 condition is satisfied, so L29 now names this one exact overload with its
literal-message text entry and platform-origin guard. All other catalog rows
retain their existing ordinary-call treatment. The catalog's historical promise
example correction stays with the architect/person; this text does not touch it.

## Written fixtures and the implementation handoff

Ownership 6.2 maps the written files/parts to the rules, including the existing
12 candidate files, the seven review sets and callers, nullable declaration
controls, and these branch snapshots (read via `git show`, never another
worktree): `M6-F1@1fa17634`, `M6-F2@03ab940f`, `M6-F4@3d975ba3`,
`M6-F5@934da4d0`. The source/header inventory was generated under `build/` and
read against the source constructs; it sets no verdict. Unwritten nullable files
and the M6-F5 value-format class-name fixture are explicitly not claimed as
written. The latter now has ownership 3's existing `UNSUPPORTED_TYPE` code and
ASCII name guard as its rule text. The U+0085 detail spelling is ownership 7's
U+FFFD rule, also with no new code.

**M6-T1e owns the checker change for existing NULL_ELEMENTS rows**, with its
separate test-writer and reviewer steps before round 1. The design's 99/93 rows
and 23 callers remain candidates; its write-only census remains a prediction,
not newly measured golden output. Examples 6 to 8 have the revised rule reading;
no fixture verdict or golden is edited to follow them.

## Lane-S validation at checkpoint `4e3224c1`

The text task has no separate acceptance executable. Its examples are checked by
the ordinary T0/hook. Validation results and the lane-S handoff are recorded here
before the handoff commit. No tier-1/2 record is made on this lane.

**Stopped at the outside-task failure, per AGENTS/CLAUDE.**

- First foreground `make t0`: exit 2, W54.4/180 s, judged CPU71.3/120 s,
  Q2/1, f1.00. `InvalidDocumentsTest` found that replacing V-FLAG-1's concrete
  violation patch with prose removed its generated example from the inventory.
  Restored `add: set /methods/0/params/0/unsigned true`; that example's compiler
  is javac, so it remains invalid under the new rule. No invalid file, test,
  fixture or golden was changed or comparison loosened.
- Corrected foreground `make t0`: exit 2, W39.7/180 s, judged CPU56.0/120 s,
  Q2/1, f1.00. The inventory test passes. The single IR failure is the unchanged
  `DepthTest.theDeepestValidDocumentIsJudgedOnA256KiBStack`, a
  `java.lang.StackOverflowError` through `IrValidator.LiftedCheck.expr/operand`
  and nested switch statements. Its test builds the document by hand and reads
  no spec table. This task changed neither source nor test and is explicitly
  text-only; the failure is outside the task, not a budget/limit failure.
- Both runs' `lake build AchatesExec` passed. Logs are retained as
  [first T0](m6-t1a-text-t0.log) and
  [corrected T0](m6-t1a-text-t0-corrected.log). No load wait, gate, deep, review
  set as a record, main merge or hook bypass occurred.
- `git diff --check` passes. All 36 IR-spec JSON blocks and three ownership JSON
  blocks retain their exact pre-text bytes. This is a checkpoint, not a
  completed acceptance or review request. The normal commit hook still must
  pass T0 to save it.

The remaining text consistency read includes 10c's V-CLS-1 row: it still says
flags are false, while the amended V-FLAG-1 and 6a give their M6 restrictions.
That wording needs to refer to V-FLAG-1 instead, with its concrete violation
patches unchanged, before the final lane-S handoff. Revisit the outside DepthTest
failure first as instructed; this checkpoint does not weaken or repair it.

## Lane-S continuation after C1-host-depth — 2026-10-13

The operator's continuation starts at `4e3224c1` on the interim four-CPU lane:
`--cpus=4 --cpuset-cpus=16-19`. This container reads `cpu.max` as
`400000 100000` and `cpuset.cpus.effective` as `16-19`. Triage's
`C1-host-depth@a4441611` classifies the unchanged depth test as sensitive to the
JVM's compilation state, not a validator stack-depth regression. Its fixed
256 KiB stack has no measured margin against a mid-warm-up compile state.
`frontend/ir` remains trusted and frozen until C1's step 3; this text task does
not change the test, the stack size or JVM flags. The operator permits one T0
retry if that test alone fails on this lane; both results must then be recorded.
The continuation explicitly requires no gate here and no host-load wait.

**The validator-table consistency read is complete.** Read sections 10 through
10d against sections 1, 2.6 and 6a. The only stale requirement was 10c's V-CLS-1:
it now requires boolean `final`, `nullable` and `unsigned`, with the flags obeying
V-FLAG-1. The V-CLS-1 violation column retains its exact checkpoint bytes, and
the concrete V-FLAG-1 violations in sections 10 and 10c still use javac examples.
They remain violations of the approved whole-document compiler condition.
No other validator-table requirement or patch changes in this continuation.

The 36 IR-spec and three ownership JSON blocks retain their exact pre-text
(`3e9043ca`) bytes. R3-N1 remains the architect's open coverage question, as
recorded above and in ir-spec 6a: this continuation supplies no marker mapping,
arity exception or new rule. Lane T still owns the gate, Done line and text
review request.

**Lane-S validation and handoff:**

- One foreground `make t0`: **PASS, exit 0**, W74.5/180 s, C/f218.4/240
  CPU s, Q4/1, f1.00. Every check row is ok. The wall time is above 60 s,
  but the judged CPU is within the four-core share; no limit ends a step.
  Fresh unchanged IR reports: 164 tests, zero failures/errors/skips, including
  DepthTest's 22 tests. `lake build AchatesExec` passes.
- The authorized single retry for a depth-test-only failure is not needed:
  the first run passes. Full stdout and timing table:
  [four-CPU T0](m6-t1a-text-t0-lane-s4.log). The earlier two-CPU runs remain
  recorded in the checkpoint section and their retained logs above.
- `git diff --check` passes. No product source, fixture, golden, promise,
  test stack/flags, budget or governance file changes in this continuation.
- `STATUS.md` records **M6-T1a · ready for its gate on lane T** under Tasks
  in progress. The ordinary commit hook must pass T0 again to save the
  handoff. No gate, load wait or main merge ran here, and no Done line or
  text review request is made before the lane-T gate.

## Text round-1 repair scope (2026-10-13)

M5-T11 runs separately; its text notes are not in this diff. M5-T11 has no
branch. The person's repair brief requires this scope note, for the architect
to confirm before merge, rather than writing M5-T11's notes here. The repaired
source/pin inventory, all five wording notes and validation are recorded in
[m6-t1a-text-round2.md](m6-t1a-text-round2.md). The original inventory description
above is the historical first-text checkpoint, superseded by ownership 6.2's
per-part repair.
