# The emitter for M3 (M3-T4b): arrays as values, roots, and what was checked

Written by builder-trusted, M3-T4b (2026-10-04). The text of the emitter's output is `docs/naming.md`, "Arrays, narrow types and the checker (M3)"; this note is the design behind it, what the code reads from the checker, what was checked and how to repeat it, and the findings.

## 1. The design in one page

**The checker is run by the emitter.** `LeanEmitter.emit(doc)` validates `doc`, writes it to bytes, reads those bytes again (so that no node of the tree stands at two places) and calls `OwnChecker.check(bytes)`. A method whose manifest entry is `ACCEPTED` gets a function; a `REJECTED` one is listed in `Funs.lean` with the checker's reasons (`Emitted.Source.CHECKER`), and a method the lifter refused with the lifter's (`Source.LIFTER`). The emitter compares the Lean name it computes with the entry's `lean` and fails on a difference (the two implementations of "Names" are one test apart, `OwnNamesAgreeTest`). It does not read the bytes of a manifest file (`achates lean` checks the digest and the `lean` names): see section 5, item 1.

`Deferred` (M3-T1c's stand-in) and its test are gone, and with them every `default -> throw ... M3-T4b` of `Flow` and `Translator`.

**The value model, in the code.** `Heap` is the checker's resolution for one method (`MethodResolution`, `StatementFacts`) attached to the *nodes* of the method (identity map; `StmtAddr` is the checker's key). It answers:

