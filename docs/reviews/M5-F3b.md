status: approved

# F2 catches in M5-T6a's run (the reviewer's reading, M5-T6a step 6)

**Tree** `M5-T6a` at `b43e30e6` (branch point `857c08a7`). **Rows read:** `docs/runs/M5-mutation.md` and `docs/runs/M5-mutation.json`,
the join of step 4 ("242 of 242 entries come from the memo"), read row by row, not from the record's summary. Spec: `plan/M5-tasks.md`,
M5-T6a step 6 and "Amended at M5-F3b-guards"; decision "M5-F3b-guards" (F2: `caught`, detection `error`, stopped by another component's
check); the two entries in `mutation/catalog.toml`; `docs/ownership.md` `statics`. The status line of this file stays.

**Plainly: no finding.** Both catches whose detail is an `internal-error` line are F2 as the decision means it. Each stopping condition
is the effect of its entry's bug, and each patch changes exactly the documents that hold the bug's site. Step 3 refreshed no patch. No
patch goes to the builder, and the join does not need to run again.

**The property.** A catch whose detail is an `internal-error` line counts only when two things hold. The line's frame is another
component's. The stopping check's condition follows from the entry's bug, not from what the patch adds.

**Nothing moved since round 1 read these.** `git diff 6c082c9a HEAD` over `mutation/patches`, `mutation/catalog.toml`, `frontend/own` and
`frontend/emit` is empty. Since the branch point, nothing under `mutation/`, `frontend/` or `tests/` has changed. Triage's gate on
`a175485b` (all 106 rows ok) runs `review/M5-F3b`, whose `plant.tsv` pins both plants (rows 401 to 416).

## What the rows hold

- 242 rows. 25 catches have detection `error`: the 6 `runtime` proof builds, and 19 others.
- **Exactly two details are `internal-error` lines.** `grep internal` finds them alone in both files (`.md` lines 263 and 266, `.json`
  lines 227 and 230):
  - `own-statics-pass-writer-allowed`: `evidence:all`, changed 3, `OwnStaticTablePassed.java:1: internal-error: … at
    achates.emit.Flow.refuseFrozenWrite: internal: the checker accepted a write to a static constant`.
  - `own-statics-read-anchored-as-allocation`: `evidence:all`, changed 39, `OwnClinitTable.java:1: internal-error: … at
    achates.emit.Heap.<init>: internal: ownership.OwnClinitTable#fib(I)I reaches A(0), whose allocation the resolution does not show`.
- The other 17 error catches:
  - 13 are reason-coded `ir-extract-failed` lines. Twelve are validator rules: V-IDX-1 ×2, V-CST-4 ×2, V-JDK-1, V-JDK-2 ×2, V-CALL-2,
    V-SWITCH-1, V-NN-1 and V-DIV-1 ×2. One is CF2 (`lift-cf2-name-only`).
  - 4 are `emit` rows of `diff:smoke` whose detail is a method id: the diff's own error count, with no part line.

**Note N1 (triage's reading): confirmed, with one precision.**
- Triage's sentence holds on the rows. Neither `internal-error` detail has a frame in its own entry's component: both entries are `own`,
  and both frames are `achates.emit`.
- The report has 0 harness errors. `suiteProblem` (`RunCatalog.java:1286`) reads every `internal-error` line of a suite's output, not
  only the first. So no suite printed an F3 or F4 line.
- But N1 was about a different line form. The lifter and the structurer wrap their own exceptions as `internal error: …` inside an
  `ir-extract-failed` line: F1 by form, which R2 does not classify. No row has that form either:
  - none of the 13 `ir-extract-failed` details carries it;
  - no `structure` row is an error catch (all 6 are `diff:smoke`, oracle).
- Limit: a row quotes only the first part line of its catching suite, so a wrapper line after the first would appear in no row. Such a
  line could not change a verdict, because each of these catches stands on its first line.

## The two F2 catches, each against its entry

**`own-statics-pass-writer-allowed`** (planted `own`, stopped by `emit`).
- The bug: at a call, a summary write to an actual argument rooted at S(F) is not reported.
- The condition (`Flow.java:373-387`):
  - `callDefs` throws when a resolved call's `callWrites` reaches an argument whose access is `Via` a frozen root.
  - That is a summary write to an argument rooted at S(F) that the checker accepted: the bug's effect itself, with nothing added by the
    patch.
- Its reach: changed 3, the javac, ecj and kotlinc parts of `OwnStaticTablePassed` (`passWrite`, `passRowWrite`).
  - These are the only goldens in which the checker reports STATIC_ARRAY_WRITE at a call.
  - Every other STATIC_ARRAY_WRITE in the manifests carries the bytecode offset (`at`) of a method the lifter refused by L38, so it never
    reaches the checker.
  - `OwnStaticTablePassed` is the fixture that the entry's `caught_by` names, and it is the first line.

**`own-statics-read-anchored-as-allocation`** (planted `own`, stopped by `emit`).
- The bug: a `load static` of an array binds a fresh allocation root `A(s)` in place of `Ref(S(F))`.
- The condition (`Heap.java:103-151`):
  - A root takes its type from a parameter or from an allocation statement (`new`, `newarray`, `multianewarray`, a call).
  - A root needed at a read, store, call or return that has no such statement throws.
  - A fresh `A(s)` at a `load static` never has such a statement, whatever its index. So every accepted method that uses the loaded array
    stops here: the bug's effect.
- Its reach: changed 39. These are exactly the 39 IR goldens that `load` a static place of array type:
  - 14 javac, 14 ecj and 11 kotlinc;
  - `OwnClinitTable`, `OwnStaticArrayRead`, `OwnStaticTablePassed`, `OwnStaticTableReturned` and the `Static*` spec fixtures;
  - no document without the bug's site moved.
- The first line is `OwnClinitTable#fib`: `t1 := load static T`, then an index check and an element read reach `A(0)`.

## Patches refreshed in step 3

None. The report has 0 stale, 0 does not compile and 0 harness error rows, and `mutation/patches` is unchanged since the branch point.

## The three non-catches that no note names (C1 step 4, the test writer's)

- **`own-statics-pass-to-static-reader-allowed`** (not applicable, changed 0): **a gap of the fixtures; the patch is right.**
  - No golden has the bug's site. All 15 calls from a static-array reader to a lifted callee are in `OwnStaticTablePassed` (three
    compilers).
  - The only such callee that reads a static is `scaled`, and it reads the scalar `K`. The callee in `caught_by` that reads a table
    through `getstatic` is not in the fixture.
  - On the probe, `BOwn#passR` goes REJECT ALIAS_ARGS → ACCEPT (`plant.tsv` row 397).
