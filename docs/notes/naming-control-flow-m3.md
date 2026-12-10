# Naming, "Control flow (M2)": the ten readings, and what a differential run found besides (M3-T4a)

Builder-trusted, 2026-10-04, branch `M3-T4a`. Two commits change `docs/naming.md` and nothing else: the ten readings of the M2-T6a review (`docs/reviews/M2-T6a.md`, "What the text does not say") go into "Control flow (M2)", and "Fuel (the fallback of D2)" and "Sealed definitions" present `partial_fixpoint` as the form and fuel as the named fallback (decision "D2 sealed", items 3 and 5). No code and no golden changes. This note says what was read to write the first commit, what the text says that the review's list did not, and how to rerun the evidence.

## 1. What was read, and why a differential

The review's ten readings are what its second emitter (`tests/fixtures/review/M2-T6a/tools/Reemit2.java`, written from the text) needed to reach the bytes of the 532 goldens. A reading that is right for the goldens can still be wrong for a shape no golden has, and the text is what the next reader builds from. So each reading was written from the emitter's code (`frontend/emit`: `Translator` for what a jump becomes, `Doc` for the continuations, the writer and the walk that finds the names a function mentions, `LeanEmitter.liftJoins` and `program` for the join functions, the order and the blocks, `Flow` for the liveness, `LeanEmitter.Scope` for the names) and then checked against the product itself:

