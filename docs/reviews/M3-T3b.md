status: approved

# Review request: M3-T3b — the checker v1, `frontend/own`

**Author:** builder-trusted, 2026-10-04. **Diff range:** `main...M3-T3b` (`main` merged at `48b9c67`). `plan/M3-tasks.md`, M3-T3b: "the checker against `docs/ownership.md`; find a program checker v1 accepts whose model diverges from the JVM after a later write. The set waits under its line" (`tests/fixtures/review/M3-T3b/`).

| File | Content |
|---|---|
| `frontend/own/src/main/**` | **The change under review.** `OwnChecker` (the entry, the closure of section 8, the entries), `MethodAnalysis` (sections 4 to 6, the iteration, the limits, the resolution), `Binding`, `State`, `Path`, `Root`, `Exprs`, `Scan` (callees, hazards, the numbers of allocations), `FunctionNames` (the `lean` name), `Manifest`, `ManifestWriter` (the form), `Checked`, `MethodResolution`, `StatementFacts`, `StmtAddr`, `Bound`, `Reasons`, `OwnException`. New module. |
| `frontend/own/src/test/**` | 14 test classes, 211 tests (and `LimitsTest`'s three deep ones); `T.java` builds IR by hand. |
| `frontend/own/build.gradle.kts`, `frontend/emit/build.gradle.kts` | The module's test inputs (the text, the emitter's token list, the goldens), a 2 GB heap for `deepTest`; `frontend/emit` gets `testImplementation(project(":frontend:own"))`. |
| `frontend/emit/src/test/.../OwnNamesAgreeTest.java` | The two namings (`FunctionNames`, `LeanNames` with `LeanEmitter`'s document rules) agree on 3,000 documents. |
| `docs/ownership.md` | **One new paragraph**: section 1, "Limits" (1,000,000 judgements, 100,000 levels, then no manifest; a refusal of the document and not a verdict). No rule, no `assumes` word, no comparison changes. |
| `docs/decisions.md`, `docs/notes/own-t3b.md`, `docs/notes/own-t3b/**` | Decision "M3-T3b" (seven items); what was checked and what the checks found; the scratch comparison with the prototype (`CmpProd`) and the planted faults (`mutants.py`). |
| `STATUS.md` | The Done line, the gate, findings for M3-T3c and M3-T4b. |

No fixture, golden, `plan/**`, `docs/promise/**`, `docs/fixture-format.md` or `docs/naming.md` is edited; no word of `assumes` is added: not a promise change.

## Spec sections implemented

- `docs/ownership.md` sections 1 (the promise, the entries, the new limits), 2 (the value model, as the analysis keeps it), 3 (types), 4 (bindings, the two events, covering, the index rule), 5 (the table of statements, the iteration with the last pass's sends), 6 (the seven rules and their codes), 7 (reasons and their order), 8 (the manifest: members, `assumes` order, `reads`/`writes`, hazards, callees and the closure, the form, the example byte for byte), 9 (the resolution).
- `docs/naming.md` "Names", "Overloads", "Functions under functions" (for `lean`); `docs/ir-spec.md` 2.2, 3, 3.5 and the rules V-ELEM-1, V-HEAP-1, V-NN-1, V-IDX-1, V-NEW-1, V-USE-2, V-CALL-1/2, V-LBL-1 that the checker relies on; `docs/promise/assumptions.md` section 4 (the words).

## What to attack

1. **Programs that the prototype's generator does not make.** The module agrees with the prototype on 8,119 methods and with the reviewer's 12 files byte for byte (`docs/notes/own-t3b.md` section 2), and the prototype agrees with the JVM on what it generates. The generator has no `switch`, no outline in a loop, no `continue` to an outer loop past an inner one, no chain of moves in a loop, no more than the shapes of `GenOwn`. A program of that kind that the module accepts and whose model diverges from the JVM is the finding this review is for.
2. **The iteration's termination** (`docs/notes/own-t3b.md` section 4): the transfer is not monotone at one step; the argument is the reviewer's of M3-T3a (stale is sticky; a rewritten binding has a longer path). The module cannot hang (the step limit cuts it), but it should not need to. Is there a loop whose head alternates?
3. **The limits** (section 1 of the text; `MethodAnalysis.MAX_STEPS`, `MAX_DEPTH`; `LimitsTest`): is a refusal of the whole document the right answer, and are 1,000,000 judgements and 100,000 levels the right numbers? 2.2 µs a judgement on C1; a nest of ten loops judges the innermost statement 1,000 times.
4. **A use of an unassigned local is an `IllegalStateException`** (`MethodAnalysis.use`): V-USE-2 says it cannot happen. Is there a valid document in which the analysis reaches a use with no binding?
5. **The names.** `FunctionNames` is a second implementation of the emitter's naming. The overload suffix is spelled only for `Z`, `I`, `J` (as `docs/naming.md` says), so a document with an accepted overload that has another type is refused as a whole, as the emitter refuses it. Is that the right place for the refusal until M3-T4b spells the rest?
6. **The resolution for M3-T4b**: the address of a statement, the entries in `⊥`, the numbering of the roots (V-LBL-1 order), and whether it holds what section 9 lists.

## Evidence

- `./gradlew :frontend:own:test`: 211 tests, about 4 s; `:frontend:own:deepTest`: 3 tests (the real limits), 8 s; `:frontend:emit:test --tests achates.emit.OwnNamesAgreeTest`.
- `docs/notes/own-t3b/run.sh` (scratch; needs the kit and the prototype built beside it): `files javac|ecj` on `tests/fixtures/review/M3-T3a/*.java` (0 mismatches, the lines are the reviewer's `expected/` byte for byte), `random` (8,000 methods, 0 mismatches). `mutants.py`: 55 planted faults, 54 killed, one equivalent.
- `make t0` ok on every commit. `make gate` (`main` merged): FAILED only over budget, 607.8 s, every step that finished ok; the sets `M3-S1`, `M2-T3a`, `M1-T3`, `M2-T6a`, `M3-T3a` were cut, and the last two run alone are ok (`STATUS.md`, "Last gate"). `AFFECTED=1 make deep` is not run here.

---

## Review, round 1 (reviewer, 2026-10-04)

**Diff read:** `git diff main...M3-T3b` on `frontend/own/**`, `frontend/emit/build.gradle.kts`, `frontend/emit/src/test/.../OwnNamesAgreeTest.java`, `docs/ownership.md` (the one paragraph "Limits"), `docs/decisions.md`, `docs/notes/own-t3b.md`, `docs/notes/own-t3b/**`, `STATUS.md`; `docs/ownership.md` whole (sections 1 to 12), `docs/ir-spec.md` 2.5, 3.3, 3.5, 4 ("Assigned", "Calls"), 10, 10a, 10b (V-USE-2, V-NN-1, V-IDX-1, V-STORE-1, V-CALL-1, V-OUT-1, V-LBL-1), `docs/fixture-format.md` 3, 4, 6, 8. No fixture, golden, `plan/**`, `docs/promise/**` or `docs/fixture-format.md` change; no new `assumes` word; the one text change (section 1, "Limits") adds a refusal and no rule.

**The property.** For every method `OwnChecker` accepts, the value model of section 2 and the JVM end the same way and agree on every execution that satisfies `A` (the result, every parameter's final value, the exception class, the shape rule), `writes` holds every parameter an execution writes, and the entry's members are section 8's; for every method it rejects, the reasons are the codes and lines the text gives; and the resolution of section 9 names, at every use, the object the local holds.

**The judge.** The set `tests/fixtures/review/M3-T3b/` (README there). The product lifter refuses arrays until M3-T1c, so the documents come from the author's scratch lifter (`docs/notes/ir-spec-check-m3/src`) and the judge is the product on their bytes: `tools/Judge.java` runs `OwnChecker.check`, compares each method's verdict and reason set with its header part, runs every accepted method with `int` and `int`-array parameters on the JVM and in the author's value model `OwnModel` on inputs that satisfy `A` (the model's dynamic binding at every use is compared with the product's resolution entry), computes `assumes`, `hazards`, `callees`, `returns`, `externals` and `lean` again from the IR, and pins the manifest's lines under `expected/<compiler>/` for javac, ECJ and kotlinc. A disagreement between the author's prototype and the product is printed as a note: there was none on any program of this review.

### Findings

**None that breaks the property.** No program of this review made the product accept a method whose model diverges from the JVM, report a reason the text does not give, or write a member section 8 does not. What was tried, by the request's questions:

1. **Programs the generator does not make.** `tools/Gen3b.java` writes nested loops with labeled `continue` and `break` to the outer one, `do`/`while`, labeled blocks, `switch` with fall-through inside loops, returns hoisted out of nested loops, chains of moves in loops (a fresh row into a fresh matrix into `z[i]`), row reborrows made outside a loop and written inside or after it, and nests of 33 to 36 `if`s (an outline) inside loops. Under `--deep`, 300 programs of 10 methods under javac (563 accepted, 2,429 rejected, 8 refused by the lifter) and 200 under ECJ (384 accepted, 1,611 rejected) with 100 inputs a method, and 150 more programs of 10 to 12 methods in scratch runs (seeds 1000, 2000, 5000, 9000): **0 accepted methods on which the model and the JVM differ, 0 methods on which the prototype and the product differ**. Hand-written: `Switches.java` (10 methods), `OutlineLoop.java` (5, each with an outline in the loop's body), `Chains.java` (9), `Assigned.java` (7), `Lengths.java` (10), `Callees.java` (6), `Hazards.java` (4), `OverloadScalar.java` (6), `Shapes.kt` (6, kotlinc), and the twelve files of `review/M3-T3a` through the same judge (all ok, headers and JVM). Every verdict is the one I derive from sections 4 and 5 by hand (the comments in the files say how); the ones I first predicted wrong (`chainThenWriteAfter`, `doWhileMove`, `loopVarOnlyInLoop`) are rejects the text asks for (the loop's exit sends the head's join; event 1 after a move).
2. **The iteration's termination.** The transfer is not monotone at two steps, not one: the store of a fresh array into a slot whose array has no usable binding (the text's), and the same store when the *value* has no usable binding (`t` two paths or maybe-null: "nothing", a report). Neither can make a head alternate: a move changes only bindings of the moved array's type or deeper (its rows, and the paths covered by the slot, which are at least as long as the slot), and the slot's array is one level above, so whether the array of a slot is usable in pass n+1 cannot depend on whether the move happened in pass n; whether the value is usable depends on the head only through a join with `h₀`, and a stale or two-path binding stays so under that join (`makeStale` is never undone; a rewritten binding is longer than the one `h₀` holds). The fixpoint is sound without monotonicity: `h = h₀ ⊔ body(h)` is an inductive invariant as long as every step of the judged pass is a sound transfer from `h`, and in an accepted method it is (an unusable use is a report). The step limit stands behind this argument; no random or hand-written program reached it.
3. **The limits.** Measured with a scratch tool that finds the exact count by binary search on `MethodAnalysis.judge`'s `maxSteps`: a nest of twenty plain loops is 12,582,906 judgements (2^20 × 12; a loop whose bindings do not change takes two passes), refused in 1.8 s on C1; twelve loops each with a row reborrow are 450,382 (the first pass of each outer loop costs its inner loops three passes, the later ones two), accepted in 2.8 s; about 0.6 µs a judgement on C2. So the limit is reached by about seventeen plain loops or thirteen loops with reborrows, one inside the other, which no source a person wrote has, and the cost of hitting it is bounded by the limit (about 2 s). `PlainNest.java` and `LimitNest.java` pin the two sides. **The refusal is of the whole document**, `other(I)I` included: that is what section 1 says, and a method-level refusal would need a reason code the table of `docs/fixture-format.md` 6.1 lacks (the author's reasoning in `docs/notes/own-t3b.md` section 3). I note the cost for M3-T3c and the corpora: one pathological method in a class withholds the manifest of every method of its document; a reader of `achates scan` should see the method's name in the message, which it does. Not a finding against the text.
4. **A use of an unassigned local.** `Assigned.java`: a reference local assigned on every path to its use through a switch, a `while (true)` left by `break`, two arms, a loop left by `return` or `break`, an arm in `⊥` after a certain `NullPointerException`, and the dead arm of a null test. None reaches the stop. The argument holds in general: the analysis only prunes paths (`⊥` from a `Null` at a check or a null test, a jump, a return), V-USE-2 quantifies over every path of the structured IR, and a join with the unassigned binding is the identity, so a use after a join whose one side is unassigned has a V-USE-2 path with no assignment. The `IllegalStateException` is unreachable from a valid document.
5. **The names.** `OverloadScalar.java` pins the suffix for `I`, `J`, `Z` (`f_I_I`, `f_IJ_I`, `f_Z_I`, and `g_I_I` where the other `g` is rejected: the count is over every method of the document). `Overload.java` (no header) pins the refusal of a whole document for an overload with `[I` in the descriptor: the text (section 8, `lean`: "a document for which `docs/naming.md` refuses a name has no manifest") and the emitter agree, and the pin changes when M3-T4b spells the letters. The refusal is the right place until then: a manifest with a `lean` the emitter cannot write would fail `achates lean` later with less context.
6. **The resolution.** Every accepted method with `int` and `int`-array parameters: the model's dynamic binding at every use equals the product's entry (root and expressions, compared as the prototype spells them), the allocation roots are the text's numbering (the body first, pre-order, then the outlines; checked against an independent walk), and the moves are at the statements that move. The judge maps `StmtAddr` to the kit's JSON statements by the walk of section 9 (`body[2]/1[0]`, `outline3[0]`), through switch cases, blocks, loops and outlines.

Also tried: the twelve M3-T3a files under the product (all headers and JVM runs ok; the lines agree with the author's byte-for-byte claim); the Kotlin `Intrinsics.kt` of M3-T3a under the product; the manifest's form by eye on a 10-method document (expanded document, methods and entries; compact `returns`, lists and reasons; the digest of the bytes read); the first lines of every manifest against the digest of the bytes the judge passed. The reading of `MethodAnalysis` against the table of section 5 row by row found no gap: the uses, the kills after every assignment (a call and an allocation included), the `alen` rule at a row read and at a move, the covering with the one may-not-equal pair, the join with `⊥` as identity, the sends of the last pass only, the reasons' set and order, `reads` and `writes` on reachable statements, the callees from the IR, the closure.

### The set

`tests/fixtures/review/M3-T3b/run.sh .` alone, in the foreground: **0 failed**, 22 `ok` (11 files × javac and ECJ, every pin byte for byte), the random programs all ok, the two planted faults each seen by three or four files; 32 CPU s (30.6 user + 1.4 sys, 28 s of wall; the two deep nests cost the product 1.8 and 2.8 s each under C1 and are judged without the prototype, whose unbounded iteration took 10 s on the twenty loops). `--deep`: **0 failed**: the `.kt` under kotlinc ok and its pin byte for byte, the random programs above all ok, all twelve planted faults each seen by one to four files (about 10 minutes of wall, 12 CPU minutes, the power runs four JVMs at a time). `bin/achates fixtures lint`: 465 files, 0 errors (the set's nine headers among them; a `// judge: no-model` line is below the header, since the lint takes no unknown key). The set waits under its line in `STATUS.md` ("Waiting fixtures", `tests/fixtures/review/M3-T3b/`, the architect's entry of 2026-10-03). It starts Gradle (`:frontend:own:jar`), so the gate runs it after its Gradle build.

### The gate of this round

2026-10-04, `make gate` on this worktree with the set and this verdict in the tree, `main` merged at `48b9c67`, host load 8 to 27 (the probe factors 1.00 to 1.08): **FAILED only over budget, 602.0 s of 600, every step that finished ok, none failed, none `OVER CAP`.** One step was cut: `review fixtures: M3-T3b` itself, which the pool started on the last slice (53.3 s left; it had used 24.8 CPU s when the budget ran out: `OVER BUDGET`, not a failure). Alone, in the foreground, the set is ok in 28 s of wall and 32 CPU s (above). Not rerun (CLAUDE.md: a run that fails only over its budget counts; the merge gate decides). The lint and the fixture steps list the nine headers as waiting (`STATUS.md`, "Waiting fixtures") and the golden step as `missing ... no golden IR (not judged)`, as for every M3 review set.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  0.7        -        -
install the achates command                  ok                  0.2    598.9      0.3
achates fixtures lint                        ok                  0.9    598.1      0.7
achates fixtures build                       ok                  1.8    597.1      1.7
achates fixtures list                        ok                  0.7    595.2      0.8
no forbidden keyword in AchatesExec          ok                  0.0    594.4      0.0
mutation runner self-test                    ok                  2.5    594.4      3.3
make check-promise                           ok                  0.0    591.8      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    599.2      0.0
gradle build                                 ok                  3.1    598.1      0.8
golden IR and Lean of the fixtures           ok                 27.4     44.8      4.7
make check-roles                             ok                  3.4     29.4      0.4
review fixtures: M0-T3b                      ok                  9.8     39.7      3.0     1.00      3.0
review fixtures: M0-T4                       ok                 25.1     70.0      8.8     1.02      8.6
review fixtures: M0-T5                       ok                 92.6    359.0     22.6     1.00     22.6
review fixtures: M0-T6                       ok                106.8    500.7     23.6     1.00     23.6
review fixtures: M1-S1                       ok                 86.9    265.9     32.3     1.00     32.3
review fixtures: M1-S2                       ok                 46.4    124.6     14.4     1.00     14.4
review fixtures: M1-T1a                      ok                 88.1    447.4     22.9     1.00     22.9
review fixtures: M1-T1d                      ok                 87.0    201.3     19.7     1.00     19.7
review fixtures: M1-T2                       ok                 57.7    259.7     17.1     1.00     17.1
review fixtures: M1-T3                       ok                 50.2    239.3     12.1     1.00     12.1
review fixtures: M1-T6                       ok                114.0    471.9     30.8     1.00     30.8
review fixtures: M2-S1                       ok                 28.1     82.0     14.9     1.02     14.6
review fixtures: M2-T1a                      ok                102.9    446.8     29.4     1.00     29.4
review fixtures: M2-T1c                      ok                 42.3    113.5     10.9     1.00     10.9
review fixtures: M2-T1d                      ok                 66.4    514.4     29.4     1.00     29.4
review fixtures: M2-T1e                      ok                 49.5    393.6     23.9     1.00     23.9
review fixtures: M2-T2a                      ok                 69.7    178.0     18.3     1.01     18.0
review fixtures: M2-T2b                      ok                 71.8    581.9     29.0     1.00     29.0
review fixtures: M2-T3a                      ok                 62.8    510.0     15.9     1.00     15.9
review fixtures: M2-T3b                      ok                 82.3    343.3     39.5     1.00     39.5
review fixtures: M2-T6a                      ok                 26.0     36.9     11.8     1.00     11.8
review fixtures: M3-D2spike                  ok                117.5    357.5     29.8     1.00     29.8
review fixtures: M3-R2                       ok                 81.0    582.1     27.2     1.00     27.2
review fixtures: M3-S1                       ok                 37.9     77.9     17.2     1.00     17.2
review fixtures: M3-T11                      ok                 63.3    235.1     11.9     1.00     11.9
review fixtures: M3-T12                      ok                108.8    581.5     15.1     1.00     15.1
review fixtures: M3-T13a                     ok                106.9    342.7     18.1     1.00     18.1
review fixtures: M3-T1a                      ok                 88.5    171.2     33.6     1.00     33.6
review fixtures: M3-T3a                      ok                 46.8    172.6     23.1     1.01     22.7
review fixtures: M3-T3b                      OVER BUDGET        53.4     53.3     24.8
build of generated code                      ok                 24.3    582.2      8.5
conformance --profile quick                  ok                 15.9    188.6      4.9
determinism check (extract, lean twice, cmp) ok                 70.7    108.1     11.0
diff --profile quick, fixtures + generated   ok                 42.8    557.7     13.6
coverage rule (achates coverage)             ok                  1.6    594.4      1.1
evidence --all                               skipped (M3)          -        -        -
```

### Verdict

**Approved.** The checker follows the text where the text is right, and the text's rules kept the JVM and the model together on every program this review could make. The two document-level refusals (the limits, a name without a letter) are what the text says and are pinned so that the next change meets them.