- **`own-extracted-constants-word-not-listed`** (survived, changed 45): **not a wrong patch, and the fixtures hold the case.**
  - 45 is the number of manifest goldens that list `extracted_constants`. Each loses the word.
  - No suite of the run reads `assumes`: evidence compares verdicts and reasons (`docs/fixture-format.md` 12.1), and a changed golden is
    not a catch. `caught_by`'s "if compared" foresaw this.
- **`own-jdk-externals-list-direct-only`** (survived, changed 26): **not a wrong patch, the same kind.**
  - 26 is the number of manifest goldens in which a method's `externals` holds an id that its own IR body does not call: a closure or E1
    row in `JdkArraysCopyOf`, `JdkArraycopyRows`, `OwnExternalArraycopyAlias`, `JdkLongNlz`/`Ntz`, `JdkLookalike`,
    `KtIntrinsicsCheckNotNull`, M5-T2c's `Jdk*` and M2-T1a's `Calls2`.
  - No suite of the run reads `externals` (`plant.tsv` rows 377 to 379).

## How this was read

- No probe and no file other than this one. The counts above (3, 39, 45, 26, 15) come from read-only scripts over
  `tests/fixtures/expected/{ir,manifest}` and the report's `.json`, kept in memory only.
- No set: the step asks for none.
- No gate: triage's gate on `a175485b` is recorded, exit 0.

# Review: M5-F3b, round 2 — the three patches of F1 to F3, fixed (the reviewer step)

**Branch** `M5-F3b` at `f152a852` (main `8cfa31d4`; round 1 `5763adc8`). Under review: the three patches that round 1 rejected,
`mutation/patches/{lift-const-d4-all-fields-not-fixed, lift-jdk-arraycopy-merge-typed-linked, emit-jdk-copyof-writes-back-source}.patch`,
each against its unchanged entry in `mutation/catalog.toml`. Spec: `plan/M5-tasks.md`, M5-F3b, step 3 of "Amended at M5-F3b-guards" as
"Amended at M5-F3b-order" reads it; decision "M3-mutkinds" (items 1, 4, 5); `docs/ir-spec.md` 2.7 and L38.5 (D4), 7.2 E2 item 3;
`docs/naming.md` (copyOf emission); `docs/ownership.md` 5.2. The builder's request is kept below the verdict ("The round-2 request").

**Plainly, for M5-T6a: all 65 patches are approved.** The three fixes plant their entries' bugs and nothing more. `review/M5-F3b` passes
with its round-1 table unchanged, `--deep` included, and the three are now pinned, so `review/M3-T18` passes too (103 patches, 0 failures).

**The property.** Each patch plants its entry's bug, in its entry's component, and changes nothing else (round 1, "The property").
For these three: F1, extraction reads only the requested fields of D, and walks them together, so sharing with an unrequested field is
the only sharing it misses. F2, an operand typed `java/lang/Object` takes the other operand's type. F3, the source is written back with
the copy's value, whether the copy's result is used or dropped.

