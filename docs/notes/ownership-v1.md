# How `docs/ownership.md` was written and checked (M3-T3a)

M3-T3a (builder-trusted, 2026-10-03) wrote the spec of the checker (`docs/ownership.md`), no code of `frontend/own`. This note says what the text rests on, what was tried against it, and what the next tasks take from it. The decision is "M3-T3a" in `docs/decisions.md`.

## 1. What was inspected

| Source | What was taken |
|---|---|
| PLAN §6.2, §7, §9.2, §13, D4, D10, D12, D14 | the manifest's members, the rules and their codes, the monitor's four rules, the hazard flags |
| `docs/ir-spec.md` 3.1 to 3.3, 4, 5, 7, 10b, L22 to L29, A10 | what the checker reads: statement forms, V-ELEM-1 (an array operand is a local), V-HEAP-1 (a heap read, a store and an allocation are statements), V-NN-1, V-IDX-1, V-USE-2, the refusal rows, the Kotlin intrinsics as `check.nonnull` |
| `docs/promise/{assumptions,same-behavior,soundness}.md` | the words and their order (`assumptions.md` 4), `writes` and `returns.updated` (`soundness.md` 3.3), the shape rule (`same-behavior.md` 3.1, item 4), the "null equals no model value" rule (2), the digest (`soundness.md` 1) |
| `docs/naming.md` "Arrays (M3)" | the model has no heap: `JArray` is a value, a store returns the new array, `JArrayRef` is `Option` |
| `docs/fixture-format.md` 3.2, 3.3, 6.1, 6.2 | the spelling of reasons, the `rule:` tokens, the code-to-evidence table |
| `tests/fixtures/CATALOG.md` section 3 | the planned ownership fixtures, to keep the rules and the names next to them |
| the JVM (Temurin 21.0.12.1) | five facts the rules rest on, section 2 below |

## 2. JVM facts the rules rest on

`docs/notes/ownership-v1/Facts.java` (`javac Facts.java && java Facts`; five short programs):
1. `m[0] = m[1]; m[1][0] = 9;` gives `m[0][0] == 9`: a row store copies the reference, so a write through either name is seen through the other. This is `ALIAS_STORE`.
2. `t = new int[4]; n[0] = t; t[0] = 1;` gives `n[0][0] == 1`: a local still names the array after it is stored, so the move has to rebind the local (PLAN §7) and a write through it has to reach the slot.
3. `u = p[0]; p[0] = new int[2]; u[0] = 7;` gives `p[0][0] == 0` and `u[0] == 7`: a store into a slot detaches the old row, and a local that names it keeps it. A path that goes through the slot would lead to the new row, so such a local is unusable (section 4, event 2).
4. `new int[3][2]` makes three distinct rows.
5. `w = q[i]; i = 1; w[0] = 8;` writes `q[0]` when `i` was 0: the local keeps the row, and a path `q[i]` evaluated at the use would write `q[1]`. This is event 1.

## 3. The design, and what was weighed

