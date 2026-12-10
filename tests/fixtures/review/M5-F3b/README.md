# Reviewer fixtures for M5-F3b (the 65 `java-patch` entries of M5-F3b)

The reviewer step of M5-F3b (`plan/M5-tasks.md`, M5-F3b, step 3 of "Amended at M5-F3b-guards" as "Amended at M5-F3b-order" reads it):
each patch under `mutation/patches/` against its entry in `mutation/catalog.toml` (`bug`, `spec`, `component`, `caught_by`), by decision
"M3-mutkinds" items 1, 4 and 5, and the two F2 rows of the builder's patch check (decision "M5-F3b-guards"). Verdict:
`docs/reviews/M5-F3b.md`.

**The property.** Each patch plants its entry's bug, in its entry's component, and changes nothing else: the constants' D1 (the declaring
class itself, no nestmate, the field by name and descriptor), D2 (a class, extending Object, no superinterface, no writer whatever owner it
names, reachable or not), D3 (forward branches, no call, no handler, every `<clinit>`, the element count with products, at most 1024 in
sum, no `aconst_null`), D4 (version 50 refused, D alone defined, a fresh loader and thread, every field of D) and the value walk (one
identity map for the batch, sharing at every field that reaches it, a null value and a null row refused); CF1 to CF4; the JDK link (E1's
29 rows, E2 items 1 to 3, the checks before the call); the emitter's JDK calls and constants; the checker's `statics` and JDK summaries.