- **`Differ.java`** emits random control-flow documents with the product (the emitter's own `RandomFlow`: `if`, `switch` with 0 to 3 cases, `block`, `loop`, `break`, `continue`, `return` from any depth, calls, recursion, outlined blocks; two name pools) and with Reemit2, and compares the five modules.
- **`Gold.java`** emits every IR golden with Reemit2 and compares it with the Lean golden (the review judge's check 2, alone).
- **`Reemit2.diff`** is the change to Reemit2 that makes it agree with the product on all of them. It is a patch to a *copy*: `run.sh patched` applies it under `build/naming-m3/`, and nothing under `tests/` is touched. The patch is the builder's evidence for the text, not a change to the reviewer's file; whether the review set adopts it is the reviewer's decision.

| Reemit2 | the 532 goldens | random documents (the product emitter against Reemit2) |
|---|---|---|
| as in `tests/fixtures/review/M2-T6a/tools` | 532 equal, 0 different | 1-method documents (seeds 0 to 199, 400 documents): 239 equal, 161 different; 3-method (seeds 200 to 499, 600): 95 equal, 505 different; 9-method (seeds 0 to 99, 200): 1 equal, 199 different |
| with `Reemit2.diff` | 532 equal, 0 different | 1-method, seeds 0 to 2,999 (6,000 documents), 9-method, seeds 0 to 1,499 (3,000 documents, 27,000 methods), 5-method, seeds 3,000 to 4,499 (3,000): **12,000 equal, 0 different** |

The patched Reemit2 was written from the emitter's code, not from the new text, so it is no independent check of the text. The independent check is the reviewer's: a second reader that builds from the text alone (`docs/reviews/M3-T4a.md`).

```
./gradlew :frontend:cli:installDist :frontend:emit:testClasses --console=plain
docs/notes/naming-control-flow-m3/run.sh original|patched <from seed> <to seed> <methods in a document> [<output dir>]
```

The script prints the goldens' line, then the documents' (a difference is saved under the output directory with its IR and both texts; the default is `build/naming-m3/out-<mode>`). The 9-method run of 1,500 seeds takes about a minute.

## 2. The ten readings and where each went

| # | reading of the review | where, and what the emitter does | Reemit2 |
|---|---|---|---|
| 1 | a continuation that is only a jump is never shared | "Continuations and join points", the second bullet. A statement that ends its array has no continuation of its own: `Translator.compound` makes a continuation only when the statement is not last (`last` gives `next = k.normal()`), so a jump to a jump is written at each place. The number of places is counted through the last statement of an arm (the first bullet) | agrees on the goldens; **differs** where an arm ends in a compound statement (section 3, item A) |
| 2 | a join function that does not call back is an ordinary `def` outside the block | the third paragraph of "Continuations and join points": every join of a function in a cycle is made into a function (`liftJoins`), and it is in the block of its function only when its component has more than itself, as for any function; `RecursionFibBounded.fib.join1` | agrees; **differs** on the join points inside such a join function (item F) |
| 3 | a region with no component returns `JResult Unit` and is bound `let _ ←` | "Loops and outlined blocks", the second paragraph (`Region.valueType`, `tuple`) | agrees |
| 4 | the numbering of joins | "Which join points are made into functions, and their numbers": a queue (`liftJoins`) | **differs** (item E); the temporaries are item 7 |
| 5 | the per-function liveness of a join's parameters | the third paragraph of "Continuations and join points": `Cont.liveNames`, from `Flow`'s liveness of the whole method, kept to what the function has | **differs** (item D) |
| 6 | where a join's definition goes | the second paragraph of "Continuations and join points": after the steps of its statement (`finish(steps, new LetCont(cont, d))`), before the `if` | agrees |
| 7 | the numbers of the temporaries | "The numbers of the temporaries" (`Scope.fresh`, called in the order the `Translator` writes) | **differs** for a `switch` (item B) |
| 8 | the order of the depth-first search | "Recursion and the order of definitions": `Doc.named` is the walk, `LeanEmitter.components` the search | **differs** for the join functions and the local join points' bodies (item C) |
| 9 | a `switch` with no case | the `switch` row of the statements table (`switchDoc` returns the default before `selN`) | agrees |
| 10 | the `else if` on the text of the arm | "The else arm" (`Doc.Writer.resolve`) | agrees |

## 3. What the text now says that the review's list did not

Each item is a shape where the emitter's bytes follow a rule that neither the old text nor Reemit2 had, and that no golden reaches. A witness is a document of `RandomFlow` (seed, methods in the document, pool `p` plain or `t` tricky names), reproducible with `run.sh original <seed> <seed+1> <methods>`; the hunk named is the one the document shows once the earlier items are applied, as it was met.

- **A. The places of a continuation are counted through the last statements, and a last statement has no continuation of its own** (reading 1). The emitter counts jumps with the `Jump`s it writes, so an `if` that ends an arm of another `if` adds its two places, and the join point is defined before the outer statement. Reemit2 counts one place for each arm that completes and makes the join point at the inner statement, inside the arm. Witness: seed 38 p, 1 method (the definition of `jp1` is before the outer `if` in the product, inside its then-arm in Reemit2).
- **B. A `switch` numbers its default before its cases** (reading 7). `Translator.switchDoc` writes the default first, then `selN`, then the cases, so the temporaries of the default arm have the lower numbers. Reemit2 numbers the cases first. Witness: seed 25 p, 1 method (only the numbers `r3` and `r2` differ).
- **C. The walk of the depth-first search** (reading 8). A jump to a join function names the join function at the jump, not at a definition (there is none in the text); a local join point's body is walked after what follows its definition in the block, the last defined first (`Doc.named` pushes the body and then the rest). Reemit2 met a join function at its definition and walked a local join's body where it stands. Witnesses: seed 52 t and seed 45 p, 1 method (the order of `outline0`, `loop0` and the loops), seed 185 t, 1 method (`join1` before `loop2`).
- **D. The parameters of a join function** (reading 5) are the variables live after the statement under the liveness of the whole method (a `break` and a `continue` go where their targets go), kept to what the function has: its parameters and what it assigns. Reemit2 used a liveness of the function alone, in which an exit reads only what it hands back; the two agree on every golden, and differ when a parameter of the loop that the loop does not write is read after the loop: the join function takes it, unused. Witness: seed 2 t, 1 method (`join1 y x cnt5` against `join1 x cnt5`). `AlgoGcdIter.gcdBinary.join1 a b` is the other side: `shift` is live but is no parameter of `loop2`.
- **E. The numbers of the join functions** (reading 4) come from a queue over the functions in a cycle, and a join function that leads into a cycle joins its tail; so the join points inside the code of a join point are numbered after the joins of the functions that were waiting. Reemit2 numbered in the pre-order of the IR's text per function. Witnesses: seed 145 t and seed 155 t, 1 method; seed 205 p, 3 methods (`join2` against `join3`).
- **F. Which join points become functions** (reading 2). Only the join points directly in a function in a cycle, and those in the code of a join function that leads into a cycle (it names a function that is in a cycle, or a join function that is, numbered before it). The join points inside a join function that does not lead into a cycle stay local `jpN`. Reemit2 lifted all of them. Witness: seed 60 p, 1 method (a local `jp1` inside `join3`, where Reemit2 makes `join4`).
- **G. `jpN` is numbered in each function's own text**, a join function starting again at `jp1` (the old text said "in the function", and the product does it; Reemit2 shared the counter with the function the join was cut from). Witness: seed 54 t, 9 methods.
- **H. Spellings are compared as written** (the paragraph "Names that Lean reads in its own way"). A class `end.K` reserves the spelling `«end»`, which is also how a variable `end` is written, so the variable becomes `end_`. Reemit2 compared the unquoted name with the quoted one. Witnesses: seed 36 t, seed 94 t, seed 119 t, 1 method.

## 4. What the evidence does not cover, and what to look at

- `RandomFlow` has no arrays, narrow types, fields or objects (M3 constructs reach the emitter from M3-T4b), and its documents are not the structurer's: shapes the structurer never writes (a `block` that nothing breaks out of, a `switch` with no case) are in it. Shapes the lifter and structurer make from real code are the goldens, all 532 of them. The differential compares texts and builds nothing: a few documents of this generator are built with Lake in the emitter's own tests (`RandomFlowRunTest`, `ScaleFlowTest`), the 12,000 here are not.
- Items B, C, D, E, F and G do not change what a model means. They change the bytes (the numbers, the order, a variable passed along). None of them is a soundness matter; each is a text the second reader needs.
- The goldens do not change: Reemit2 and the product already agreed on all of them, with or without the patch, and no emitter code changed.
- **For the reviewer.** The text is meant to be enough to write a second emitter that agrees with the product on random control flow, not only on the goldens. If your reading of a paragraph and the product part on a document, that is a finding against the paragraph; `Differ.java` and `Gold.java` are small enough to reuse with your own second emitter in place of `Reemit2`.