**Nothing else moved since `5763adc8`.** `git diff --stat 5763adc8 f152a852`: the three patches, `STATUS.md`, `docs/notes/m5-f3b-patches.md`,
`docs/runs/M5.md` and this file (the builder's request added above round 1, nothing of round 1 changed). No product source, catalog
entry, fixture, reviewer file or other patch. No source under `frontend/*/src/main` is newer than the install's jars that the set runs.

## The three, read again

**F1 `lift-const-d4-all-fields-not-fixed`: fixed.** Two files now (`Lifter.java` 6+/3-, `ExtractedConstants.java` 12+/1-).
- `Lifter.candidates` leaves `Scanned.reasons` empty during discovery and computes the same `Refusal.reasons(…, BLOCKS, world)` in the
  second loop, after the run is fixed. Between the two it hands every method of the run to `world.constants.requested`.
  - Discovery never read the reasons: the closure follows `scanned.sites()` only, and `Scanned.reasons` is read only at the second
    loop's head (`Lifter.java:288`). So the run is the same, and each method's reasons are the same.
  - What can differ: the reader id that `ConstantExtraction.read` puts in a failure's message, and which failure comes first on a
    document that fails anyway (a discovery failure of a later method now precedes an earlier method's extraction failure). Neither is
    a verdict.
- `ExtractedConstants.requested` collects the owner, name and descriptor of every `getstatic` in those methods: entries and closure
  callees alike, refused or not. A D's batch keys are its grammar fields that the run reads. Then one `ConstantExtraction.read` and one
  walk over those keys, as before.
  - The field being asked about is always among its D's keys, since its method is in the run. The `World`, and with it the requested map,
    is made per lift (`Lifter.java:160`, `:198`), so nothing leaks from one run into another.
- Probes (the set, unchanged rows): `BAliasOne#aAt` extracted (B declared, unread); `BAlias` (`aAt`, `bAt`) and `BRowField` (`gAt`, `rAt`)
  stay `CLINIT_SIDE_EFFECT`.
- Scratch probe, closure on (Plant6's lift with `closure = true`, control and this variant):
  - `XEntry#run` reads `XShare.A` and calls `XOther#bAt`, which reads `XShare.B = A`. Both methods stay `CLINIT_SIDE_EFFECT`: a field that
    only a closure callee in another class reads counts as requested.
  - `XEntry#aOnly` alone is extracted (`A = {5, 5}`).
  - `lift-const-walk-sharing-within-field-only` extracts both fields, as a sanity check of the probe.
- `StaticTableSharedRow`: the builder's check changes 0 parts. Every suite lifts `aAt` and `bAt` in one document (`fixtures dump` all of a
  fixture's methods; evidence the judged methods with their closure, `GoldenIr.java:379`), so both are requested and stay refused, as the
  entry's bug gives (N8).

**F2 `lift-jdk-arraycopy-merge-typed-linked`: fixed.** `sm`/`dm` are now `equals(Type.getObjectType("java/lang/Object"))`. The rest is
round 1's: `type = sn || sm ? dst : src`, and `sm || dm` join the null cases in the equality escape.
- What the patch now links: `Object` with `[I` as `[I`, either way round. Not linked: `Object` with `Object`, `null` or a class
  (`type` is not one of the six), and `BBox` (the `jdk-box` rows unchanged: `UNKNOWN_EXTERNAL`).
- `mergeSrc` (`[I` ⊔ `[J` = `Object` by `TypeAnalysis.mergeTypes`) moves as the entry says.
- A merge of two reference-array types gives an array type (`[[I` ⊔ `[[J` = `[Ljava/lang/Object;`). That is a declared `Object[]`'s type
  too, so no test of the analysis type can single it out; E2 item 3 counts it among "nested arrays and object arrays", which is not
  this entry's bug. The entry reads as round 1's fix took it: an operand typed `java/lang/Object`, which is what a merge of two
  primitive arrays gives.

**F3 `emit-jdk-copyof-writes-back-source`: fixed.** When the call has no target, a resolved reference result is bound to `scope.fresh("wb")`,
then written back to the source; with a target, the binder is the target's name, as before.
- The admitted rows that return a reference are the six `Arrays.copyOf` rows (`JdkModels`), so nothing else reaches the branch.
- An unresolved statement keeps `_` and writes nothing back, as the `writes` branch does.
- Probes: `BEmit.discard` and `growThenRead` differ in `Funs.lean` (the table's rows unchanged); `--deep`:
  `emit-jdk-copyof-writes-back-source emit: builds`, `emit-two: builds` (`expected/lean.txt` unchanged).

## Runs (foreground, one at a time, this tree plus the pins)

| Set | Result | W | CPU | Load (1 min) |
|---|---|---:|---:|---|
| `review/M5-F3b --deep` (before the pins: its run reads no pin) | `plant6: 66 variants, 0 failure(s)`; `probes6: 417 lines, 0 difference(s)`; Lean table ok; **all ok** | 58.9 s | 64.6 s (50.5 user + 14.1 sys) | 8.6 → 11.3 |
| `review/M3-T18` (gate part, after the pins) | `patches: 103 java-patch entries, 103 patches parsed, 0 failure(s)`; **all ok** | 0.36 s | 0.34 s | 4.0 |

No `make gate`: the operator's merge gate follows at once (the request). `make t0` runs in the commit hook.

## Notes (no finding)

- **N8, for M5-T6a and C1: two more expected survivors on today's fixtures.** The builder's check changes 0 active parts for both lift
  patches, so M5-T6a will print `survived` for them. Each bug is shown by the probes, not by a fixture.
  - `lift-const-d4-all-fields-not-fixed`: its `caught_by` names "an ACCEPT of `aAt` … when only field A is read", but
    `StaticTableSharedRow` reads A and B in one run in every suite. A fixture that would catch it: one reader of A, with `B = A` declared
    and read by no method of the fixture (the set's `BAliasOne`).
  - `lift-jdk-arraycopy-merge-typed-linked`: `JdkArraycopyMixed` has no operand typed `java/lang/Object`. A fixture that would catch it:
    an `arraycopy` whose operand is an `Object` parameter or a merge of `int[]` and `long[]` (the set's `objSrc`, `objDst`, `mergeSrc`).
    The lifter's own validation (V-JDK-1) would then end the document: an F1 error catch, like the five lift-jdk entries of N2.
  - Both are for a test writer, M5-T6a's step 6 if it adds fixtures.

## Fixtures filed

No new fixture. The round-1 rows held: the fixed patches give `expected/plant.tsv` and `expected/lean.txt` as they were pinned.
- `tests/fixtures/review/M5-F3b/expected/changed-lines.sha256`: the three patches pinned (65 of 65). `expected/patches.tsv`: their four
  file rows. The header comments of both, and of `plant.tsv` and `lean.txt`, say round 2.
- `tests/fixtures/review/M5-F3b/README.md`, "Round 2"; `tests/fixtures/review/M3-T18/README.md`, "Since M5-F3b": round 2 pinned the three.
- Scratch (not filed, nothing to keep caught: the patch's lines are pinned): `build/review-probes/m5f3b-r2/` (the closure probe).

## The round-2 request (builder, 2026-10-10)

Diff range: `main...M5-F3b` (repair base `5763adc8`, main `8cfa31d4`).
Implements PLAN §9.5 and §10.3; `plan/M5-tasks.md`, M5-F3b's reviewer
step under "Amended at M5-F3b-guards" and "Amended at M5-F3b-order";
`docs/ir-spec.md` 2.7/D4 and L38.5, 7.2/E2 item 3; `docs/naming.md`
copyOf emission and `docs/ownership.md` 5.2. The person's scoped brief
assigns the set runs and re-pinning to reviewer round 2 and the gate to
the operator; no gate or mutant suite is run for this request.

Only the three patch files in F1–F3 below are repaired:

- F1: collect the run's GETSTATIC reads before extraction, then extract
  and walk one batch per D containing all requested fields together.
  The patched `Lifter.candidates` discovers the same entry/closure run
  before its unchanged refusal scan asks for constants. The other sharing
  and D1–D4 checks are kept.
- F2: match only `java/lang/Object` for either merged/object operand.
- F3: use a fresh `wb` name for a dropped, resolved reference result,
  then write that result to the source as the entry's bug requires.

The catalog, reviewer sets/pins and other 62 patches are unchanged.
R1/R2 and both real F2 rows retain round 1's approval. Please re-read and
pin these three patches, then run the existing sets, including the dropped
copyOf Lean build check. Round 1's rejected verdict and findings follow
unchanged as the historical record.

Focused acceptance: one foreground blocking command with
`JAVA_TOOL_OPTIONS=-Xmx1g`, `--check-patches --only` these three IDs,
**exit 0**, W **115.913 s**, user **249.747 s**, system **23.453 s**:

| Patch | Check result |
|---|---|
| `lift-const-d4-all-fields-not-fixed` | applies, compiles, changed 0 (40 s) |
| `lift-jdk-arraycopy-merge-typed-linked` | applies, compiles, changed 0 (24 s) |
| `emit-jdk-copyof-writes-back-source` | applies, compiles, changed 13 (44 s) |

Zero changes in the first two rows mean no active fixture part changes;
waiting fixtures were excluded. F1 no longer produces round 1's spurious
fixture changes. This check does not run the reviewer's probes or Lean
build check; those remain round 2's acceptance. Full output:
`docs/runs/M5.md`, "M5-F3b — round-2 repair of F1–F3".


# Review: M5-F3b — the mutant catalog's constants, class-file, JDK, emitter and `statics` entries (the reviewer step, round 1)

**Branch** `M5-F3b` at `dbbd569b` (main `8cfa31d4`; product changes through `658576bb`). Under review: the 65 patches
`mutation/patches/<id>.patch` of M5-F3b, each against its unchanged entry in `mutation/catalog.toml` (`bug`, `spec`, `component`,
`caught_by`); R1 (`frontend/cli`: `GoldenIr`, `DiffUnits`, `PipelineFailures`, `GoldenIrTest`) and R2 (`mutation/RunCatalog.java`)
against decision "M5-F3b-guards", items 1, 4 and 5; the two F2 rows of the builder's patch check. Spec: `plan/M5-tasks.md`, M5-F3a and
M5-F3b (the reviewer step; "Amended at M5-F3b-guards", step 3, as "Amended at M5-F3b-order" reads it); decisions "M3-mutkinds" (items 1,
4, 5), "M5-F3b-guards" and "M5-F3b-order"; `docs/ir-spec.md` 2.7, L38.1 to L38.5, CF1 to CF4, 7.2 (E1, E2); `docs/ownership.md` 5.2 and
section 6 `statics`; `docs/naming.md` (JDK models, extracted constants). The 26 `jdk` entries are `replace-def`s in the catalog itself,
not patches: not read here. The builder's request, as it was, is kept below the verdict ("The request").

**Plainly, for M5-T6a: three of the 65 patches are wrong for their entries; the other 62 are right.**
- **F1 `lift-const-d4-all-fields-not-fixed`** walks each requested field alone, so it also misses sharing between two *requested*
  fields. On today's fixtures it changes a verdict: `StaticTableSharedRow` reads both `A` and `B`, so the entry's bug keeps `aAt` and `bAt`
  refused in a whole-fixture run, and the patch accepts both. M5-T6a would count a kill that the bug does not make.
- **F2 `lift-jdk-arraycopy-merge-typed-linked`** links an operand of any object class, not only one typed `java/lang/Object` (or a merge of
  arrays). No fixture holds such an operand today (the builder's check: changed 0), so M5-T6a's verdict would not move, but the patch is
  not its entry's bug.
- **F3 `emit-jdk-copyof-writes-back-source`** writes back the hole `_` when the copy's value is dropped (`let «#P0» := _`): Lean refuses it
  ("don't know how to synthesize placeholder"). No fixture drops a `copyOf` today, so M5-T6a's verdict would not move.

Each is a one-place fix (below). R1 and R2 hold against items 1, 4 and 5. Both F2 rows are what the decision calls F2: the frame is the
emitter's, the patch is its entry's bug and nothing else, and the emitter's condition is the bug's effect.

**The property.** Each patch plants its entry's bug, in its entry's component, and changes nothing else. D1: the declaring class itself,
the field by name and descriptor, no nestmate, no superclass search. D2: a class, extending `Object`, with no superinterface and no
writer of F (whatever owner it names, reachable or not). D3: forward branches only, no call, no handler, every method named `<clinit>`,
the multianewarray count with products, a sum of at most 1024, no `aconst_null`. D4: version 50 refused, D alone defined, a fresh loader
and thread, every field of D read. The value walk: one identity map for the batch, sharing refused at every field that reaches it, a null
value or row refused. CF1 to CF4. The JDK link (E1's rows, E2 items 1 to 3, the checks before the call). The emitter's JDK calls and
constants. The checker's `statics` and JDK summaries. R1 and R2 (decision "M5-F3b-guards"): no F3 or F4 is a catch, no exception is a
pass, and a control with an `internal-error` part stops the run.

## Findings

Each is a row of `tests/fixtures/review/M5-F3b/expected/plant.tsv` (or `expected/lean.txt`) pinned as the entry reads, so the set fails on
the branch's patch. Each patch also stays unpinned, so `review/M3-T18` fails on it ("no pin") until a builder fixes it and the reviewer
re-reads it.

**F1. `lift-const-d4-all-fields-not-fixed` walks each requested field alone.** The entry's bug: "The extraction reads only the fields that
the lifted methods ask for, not every static final field that D declares …: the sharing between fields is looked for among the requested
fields alone." The patch (`ExtractedConstants.reasons`) makes a batch of the one field that the current `getstatic` names, walks it alone,
and accumulates the results. So two requested fields that name one array are never walked together, and their sharing is missed too. That
is `lift-const-walk-sharing-within-field-only`'s bug, restricted to the requested fields.
- Probe (group `walk`): `BAlias` (`A`, `B = A`, readers `aAt` and `bAt`, both in the run) and `BRowField` (`G`'s row is the field `R`, both
  read). The entry: both stay `CLINIT_SIDE_EFFECT`, since both fields are requested. The patch extracts all four. `BAliasOne` (`B = A`,
  only `A` read) is extracted, as the entry says.
- On the fixtures: `StaticTableSharedRow` has `aAt` and `bAt`, and `fixtures dump`, evidence and diff lift a fixture's methods in one
  run. So the entry's bug leaves both refused (the fixture's header), while the patch accepts both. That is the patch's "changed 3".
- Fix: compute the requested set before the first batch of D is read: the fields that the run's lifted methods read through `getstatic`
  (as `lift-const-d2-writer-scan-reachable-only` hands the entries to `world.constants`). Then read and walk one batch of those fields, so
  sharing among them is still found. Expected after the fix: `BAliasOne#aAt` extracted, `BAlias` and `BRowField` unchanged.

**F2. `lift-jdk-arraycopy-merge-typed-linked` links an operand of any object class.** The entry's bug: "when the operand's analysis type is
`java/lang/Object` or a merge of two array types (no unique primitive array type), the lifter picks the type of the other operand and
links the call." The patch's test is `getSort() == Type.OBJECT`. That is every class type: `java/lang/Object`, which is what
`TypeAnalysis.mergeTypes` gives two different primitive array types, and also any other class.
- Probe (group `jdk-box`): `BJdk#boxSrc(BBox, int[])` calls `System.arraycopy(o, 0, b, 0, 1)` with a `BBox`. That is neither
  `java/lang/Object` nor a merge, so the entry leaves it as it is (`UNKNOWN_EXTERNAL`). The patch links it as `[I`, and the lifter's own
  validation then fails the document (`V-JDK-1 … arraycopy needs local operands of one primitive array type`).
- The case the entry names (`mergeSrc`, a merge of `[I` and `[J`) moves the same way under both readings.
- Fix: test for `java/lang/Object` (`src.equals(Type.getObjectType("java/lang/Object"))`, the same for `dst`).

**F3. `emit-jdk-copyof-writes-back-source` writes back `_` for a dropped result.** The entry's bug: "The emitter writes the result of
`Arrays.copyOf` back to the source path as well as binding it to the result: the source array becomes the copy." The patch's write-back
uses `binder`, which is `"_"` when the call has no target (`Arrays.copyOf(a, 3);` as a statement, `BEmit#discard`). The Lean is
`let «#P0» := _`, which does not elaborate: `lake env lean` fails with "don't know how to synthesize placeholder", so the whole part's
Lean fails to build. The entry's bug still makes the source the copy there.
- Probe (group `emit`): `hole … BEmit.discard` in `plant.tsv`; `--deep`: `emit-jdk-copyof-writes-back-source emit: builds` in `lean.txt`.
- Fix: bind the model's result to a fresh name when the target is null (as the `writes` branch does with `scope.fresh("wb")`), and write
  that back. `growThenRead`, the case with a target, is right as it is.

## What was checked

**Each patch by text, against the product source and its entry**, then **on probes through each planted variant**
(`review/M5-F3b`). `tools/Plant6.java` plants every patch in one JVM and runs the lift, write, check and emit of 28 probe groups, plus
the checker alone on a hand-written static document. `tools/probes6.py` reads the table, every variant row derived from the entry before
it was read off. Every one of the 65 variants changes something on the probes; for 62 of them, only what its bug reaches.

| Entry | The patch | On the probes |
|---|---|---|
| `lift-const-d1-nestmate-link` | `access(..) ‖ private && same nest host` (`nestHostClass`, or the class) | `BHost$Peer#read` linked; the host's own read as before |
| `lift-const-d1-owner-subclass-link` | `inherited(read)`: the superclass chain until a class declares the field, `read.owner` set to it | `BOwner#viaSub` reads `BBase.T`; `viaBase` as before (N4) |
| `lift-const-d1-descriptor-ignored` | the field by name only; `read.desc` set to the first such field's | `BTwoT#readLongs` read as the `[I` field: `laload on an array of type [I` (a `LiftFailure`), as `caught_by` allows (N4) |
| `lift-const-d2-superinterface-allowed` | the `interfaces.isEmpty()` clause dropped | `BImplJdk` (Serializable) extracted; `BImplOwn` still refused by D4's loader |
| `lift-const-d2-superclass-not-object-allowed` | the `superName` clause dropped | `BExtJdk` (`extends Number`) extracted; `BExtOwn` still refused by D4 (N2) |
| `lift-const-d2-interface-holder-allowed` | the `ACC_INTERFACE` clause dropped | `BIfaceTable.T` extracted |
| `lift-const-d2-writer-scan-named-owner-only` | `f.owner.equals(holder.name)` added | `BWr` (writer names `BWrSub`) extracted; `BWr2`, `BWr3` as before |
| `lift-const-d2-writer-scan-reachable-only` | entries to `world.constants`; methods no entry reaches by call edges skipped | `BWr2` (reset unreached) extracted; `BWr3` (reached) and `BWr` (reset an entry) as before |
| `lift-const-d3-backward-branch-allowed` | `t <= branch` → `t < 0` | `BLoop` extracted `{0,1,4,9}` |
| `lift-const-d3-invokestatic-allowed` | `INVOKESTATIC` of an owner `java/…` | `BCallJdk` extracted `{MIN_VALUE}`; `BCallOwn` (own class) as before (N2) |
| `lift-const-d3-handler-allowed` | both handler refusals off (`tryCatchBlocks`, `handlerPc`) | `BHandler` extracted |
| `lift-const-d3-second-clinit-unchecked` | only the first `<clinit>` inspected | `BTwoClinit` (version 49) extracted |
| `lift-const-d3-multianew-sum-of-counts` | `product = count`; the walk's bound check off (N4) | `BMulti` (25 × 40) passes D3; V-CST-4 stops the document (an `ir` check in the lifter's validation) |
| `lift-const-d3-bound-exclusive` | `> 0` → `>= 0` | `BExact` (1024) and `BMultiOk` (16 × 63) refused; `BUnder` as before |
| `lift-const-d3-bound-per-allocation` | `total` reset per allocation; the walk's bound check off (N4) | `BTwo600` (600 + 600) extracted |
| `lift-const-d3-aconst-null-allowed` | `ACONST_NULL` listed | `BNullConst`: `none` NULL_ELEMENTS, `ok` extracted |
| `lift-const-d4-version50-allowed` | the version-50 clause dropped | `BV50` extracted |
| `lift-const-d4-loader-defines-classpath` | `OnlyD` defines any class `world.classFile` finds | `BLinks` (verifier asks for two path classes) and `BRz` extracted |
| `lift-const-d4-loader-reused` | one static loader of every D so far; the action on the caller's thread (N5) | `BRz` (v49 merge of `BRa` and `BRb`, read first) extracted |
| `lift-const-d4-all-fields-not-fixed` | per-field batches | **F1** |
| `lift-const-walk-identity-unchecked` | `identities.get` → `null` | every shared table extracted, rows expanded (`BShareGrid` 3 arrays) |
| `lift-const-walk-sharing-within-field-only` | one walk per field when the batch has more than one | `BShareGrid` refused; `BAlias`, `BAliasOne`, `BRowField` extracted |
| `lift-const-walk-sharing-first-field-only` | an identity counts once claimed by an earlier field; inside one field by its own edges | `BAlias#aAt`, `BAliasOne#aAt`, `BRowField#gAt` extracted; `bAt`, `rAt` refused |
| `lift-const-null-value-unchecked` | a null array value walked as an empty one | `BNullTop#readN` extracted `{}`; `readK` as before |
| `lift-const-null-row-allowed` | a null row walked as a fresh empty row | `BNullRow` extracted with row 1 `{}` |
| `lift-cf1-compare-decoded-only` | the comparison off | unused and field-name overlong pass; the entry's own class then fails HotSpot's link (`ClassFormatError`) |
| `lift-cf1-unused-entries-skipped` | non-standard entries recorded; a stop only for this, super, interfaces and member names/descriptors (N7) | unused passes; a field name still stops (the patch's message) |
| `lift-cf2-off` | the throw off | a field twice passes, used or not |
| `lift-cf2-name-only` | members compared by name | `x:I`/`x:J` and `m(I)V`/`m(J)V` stop; so does every Java group (the asm classes have two `<clinit>`) |
| `lift-cf4-off` | the throw off | all four below-version attributes pass |
| `lift-cf4-nesthost-threshold-56` | 55 → 56 | `NestHost` at 55 stops |
| `lift-cf4-code-attributes-unchecked` | `CODE` and `COMPONENT` skipped | `LocalVariableTypeTable` in a `Code` at 48 and `PermittedSubclasses` in a component at 60 pass; class-level ones stop |
| `lift-cf3-checks-used-classes-only` | indexing parses with plain ASM; a cached class checked when looked up (N6) | every unused bad class passes; the entry's class and a callee's class stop |
| `lift-jdk-arraycopy-unequal-types-linked` | the `type.equals(dst)` clause → dst one of the six | `i2l`, `b2z` linked; V-JDK-1 then fails the document |
| `lift-jdk-arraycopy-merge-typed-linked` | an operand of sort `OBJECT` takes the other's type | **F2** |
| `lift-jdk-range-fill-linked` | `Calls.rangeFillRow`: the whole-array row with four parameters; the call rewritten to the whole-array id with the array and the value | `rangeFill` linked; `wholeFill` as before |
| `lift-jdk-link-owner-ignored` | a static call whose name and descriptor match an admitted row gets that row's owner | `viaOwnAbs` (a `BMathLike.abs`) linked as `Math.abs` |
| `lift-jdk-link-unlisted-same-class` | any static method of the four classes with IR types links, model `Jdk.Math.abs_i` | `reverse`, `floorMod`, the range `fill` linked; V-CALL-2 then fails the document ("or none") |
| `lift-jdk-link-interface-methodref` | `!site.itf()` and `!insn.itf` dropped | `BItfRef#viaItf` linked |
| `lift-jdk-narrow-arg-range-unchecked` | `(external ‖ inRange)` | `fillRaw` linked; V-JDK-2 then fails the document |
| `lift-jdk-nonnull-checks-dropped` | the `CheckNonNull` loop removed | V-JDK-2 fails every group with a JDK array call |
| `lift-jdk-copyof-newsize-before-null` | `CheckNewSize(values.get(1))` before the null checks, for a row returning a reference | one more statement before the call in every `copyOf`; the validator accepts it (N2) |
| `emit-jdk-arraycopy-no-writeback` | `writeBack` skipped for `arraycopy` | `cp`, `shift` change; the Lean builds |
| `emit-jdk-arraycopy-equal-path-reads-after-rebind` | equal paths: the bulk call kept for its errors, then a forward cell-by-cell fold whose source is the updated destination | `shift` changes, `cp` does not; the Lean builds (a value mismatch, not a build error) |
| `emit-jdk-fill-narrow-no-conversion` | the narrow conversion off | `fillB` changes, `fillI` not; Lean: type mismatch, as `caught_by` says |
| `emit-jdk-copyof-writes-back-source` | `writeBack(source, binder)` | **F3** |
| `emit-const-scalar-no-width-conversion` | `Z, B, S, C → ref` | `b`, `c`, `s`, `z` change, `i` not; Lean: type mismatch |
| `emit-const-array-child-id-off-by-one` | `child.id() + 1` | `G`'s root node changes; Lean: unknown identifier |
| `emit-const-array-elements-reversed` | `elements().reversed()` | every node of two or more elements changes; the Lean builds |
| `emit-const-name-from-class-only` | the descriptor dropped from the name | every name changes; `BTwoT`'s two `T` declared twice |
| `own-statics-array-write-allowed` | both store reports removed (`write`, `storeElem`) | the seven stores of the static document accepted; the call rule kept (N2) |
| `own-statics-array-write-local-alias-missed` | a set of locals copied from a static-rooted local, and rows of those; `write` reports nothing, the store reports unless its array is in the set | `copyPut`, `copyRowPut`, `copyRowReplace` accepted; `put`, `rowPut`, `rowReplace`, `reuse` (the load at the first store) still refused |
| `own-statics-return-allowed` | the `frozen()` clause of the return dropped | `retT`, `retRow` accepted |
| `own-statics-store-into-owned-tree-allowed` | `‖ pt.root().frozen()` in the two fresh-move tests | `storeRow` accepted; the emitter then stops (N3) |
| `own-statics-pass-writer-allowed` | the call's `STATIC_ARRAY_WRITE` line removed | `passW`, `fillT` accepted; the emitter stops (F2 row 1) |
| `own-statics-pass-to-static-reader-allowed` | array keys filtered from the static-read seeds | `passR` accepted |
| `own-statics-pass-scalar-reader-refused` | any static read refuses | `passK` refused `ALIAS_ARGS` |
| `own-statics-read-anchored-as-allocation` | `A(s)` per load-static address, past the method's allocations; the fact published | `retT`, `retRow`, `passW`, `passR`, `fillT` accepted; every static store accepted; the emitter stops (F2 row 2) |
| `own-extracted-constants-word-not-listed` | the word not added | `rd`, `callRd`, `rdT`, `rdK`, `passK` lose it; nothing else |
| `own-jdk-arraycopy-equal-path-rejected` | the exception `if (false)` | `shift` refused `ALIAS_ARGS` |
| `own-jdk-arraycopy-unequal-paths-accepted` | `if (arraycopy) continue` | `rowsVar` accepted |
| `own-jdk-fill-summary-no-write` | the whole-array write row's W empty | `fill` writes none; `fillT` accepted, the emitter stops (N3) |
| `own-jdk-arraycopy-dst-write-missing` | arraycopy's W empty | `cp`, `shift`, `rowsConst` write none; `rowsVar` accepted (rule 3 reads W) |
| `own-jdk-copyof-result-shares-source` | a reference result of a no-write row bound to argument 0's binding | `grow` refused `ALIAS_RETURN` (`viaGrow` then `UNKNOWN_EXTERNAL`); `nullCopy` as before |
| `own-jdk-externals-list-direct-only` | a terminal's own id, no closure, no callers | `grow`, `nullCopy` keep only `copyOf`; `viaGrow` none |

**R1** (`frontend/cli`), against decision items 1 and 4.
- `GoldenIr.unit` catches the three codes as before, but through `PipelineFailures.root`. That rethrows a node stop. When the chain holds
  an `Error`, an `UncheckedIOException`, an `InterruptedException` or a cycle, it rethrows too, so the command ends (F4).
- A `RuntimeException` ends the unit with `internal-error` and one line: the root's class, its innermost `achates.` frame (class and
  method, `<init>` for a constructor) and its message, line separators replaced.
- `collect` writes the other units. The golden check, `evidence` and `diff` stop on any error as before. A failure is never memoized:
  `extractWork` writes the memo only after the whole pipeline.
- `DiffUnits`' generated chunks do the same per chunk and print the lines only after the last chunk. So a later fatal failure leaves no
  earlier part line.
- `extract`, `check` and `lean` are unchanged. The two tests cover a unit ended by a thrown exception, with its frame from the root and
  the other units written, and the machine failures, node stops and a cycle that still end the command.
- One change in kind: a reason-coded failure whose chain holds an `Error` (the lifter's `LiftFailure` around a `StackOverflowError`) now
  ends the command instead of one unit. That is F4 of item 1 ("an `Error` of the JVM (memory, stack)"): a harness error, never a catch. No
  control holds one (the gate's goldens pass).

**R2** (`mutation/RunCatalog.java`), against decision items 1 and 5.
- `dumpFailures` reads only the `internal-error` lines of `.error` parts.
  - In a control dump, any such line is a failure. In a run it reaches `patchControlDump` first: before the pool through `control()`, or
    per mutant. Either way it becomes an exception, or a `harness error` for each mutant of that component, and exit 2.
  - For a mutant, a line whose type is not a `RuntimeException`, is an `UncheckedIOException`, cannot be resolved, or has no trusted
    frame is F4. One whose frame is the entry's component is F3. Each is a `harness error` in a run and fails the check.
  - Otherwise the part counts in `changed` and the check names the first.
  - The type is resolved without initializing it (`Class.forName(name, false, …)`, the install's jars for private types).
- A suite's output:
  - any `internal-error` part line of F3 or F4 is a `harness error`;
  - a part line is a catch by `error`, op and detection, with the line as the detail;
  - an exit 1 with neither the suite's summary nor a part line is a `harness error`;
  - `howCaught` no longer falls back to words. A stack trace's "mismatch", "reason", "monitor" and "before any run" select nothing, and
    `PART_ERROR` needs a path before `:<line>:`, so an exception's message cannot pass for a part line.
- I found no path by which an F3 or F4 is counted as `caught`, or an exception as a pass (`survived` needs exit 0).
- The innermost `achates.` frame that R1 prints can be the CLI's when a trusted call goes through it. R2 then says F4, where the decision
  would look for the innermost trusted frame. That only lowers the kill rate, so it is the conservative direction.

**The two F2 rows of the check** (`docs/runs/M5.md`, the 40-patch check). Read on the patches and the emitter's code, and reproduced
in-process on probes (group `own`).
- `own-statics-pass-writer-allowed`, 3 parts, `achates.emit.Flow.refuseFrozenWrite`.
  - The patch removes exactly the call's `STATIC_ARRAY_WRITE` line (`MethodAnalysis.call`). Nothing else.
  - The emitter's `callDefs` refuses a call whose `heap.callWrites` reaches an argument accessed `Via` a frozen root. That is a summary
    write to an argument rooted at S(F), which the checker now accepts: the bug's effect, and nothing the patch adds.
  - Probe: `BOwn#passW` (a table passed to `w`, which writes it) and `fillT` (a table passed to `Arrays.fill`) are accepted by the
    planted checker, and the emitter throws at `Flow.refuseFrozenWrite`.
- `own-statics-read-anchored-as-allocation`, 39 parts, `achates.emit.Heap.<init>`.
  - The patch binds a `load static` of an array to `A(k)`: one root per statement address, past the method's real allocations, recorded as
    that statement's allocation fact. That is "a fresh allocation root `A(s)` in place of `Ref(S(F))`".
  - `Heap` takes allocation types only from `new`, `newarray`, `multianewarray` and calls. A root met at a read, store or return with no
    such statement is "reaches A(k), whose allocation the resolution does not show". The guard follows from the bug: any `A(s)` at a
    `load static`, however indexed, has no allocation statement.
  - Probe: the planted checker accepts `retT`, `retRow`, `passW`, `passR` and `fillT`, then the emitter throws at `Heap.<init>`:
    "`BOwn#fillT()V` reaches A(0)".

## Notes (no finding)

- **N1, for the architect: by the decision's form, the lifter's and the structurer's `internal error` wrappers are F1.**
  - `Lifter` (three places) and `Structurer` (four) turn a `RuntimeException` of their own code into a reason-coded `LiftFailure` or
    `StructureFailure`, "internal error: …".
  - So a lift or structure patch that throws in its own code (as M5-T2c's patch did in `own`) ends the part with `ir-extract-failed`.
    That is F1 by form, and in a suite a catch by `error`: an F3 in substance that counts.
  - R1 and R2 follow the decision as written, and no current patch does it (none of the 65 on the probes, none in the builder's check).
  - If the decision should read the root cause of an F1 too, it is a change to items 1 and 5.
- **N2, what C1 will read (the entries' `caught_by`, not the patches).**
  - Unreachable through the lifter, so no fixture can catch them: `own-statics-array-write-allowed` and
    `own-statics-array-write-local-alias-missed`. The lifter refuses every store through a static first (L38, `STATIC_ARRAY_WRITE` in
    the IR), so the checker never sees one. These are survivors by construction.
  - Fixtures that do not hold the case:
    - `lift-const-d2-superclass-not-object-allowed`: `StaticSuperInit`'s superclass is a class-path class, so D4's loader refuses it
      anyway. Only a JDK superclass shows the bug.
    - `lift-const-d3-invokestatic-allowed`: `StaticClinitAssert`'s call is an `invokevirtual`.
    - `own-statics-store-into-owned-tree-allowed`: `OwnStaticTableReturned` stores no row into a fresh array.
    - `own-jdk-arraycopy-unequal-paths-accepted`: `OwnExternalArraycopyAlias`'s `callSame`/`callRows` go through a lifted wrapper,
      outside the arraycopy exception.
  - Caught by an error where the entry expected a verdict: `lift-jdk-copyof-newsize-before-null` passes the validator (no V-JDK-2 or V-NS
    error). Five lift-jdk entries and `lift-const-d3-multianew-sum-of-counts` are stopped by the lifter's own validation (V-JDK-1/2,
    V-CALL-2, V-CST-4): an F1 error catch, not a verdict.
- **N3, F2s that only probes show today** (for M5-T6a's step 6, if a fixture is added):
  - `own-jdk-fill-summary-no-write`: a static table passed to `Arrays.fill` is accepted, then refused at `Flow.refuseFrozenWrite`.
  - `own-statics-store-into-owned-tree-allowed`: a row of a static stored into a fresh array is moved, then refused at `Flow.var`
    ("… is not a variable of …").
  - Both conditions are their bugs' effects.
- **N4, the builder's choices, accepted.**
  - `lift-const-d1-descriptor-ignored` and `lift-const-d1-owner-subclass-link` rewrite the instruction's `desc` or `owner`, so the lifted
    read is the field found. Without that, the lookup would change nothing downstream.
  - `lift-const-d3-multianew-sum-of-counts` and `lift-const-d3-bound-per-allocation` also switch off the walk's defensive bound. In the
    control that check never fires: the walk counts each reachable array once, every array comes from the initializer's allocations,
    which run at most once (forward branches only), and the grammar bounds their sum. Left on, it would hide exactly the planted bug.
  - `own-jdk-copyof-result-shares-source` casts argument 0 to a local. Every JDK array argument is a local (V-JDK-1): `nullCopy`'s null
    is `t1 := null`.
- **N5, `lift-const-d4-loader-reused`.** Its `thread` keeps a worker for `achates.constants.MaximumFrame`, but `requireMeasurements`
  passes the reader's id, so that branch is dead. The 65535-slot measurement also runs on the caller's thread. It passed there in-process
  and in the builder's CLI check, and the caller's thread is "the caller's thread" the entry's spec names.
- **N6, `lift-cf3-checks-used-classes-only`.** The index parses with ASM directly, unwrapped. A grossly malformed class that nothing uses
  (one ASM cannot parse at all) would end the run with a `RuntimeException`, an `internal-error`, where the bug lets it pass. Every
  CF1 to CF4 violation parses, so the entry's cases behave as written.
- **N7, `lift-cf1-unused-entries-skipped`** reads "names and descriptors in use" as the declared ones: this, super, interfaces and
  members. A `Fieldref`'s name is not checked. The entry's examples (an unused entry, an attribute name, a string, a signature) all pass.

## Fixtures filed

- `tests/fixtures/review/M5-F3b/` (new): `run.sh`, `reads`, `README.md`, `tools/{Probes6.java, probes6.asm, Gen6.java, Statics6.java,
  Plant6.java, probes6.py, runs.txt}`, `expected/{plant.tsv, lean.txt, changed-lines.sha256, patches.tsv}`.
  - The pins hold the 62 approved patches.
  - `plant.tsv` (417 rows) and `lean.txt` pin F1 to F3 as their entries read.
  - The set reads review/M5-T1-f2's `tools/Raw.java`.
- `tests/fixtures/review/M3-T18/`: `tools/patches.py` `PIN_SETS` adds `M5-F3b`; `tools/dumps.py` leaves M5-F3b's ids to this set;
  `README.md`, "Since M5-F3b".
- No timed check: the set has no wall-clock limit, so it needs no `TIMED_REVIEW_SETS` entry.

## Gate

Not run.
- The branch fails `review/M5-F3b` (the 10 rows of F1 to F3) and `review/M3-T18` (the three unpinned patches) by design, until the fixes.
  Nothing else in the gate reads this round's files, and a 13-minute gate would only confirm a known red row.
- Run alone instead:
  - `review/M5-F3b`: W 33.7 s, 41.1 CPU s (37.9 user + 3.2 sys) at load 10.6, `nr_throttled` unchanged. With `--deep`: W 53.9 s,
    61.4 CPU s at load 17.4.
  - `review/M3-T18`: under a second; 6 failures, two lines for each of the three unpinned patches.
  - `scripts/gate.sh --prove-reads M5-F3b`: the copy with only the declared files gives the same 10 rows.
- The round-2 gate belongs to the builder's re-request.

## Round 2

A builder fixes the three patches (F1 to F3 above), runs `--check-patches --only` those three, and re-requests. The reviewer then re-reads
the three, pins them in `review/M5-F3b/expected/` (changed lines and counts), and runs the set: the pinned rows are the entries' readings,
so a faithful fix passes as it is.

## The request

Diff range: `main...M5-F3b` (main `8cfa31d4`; builder acceptance tree
`167fe7ac`, product changes through `658576bb`).

Implements PLAN §9.5 and §10.3; `plan/M5-tasks.md`, "M5-F3a and
M5-F3b", "Amended at M5-F3b-guards", steps 2(b)–(e) and 3, as amended
by "Amended at M5-F3b-order"; decisions "M3-mutkinds",
"M5-F3b-guards" (items 1, 4, 5 and 7) and "M5-F3b-order" (items 2 and 5).
The patch specifications are each catalog entry's `spec` and `bug`, referring
to `docs/ir-spec.md` constants D1–D5, value walk, CF1–CF4 and JDK E2;
`docs/ownership.md` statics, §5.2 and summaries; `docs/naming.md` constants
and JDK emission; and the listed `AchatesExec/Jdk` operations.

The 91 entries comprise 26 JDK replacements and 65 Java patches. Review
each patch against its unchanged catalog entry (component, bug, spec and
caught_by). Patch/source mapping and implementation choices are in
`docs/notes/m5-f3b-patches.md`. No older patch needed refreshing in step 2.

Also review R1 (`frontend/cli`: per-unit internal-error output and generated
error buffering) and R2 (`mutation/RunCatalog.java`: F1–F4 classification,
private runtime exception types resolved without initialization, control
dump refusal and structured suite evidence). No F3/F4 is a catch, no
exception is a pass, and any internal-error control stops the run.
`docs/mutation.md`, "Reports for C1", records the four kinds.

The two real F2 dump results require the decision's check: the stopping
condition follows from the entry's bug, not an excessive patch:

| Plant | Parts stopped by emit | First frame / condition |
|---|---:|---|
| `own-statics-pass-writer-allowed` | 3 | `achates.emit.Flow.refuseFrozenWrite`: checker accepted a write to a static constant |
| `own-statics-read-anchored-as-allocation` | 39 | `achates.emit.Heap.<init>`: `OwnClinitTable#fib(I)I` reaches `A(0)` absent from emitted allocations |

Acceptance recorded in `docs/runs/M5.md`, "M5-F3b — builder step 2
continuation under M5-F3b-order": CLI fast/gate tests pass; fresh self-test
passes; the full foreground 40-patch check passes (exit 0, W 985.296 s).
Together with the prior 63 dumps this covers all 103 Java patches for
this builder step. No mutant suite ran: the two at quick and the 91 belong
to M5-T6a after this reviewer's set and branch merge.

**Gate blocker, not an accepted gate:** the one foreground gate exits 2,
W 770.3 s, C/f 2346.3/2400 CPU s, Q 4, f 1.00. Its sole failed row is
`review/M3-T18`: 65 missing changed-line pins and 65 missing file/count
pins for these new patches. The gate's other 92 recorded rows pass,
including 70 other review sets, quick differential 14,122/14,122 with zero
mismatches/errors, evidence 12,168/12,168 and quick conformance 125/125.
No budget, cap or wall-limit exception applies. The builder cannot write
reviewer fixtures, so M5-F3b stays under Tasks in progress. The reviewer
step must supply the independently checked pins/set. No gate rerun or
completion claim is made by this continuation.