| File | What it is |
|---|---|
| `run.sh` | The driver the gate runs (no header: drivers carry none). Gate part about 40 CPU s alone (one JVM plants all 65); `--deep` adds a few minutes of Lean. |
| `reads` | The declaration (`docs/testing.md` section 7). |
| `tools/Probes6.java` | A helper program (no header): the Java probes, by class, each at a boundary one entry draws and the method beside it that the entry leaves alone (comments name the entry). |
| `tools/probes6.asm` | A helper listing (no marker): the shapes javac does not write (two fields `T` of two types, a writer that names a subclass, a writer no entry reaches, a `<clinit>` with a handler, a second `<clinit>`, version 50, a version 49 merge the old verifier loads, a field never assigned, an unproved narrow argument), assembled by the product's test assembler. |
| `tools/Gen6.java` | The class-file groups of CF1 to CF4 (one class directory each: an overlong unused entry, an overlong field name, the entry's own class, a field twice, used and unused, legal same-name fields and overloads, `Signature` at 48, `LocalVariableTypeTable` in a `Code` at 48, `NestHost` at 55 and 54, `PermittedSubclasses` in a record component at 60), written by `review/M5-T1-f2`'s `tools/Raw.java`; and `BItfRef` (Math.abs through an `InterfaceMethodref`) by ASM. |
| `tools/Std6.java` | A helper program (no header; M6-T3b's reviewer step): `BStd`, a D whose `athrow` of a `kotlin.NotImplementedError` makes the verifier load a class of the Kotlin standard library, and `BStdOk` beside it with a platform exception; compiled against the install's kotlin-stdlib jar and run in the group `d4std`, whose class path ends with that jar (`tools/Plant6.java`'s `+stdlib`). |
| `tools/lift-const-d4-plant-any-classpath.patch` | Evidence of finding F1, not run by `run.sh`: a World-backed reading of `lift-const-d4-loader-defines-classpath`'s bug (the loader of N(D) defines any class the class path has, when the verifier asks). `java -cp <drv>:<lib>/* Plant6 <root> <lib> <work> <dirs> tools/runs.txt <this file>`, then `probes6.py <work> <set> --write <tsv>`, gives exactly the entry's rows of `expected/plant.tsv` (d4, d4std, reused) under its own name. |
| `tools/m6-f1b-recut/emit-jdk-fill-narrow-no-conversion.patch` | Not run by `run.sh`: the reviewer's re-cut of that entry's patch against M6-F1b's `Translator.java` (the section "M6-F1b, the re-cut" below), for a builder to install at `mutation/patches/` byte for byte (that path is a builder's); redundant once `mutation/patches/` holds these bytes. |
| `tools/Statics6.java` | A helper program: a hand-written IR document for the checker's own `STATIC_ARRAY_WRITE` at a store (the lifter refuses every store through a static first): direct, through a local copy, a row of each, a row replaced, a local that is the load at one store and a copy at the next. |
| `tools/runs.txt` | The groups: a class directory, the variants that run it, the entries. A group is one lift, so a stop or a failed document ends only its group. |
| `tools/Plant6.java` | One JVM: for the control and each patch, the touched files copied and patched (`git apply`, no repository, strict), compiled against the install's jars and put first on a class loader of their own; then the pipeline of `achates fixtures` (lift, write, check, emit) over each group, and the checker alone on the static document. An error is recorded as R1 prints one: the exception, its root's class, innermost `achates.` frame and message. Compiled and run with `java -cp`: the source launcher's `--add-modules` is a JVM input argument that constant extraction refuses. |
| `tools/probes6.py` | Gate: the table of what each variant changes against the control (verdicts, constants, IR, manifest fields, Lean declarations for the emitter's and the checker's variants, a Lean hole `:= _`, a declaration twice, errors), and the control's verdicts, constants and errors whole, against `expected/plant.tsv`. |
| `expected/plant.tsv` | The table; every variant row derived from the entry before it was read off. |
| `expected/lean.txt` | `--deep`: which of the emitter variants' Lean elaborates, and the first error of those that do not. |
| `expected/changed-lines.sha256`, `expected/patches.tsv` | The pins of the approved patches' changed lines and counts, read by `review/M3-T18/tools/patches.py` (`PIN_SETS`). |

**Round 1 (2026-10-10): 62 of 65 approved; three findings.** `expected/plant.tsv` and `expected/lean.txt` pin the three as their entries
read, so this set fails on the branch's patches until they are fixed, and `review/M3-T18` fails on their missing pins:
- F1 `lift-const-d4-all-fields-not-fixed`: each requested field is walked alone, so the sharing between two requested fields is missed too
  (`BAlias`, `BRowField`: both fields read in the run, extracted by the patch; the entry keeps them refused).
- F2 `lift-jdk-arraycopy-merge-typed-linked`: any operand of sort OBJECT takes the other's type, so an operand of an object class
  (`boxSrc`: a `BBox`) is linked; the entry's bug is an operand typed `java/lang/Object` or a merge of arrays.
- F3 `emit-jdk-copyof-writes-back-source`: a `copyOf` whose value is dropped writes back `_` (`let «#P0» := _`), which does not elaborate.

**Round 2 (2026-10-10): all 65 approved.** The three fixed at `f152a852` give `expected/plant.tsv` and `expected/lean.txt` unchanged and are
pinned in `expected/changed-lines.sha256` and `expected/patches.tsv`. F1's patch now collects the `getstatic` reads of the whole run (the
closure's callees too) before the first batch, and walks those fields of D together.

**What a failure means.** `probes6.py`: a patch was changed (then `review/M3-T18` also fails on its pin), or a trusted change moved a probe's
product verdict (a `control` row), or a probe's class shape changed what a patch reaches; read the row against the entry. `lean.txt`: an
emitter variant's Lean builds where it did not, or fails another way.

Scratch: `run.sh` works in `mktemp -d` (git apply must find no repository).

## M5-T1-f1, step 1a4 (2026-10-11)

Step 1a2 re-based two patches on M5-T1-f1's code, and they are read again against their entries and re-pinned
(`expected/changed-lines.sha256`, `expected/patches.tsv`): `lift-const-d4-version50-allowed` deletes D4's version refusal (now
`VERIFIER_CHOICE`, L38.4), and `lift-const-d4-all-fields-not-fixed` plants the same requested-fields batch as before, keeping step 1's
class row where the reasons are computed. Both plant their entries' bugs; their `caught_by` is unchanged. `expected/plant.tsv`
moves by rows derived from the text first: `BV50`'s control row is `VERIFIER_CHOICE`, and since its reader is in the class at 50,
step 1's class row refuses it under the mutant too, so a new reader at 65, `BV50R`, carries D4's rule alone (`VERIFIER_CHOICE` in
the control, `ACCEPT` with the extracted `[0,0,0]` under the mutant). `lift-cf2-name-only` now also stops `cf-nest55`: G4's P reads
the image's `java/lang/Object` through the reader, whose CF2 by name rejects its overloaded `wait` methods, so L12's measurement
fails and the link is the tool's.

## M5-F3b-f3, its reviewer step (2026-10-12; `docs/reviews/M5-F3b-f3.md`)

The set's only failures on M5-F3b-f3 were readings of its own, re-pinned for a stated reason; no row's error or verdict moved.
- **The root column of `expected/plant.tsv`**, 37 rows. Decision "M5-F3b-f3", item 2, gives the CF checks a private type of their
  own, so 36 rows' root reads `achates.lift.ClassFiles$Malformed` where it read `java.lang.IllegalArgumentException` (same frame,
  same message). In `lift-cf2-name-only`'s `cf-nest55` row the measurement's failure now carries its cause (item 2, "the
  measurements' origin"), so the deepest cause is the reader's failure in G4's P (`JvmVerifier.paths`, "java.lang.Object: the image
  class cannot be read for P") where it was the `MeasurementFailure` itself; the row's message is unchanged. The root is
  `Plant6`'s reading (R1's print); no text fixes it, and the CLI writes a lift failure's message alone.