- which roots the function keeps as variables (`roots`: `«#P<k>»` for a reference parameter, `«#A<n>»` for an allocation), and which of them are the written parameters (`written`, in parameter order, from the entry's `writes`);
- `access(stmt, local)`: `Via(root, steps)` when the resolution shows a usable `Ref` path for that local at that statement, `Own(local)` otherwise (a statement the checker found unreachable has no entry; a `Null` binding is the local's own value, `none`);
- `allocated(stmt)` and `moved(stmt)`: the root that an allocation makes and that a move places.

`Flow` has the roots as variables after the parameters and locals, and one function for what a simple statement reads (`uses`) and assigns (`defs`), so liveness, `written` and `mentioned` (hence the parameters and results of loops, outlined blocks and join points) follow the roots with no other change. A `return` reads the roots of the written parameters. `Translator` writes the statements (`assign`, `store`, `array`, `descent`, `ascend`).

**Reference locals are snapshots.** Their nullness and their length are the identity of the object, and no write changes either; so `check.nonnull`, `check.index`, `alen`, `nullcmp` and the copy `assign x (load y)` read the local's variable. The contents are read and written along the resolution's path from the root. This is why no path is needed for a check, and why `alen(x)` in the expression of a path (`docs/ownership.md` section 9, `JoinLen`) is the local's variable and not a binding that does not exist at the join. The argument that a snapshot of a usable binding is never stale where it is read for its identity: a store that replaces the object at a location makes every binding that goes through the location stale (the move), and a use of a stale binding is `AMBIGUOUS_PATH`, so an accepted method has no such use. A statement in the unreachable state is written over the snapshot too, but it runs in no execution.

## 2. Things learned by reading

- `StatementFacts.uses` has an entry for every local a statement *uses* in the sense of `docs/ownership.md` section 4 (an `alen` in a condition, a check, a null test too), not only for the ones whose contents it reads. The emitter looks up only the content accesses (heap read, store, `return` of an array).
- `MethodAnalysis` records the facts in the last, judged pass of a loop only, once for each statement address. An outline is the target of exactly one `outlined` statement (V-OUT-1), so an address is visited once.
- `Scan` numbers the allocations in the order of the text (`allocations.size()` at the statement), body first, then each outline; the root of an allocation is `A(n)` with that `n`, taken from `facts.allocates`, not recomputed.
- A multi-dimensional allocation needs the type of the array object written: `let arr1 : _root_.JArray (_root_.JArrayRef _root_.JInt) ← _root_.Java.multianewarrayI n [m]`. Without it Lean unfolds `JArrayRefN T rest.length` in some places and not in others (`docs/naming.md`, "Arrays (M3)").
- `Bridge.respondOn` takes the format types as *terms* (`Bridge.Ty.arr Bridge.Ty.int`); the result type `Comps (ret.toList ++ ws)` unifies with the function's `JResult (A × B × C)` by unfolding, no ascription needed (built in `ArraysRunTest`). `Bridge.respond` stays for methods over `Z`, `I`, `J` that write nothing, so the goldens of M1 and M2 do not change.
- Lean's `partial_fixpoint` builds the loops over arrays with the sealed runtime, as for `int`: no program of the fixtures or of the examples needed fuel.
- The Java names the emitter can write are all `sealed def`s of `lean/AchatesExec/Java` (`RuntimeNamesTest` compares the sets).

## 3. What was run

All with `--with-waiting` (the fixtures of M3 wait for the seven tasks), against the JVM, by `achates diff --profile quick` on the tree at the commit that carries this note, with the `Unit.Shape` plumbing of section 5, item 2 supplied from outside the tree (a patched `DiffUnits` class first on the class path; `docs/notes/emitter-m3/adiff.sh`):

- `tests/fixtures/java`: 3,840 methods in 477 units, 3,838 pass, 2 fail; `tests/fixtures/kotlin`: 1,755 methods in 209 units, 1,754 pass, 1 fail. The three failures are one method, `PitNullLocalUse#afterLoop(I)I` (javac, ecj, kotlinc): a loop of `n` turns before a `NullPointerException`, `n` up to 2^31 - 1, so the JVM answers and the model is still looping at the 2 s timeout (D13: 370 ns a turn). Every one of the 346 mismatches is `jvm: throw NullPointerException, model: timeout`. Not the emitter's: finding for the test writer (a `bound` for `n`).
- The reviewers' array programs (`tests/fixtures/review/M3-T3a`, `M3-T3b`, `M3-T3c`, `M3-T1c`): see section 4.
- `ArraysRunTest`: the six Java examples of `docs/ir-spec.md` section 11 that have a source (`m3-arrays`, `-narrow`, `-new`, `-null`, `-stack`, `-refused`), 24 methods modeled, 3,600 input lines, run in the model and by reflection on the compiled source, the post-state of the written parameters included; and 13 small hand-written methods with the outcomes worked out from JVMS 6.5 (a move, a path two deep, a fresh array returned, an unreachable read, `multianewarray` with a negative count, `byte`, `short`, `char`).
- `ArraysTest`: the text of each statement; `RuntimeNamesTest`; the goldens (section 6).

## 4. The reviewers' programs

`achates diff --with-waiting --profile quick` (with the shapes from outside the tree) over the reviewers' sets that hold array programs:

- `tests/fixtures/review/M3-T3a`: 114 methods in 25 units, 92 pass, 22 fail (11 methods, javac and ECJ), 20,912 rows, 3,438 mismatches. `M3-T3b`: 77 methods in 17 units, 55 pass, 22 fail, 13,052 rows, 2,336 mismatches. In every failing method the number of mismatches equals the number of rows on which the model times out (the line "N mismatch(es) in all" against "K model timeout(s)"), except `Closure#fact(I)I`, where six more rows are the JVM's `StackOverflowError` (`fail: stack-overflow`, assumption A8) against a model that goes on recursing. The cause is the one of section 3: a loop driven by an `int` parameter up to 2^31 - 1 turns and no `bound:` in the header (`AllocAgain`, `JoinLen#lenOfParamInLoop`, `LoopPass`, `NullFlow#freshRows`, `OuterSend`; `Assigned#viaLoopBreak`, `Callees#callerInLoop`, `Chains`, `OutlineLoop`, `Switches#switchInLoop`, `ShapesKt` under kotlinc). **No row has two different answers.**
- `M3-T3c`, `M3-T2`, `M3-T6`, `M3-T16b` have no judged `ACCEPT` method. `M3-T1c` cannot be run: its `Depth.java`, `Kt.kt` and `NullIf.java` have 59 `bound-target` header errors, which `fixtures build` reports before any run (a reviewer's file; `bound: n` on methods that have no parameter `n`).
- Two files of my own, `docs/notes/emitter-m3/Adv1.java` and `Adv2.java`, run with `scratch.py`: 44 methods written to press the paths (a move followed by a write through the same local, a reborrow written through its alias, three dimensions, a row of a fresh array returned, a division in a step of a path, an early `return` in two nested loops that writes two parameters, `continue` and `break` to outer labels, `switch` on an element with a `continue`, narrow element types, a `length` in the index of a path). 39 of them modeled and 5 rejected, each with its reason (`ALIAS_STORE` for the swap of two rows, `NULL_ELEMENTS` for `new int[n][]`, for a method that returns it and for a maybe-null local, `AMBIGUOUS_PATH` for a local that is `a` or `b`); 5,190 rows (120 for each method of `Adv1`, 150 of `Adv2`). Every row equal, except that `chars(n)` with `n = 2^31 - 1` is killed by the memory limit in the model (the JVM answers `OutOfMemoryError`: assumption A9, `no_oom`), after its first 142 rows.

## 5. For the operator, the architect and the next sessions

1. **A manifest edited by hand.** `achates lean` takes the manifest's digest and `lean` names; the emitter takes the checker's answer for the same document. A manifest whose digest and names are right and whose verdicts differ from the checker's is accepted by `lean` and ignored by the emitter. If that should be an error, `LeanCommand` (untrusted) compares `Checked.manifestBytes()` with the file, or `Emitted` gets the manifest text. Not done: it changes nothing in what is modeled.
2. **`DiffUnits` gives no `Unit.Shape`.** `achates diff` on a fixture unit with an array parameter is an error of the run ("the unit does not say which parameters the method writes", `Diff.runMethod`), because `frontend/cli`'s `DiffUnits.fixtures` builds its `Unit`s without the shapes; only `EvidenceJudge` reads the manifest's `writes`. Until a builder adds them, every array fixture is an `error` in the gate's `diff` step and its `diff+monitor` evidence has no result, as soon as the fixtures are active. `docs/notes/emitter-m3/diffunits-shapes.patch` is the change (`git apply` clean on this tree): the shapes of the array methods of the unit, from the manifest's `writes` and the parameters' names in the IR. With it the run of section 3 passes.
3. **Overloads that differ in a narrow or array type** are refused as a whole, as before M3-T4b (`docs/naming.md`, "Overloads": the suffix has the letters `Z`, `I`, `J`; `docs/notes/own-t3b.md`): `static int sum(int[])` next to `static long sum(long[])` gives the document no manifest. Not soundness; a coverage gap for the architect.
4. **Fixtures whose loops are driven by an `int` parameter without a `bound`** (`PitNullLocalUse#afterLoop`, `review/M3-T3a/OuterSend`, …) fail the differential by timeout of the model, not by a wrong answer. Findings for the test writer.

## 6. How to repeat it

```
bin/achates fixtures build --with-waiting --out build/fixtures
docs/notes/emitter-m3/adiff.sh diff --with-waiting --method=all --generated=0 --profile=quick tests/fixtures/java    # scratch launcher: see section 5, item 2
docs/notes/emitter-m3/scratch.py File.java ...      # any Java source: javac, extract, check, lean, lake build, jvm-run against the model's executable
./gradlew :frontend:emit:test
bin/achates fixtures golden        # 7 Lean packages differ from the committed goldens; IR and manifest goldens do not
```

`adiff.sh` compiles a copy of `DiffUnits` with the patch applied into `build/t4b/patch` and runs the installed CLI with that class in front; it changes nothing in the tree, and runs the CLI as it is once the patch is in the tree.
