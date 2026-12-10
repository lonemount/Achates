status: approved

# Review request: M3-T4a — `docs/naming.md`: the ten open points of the M2-T6a review; `partial_fixpoint` as the form

**Author:** builder-trusted, 2026-10-04. **Diff range:** `main...M3-T4a`. The change is text: `docs/naming.md` only, in two commits (`git log main..M3-T4a`: the ten readings; `partial_fixpoint` and fuel), then `docs/notes/naming-control-flow-m3.md` with `docs/notes/naming-control-flow-m3/` (the differential: two small Java tools, a script and a patch to a copy of `Reemit2.java`), `STATUS.md` and this file. No code, test, golden, fixture, script or promise file changed, and nothing under `tests/` or `frontend/` is touched, so no `assumes` word, rule or comparison moves: not a promise change. A trusted task whose change lies in docs asks for its review by this file (`plan/M3-tasks.md`, "Every task", "Review").

## What changed

1. **The ten readings** (`docs/reviews/M2-T6a.md`, "What the text does not say", (1) to (10)) are in "Control flow (M2)", in a commit of their own (the first; `git show --stat` shows `docs/naming.md` alone). Each is written from the emitter's code and checked against the emitter's output, not copied from the review. Where they are in the text: (1) and (2) in "Continuations and join points" (the two bullets, the paragraph on join functions); (3) "Loops and outlined blocks", second paragraph; (4) and (7) "Which join points are made into functions, and their numbers" and the new paragraph "The numbers of the temporaries"; (5) in the paragraph on join functions; (6) the paragraph on local join points; (8) "Recursion and the order of definitions"; (9) the `switch` row of the statements table; (10) the new paragraph "The else arm".
2. **What a differential run found besides** (`docs/notes/naming-control-flow-m3.md`, sections 1 and 3). The text of the ten readings was first written as the review gave them, then compared with the emitter on 12,000 random control-flow documents (the emitter's own `RandomFlow`) with a copy of `Reemit2` as the second emitter. Reemit2 agrees with the emitter on all 532 goldens and on 1 of 200 nine-method documents; the emitter's bytes follow eight rules that the old text did not state and the goldens do not reach (items A to H of the note). Items A, B, C, D, E and F are readings (1), (7), (8), (5), (4) and (2) in the form that holds for the goldens and for the shapes with nested arms, several functions in a cycle and the like that they do not reach; G and H are not among the ten. The text now states them. A copy of `Reemit2` with `Reemit2.diff` applied agrees on the 532 goldens and on all 12,000 documents; it was written from the emitter's code and not from the new text, so it is evidence that the text says what the emitter does, not a check that the text is enough to write an emitter from. That check is this review.
3. **`partial_fixpoint` as the form, fuel as the fallback** (the second commit; `plan/M3-tasks.md`, M3-T4a, second part). "Fuel (the fallback of D2)" no longer ends "It is the form that always builds": it says that with the sealed runtime `partial_fixpoint` builds the programs it did not build before (`docs/notes/d2-spike.md`), that fuel is the named fallback and an option of the emitter that `achates lean` does not offer, and what taking it would be (decision "D2 sealed", items 3 and 5). "Sealed definitions" cites the decision where it cited the spike and keeps its rule (every runtime operation is a `sealed def`). "What the emitter does not do" points to the two paragraphs. No sentence of the file calls fuel the default or what `achates lean` writes (`grep -n -i fuel docs/naming.md`: lines 325, 450, 454 and 494 only).

## What to judge

`plan/M3-tasks.md`, M3-T4a: "The review checks them against `tests/fixtures/review/M2-T6a/tools/Reemit2.java`." So:

- **Each of the ten readings, in the text, against Reemit2 and against the emitter.** The note's table (section 2) says for each reading where it went, which code of the emitter it follows, and whether Reemit2 agrees. Readings 3, 6, 9 and 10 agree with Reemit2 as written; 1, 2, 4, 5, 7 and 8 agree on the goldens and differ on shapes with nested arms, several functions in a cycle, a `switch` with temporaries in the default, or a parameter of a loop that is read after it.
- **Is the text enough to write the second emitter from?** The strongest check is the one the review did for M1 and M2: write the second reading from the new text, without the note's section 3 and without `Reemit2.diff`, and run it against the emitter. `docs/notes/naming-control-flow-m3/Differ.java` and `Gold.java` take `Reemit2` as a class named so; a second emitter written from the text can stand in its place, and `run.sh original|patched` shows the two states of the existing one (`./gradlew :frontend:cli:installDist :frontend:emit:testClasses`, then `docs/notes/naming-control-flow-m3/run.sh patched 0 1500 9`, about a minute). A paragraph that two readers of the text read differently is a finding against the paragraph.
- **Whether the text over-specifies.** It states the emitter's own rules for the numbers of join functions (a queue) and the walk of the search; a rule the emitter could change without changing a model is here fixed, because a golden is its text byte for byte and the second reader needs it. If the reviewer would rather the text say "any order that gives the same document the same text" for a part, that is a finding with the part named.
- **The second part** (3 above): that no sentence calls fuel the default or what `achates lean` writes, that the replaced sentence is gone, and that "Sealed definitions" keeps its rule.

## Spec sections implemented

`plan/M3-tasks.md` M3-T4a; `plan/M3.md`, "Carried from M2-S3" (the ten open points) and "Placed at M3-plan"; `docs/reviews/M2-T6a.md`, "What the text does not say"; `docs/naming.md`, "Control flow (M2)", "Fuel (the fallback of D2)", "Sealed definitions", "What the emitter does not do"; decision "D2 sealed", items 2, 3 and 5, in `docs/decisions.md`; `docs/notes/emitter-m2.md` and `docs/notes/d2-spike.md` (cited by the text). No PLAN section changes.

## Verification run by the builder

- The text against the emitter: the note's section 1 table (532 goldens equal; 12,000 random documents equal with `Reemit2.diff`; 1-method 239 of 400, 3-method 95 of 600, 9-method 1 of 200 equal without it).
- `make t0` on each of the two commits of the text: ok (the first 4.9 s: the steps that read docs only).
- `make gate`: see "Builder's gate" below.

## Builder's gate

`make gate` on `65f0655` (the working tree clean), 2026-10-04, host load about 6 at the start: **ok, 98.2 s of 600**, every step `ok` or `ok (memoized)`, none over budget, none failed. Fresh steps: `golden IR and Lean of the fixtures` 15.7 s, `lake build AchatesExec AchatesProof conformance` 28.6, `build of generated code` 23.5, `conformance --profile quick` 9.3, `determinism check` 28.7, `diff --profile quick, fixtures + generated` 17.7, `coverage rule` 5.4 (`coverage M3: ok`), `make check-roles` and `make check-promise` ok; `evidence --all` skipped (M3). The review sets are all memoized: none declares a read that this branch changed (`docs/naming.md`, the notes and this file are in no `reads`), so `review fixtures: M2-T6a` (the set the task names) is `ok` from its earlier run on identical goldens, tools and install. Log `build/gate-logs/m3-t4a.txt` (git-ignored). `make t0` ok on every commit of the branch.

## Review, round 1 (reviewer, 2026-10-04)

**Diff read:** `git diff main...M3-T4a` on `docs/naming.md` (the whole of "Control flow (M2)" once more, "Sealed definitions", "Fuel (the fallback of D2)", "What the emitter does not do"), `STATUS.md`, this file, and `docs/notes/naming-control-flow-m3.md` with `Differ.java`, `Gold.java` and `run.sh` (section 3 of the note names the eight items; `Reemit2.diff` was not opened, and no code under `frontend/emit/src/main` was read). Spec: `plan/M3-tasks.md` M3-T4a and "Every task"; `plan/M3.md`; `docs/reviews/M2-T6a.md`, "What the text does not say"; decision "D2 sealed", items 1 to 5. No `frontend/**`, `lean/**`, `tests/**`, golden or `docs/promise/**` path is in the diff; no `assumes` word is new; no golden changed.

**The property.** The text of "Control flow (M2)" is enough to write the emitter from: a second emitter written from the text alone, with none of the emitter's code and none of the builder's evidence, gives the product's five Lean modules byte for byte, on the goldens and on control-flow shapes the goldens do not reach. And the two paragraphs of the second part say what decision "D2 sealed" says: `partial_fixpoint` is the form and what `achates lean` writes, fuel is an option of the emitter that `achates lean` does not offer, "Sealed definitions" keeps its rule.

**The judge.** The set `tests/fixtures/review/M3-T4a/` (README there; `reads` declared and proved alone: `scripts/gate.sh --prove-reads M3-T4a` passes). `tools/Reemit3.java` is the M2-T6a review's `Reemit2` with the paragraphs the branch changed read again from the text of the branch: the places of a statement and a last statement's continuation (the two bullets); the parameters of a local join point and of a join function under the liveness of the whole method; "leads into a cycle" and the queue (a first writing with every join point local records the tree of the join points, the functions each one's code names and the join points it jumps to; the plan then numbers them); the `switch`'s temporaries; spellings compared as written; the walk of the depth-first search (a join function met at the jump, a local join point's body after what follows its definition in its block, the last defined first). `tools/Flow.java` drives it against the product emitter in-process. Alone in the gate's mode: 22 CPU s, every check ok; `--deep`: 178 CPU s, ok.

### What the second reading found

**The ten readings, each against Reemit2 and the emitter.** Readings 3, 6, 9 and 10 are in Reemit2 and in Reemit3 unchanged, and the text states them where the request says. Readings 1, 2, 4, 5, 7 and 8 are the ones the second reading had to rewrite, and in each case the new text determined the rewrite without a second guess: the bullets on places and on a last statement (1), the sentence on the function "of the block" with `RecursionFibBounded.fib.join1` and "Which join points are made into functions" (2), the queue (4), "the function whose text it was cut from ... has a value for there" with the `AlgoGcdIter.gcdBinary.join1 a b` example (5), the sentence on the `switch` in "The numbers of the temporaries" (7), the walk in "Recursion and the order of definitions" (8). The result agrees with the product on:

| documents | Reemit3 (the text's reading) | Reemit2 (the old text's reading) |
|---|---|---|
| the 532 Lean goldens | 532 equal | 532 equal |
| `RandomFlow`, 1-method, seeds 0 to 2,999 (6,000 documents) | 6,000 equal | 122 of 200 equal on seeds 0 to 99 |
| `RandomFlow`, 9-method, seeds 0 to 1,499 (3,000 documents, 27,000 methods) | 3,000 equal | 0 of 40 equal on seeds 0 to 19 |
| `RandomFlow`, 5-method, seeds 3,000 to 4,499 (3,000 documents) | 3,000 equal | — |
| `achates gen --count 30 --seed 7` (174 structurer-shaped methods, one document through `extract --closure` and `lean`) | equal | — |

Reemit3's `-Dtrace` counts how often each clause decided something; over the 12,000 documents and the goldens every clause of the changed paragraphs fires, among them: a last compound statement with two places or more that gets no join point of its own (49,163 times in the 9-method run); a join function that leads into a cycle only through a jump to one that does (4,837; 142 on the goldens); join points inside a join function numbered after the functions that were waiting (7,442); `jpN` starting again inside a join function (889); a join function that is an ordinary `def` (9,661); a parameter of the loop passed along to a join function that it does not write (31,447); a `switch` default numbered before `selN` (8,332); a spelling renamed because its written form is a class's first component (735); two local join points in one block walked last defined first (1,380).

**Is the text enough to write the second emitter from?** Yes, on this evidence. The first compile of Reemit3 from the text agreed with the product on every document tried; nothing had to be read from the emitter or from the note's section 3 to reach the bytes. The one sentence where I weighed a second reading is the observation below; the probe of that other reading differs from the product on 4 of 20 nine-method documents (check 5 of the set), so the sentence is load-bearing and the text's reading is the product's.

**Does the text over-specify?** No finding. The queue and the walk fix what a golden pins byte for byte, and the second reader needs both: without the queue the numbers of the join functions are open on every document with a join point inside a join point (the goldens have five such numberings, the random documents thousands), and without the walk the order of the `def`s is open on most documents with two or more regions. "Any order that gives the same document the same text" would not let a second emitter reach the goldens, which is what the review of a golden needs.

**The second part.** Check 6 of the set pins it: the sentence "It is the form that always builds" is gone; "The form of a loop and of a recursive method is `partial_fixpoint` (above), and it is what `achates lean` writes" and "Fuel is D2's named fallback, an option of the emitter that `achates lean` does not offer" are present; "Taking fuel is therefore an event of its own, not a setting" is present; "Sealed definitions" keeps "Every operation above is declared with `sealed def`" and its heading cites decision "D2 sealed"; no line that mentions fuel (four) contains "the default".

### Findings

None that fails a fixture: every filed check passes against the branch.

### Observations (no fixture; for the author's judgement)

- **"Block" has two meanings in "Recursion and the order of definitions".** The paragraph defines a *block* as a `mutual ... end` (or one `partial_fixpoint` `def`), then describes the walk as "the lines of a block from top to bottom" and puts a local join point's body "after everything that follows its definition in the same block", where the word means an indented block of lines (a function's body, an arm, a join point's body). I read it the second way from "each arm walked the same way"; a reader who takes the defined meaning walks a join point's body after the whole function, and the product's order of definitions differs from that reading on about 5 % of the random documents (`-Dalt=jpWhole`, check 5). A word such as "indented block" or "run of lines" in those two places would close it. Not a finding: the text's reading is the product's and the second emitter reached it.
- **The result type of a join function is not stated.** "Continuations and join points" writes the local join point's type (`JResult R`) but says nothing of `Class.method.join<n>`'s; both emitters take the result type of the function the join point was cut from, which the tail form implies. One clause would make it explicit.
- **"and was numbered before it"** in the definition of *leads into a cycle* is always true: a join function's code can jump only to a join point of an enclosing statement, which the text defines, and so numbers, before it. Harmless; the second reader may wonder what it excludes.

### What was tried that did not break the text

- Every shape the request lists (nested arms, several functions in a cycle, a `switch` with temporaries in the default, a parameter of a loop read after it) and the ones the counters above name, over the 12,000 random documents of both name pools (`end.K`, `Java`, `jp1`, `q1`, `loop0`, `_root_`, `p_` as variables), on 1-, 3-, 5- and 9-method documents.
- The structurer's own shapes: the 532 goldens (javac, ECJ, kotlinc and the assembler) and 174 methods of `achates gen`'s m2 feature set (booleans, ternaries, fallthrough `switch`es, labeled breaks, recursion), lifted with the product and emitted with `achates lean`.
- The other readings of the sentences I weighed: "numbered before it" without the condition (equivalent, see above); the join function's parameters taken from all the method's variables rather than its parameters and what it assigns (equivalent on a valid document: a local is assigned before it is read); the local join point's parameters under a per-function liveness as Reemit2 had them (the text says the whole method's; the two agree on every document tried, so the text's choice costs nothing and is the simpler statement).

### Gate of this round

`make t0` ok (5.3 s). `make gate` on the working tree with the set, the verdict and the STATUS line in it (the commit follows), 2026-10-04, host load about 8 at the start (the 1-minute average; the 5-minute was 19): **ok, 176.8 s of 600, every step ok or memoized, none over budget, none failed**, probe factor 1.00 on every judged set. The new step `review fixtures: M3-T4a` ok, 54.3 s wall, 23.8 CPU s (cap 60). The other fresh steps: `golden IR and Lean of the fixtures` 25.6 s, `review fixtures: M1-S1` 68.2 s (31.8 CPU s), `M2-T6a` 16.0 (12.1), `M3-D2spike` 71.9 (30.1), `M3-S1` 34.0 (17.0), `M3-T12` 118.6 (15.1), `build of generated code` 29.3, `conformance --profile quick` 11.0, `determinism check` 38.7, `diff --profile quick` 66.3, `coverage rule` 1.2, `make check-roles` and `make check-promise` ok, `evidence --all` skipped (M3); every other review set memoized. Log `build/review-logs/gate.log` (git-ignored). `scripts/gate.sh --prove-reads M3-T4a`: passes with only what it declares (22 s). `run.sh --deep`: ok, 212 s wall, 178 CPU s.

## Set change (M4-T16e reviewer step, 2026-10-08): a block through a method this reader does not write

Not a round: M4-T16e's activation (triage) stopped at its gate on this set (STATUS.md, "Findings", M4-T16e, `863bcffc`): check 1 read two
new goldens differently, javac and ECJ `review/M4-T16c/LeafRoutes` `Funs.lean`, "lacks a block this reader gives: -- review.LeafRoutes#mutA(I)I".

**The question.** `mutA(n)` calls `mutB(n - 1)`; `mutB` builds a `Ctr` (`new`, the constructor with its write-back, a field read) and calls
`mutA`. The product writes `mutA` and `mutB` in one `mutual ... end` group, each with `partial_fixpoint`, the calls between them without
`_root_`. Reemit3 wrote `mutA` as an ordinary `def` calling `_root_.review.LeafRoutes.mutB`. Derived again from the text alone (scratch
activation of steps 2 and 3, `build/rv16e`): "Recursion and the order of definitions": "Each function names the functions it calls ...
The groups of functions that call each other ... are the strongly connected components of that graph; ... Every other component is a
*block*: ... a `mutual ... end` with `partial_fixpoint` on each function for two or more"; "Names that Lean reads in its own way": "Inside
the definition of a function that is in a cycle, the functions of its block are named without `_root_`". The graph is that of every
function of the package; nothing in the text leaves out a method whose body is of M3 or M4. **The product is right; the reader was wrong**:
since M3-T4b it took such a method as a name only ("rooted (it is in no block of this reader's)"), so a cycle through one was invisible
to it. No product finding.

**The same flaw in review/M2-T6a's Reemit2** (the reading of the text as it was, with which M2Goldens judges the goldens): on the scratch
activation M2-T6a's check 1 failed on the same two goldens; the triage's gate never reached it (the pool stops at the first red set).

**The repair** (both readers; `tests/fixtures/review/M3-T4a/README.md`, "Since M4-T16e's reviewer step"). A method the reader does not
write is one node of both of its graphs, with an edge to every method a call node of its record names (its own function is the only one of
its functions called from outside them, and it reaches each of its loops, outlines and joins, so the components of the other nodes are
those of the full graph). The reader's functions in a cycle with it are then in a cycle (join functions, reserved spellings, bare names).
A block with both kinds is kept out of `Funs` and judged whole by review/M1-S1's new `Reemit.judgeGroups`: one `mutual ... end` group in
the golden holding the reader's functions with the reader's texts, each method of the block the reader does not write, and those of its
loops, outlines and joins whose golden text names a function of the block, directly or through another of them; each member ends in
`partial_fixpoint`, nothing else is in the group, the members in the order of naming's list, one blank line between two. Check 1, check 8
(review/M1-S1's ObjectsBlocks) and review/M2-T6a's M2Goldens call it. Nothing is judged more loosely: the reader's functions of such a block
are judged byte for byte as before, and the group, its other members and their order are judged where before nothing was; every other
block is judged as before.

**Fixtures (check 9 of the set).** `documents/Mixed1-3.ir.json`, lifted with `achates extract --closure` from `documents/src/Mixed1-3.java`
(cycles through methods with arrays: the LeafRoutes shape; a block with a join function of the reader's (`p.join1`) and the loop of the
other method (`q.loop0`), and a second block `mid`/`self`/`self.join1` beside it; a loop of the other method that is a block of its own),
go through the product in-process. Reemit3 and Reemit2 each read the product's text the same (4 mixed blocks), see each of 25 planted
groups (nine kinds: the group flattened into `def`s, a call inside it rooted, two members swapped, the `partial_fixpoint` of the first or
the last member removed, a function of no cycle moved in, a block of its own moved in (only the membership rule sees it), the blank line
removed, the last member moved out), and the old reading (`externalsOutside`) differs on all three documents. A first draft that took
any loop, outline or join of the other method as a member missed the `member-out` plant (`self.join1` moved after `end`); membership is
now read from the texts.

**On the scratch activation** (STATUS.md with the M4-T16e lines removed and a Done line, `fixtures build`, `fixtures golden --update`,
`evidence --update` on the 22 activated paths: 238 new golden files, 34 evidence files, as the triage's): every review set alone,
sequentially (`build/rv16e/sweep.sh`): 51 of 54 ok with the sets of `HEAD`; red: M3-T4a and M2-T6a (above), M3-T13a check 8 only (a
scratch copy under `build/` has no `git ls-files`; the set passes on the worktree). With the repair: M3-T4a all nine checks (1,443 goldens,
759 by blocks, the two LeafRoutes goldens as groups), M2-T6a (1,443 judged, 0 failures), M1-S1, M3-D2spike, M3-S1, M4-T4a, M4-T4b (every
set that compiles a changed file) all ok, alone. Before the activation (the worktree): M3-T4a all nine checks (1,409 goldens).

**Cost.** M3-T4a alone on the scratch activation: 45.9 CPU s with the repair, 45.3 without (load 6, cap 60); check 9 runs in the existing
`Flow multi` JVM.

**Found in passing (review/M2-T6a's `reads`, deep tier only).** `--prove-reads M2-T6a` failed: the `fixture` lines (402, from M3-R1) missed
563 marked fixtures written since, and `tests/fixtures/expected/manifest` (read since M3-T4b) was not declared. Both added (965 lines, from
the command the file's comment names); `scripts/gate.sh --prove-reads M2-T6a` and `--prove-reads M3-T4a` pass.

## Set change (M5-F4 reviewer step of decision "M5-F4, review round 1: F1 and F2", item 3.2, 2026-10-09): the comment spelling

On branch `M5-F4` this set failed checks 1 and 7 on `assembler/java/spec/NamesDetailControl`'s `Funs.lean` (finding F2 of
`docs/reviews/M5-F4.md`: the emitter writes U+FFFD of a detail as `\u{fffd}`, which rule 3 did not give). The decision took option (b):
`docs/naming.md` rule 3 now gives that spelling. `review/M1-S1/tools/Reemit.java` (whose comment block this set's reader uses) writes it
(`docs/reviews/M1-S1.md`, the set change of the same day). Alone on the branch: all checks pass (2 min 42 s wall, about 49 CPU s at load
10). No file of this set changed.