- **Two refreshed patches** (M5-F3b-f3 step 1b refreshed five that its trusted change made stale; three moved by context alone):
  `lift-const-d4-loader-defines-classpath` carries its `World` parameter through the new forwarding overload of `read` (22 and 4
  changed lines in `ConstantExtraction.java`, were 20 and 2), and `lift-const-d4-all-fields-not-fixed` defers the scan as before and
  lets V2's guard after L12 read the deferred scan's throwable (9 and 5 in `Lifter.java`, were 7 and 3). Read again against their
  entries: the same bugs; re-pinned in `expected/changed-lines.sha256` and `expected/patches.tsv`.

## M5-F3b-f3, round 2 (2026-10-12; `docs/reviews/M5-F3b-f3.md`, round 2)

Round 1's repair (decision "M5-F3b-f3, round 1's F1") makes `OnlyD` override nothing: D is defined by `define()`, one
`defineClass`, before `Class.forName`. Builder step 1b refreshed the two loader patches again, and their changed lines moved; the
set's table (`expected/plant.tsv`) did not. Read again against their entries, each plants the same bug:
- `lift-const-d4-loader-defines-classpath`: the World-backed definition of any class of the class path that the verifier asks for,
  now with the whole `loadClass` override around it (the source has none to amend); D itself still comes from `define()` (26 and 3
  changed lines in `ConstantExtraction.java`, were 22 and 4).
- `lift-const-d4-loader-reused`: one shared loader for every D of the run and the caller's thread, `define(binary)` guarded by the
  loaded class, `loadClass` defining any earlier candidate (28 and 2, were 21 and 1).

Re-pinned in `expected/changed-lines.sha256` and `expected/patches.tsv`.

## M6-T1e, reviewer step before round 1 (2026-10-20; `docs/reviews/M6-T1e.md`)

Seven patches re-based by a builder on KN4's checker (`c12d4ad6`): `own-statics-array-write-allowed`, `-array-write-local-alias-missed`,
`-read-anchored-as-allocation`, `-return-allowed`, `-store-into-owned-tree-allowed`, `-pass-writer-allowed` and
`own-jdk-copyof-result-shares-source`, each read again against its entry (the record). `tools/probes6.py`'s 420 lines are unchanged
through the re-based variants. Re-pinned in `expected/changed-lines.sha256` and `expected/patches.tsv`.

## M6-T3b, its reviewer step before round 1 (2026-10-21; `docs/reviews/M6-T3b.md`, "Step before round 1")

The builder rewrote two loader patches on `c2963f941`'s loader of N(D) (`b4f3a1e4e`), each read again against its entry:
- `lift-const-d4-loader-reused` plants its entry's bug: one shared loader takes every batch's definitions (D and its companion) and
  defines D through it, on the caller's thread. Re-pinned in `expected/changed-lines.sha256` (counts unchanged in `patches.tsv`).
- `lift-const-d4-loader-defines-classpath` does not (**finding F1 for round 1**): it adds the analysed classes to the map of N(D),
  where the entry's bug defines "any class of the class path when the verifier asks for it". The pinned Kotlin standard library is on
  the class path of every kotlinc fixture (IR 7.1) and is no analysed class, so a D whose verification loads a class of the library is
  refused under the rewrite, as the control refuses it, and extracted under the entry. The group `d4std` (`tools/Std6.java`) pins the
  entry's two rows (`BStd#at` `LIFT CLINIT_SIDE_EFFECT -> ACCEPT`, `BStd.T` extracted); this set fails on them, and `review/M3-T18` on the
  patch's changed lines, which stay unpinned, until a patch plants the entry's bug. A class-path file under a JDK name is left out of
  the rewrite's map too.