**The model.** The Lean model has no heap, so the checker must say when a heap-free model is the JVM. The text defines the *value model*: roots (the parameters' entry objects and the fresh allocations) hold trees by value, a reference local is a *binding* (a root and index expressions evaluated where the binding is used), a move transfers a fresh tree into a slot and rewrites the bindings. The emitter's job (section 9) is to compute that model; the checker's job (sections 4 to 6) is to accept only methods for which it equals the JVM. It follows PLAN §7's own picture ("each reference-typed local is bound to a static path... locals behave like Rust reborrows") and makes it exact enough to attack.

**Alternatives that were rejected.**
- *A local is a copy of its row* (a value). Then `m[i][j] = x` loses the write and `t = a; t[0] = 1` does not reach `a`. The catalog's accept fixtures (`OwnLocalReborrow`, `OwnNestedRowWrite`) could not be accepted.
- *Rust's exclusivity* (no two live reborrows may overlap). Sound, but it needs an overlap test between `m[i]` and `m[j]` with a code for the conflict, and none of the four codes of M3 says "two live reborrows"; macro bindings make two overlapping reborrows harmless, since both read and write the same tree.
- *Capture the index when the reference is loaded* (PLAN §7). The emitter would have to bind a fresh variable at each row read, and the checker would have to carry its identity through joins. v1 keeps the expression and ends the path when a local that it reads is assigned. That is stricter than PLAN and rejects `t = m[i]; i++; t[0] = 1`, which the capture would accept; it is not a relaxation (PLAN §11.6).
- *A phi for the index at a join.* The checker and the emitter would join two expressions into a variable that each arm assigns. v1 refuses `c ? m[0] : m[1]`.
- *Analyse a dead arm as unreachable.* The arm of `if (a == null)` is dead for a `nonnull` parameter, but its statements keep their bindings, the emitter translates them, and a rule that skipped them would need a second reading of "unreachable" in the emitter. The arm is analysed as it stands.
- *A new reason code for "null left behind".* `docs/fixture-format.md` 6.1 is not this role's file, and `NULL_ELEMENTS` already says what it needs (a null that the nullness discipline cannot track). No code is added.

**What a reviewer should attack** is the list at the end of `docs/ownership.md` and these:
- The kill at a move is by *covering*: same root, at least as long, each expression *may equal* the slot's. `mayEqual` is false only for two different constants.
- A binding rewritten at a move keeps the index expressions of the slot, so the slot's `i` is evaluated at the later uses; the "Index expressions" rule is what keeps that sound.
- `writes` is by parameter. A write through a path rooted at a parameter is a write of the parameter, also when it is a row of a row.

## 4. The prototype

`docs/notes/ownership-v1/` is a scratch Java kit, outside the Gradle build (PLAN §1.3), in package `achates.lift` so that it can use the lifter, the validator and the JSON model of `docs/notes/ir-spec-check-m3/` (build that first; the usage is in `run.sh`). Nothing in it is code to copy into `frontend/own`.

| File | What it is |
|---|---|
| `OwnCheck.java` | the checker of sections 4 and 5, a literal reading: bindings (nullable, path set, stale), the join, the transfer function of every statement, the loop fixpoint, the move, the kills, the callee closure of section 8. 13 planted faults (`OWN_MUT=<name>`), one for each part of a rule |
| `OwnModel.java` | the value model of section 2 as an interpreter of the IR: roots, trees, bindings evaluated at the use, the move. It refuses a `null` row and a `null` result, which a Lean tree and a Lean result cannot hold |
| `GenOwn.java` | random Java methods over `int[]`, `int[][]` and `int[][][]` parameters, locals and results, with the shapes of the text: reborrows, row reads, row stores, fresh arrays, joins, loops with `break` and `continue`, `switch`, assignments to index variables and to the parameters, `alen` in indices, `null` |
| `RunOwn.java` | compiles each program with `javac`, lifts it, judges every method with `OwnCheck`, and runs it on the JVM and in the model on 20 to 24 random inputs that satisfy `A` (distinct non-null arrays, rows non-null and distinct). An accepted method must agree on the result, on every parameter's final value, on the exception class; the arguments and the result must be a forest after the call (PLAN §9.2 rule 1); a parameter that changed on the JVM must be in `writes` (rule 4); at every use the model's binding must be the checker's. A rejected method is run too, to count the rejections that the model confirms |
| `OwnCases.java` | the examples of section 11 and the callee cases (44 cases), with the verdict and reasons that the text gives (the callees of an accepted one too) |
| `OwnManifest.java` | the manifest of section 8 for seven methods (the example of the text is its output) |

## 5. Results

The prototype run at the end of this task (javac 21.0.12.1, the kit's lifter, 24 inputs for each method; `GEN_MIN=2 GEN_RANGE=3` is a method of 2 to 4 statements and the shapes of the patterns, `GEN_MIN=3 GEN_RANGE=6` a method of 3 to 8):

| Run | Programs | Methods | Accepted | Accepted runs | With a move | Accepted but wrong |
|---|---|---|---|---|---|---|
| javac, short methods | 4,000 | 32,000 | 10,271 | 246,504 | 3,493 | **0** |
| javac, long methods | 2,000 | 16,000 (7 refused by the lifter) | 2,827 | 67,848 | 1,313 | **0** |
| ECJ 3.46.100, short methods (`COMPILER=ecj`) | 1,500 | 12,000 (32 refused by the lifter) | 3,883 | 93,192 | 1,306 | **0** |

An accepted method must agree with the JVM on the result, on every parameter's final value and on the exception class; the arguments and the result must be a forest after the call; a parameter that changed must be in `writes`; and the model's bindings must be the checker's at every use. The 21,729 methods of the short run that were rejected have 30,556 reasons (`ALIAS_RETURN` 8,002, `ALIAS_STORE` 8,345, `AMBIGUOUS_PATH` 11,073, `NULL_ELEMENTS` 3,136). For 7,436 of them the model differs from the JVM on some input, and for 14,293 on none of the 24 inputs: the checker is cautious by design, and many rejected methods differ from the JVM only on an input that a random choice rarely makes (two slots that are equal, a write after the alias).

**The first run found a hole in the text.** The first run of 4,000 short programs (before the rule of section 4, "Index expressions", existed) gave **18 of 10,399 accepted methods that the model could not run**: `q1[r1.length & 1] = r2` with `r1` and `r2` bound to the fresh array makes the move rewrite `r1` to a path that mentions `r1`. Following that, a chain was constructed by hand (`u = m[alen(w) & 1]; y = n[alen(u) & 1]; w = new int[3]; y[0] = 1`): no statement touches a local that `y`'s expression names, and `y`'s meaning changes. The rule that closes both (a path's index may read the length of a parameter's own array only) is in the text; the same size of run then gives 0, and the fault that drops the rule (`noindexok`) is seen by 142 of 4,115 accepted methods.

**Planted faults** (`OWN_MUT=<name>`, 1,500 short programs each, 12,000 methods): every part of a rule was switched off in turn, and each run counts the accepted methods that are wrong.

| Fault | What is switched off | Accepted | Wrong |
|---|---|---|---|
| `noaliasreturn` | `ALIAS_RETURN` | 5,424 | 1,465 |
| `noaliasstore` | `ALIAS_STORE` | 5,191 | 1,068 |
| `norewrite` | the rewrite of the bindings at a move | 4,312 | 768 |
| `nomovewrite` | the `write` of a move (the parameter is not in `writes`) | 3,931 | 745 |
| `nojoin` | a use of a binding with two paths | 4,408 | 477 |
| `nomaybenull` | a use of a maybe-null binding | 4,155 | 224 |
| `nokillmove` | the stale bindings at a move (event 2) | 4,239 | 173 |
| `nonullret` | a returned `null` | 4,090 | 158 |
| `noindexok` | the rule for `alen` in an index | 4,115 | 142 |
| `nonullstore` | a stored `null` | 4,065 | 127 |
| `coverexact` | *may equal* is expression equality (`m[i]` and `m[j]` are different slots) | 4,161 | 126 |
| `nokillassign` | the stale bindings at an assignment (event 1) | 4,040 | 94 |
| `noallockill` | the stale bindings when an allocation runs again | 3,931 | **0** |

`noallockill` is the one that is not seen, in the 3,931 accepted methods of its run and in the 2,098 of an earlier run on an older generator. That is what the text says of it (section 4, the third event): the join at the head of the loop already makes the old binding unusable, so no rule is needed, and a rule that no program reaches could have no reject fixture. It is not in the text. **Which reading the other runs test.** `OwnCheck` carries this kill by default (`OWN_MUT=noallockill` switches it off), so the runs above that are not the `noallockill` run test the prototype *with* a kill that the text does not have; the `noallockill` row (0 of 3,931) is the run that tests the text's reading, and the reviewer's set checks that the two readings give the same lines on every file of it (`run.sh` check 2). The first runs of the faults (60 programs each) saw six of the twelve; the patterns of `GenOwn.pattern` were added to meet the others, and the numbers above are the last run of each.

**The cases.** `OwnCases` prints 44 cases: the examples of section 11 (all as the text says), the callee closure (a caller of a rejected callee, a caller of a caller, two methods that call each other), three cases of a call in a statement that no execution reaches (round 1, below) and four cases of the rule for `alen`. `OwnManifest` writes the manifest of seven methods; the example of section 8 is its output.

## 6. What the prototype does not show

- It reads the lifter of the kit, not `frontend/lift` (which refuses arrays until M3-T1c). The IR shapes are those of `docs/ir-spec.md` L22 to L29 and were read from the kit's output for the 20 probe methods of this note's author.
- It has no Kotlin, no ECJ and no calls that pass arrays (V-CALL-1 forbids them in M3). The ECJ and Kotlin shapes differ only in the temporaries the lifter makes, which the analysis reads as ordinary locals.
- `long`, `byte`, `short`, `char` and `boolean` arrays are not generated: the checker does not look at the element type of a leaf array, and the narrowing of an element is the runtime's (`docs/naming.md`, "Arrays (M3)").
- The manifest's `lean` is the plain name (class, then method). The overload suffix and the quoting of `docs/naming.md` are the emitter's function, which M3-T3b has to share (below).
- It does not read the promise package: the words of `assumes` are written from `assumptions.md` section 4, and a change there changes the text of section 8.

## 7. What the next tasks take from the text

- **M3-T3b** (the checker). The text is the spec; `OwnCheck.java` is a reading of it that passed the checks above, and its planted faults are a list of what the module's tests must catch (`noindexok` and `nokillmove` were the two that took the most programs to see). The checker needs the Lean name of a method (`lean`), which `docs/naming.md` computes from the whole document (overloads); `frontend/own` must not depend on `frontend/emit` if the emitter reads from it, so the naming function belongs in a module both can use, which is T3b's decision. The resolution of section 9 is a result of the same analysis, not a second one.
- **M3-T4b** (the emitter). Section 9, "What the emitter owes": roots that no assignment to a local hides, paths read where they are used, writes that go to the root, a move that copies the tree, `none` for a `Null` binding, every check kept. The emitter's reviewer judges those against the text.
- **M3-T3c** (the pipeline). The digest is of the bytes of the IR file as read; `achates lean` refuses a manifest whose digest differs and one whose `lean` names another function than the emitter's; the manifest goldens pin the form of section 8.
- **The test writer** (M3-F1, F3 and the rest). The rule tokens are in section 6; the examples of section 11 are verdicts, not fixture names (fixture names are M4-T3's). Catalog rows that the text decides in a way their one-line feature does not say: `OwnJoinIndexOnly` ("the arms differ only in an index value") is an accept when both arms use the same index *expression* (`c ? m[i] : m[i]`) and `AMBIGUOUS_PATH` when the expressions differ (`c ? m[0] : m[1]`); `OwnFreshMoveThenWrite` and the other `this.w` forms are M4's and are written over a row of an `int[][]` parameter in M3.
- **The architect** (M3-S2). `plan/coverage.toml`'s `[M3]` table gets the seven tokens of section 6 as `rule:<name>@accept` and `@reject`, and the reason codes `ALIAS_STORE`, `ALIAS_RETURN`, `AMBIGUOUS_PATH`, `NULL_ELEMENTS` and `UNKNOWN_EXTERNAL` (the last for a caller of a rejected method).

## 8. Round 1 of the review (2026-10-04)

The reviewer (`docs/reviews/M3-T3a.md`, "Review, round 1"; the set `tests/fixtures/review/M3-T3a/`) rejected the round on one finding and raised one more, and made four observations. What changed:

- **F1: the callees of a method are every `call` of its IR, reachable or not** (`docs/ownership.md` section 8, "Callees"; decision "M3-T3a", item 9). The first prototype collected the callees in the transfer function, so a call in a statement in the state `⊥` (after a certain `NullPointerException`, or in an arm that a `Null` binding makes dead) was no callee, while the text's words ("the ids of the methods that it calls") counted it. `OwnCheck.collectCalls` now walks the body and the bodies of the outlines once, with no analysis, as the hazards are read. `afterNpe` is `UNKNOWN_EXTERNAL`, `afterNpeGood` has `callees: ["…#good(I)I"]`, `callerOfDead` follows `afterNpe`. `OwnCases` has the three cases. The reviewer's `DeadCall.java` passes against the header under javac and ECJ. The random generator (`GenOwn`) writes no call, so the 60,000-method run of section 5 does not exercise the callee closure and was not repeated: the change touches `callees` and `calls` only, which the model and the other rules do not read.
- **F2: `alen(x)` in a path after a join** (section 9, "A path is read where it is used"; section 11, example 9; decision item 12). No change to the checker: the model was right (`JoinLen.java` runs on the JVM against the model with no difference). The text now says that the emitter reads `alen(x)` from the local at the statement that uses the path, because `x` is two paths there and has no resolution entry, and that an assignment to `x` is not dead for want of a use.
- **The pins of `DeadCall` under `expected/`.** `expected/{javac,ecj}/DeadCall.own.txt` were written from the first prototype, so the lines of `afterNpe`, `afterNpeGood` and `callerOfDead` carry its reading (`ACCEPT … callees=[]` for the first two, `ACCEPT` for the third) against the header of the same file. No reading satisfies both, and a builder does not edit a fixture: with the text's reading the prototype writes, for both compilers, `afterNpe REJECT [UNKNOWN_EXTERNAL:review.DeadCall#bad(I)I@75]`, `afterNpeGood ACCEPT reads=[] writes=[] ret=value callees=[review.DeadCall#good(I)I]` and `callerOfDead REJECT [UNKNOWN_EXTERNAL:review.DeadCall#afterNpe(I)I@88]`; the other four lines are unchanged. That is a finding for the reviewer (`docs/reviews/M3-T3a.md`, round 2 note).
- **Observations taken into the text** (decision items 13 and 14): the iteration (section 5, "The iteration"), `narrow-array` as "an element whose type is `Z`, `B`, `S` or `C`" (section 8), and the rejects that have no witness (section 6). The prototype's extra kill is now said in section 5 above (the `noallockill` row is the text's reading).

## 9. Round 2 of the review (2026-10-04)

The reviewer (`docs/reviews/M3-T3a.md`, "Review, round 2") closed F1 and F2 and rejected the round on one finding, F3; the set gained `LoopPass.java` and `Closure.java`. What changed:

- **F3: a `break` or `continue` whose target is outside the loop sends the state of the last pass** (`docs/ownership.md` section 5, "The iteration"; decision "M3-T3a", item 15). `OwnCheck.loop` removed the states sent to the loop's own head and exit before each pass, but the states sent to a block or a loop outside it (`brk` and `cont`, keyed by target) piled up over the passes: for `retInLoop` the structurer hoists `return g` behind `break 0` to the block that holds the loop, so the first pass's `g = Ref((P(0), 0))` (the move happens in the first pass only, because `s` is a parameter's own array there and two paths afterwards) reached the `return` joined with the fixpoint's `Ref((A(s)))`, and `ALIAS_RETURN` was reported beside `AMBIGUOUS_PATH`. The loop now keeps a copy of both maps from before the iteration and puts it back before every pass and before the judged one, so what is left after the loop is the sends made before it and those of the last pass; a nested loop does the same inside each pass of the outer one, and the outer loop's restore drops all of them. The text says it in two sentences, and says the reading of nested loops that the reviewer observed was the only one under which "only that pass makes reports" is true of the outer loop (a report only in a pass where every enclosing loop is at its fixpoint; `report` was already saved and cleared across the outer iteration).
- **Checks after the change.** The reviewer's set alone in the gate's mode: every file ok under javac and ECJ, the pins of `LoopPass` byte for byte (the two that failed, `retInLoop` and `nested`, included), check 2 (`noallockill`, the text's reading) the same on all eleven files, six planted faults seen. `OwnCases`: all 44 cases as section 11 says. The random check with the same seeds before and after the patch: `RunOwn 9100 150 8` gives identical numbers (198 accepted, 1002 rejected, the same count for each reason, 0 accepted but wrong), and `GEN_MIN=8 GEN_RANGE=12 RunOwn 9300 200 8` (long methods) has 39 accepted, 1,561 rejected and 0 accepted but wrong. As the reviewer found, the generator does not make the shape (a store whose slot's array is a parameter's own array in the first pass and two paths after it, with a `return` hoisted behind a `break`), so `LoopPass.java` is the evidence for this change and the random run is the evidence that nothing else moved.
