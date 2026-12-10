# M3-R2: the fix of the three findings in `frontend/ir`

Builder-trusted, 2026-10-03, branch `M3-R2`, for `docs/reviews/M3-R2.md` (round 1: rejected, three findings). The set
`tests/fixtures/review/M3-R2/run.sh` is not touched: 0 `FAIL` lines, 12 `ok` (13 under `--deep`). The spec (`docs/ir-spec.md`) is
not touched either: each finding is closed by the code meeting a sentence that was already there (sections 7, 9 rule 3, 3.5 and the
bounds of V-SYN-3 and V-NEST-1), so no schema version changes (section 0) and no row of a rule table is added or removed.

## Finding 1: a valid chain of outlines was refused as V-NEST-1

*What was recursive.* Two walks follow an `outlined` statement into its outline's body and so go as deep as the chain:
`Flow` (the second pass: `statement` to `nested` to `array`, three frames a level) and `LiftedCheck.writes` / `writesOf` (two frames a
level, for the guards of V-DIV-1, V-NN-1, V-IDX-1 and V-NEW-1). The first pass is not recursive along the chain (`body()` walks
each outline from level 1, once). The validator ran them on a 256 MiB thread and turned a `StackOverflowError` into V-NEST-1. The
longest valid chain is 65,536 outlines of 31 switches and the outlined statement at level 32, 2,031,616 levels; the first version
gave up at about 0.8 to 1.0 million.

*The fix.* Both walks keep their work on an explicit stack of their own.
- `Flow`: a `Work` item is an array of statements (`ArrayWork`) or a compound statement (`IfWork`, `SwitchWork`, `LoopWork`).
  `step()` returns true when the item is finished, with its state in the register `ret` (null is the `top` of section 4), or false
  after pushing a child; the item is stepped again when the child has finished and reads `ret`. Leaf statements finish inside
  `begin`. An `outlined` statement pushes its outline's `ArrayWork` in its own place (a tail call: the result of the outline's body
  is the result of the statement), so the stack holds, along the chain, one `ArrayWork` and one `SwitchWork` per level, not
  Java frames. The order of the checks, the errors and their pointers are those of the recursive version (the loops' frames in
  `frames` are pushed and popped by the same item in the same order; `reached` is added at the same moment).
- `writes`: a `Writing` frame holds the statements a statement holds, in the order the recursion visited them (then, else; the
  cases in order, then default; a body; the outline's body, marked open while it is walked, the cycle cut as before), and the memo
  is written when a frame ends. The memo and the cut of a cycle behave as the recursive version did, also on an invalid document
  (the cyclic case is `OutlineChainTest.aChainThatCyclesIsRefusedNotFollowedForever`).
- The thread and the `catch (StackOverflowError)` are gone from `IrValidator.validate`. Every walk left on the Java stack is bounded
  by the nesting of the text (256 levels, checked first by `JsonTree.nestsDeeperThanAllowed`), and the validator's tests run it on a
  256 KiB stack, with the deepest valid document (197 levels of JSON) among them. A stack overflow would now be an `Error`, not a
  verdict: a verdict from an environment's limit is the thing the finding is about.

*Cost.* The reviewer's chain (32,768 outlines of 31 switches, 1.0 million levels) is validated in 13 to 15 s on C1 with the serial
collector (`run.sh`), the longest one (65,536, 2.0 million levels, `--deep`) in 37 s; the time is mostly the collector (the tree, the
pointer links `Ptr` held by the items and the memo of `writes` stay alive), and it is linear (8,192 outlines: 2.8 s; 16,384: 7.8 s;
32,768: 13 to 15 s). The set's CPU in the gate is 29 s user, as before the fix (the failing run stopped early).

*Tests.* `OutlineChainTest` (a chain of 400 outlines of 31 switches, so 12,400 levels, on a 256 KiB stack: valid; the write at the end
of the chain seen by the guard of the division after it (V-DIV-1) and by the use of a local assigned only at the end (V-USE-2, V-LOC-1);
a cycle of outlines). Against the old walks without the 256 MiB thread, four of the five fail with `StackOverflowError`.

## Finding 2: a reason with `line` and no `at`

Section 7: "`line` ... is absent when `at` is absent". `IrValidator.reason` now reports V-SYN-2 at `<reason>/line` when `line` is present
and `at` is not (V-SYN-2: the members section 7 lists for the kind; the reviewer named it, or V-RSN-3). The schema says it too
(`dependentRequired: {"line": ["at"]}` on `reason`; `MiniSchema` knows the keyword), and the corpus has the file
`invalid/V-SYN-2--reason-line-without-at.json`, derived from the `refused` example (the corpus is written by `-Pregenerate`; the only
file that changed). Consequences:
- A reason of the spec's own patches that deletes an `at` and leaves its `line` reports two rules now, V-RSN-4 and V-SYN-2: the three
  patches `m2-calls: delete .../at`, `m2-irreducible: delete .../at`, `m3-refused: delete .../at`. The product's own test
  (`InvalidDocumentsTest.eachFileReportsItsRule`) asks that the rule of the row is among the errors, and it is; the review sets that
  apply the patches to their own validators (M1-T1a, M2-T1a) are not affected, and the sets that run the product's validator
  (M3-T1a, M3-R2) are in the gate. `HeapRulesTest.nullElementsHasAnAtAndNoDetail`
  had `rules(...) == {V-RSN-4}` for such a document: it now has both the document with no `at` and no `line` (V-RSN-4 alone) and the
  one that keeps the `line` (both rules).
- `IrWriter` still writes a record as given (a `Reason` with a `line` and no `at` is a value the constructor lets through, as the other
  eleven the reviewer lists); the validator is what refuses it, and `extract` validates its bytes.

## Finding 3: an unpaired surrogate

Section 9, rule 3: "A string with an unpaired surrogate cannot be written". `IrWriter.string` now copies a pair as a pair and throws
`IllegalArgumentException` (the position and the code unit, the section) for any other surrogate, so `write` and `text` refuse a
record whose id, name, type, constant or detail holds one, where `String.getBytes` gave it `?` and the bytes read back to another
record. `IdAndWriterTest` has seven shapes (lone high, lone low, a high at the end, low then high, two highs then a low, a high and a
low with a letter between, two lows) in a detail and two in ids, and a pair written as the four bytes of UTF-8 and read back equal.
- *What a caller sees.* The lifter calls `IrWriter.write` through `Lifter.validate`, which turns what the writer throws into a
  `LiftFailure` that names the first method that cannot be written (`the lifted document cannot be written and checked: ...`), so a
  class whose descriptor spells a lone surrogate in the type of a refused method (the `UNSUPPORTED_TYPE` detail is the descriptor as it
  is) now stops the extraction with that message and exit code 2, where it wrote `?` before. A method whose *id* has one was never an
  entry (`MethodIds.validPart`). Whether the lifter should instead refuse such a method with a reason (a detail that is a string the
  document can hold) is a decision for the lifter's text (section 7), not for this module; it is listed in STATUS.