The trusted change moved three rows, each read from the text or the entry first: `lift-const-d3-multianew-sum-of-counts`'s failure
names `BMulti#at(II)I` (the culprit is checked with the constants it reads: `plan/M6.md`, "Carried from M5-S3"); and
`lift-cf3-checks-used-classes-only` no longer lets `cf-dupused`'s class pass (L40's lookup of each call's owner reads it through
`World.classFile`, where the patch checks a cached class: the entry's own scope, the classes an entry uses, and this set's reading of
round 1, "the entry's class and a callee's class stop"), so its two rows go.

## M6-T3b, F1's repair read (reviewer, M6-T3b-F2 step (4), 2026-10-21; `docs/reviews/M6-T3b.md`)

The builder's repair of `lift-const-d4-loader-defines-classpath` (`d6f0373a1`, `docs/notes/m6-t3b-f1-repair.md`) passes the `World`
to N(D)'s extraction loader only (a new overload of `read`; the other callers pass none), and that loader, for any name other than D
and its companion, defines what `World.classFile` finds, analysed or library, before the platform delegation. Read against the entry
("defines any class of the class path when the verifier asks for it, not D alone"): its bug, as this set's evidence plant
(`tools/lift-const-d4-plant-any-classpath.patch`) and the M5-F3b-f3 round-2 form plant it, with the `World` an instance field set by
the caller instead of a static. Both `d4std` rows and the entry's `d4` and `reused` rows are given; no row moved. Changed lines
re-pinned in `expected/changed-lines.sha256` (`31d873cba5aa…`; counts 1/1 and 26/3 in `patches.tsv` as before); round 1 reads it
with the rest of the diff.

## M6-T1c, reviewer step before round 1 (2026-10-21; `docs/reviews/M6-T1c.md`, "Step before round 1", section 10)

- **`lift-const-d4-all-fields-not-fixed`, re-based by a builder** (`e8afd2a6a`) past M6-T1c's `KotlinFlags` declaration in
  `Lifter.java`. One context line and the hunk header (357 for 345) moved: the 23 changed lines hash as pinned, and the counts are
  the pinned 12/1 and 7/3. Read again against its entry: the same empty scan at step 1, deferred scan and requested-field filter.
  No pin moves; its two rows of `expected/plant.tsv` are unchanged. **Carried onto the merge of main after C1-N1** (step (3),
  2026-10-21): the builder's resolution (`2c015f04b`) is C1-N1's port (`Refusal.scan` at step 1, `Refusal.unreachable` as context)
  with the same context line; read again against its entry, its 23 changed lines hash as C1-N1's pin `e79fa29d…`, counts 12/1 and
  7/3. No pin moves; the two rows are unchanged.
- **One row re-pinned, the message only.** `lift-const-d3-multianew-sum-of-counts`'s error row (d3) names `review.BMulti#at(II)I`,
  where it named `review.BExact#at(I)I`. Since M6-T1c's code, `Lifter.culprit` checks each method with the constants it reads
  (`plan/M6.md`, "Carried from M5-S3"). `BMulti#at` is the one reader of the invalid constant (`BMulti.G`, 1,025 elements, which the
  mutant counts as 65); `BExact.T`'s 1,024 are valid. The old row named the first static reader, which is the defect that note
  describes. The error and the variant are unchanged. The row was red since that code, hidden behind the patch that did not apply.

