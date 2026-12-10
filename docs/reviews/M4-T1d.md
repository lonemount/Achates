status: approved

# Review request: M4-T1d — the checker for objects (`frontend/own`)

**Author:** builder-trusted, 2026-10-06. **Diff range:** `main...M4-T1d` (`main` at `6a9e2908`, after `Merge M4-T3a`; this branch starts there and holds the claim, the checker, its tests, the notes and this file). **Spec sections implemented:** `docs/ownership.md` as the reviewer approved it, sections 3 (the three type classes, class flow), 4 (paths through fields, covering, definite assignment, the receiver of a value class), 5 (the rows for `new`, field reads and stores, `throw`, `return`; the summary's sets `R` and `W`), 6 (the rules `type-classes`, `field-nonnull` and the field forms of `params-borrowed`, `fresh-allocations`, `access-paths` and `merge-paths`), 8 (the manifest's `this`, `fresh` for a constructor, `narrow-field`) and 9 (the resolution of a `new`, a move and a copy); `docs/ir-spec.md` 2.3 (the receiver by the count of the parameters), 2.6 and 3.1 to 3.3 (`field`, `new`, `throw`). `plan/M4-tasks.md`, M4-T1d: "the type classes; paths through fields and `this`; constructors; the nullness of fields; the codes the text gives the checker for identity, monitors and statics" (the last are the lifter's, section 7: the checker reports nothing for them).

| File | Content |
|---|---|
| `frontend/own/.../TypeClasses.java` (new) | value, owned and open, the least fixed point of section 3; `plain` is the class condition and the one place M4-T16d widens |
| `frontend/own/.../PathStep.java`, `Path.java`, `Shape.java` (new, changed) | a path has index and field steps (`parts()`; `steps()` stays M3's accessor, for the reviewer's tool of M3-T3b); a shape is a parameter and steps with every index `[*]` |
| `frontend/own/.../State.java` | `DA` (intersection at a join; null outside a constructor) and `L` (or) beside the bindings |
| `frontend/own/.../MethodAnalysis.java` | the rows for objects (`loadField`, `storeField`, `copy`, `move` over a step, `killCovered`, `flow`, `constructorExit`, `ret`, `throw`); the second line for a call of M4 |
| `frontend/own/.../Scan.java`, `Exprs.java`, `StatementFacts.java`, `OwnChecker.java` | the allocation number of a `new`, the class constants, `narrow-field`; the walkers; `copies`; the entry's `this`, `kind` and defect check; the stop is calls only |
| `frontend/ir/.../M4Nodes.java`, `Ir.java` | `requireNoCalls`, `firstCall`, `callStop`; `Ir.Lifted.hasReceiver` |
| `frontend/emit/.../Heap.java` | one guard: a path through a field ends the run naming M4-T4b |
| `frontend/own/src/test/**`, `frontend/ir/src/test/.../ObjectsTest.java` | 124 new tests in `own` (340 in all), 3 in `ir` |
| `docs/decisions.md`, `docs/notes/own-m4-t1d.md`, `docs/notes/own-m4-t1d/` | decision "M4-T1d"; the note; the cross-check and the planted faults (python3, outside the build) |
| `STATUS.md` | the claim, the result, findings |

No change to `docs/ownership.md`, `docs/ir-spec.md`, `docs/promise/**`, any fixture, `lean/**`, or any golden. **No manifest golden changes**: the manifest's form is the text's, and a document of M1 to M3 has no object (`bin/achates fixtures golden`: 992 IR documents, 992 manifests, 4,960 Lean modules, all equal).

## What this branch does not do, by design

**A call of M4 still ends the run, naming M4-T2b** (decision "M4-plan", item 3; decision "M4-T1d", item 1). A real `new` is followed by a constructor's call, so no real document reaches the new rules before M4-T2a, and the module tests are hand-written IR with no constructor call. So three things in the text's section 4 that a *call* does are not here, and the question for the reviewer is whether the state that T2b needs is right: a call that takes the receiver among its reference arguments is a leave (rule 2 while some field is not in `DA`; `L` after); `this(…)` makes `DA` every field and, after a leave, is rule 5. They are M4-T2b's transitions on the state this branch has (`State.assigned`, `State.leaves`, `copy`, `killCovered`); the leave through a *store* is here and tested.

## The reviewer's questions

The adversarial question of `plan/M4.md`: **find a program that checker v2 accepts and that shares mutable state, on hand-written IR or with a lifter of your own.** Without a call, the ways in are these.
1. **Constructors** (`FieldNonNullTest`, `ValueReceiverTest`, `ObjectResolutionTest`). A constructor that returns with a field of array or class type unset, reads one before it is assigned, or lets `this` out before every field is assigned: through a local that is a copy of `this`, through `assign this (load o)`, through a field of a fresh object, on one arm of an `if`, in the body of a loop that may run zero times, after a `throw` on the other arm.
2. **The receiver of a value class** (rules 2, 4 and 5). A store into a field of a value class through anything but a constructor's own receiver (a parameter, a part of the receiver, an object just made with `new`, a method that is no constructor, a constructor of another class); a field written after the receiver left (on some path, through a copy, in a loop); a value class with a field of an owned type (it is not a value class).
3. **Paths through fields.** A write into a slot that does not end a path that goes through it: the move of a fresh object into a field, the copy of a value-class object into a field (`nokillcopy` is a planted fault that only the new test sees), the replacement of the same field; two field steps of one name in two classes (`mayEqual` compares names, and `FieldPlace.className()` is the class that declares the field); an index step against a field step; an assignment to a local that a path's index reads, which a field step does not have.
4. **The type classes.** A class that is open by the text and that the checker accepts by some flow that class flow misses: a `new` of one class into a local of another, a field read into a local of another class, the value of a field store, a `return`, a `const null` of an open class as the only mention of it (the constants are read by `Scan`). A class with a record but another superclass, a cycle of field types through two classes, a record with an array component.
5. **The manifest.** A parameter of a value class listed in `writes` (the entry throws), the receiver of a constructor listed anywhere, `returns.kind` of a constructor or of an owned object, a method named `<init>` that is static (`hasReceiver`), `narrow-field` on a read or a write of a field of type `Z`, `B`, `S` or `C`.
6. **The summary's shapes** (`ShapesTest`): are `R` and `W` the sets that the examples 12, 15 and 16 of section 11 give, for the methods that need no call, and is each `read(q)` and `write(q)` of the table of section 5 made? M4-T2b builds Σ from them.
7. **A change that makes an M3 verdict move.** None is meant: the 216 tests of M3 and the 992 documents of `GoldenDocumentsTest` pass, and the arrays' code is the same code with a step type. Look for one.

## What was run

- `./gradlew :frontend:own:test :frontend:ir:test :frontend:emit:test`: 340, 149 and 96 tests, none failed.
- `bin/achates fixtures golden`: 992 IR documents, 992 manifests, 4,960 Lean modules, all equal.
- **The cross-check** (`python3 docs/notes/own-m4-t1d/xcheck.py FIRST COUNT`, from the root, after `installDist`): the prototype of M4-T3a and this checker judge the same documents. Seeds 100 to 292 (193 documents): 0 differences. Seeds 293 to 692 (400 documents): 7,184 methods, 6,870 accepted, 314 rejected (`ALIAS_RETURN` 53, `ALIAS_STORE` 41, `AMBIGUOUS_PATH` 272, `NULLABLE_FIELD` 139, `NULL_ELEMENTS` 330), **0 differences** in status, reasons (code, detail, line), reads, writes, returns, assumes and callees. The prototype's 59 hand cases that have no call (`xcheck.py cases`): 0 differences. The documents are the prototype's, cut to the methods with no call; the calls' rules are not compared.
- **The planted faults** (`python3 docs/notes/own-m4-t1d/faults.py`, about 13 minutes): 38 faults of `frontend/own`, each seen by at least one test (names and the tests in the note). The first run left three unseen; each got a test.
- The gate and the deep tier: the "Gate" section below.

## Gate

`docs/notes/M4-T1d-gate.md` has both tables. **Run 1** (`708000e0`) stopped at `review fixtures: M3-T3b`: the reviewer's `tools/Judge.java` reads `Path.steps()` as index expressions and did not compile against the first version of this change (`steps()` was a list of `PathStep`); the gate is fail-fast and cancelled four sets. The fix is in the code, not in the set: `Path.steps()` stays M3's accessor and `parts()` has every step (`79d44856`; the five sets pass alone). **Run 2** (`79d44856`): total 604.2 s of 600 at a host load of 12 to 16, **FAILED over budget with every step that finished ok**; four sets were cut at the end (M3-S1, M2-T1c, M2-T6a, M2-S1) and pass alone. Not repeated (`CLAUDE.md`). No set of the gate is red for this change.

**The deep tier** (by hand, as `tier_deep` runs it; `AFFECTED=1 make deep` runs a fresh gate first, which stops it at a set over its cap): the "Deep" section below.

## Deep

By hand, as `tier_deep` runs its steps (`AFFECTED=1 make deep` starts with a fresh gate, which stops at a set over its cap):
- `bin/achates affected --since main --list modules`: `:frontend:cli`, `emit`, `ir`, `lift`, `own`, `structure`. `./gradlew :frontend:{ir,own,structure,lift,emit,cli}:deepTest --continue`: 1 h 6 min 54 s at a host load of 12 to 16. `own` (3), `lift` (4), `emit` (8) and `cli` (6) pass; `ir` has no deep test (`MutationFuzzTest` is a fast test and passes). **`structure`: 58 of 59 pass; `FixtureTreeTest` fails** on `java/tricky/LoopForeverBeside.java resolves` (`no-primary-class`). It is not this change: the test builds at `MILESTONE = 3` and resolves every fixture, and M4-F8's file has `milestone: M4` in its header; nothing of `frontend/own`, `frontend/ir` or `frontend/emit` is on its path. Filed in `STATUS.md`, "Failures under triage".
- `bin/achates conformance --ops all --affected --since main --profile deep`: 0 of 81 operations affected.
- `bin/achates diff --method all --affected --since main --profile deep`: 1,305 of 8,169 methods in 15 units, **1,305 pass, 0 fail, 0 mismatches**, 6,635,553 rows (all memoized).
- The generator step at scale is never a task's (M4-genrun1 and M4-genrun2): not run.


## Review, round 1 (reviewer, 2026-10-06): approved

**Property.** For a document with objects and no call of M4, the checker gives each method the verdict, the reasons, `reads`, `writes`, `returns`, `assumes` and `hazards` of `docs/ownership.md` sections 3 to 6 and 8, and the summary `R`, `W` of section 5.1 that M4-T2b builds Σ from; an accepted method's value model agrees with the JVM: no two locations of owned types hold one object, no unset or `null` field is observed, and the receiver of a value class is complete when it is copied and is never written after. A document with a call of M4 gets no manifest, the emitter stops on an object, and no verdict of M3 moves.

**Diff read:** `git diff main...M4-T1d -- frontend/own/src/main frontend/ir/src/main frontend/emit/src/main` (1,655 lines), with `Binding`, the unchanged middle of `MethodAnalysis` (uses, `alens`, `indexOk`, the loop and the `if`), `Ir.Type.of`, `IrValidator.parseId` and `M4Nodes.Walk`. `docs/ownership.md` in full; `docs/ir-spec.md` 2.3, 2.6, 3.1 to 3.3, 10c. No golden changed, no `docs/promise/**` touched, no `assumes` word is new (`closed_world` and `extracted_constants` are never written).

**Fixtures filed:** `tests/fixtures/review/M4-T1d/` (README there): `tools/probes1d.py`, 202 hand-written documents with 212 judged methods and the reviewer's expectation for each, in the builder of the M4-T3a prototype; `tools/Judge1d.java`, the product checker in one JVM with the shapes and the resolution's facts; `tools/judge1d.py` and `tools/compare1d.py`, the expectations, the pin `expected/probes.txt` (1,065 lines with the reasons' lines, the shapes and the facts), the prototype as a third opinion, the JVM's heap against the value model on every accepted method (84, 12 inputs each, one in two sharing a value-class object between a field of an argument and another argument), and the prototype's 17 call-free planted faults; `tools/plants1d.py`, 24 plants of the product's own sources (one rule's text replaced in a scratch copy, compiled against the install), each seen by an expectation or by the pin. `run.sh` runs in the gate (17 CPU s alone: 15.4 user + 1.2 sys, wall 10 s), `--deep` runs every plant and fault. The set waits under its line of `STATUS.md`; no file carries the marker.

**Result against the branch (`6204f121`): 212 of 212 expectations hold, the pin holds, JVM = model on 84 of 84 methods run, 17 of 17 prototype faults and 24 of 24 product plants seen, 0 failures.** The seven expectations that failed on the first run were the reviewer's slips (the position of `w` in `Pt(int, Wrap, …)` is 2; a read of `a.b` puts `a` in `reads`; a store whose base is maybe-null never puts the field in `DA`, so the return reports too), each settled by the text and corrected.

**The author's seven questions.**
1. Constructors: `c01` to `c34`. Unset at the return, read before assigned, through a copy of `this` (`c04`, `c05`), `this` rebound to a parameter (`c06`: the store goes to the parameter and `w` stays out of `DA`; `c07`: the copy made before survives), one arm (`c08`), a loop that may run zero times (`c10`), a `continue` that skips the store (`c32`), `block` and `switch` (`c20`, `c21`), an outline (`c33`, `c34`), a `throw` on the other arm (`c12`), an early return (`c13`), `null`, a maybe-null and a stale value (`c17`, `c18`, `c28`), a constructor that always throws (`c19`, accepted: no return), a parameter array (`c16`: `ALIAS_STORE`, and `w` joins `DA` as the text says, so no second report), a maybe-null `this` (`c31`: `NULL_ELEMENTS` at every use and `NULLABLE_FIELD` at the return).
2. The receiver of a value class: `v01` to `v39`, every constructor of example 20 that has no call, plus the leave on one arm (`v12`, `v13`), in a loop body with the write at its top (`v14`: rule 5 in the next pass; `v36` the same for `Seg`), through a copy of `this` (`v16`, `v17`), into a fresh object's field (`v19`, `v20`, `v30`), a write through the copy read back from the holder (`v34`), a rebound `this` (`v18`), another instance, a fresh value object in a constructor and in a static method (`v06`, `v07`, `v39`), a part of the receiver (`v08`), a field of another value class (`v29`), a base that is unusable (`v22`: `AMBIGUOUS_PATH` alone, rule 4 needs a usable base) or maybe-null (`v23`), `VB` with a final field of an owned class (`v21`: owned, so `this` and the parameter are `ALIAS_STORE`), an instance method writing (`v05`, `v35`), the value fields of `Seg` (`v37`, `v38`).
3. Paths: `p01` to `p39`. The move and the copy end the paths through the slot (`p01`, `p05`, `p17`); another field keeps them (`p02`, `p06`); one field name in two classes (`p07a`–`c`); an index against a field step and a variable row (`p08a`–`c`); an assignment to the base local does not end a field path (`p09`, accepted, `writes: [c]`); a chain of two moves and the return of a part (`p13`, `p23`, `p39`); the index rule with a field path (`p24`, `p25`); both reports on one use (`p29`).
4. Type classes: fourteen open classes, one per clause (`t01_*`, among them a final class whose superclass is a value class, a chain to a `float` three records down, a cycle of two, a field of an open class, a non-final record); value and owned by each clause (`t02a`–`i`: a record with an array is owned, a final field of an owned class is owned, no field is a value class, 255 dimensions are owned); class flow at every place with the descriptor of the place (`t08a`–`g`, `t09`, `t11`), and beside `ALIAS_STORE` and `ALIAS_RETURN` where the row has both; a `const null` of an open class as the only mention (`t04`); one reason per descriptor (`t05`).
5. The manifest: `m01` (`this` first in every list and pair), `m03a`/`m03b` (a static `<init>`, and one whose parameter is named `this`: a parameter like another, in `writes`), `m04a`–`e` (every `returns.kind`), `m05a`–`f` (`narrow-field` on `Z`, `C`; none on `I`, `J`; `[B` is `narrow-array`; the order `shift, division, narrow-array, narrow-field`; a hazard in an unreachable statement), `c26` (`in_range` of a constructor's narrow parameters), `v35` (a value parameter written is rejected, never listed).
6. Shapes: `s01` to `s13` pin `R` and `W` of `resetRow`, `setLeaf`, `fill`, `copy`, `sum`, `writeX`, `writeBoth`, `readBoth`, `mk`, `setPt` and `last` as section 11 gives them, `check.index` as a read of the array itself, a dead write as no write; every accepted probe pins its shapes too (`P0.b.w[*]` after a chain of moves, `P2.pt` for the copy in `v01`).
7. M3 verdicts: `x01` to `x10` (examples 2 to 9) are the text's; the sets of M3-T3a, M3-T3b and M3-T1c and the 992 goldens run in the gate.

**Tried and not broken** (each is a probe above): the three routes by which `this` could leave a value constructor without `L` (a copy of `this` to a local, a field of a fresh object that is then dropped, the holder read back and written through); a store whose base is the receiver through a copy made before `this` was rebound; the second move of a fresh root after the first rewrote its path, through two levels; a part of a fresh root returned after the root moved; the copy of a value-class object that is then written (rule 4 in a static method); the forest on 84 accepted methods with shared value-class objects on every second input; an index step and a field step at the same position (they never equal; the text's reasoning holds since a root has one type); a `const` of an open class in a `nullcmp` with no local of it; the flow of a value class into a value class.

**Notes, no fixture fails.**
- **N1 (the text).** A method that names an open class *and* stores a parameter into a field (`t06`: `Base t = null; b.w = a;`) is `UNSUPPORTED_TYPE` alone in the product (the analysis is not run over it, as in M3) and `UNSUPPORTED_TYPE, ALIAS_STORE` in the prototype. Section 3 says the method is rejected and says nothing about the other reasons; a fixture header derived from the text could say either. Both reject; the manifest is the same but for the reason set. A sentence in section 3 would settle it (the product's reading is M3's and the conservative one for the emitter: no resolution is computed over a type the model lacks).
- **N2 (M4-T2b, L31).** A `new` whose constructor never runs: `c23` moves the incomplete object into `this.b`, `c24` reads its unset `w`. The product accepts both (rule 1 of "Definite assignment" is about the receiver only), and the value model has no value for the unset field (the prototype's model refuses to store it). The lifter writes no such document (L31, which the verifier's uninitialized types back), and M4-T2b's call row completes the object; the pins carry the product's verdict with `rests_on_L31` in their names. M4-T2b's reviewer may ask whether the checker should refuse a `new` that no constructor call follows, which would make the model's claim hold for hand-made documents too.
- The prototype of M4-T3a cannot read `block`, `switch` or an outline, and takes a static `<init>` for a constructor (`m03a`, `m03b`); the product follows 2.3 (the receiver by the count of the parameters), as decision "M4-T1b" says.

**The reviewer step: the set of M4-T1a brought to M4-T1d.** `make gate` on `9c6e86f4` (this review's first commit; host load about 4, the probe's factor 1.00) stopped fail-fast at `review fixtures: M4-T1a`, FAILED (1), 14.3 s: seven `FAIL consumer:` lines. That set (the reviewer's, 2026-10-05) pinned the state before this task: the checker *stops* naming M4-T1d on every document with an object. Since M4-T1d the checker judges the objects, so the five guarded documents that have no call of M4 (`m4-throw`, a throw alone, a class type as a parameter, as a local with a null const, a null const in a `nullcmp`) get a verdict, and `m4-objects` and `m4-dispatch` stop it with M4-T2b. `tools/Review4.java`'s `Guard.checkerTask` is now null for the five (a verdict is required, a stop is the failure) and `M4-T2b` for the two; the emitter's stop with M4-T4b is required for all twelve as before; the README says so. The set alone: `all ok (30 checks)`, 3.6 CPU s. It is the expected red of a pin of the previous state, not a defect of the change; the builder's two gate runs show no row for this set (`docs/notes/M4-T1d-gate.md`), which the operator may want to look at (a memo key that the install's `own` jar is not part of would explain it). Everything else that ran in that gate was ok: `M4-T1d` 18.7 CPU s (factor 1.00), `M4-T3a`, `M3-T3b`, `M3-T3c`, `M3-T6`, `M3-D2spike`, `M3-S1`, `M3-T12`, `M2-*`, `M1-S1`, `M0-T5`, the generated code, conformance and `diff --profile quick`; `M3-T1c` and the determinism check were cancelled by the stop (total 336.7 s of 600). The second run, after the step, is recorded below.

**Gate, run 2 on `3c6b9a68` (after the reviewer step; host load about 4, factor 1.00 to 1.03): FAILED at `review fixtures: M3-T18`, FAILED (1), 0.1 s, total 273.0 s of 600, exit 2.** Every other step that ran is ok: `M4-T1a` 3.9 CPU s, `M1-S1` 38.7, `M2-T6a` 17.1, `M3-D2spike` 36.3, `M3-S1` 19.9, `M3-T12` 17.0, `M3-T1c` 25.9, `M3-T3b` 33.5, `M3-T3c` 28.3, `M3-T6` 22.3, `M4-T3a` 26.0, the build of the generated code, conformance, the determinism check, `diff --profile quick`, coverage, licenses; the two steps that the stop cancelled are `golden IR and Lean of the fixtures` and `evidence --all` (`M4-T1d` itself ran in run 1: 18.7 CPU s, ok; the other review sets were memoized from run 1). The failure: `tools/patches.py` of the M3-T18 set says `stale, the patch does not apply to the tree: error: patch failed: frontend/own/src/main/java/achates/own/MethodAnalysis.java:69` for the two `java-patch` entries of the checker, `own-off-alias-store-params-borrowed` and `own-off-alias-store-fresh-allocations` (`mutation/patches/own-off-alias-store-*.patch`): they add a line beside `private final SortedSet<Integer> reads`, which this change retyped to `SortedSet<Shape>`, and one in `move`, where `write(owner)` is now `write(q)` of the slot. The two lift patches apply. **This is the one thing that keeps the merge gate red, and it is not in the diff's own paths: the M3-T18 README says a stale patch is refreshed by a builder (as M3-T15a did), and the refreshed patch must plant the same bug** (a store of a parameter-rooted path accepted once per slot) **against the new code**: the hunk at line 69 moves to the two `SortedSet<Shape>` lines, and the hunk in `move` to `write(q)` after `Path q = owner.plus(step)`, with `movedSlots.add(q)` taking a `PathStep` slot. Filed in `STATUS.md`, "Findings", for the builder and the operator; the verdict on the checker does not change (a patch of the mutation harness is evidence about the checker, not a rule of it).

**Observation for the operator.** The builder's two gate runs (`docs/notes/M4-T1d-gate.md`) show no row for `review fixtures: M4-T1a` or `M3-T18`, though both declare `cli` (and M3-T18 `path frontend/own/src/main/java`) in their `reads` and both are red for the change. Run 1 of this review found them at once, so they were not memoized here; why they did not run for the builder is worth a look (`docs/notes/M4-T1d-gate.md` lists the rows that ran).

**Gate.** `make t0` before each commit; the set alone 17 CPU s.

## Since M4-T16c (reviewer, 2026-10-06; the set at M4-T16c's merge of `main`)

M4-T16c's merge gate stopped at `review fixtures: M4-T1d`: "the prototype differs from the product on 7 lines, not the 2 that
the review recorded". M4-T16c extends the prototype of `docs/notes/ownership-m4` to leaf classes (`docs/ownership.md` sections
3 and 8), and the checker takes them only from M4-T16d (section 0, "Who builds what"). So wherever a probe names `p.Base` (kind
`class`, super `java.lang.Object`, no subclass in its document), the product rejects it with `UNSUPPORTED_TYPE:Lp/Base;` and the
prototype gives the leaf rule's verdict: `t01_open_Base`, `t03`, `t04`, `t05` and `t07` accept or drop the `Base` reason, and
`t06` (N1's probe) is now `ALIAS_STORE` alone in the prototype. Each of the six prototype lines is what sections 3 and 8 give
(`closed_world` where the activation names `Base`; none for `t04`, whose only mention is a `const null`, item 7).

- **The count of 2 became `expected/notes.txt`, line by line,** with both sides of each difference, in two groups: `standing`
  (`m03b`, the static `<init>` of the third note above; N1) and `until-M4-T16d` (the six). A note not in the file, a line not
  seen, and a line of `until-M4-T16d` whose product side rejects no class that the prototype calls a leaf class each fail. M4-T16d's
  merge must therefore turn the six into agreements and empty the group; `run.sh` still pins the count, now against the file.
- **N1 is kept by a new probe, `t06b`,** the same method with `Node` (open by its cycle, which no leaf rule changes): the product
  `UNSUPPORTED_TYPE:Lp/Node;` alone, the prototype that and `ALIAS_STORE`. It is built last, so that no other probe's line number
  moves; the pin gains its one line and nothing else changes.
- **Nothing else moved:** 213 of 213 expectations, the pin (1,066 lines), the JVM against the model on 84 of 87 accepted methods,
  the eight faults and the six plants. The set alone: 16.1 user + 1.2 sys CPU s, 11 s wall.
- **Power of the new check** (scratch copies of the set): the prototype of `main` (before M4-T16c) fails it seven times (`t06`'s
  old line is new, the six are not seen); `t06b` or `m03b` moved into `until-M4-T16d` fails (no leaf class rejected); a dropped
  line fails (a new note); a line that no longer matches fails (not seen).
- **Gate** (`make gate` once on `d60e95b3`, branch `M4-T16c` after the merge of `main`; host load 1.2 at the start, 9.2 at the
  end): **ok, total 376.0 s of 600**, exit 0, nothing over budget, over cap, failed or cancelled. Log
  `build/review-logs/gate-m4t16c-merge.log` (git-ignored). The rows that ran fresh:

  | Step | Result | seconds / budget | CPU s |
  |---|---|---|---|
  | `review fixtures: M4-T1d` (this set) | ok | 123.9 / 406.5 | 45.7 (factor 1.00; cap 60; about 17 alone) |
  | `review fixtures: M1-S1`, `M2-T6a`, `M3-D2spike`, `M3-S1`, `M3-T12`, `M3-T18`, `M3-T1c`, `M3-T3b`, `M3-T3c`, `M3-T6`, `M4-T3a` | ok | 0.2 to 177.2 each | 0.0 to 56.8 each (the largest `M1-S1`, factor 1.00) |
  | `golden IR and Lean of the fixtures` | ok | 14.2 / 265.6 | 7.0 |
  | `build of generated code` | ok | 44.2 / 540.6 | 21.6 |
  | `determinism check (extract, lean twice, cmp)` | ok | 55.9 / 281.5 | 26.8 |
  | `diff --profile quick, fixtures + generated` | ok | 31.8 / 496.3 | 13.2 |
  | `evidence --all` | ok | 16.6 / 251.0 | 12.2 |
  | `conformance --profile quick`, `coverage rule`, `licenses`, `make check-roles`, `make check-promise`, the lints and builds | ok | 0.0 to 11.5 each | |
  | the other review sets (`M4-T16c`, `M4-T16b` and `M4-T1a` among them), `M1-T4b` and `M3-T2` (timed) | ok (memoized) | | |

## Since M4-T16d (reviewer, 2026-10-06; the reviewer step of M4-T16d's review)

M4-T16d's checker takes leaf classes, so the six lines of `until-M4-T16d` became agreements with the prototype. The expectations
were read again from `docs/ownership.md` sections 3 and 8: `p.Base` is an owned leaf class (rule 2: a scalar field that is not
final); `t01_open_Base`'s `use`, `t03`'s `newBase` and `t07`'s `dirty` are accepted with `closed_world` (a parameter, and a `new`
with its local, name `Base`); `t04`'s `nullConst` is accepted without it (a `const` names no class, item 7); `t05`'s `several` is
`UNSUPPORTED_TYPE:Lp/Node;` alone; `t06`'s `typeThenAlias` is `ALIAS_STORE` (the rules run over it now; N1 stays on `t06b`). The
probes keep their names. `expected/probes.txt` moved on those six methods and gained the `FACTS` lines of `t03` and `t06`;
`expected/notes.txt` holds the two `standing` lines, and `judge1d.py` and `run.sh` know that group alone. The set passes on
`fc90f864` with the change (216 expectations, 94 of 97 accepted methods on the heap, eight faults, six plants), and so does
`make gate` (476.2 of 600 s; table in `docs/reviews/M4-T16d.md`).