Carried onto `main`'s README at merge step (5) of the merge of main after M6-T3b (`af530f0b3`): the merged `lift-const-d4-all-fields-not-fixed` is main's patch with the same `KotlinFlags` context line, and its 23 changed lines hash as main's pin `e79fa29d…` (12/1 and 7/3). The `BMulti#at(II)I` row is main's too (M6-T3b's step above reads it the same way), and the two loader patches and `lift-cf3-checks-used-classes-only` keep M6-T3b's pins. No pin moves; the set is green alone (`probes6`: 423 lines, 0 differences from `expected/plant.tsv`).

## M6-F1b, the re-cut of `emit-jdk-fill-narrow-no-conversion` (reviewer step, 2026-10-24; no review round)

M6-F1b's second lane-T gate (`docs/runs/M6-F1b-gate2.log.gz`) stopped here: the patch did not apply (`patch failed:
frontend/emit/src/main/java/achates/emit/Translator.java:1041`). builder-trusted's F1 repair (`be08993ef`) put the narrow-result
binding (`// KU2/N6: bind the descriptor-width result ...`) right after `jdkCall`'s argument loop, where the patch's last context line
expected `if (!row.writes().isEmpty()) {`.
- **The re-cut** (`tools/m6-f1b-recut/emit-jdk-fill-narrow-no-conversion.patch`, sha256 `88a22382…`; the old one `e051128e…`): the same
  `diff --git`, `---` and `+++` lines and the same one `-` and one `+` line; only the hunk start (1204 for 1041) and the last context
  line moved. Its changed lines hash as pinned (`6552f67e…`), counts 1/1: `expected/changed-lines.sha256` and `expected/patches.tsv`
  are unchanged. It applies strictly outside any repository and changes only `jdkCall`'s line (1207); `call`'s line of the same text
  (1138) stays. The same fault as before: the old patch on `be08993ef^`'s file changes the same line, and `jdkCall` from its first
  line to the loop's `args.append` is byte for byte the same before and after `be08993ef`.
- **Caught as before**, with the re-cut installed in the worktree (uncommitted): this set alone 66 variants, 0 failures, 423 lines,
  0 differences from `expected/plant.tsv` (its row `Funs.lean:review.BEmit.fillB differs`), W32.9 s; `--deep` `expected/lean.txt`
  as pinned (`emit`: Funs fails, Application type mismatch; `emit-two` builds), W47.6 s. `bin/achates mutate --check-planting --tier
  quick --only` it: "applies, compiles, changed 29" (M5's record: changed 9, on M5's fixtures); the 29 parts' Funs.lean (kept dumps,
  `--check-patches --keep`) differ from the control's in 313 lines, each exactly the control's line with `Java.toByte`, `toShort`,
  `toChar` or `toBool` around a JDK model's argument removed (Byte 100, Char 67, Short 74, Bool 72; `fill_b/c/s/z` and, through the
  same loop, Kotlin's `ubyteConstructor`/`ushortConstructor` in the five KtUnsigned goldens), 0 lines otherwise.
- **Open, a builder's:** install the re-cut at `mutation/patches/emit-jdk-fill-narrow-no-conversion.patch` byte for byte. Until then
  this set and review/M3-T18 (`tools/patches.py`: "stale, the patch does not apply to the tree") are red by this cause alone; with
  it installed both pass, and so do, alone, review/M2-T1e, M3-T1c, M4-F4, M5-F3a, M5-F3b-f2, M6-G5 and M6-T4c (review/M5-mutdeep-f2
  has no `run.sh`).

**M12-T4 (reviewer, 2026-10-30): sets before the gate, the seven-module package.** M12-T4 changed every generated package from five modules to seven (docs/naming.md "The package": `Ir` and `Tv` new; `Main` imports `Ir` and has the `--sem print` and `--sem run` arms of "The IR semantics"). `expected/plant.tsv`: 8 rows `Ir.lean:entries differs`, each a checker plant whose variant emits and changes the accepted set or an accepted entry's words or writes; every such plant has the row and no other plant does. Run alone on the branch: exit 0.

**M12-T5d (reviewer, 2026-11-08): the set brought to stage 4 before round 1.** Stage 4 of translation validation emits a `Tv` theorem for every accepted method whose kinds are in the covered set, so the group `own`'s static readers (`place.static`) and JDK callers (`call.jdk`) now have `Tv.lean:review.BOwn.<m>.tv` declarations. `expected/plant.tsv`: 16 new `lean` rows, each following from a row the table already pinned (a verdict `ACCEPT -> REJECT` removes the theorem, `REJECT -> ACCEPT` adds one, a manifest `assumes` row changes its words, a manifest `writes` row its written positions and the kind `written-parameter`); the table was regenerated whole and no other row changed. Run alone on the branch: exit 0 (36 s wall, 44 CPU s).

**M12-S4 (reviewer, 2026-11-12; the operator's word of 2026-11-11 for the reviewer's comparisons, pins, judges and power checks).** `emit-jdk-copyof-writes-back-source` re-pinned after the builder's repair (`a299d3e00`): `expected/patches.tsv` (7 added, 1 deleted) and `expected/changed-lines.sha256`, whose comment has the reading against the entry (the same write-back, not for a source whose root is frozen). The probes' rows of the plant are unchanged (`BEmit.discard`, `growThenRead`).
