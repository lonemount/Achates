status: approved

# Review request: M2-T6a — goldens of the M2 fixtures, full gate, mutants

**Author:** triage, 2026-10-02. **Diff range:** `main...M2-T6a`. Trusted path changed: `tests/fixtures/expected/{ir,lean}/**` (new files only: 2454). Also changed: `STATUS.md` (task line, "Failures under triage" items 1 to 4), `docs/runs/M2.md` (the two entries of this task and the "Mutant Testing" section), this file. Second session: `main` (M2-T6fix) and `M2-R2` merged into the branch, then the gates, the cold measurement and the mutants rerun (`0d1b8e0` and the commit after it).

## What changed

| Commit | Content |
|---|---|
| `d96a69e` | `achates fixtures golden --update` after `achates fixtures build`: IR documents javac 200, ecj 158, kotlinc 134, assembler 36 in all (528 documents, of which the 119 of M1's fixtures under javac and ecj were already there and are byte for byte unchanged); 2640 Lean modules in 528 packages. 2454 files are new. Before the update `achates fixtures golden` said 119 IR documents and 595 Lean packages equal and **0 different**: no golden of an M1 fixture changes. |
| `58dfc7b`, then this commit | `docs/runs/M2.md` (both gate tables, the steps the failure cancelled run by hand, the partial cold measurement, the mutants) and `STATUS.md`. |

## What to judge

`plan/M2-tasks.md` M2-T6a says this task intends the change. Judge each new golden as the M1-S1 and M2-S1 reviews judged theirs:

- The IR documents are what `docs/ir-spec.md` sections 3 to 7 and 9 to 10 give for the class files of each compiler (block form and structurer included); a refusal has the reasons of the fixture's header (`reason:`), in the order of section 7.
- The Lean modules are what `docs/naming.md` ("Generated code", "Control flow (M2)") gives for each document.
- `tests/fixtures/review/M1-S1` (the M1 judge) failed on these goldens in the first session (84 failures of the judge, none of a golden). **M2-R2 fixed it and is merged into this branch**: the set passes in all four gate runs of the second session, and with it M0-T6 and M2-S1, which no longer pass 60 CPU s. Judge the goldens as above; the judge's skips of M2 methods (counted, not silent) are M2-R2's review.
- A second look at the three refusals the judge reports that differ from what it expects (`CallStatic#callPick`, `Calls2#useZ`, `#zArgJdk`, `RefJoin` four methods): the goldens say `UNSUPPORTED_INSN:invokestatic` (and the `UNKNOWN_EXTERNAL` callees beside it) as the fixtures' headers do (M2-F3b, ir-spec L19 and A1).

Not for this review but in the same run log (`docs/runs/M2.md`, "second session"): the mutants (**91 of 91 caught**, 0 survived, 0 harness errors; `ir-swap-arms` caught at `diff:smoke` since M2-T6fix; `ir-break-outer`, the known gap of M2-F4's finding, caught at `diff:smoke`), the gates (run 1 over its 600 s at the differential, run 2 ok 185.7 s, run 3 ok 50.6 s) and the cold measurement (over budget, 600.6 s, 1592 CPU s on a loaded host). The two over-budget runs are failure M2-T6a (5) in `STATUS.md`: the gate's budget, not a golden, so the goldens can be approved apart from it.

## Spec sections implemented

`docs/ir-spec.md` sections 3 to 10 (the IR of each class file); `docs/naming.md` "Generated code" and "Control flow (M2)"; `docs/fixture-format.md` section 12 (goldens); `docs/testing.md` section 3; PLAN §9.5 (mutants), §10.1 (gate), §11.2 (run logs); `docs/decisions.md` "M2-plan", "M2-plan2" item 5.

## Reviewer's verdict (round 1, 2026-10-02)

**Property.** Every new golden under `tests/fixtures/expected/{ir,lean}/{javac,ecj,kotlinc,assembler}/` is exactly what the
documents give for that compiler's class files of its fixture: the IR is the document `docs/ir-spec.md` sections 2 to 7 (the block
form, the structurer, 7.1's closure and `M*`), 9 and 10 prescribe for the judged methods of the fixture's header
(`docs/fixture-format.md` sections 4 and 8) and their closure, canonical and valid, with the header's verdict for each judged method
(a body for `ACCEPT`; for `REJECT` the codes and details of `reason:` as section 3.2 compares them), and its outcome under
section 4 is the JVM's on those class files; the Lean is the text `docs/naming.md` ("Generated code", "Names", "The shape of a
method", "Control flow (M2)", "The entry and the registry") prescribes for that document, byte for byte.

**Method** (`tests/fixtures/review/M2-T6a/`, README there). `tools/M2Goldens.java` judges every golden from the class files of
`achates fixtures build` (what `achates fixtures golden` lifts): the entries are derived from the header here (selectors, the
implicit entry and its exclusions, the primary class of section 8, the pinned `kotlin-stdlib` on a `kotlinc` class path), the run
set is 7.1's closure, and the document must equal the M2-T1e review's second reading (`Linked.second`: Relift2's steps 1 to 3,
then 7.1 with L19's linking, from the text) byte for byte; then Spec2's validator and canonical writer, the records against the
run set, the header's verdicts, and `Spec2.compare` against the JVM. `tools/Reemit2.java` is a second emitter written from
`docs/naming.md` (and the M1-S1 reviewer's `Reemit` for M1's parts): liveness over the structured IR, the functions of loops,
outlined blocks and join points, exit tuples and tags, the strongly connected components as `mutual` blocks with
`partial_fixpoint`; the five modules of every golden must equal its text. The product's lifter, structurer and emitter are never
called by the judge.

1. **The 528 IR goldens** (javac 200, ecj 158, kotlinc 134, assembler 36) are the second reading's documents byte for byte, every
   one canonical and valid under Spec2 (sections 9, 10, 10a), with exactly the records of the run set of 7.1, and the header's
   verdict on every judged method (3,000 or so judged methods; the three refusals the request names are below). The 119 M1 goldens
   under javac and ecj are among them, judged by the M2 readers too.
2. **Section 4 against the JVM** on every golden (`run.sh --deep`): 506,956 runs, 300 inputs a method under the headers' bounds,
   Spec2's interpreter on the golden against the class files of each compiler: 0 disagreements.
3. **The 2,640 Lean modules** equal the second emitter's text byte for byte, all 528 packages.
4. **Nine planted errors** in copies of goldens (a comparison `icmpge` written `icmpgt`; a callee id in an `UNKNOWN_EXTERNAL` detail;
   an offset; a temporary renamed in the locals; a tag of a loop exit; the arguments of a join function reordered; a
   `partial_fixpoint` dropped; a `_root_.` dropped from a call; a registry id) are each reported, and the untouched goldens beside
   them pass.
5. **`EmitShapes.java`** (filed here: shapes of "Control flow (M2)" the goldens do not reach, below) judged live under javac and ecj:
   what `achates fixtures ir` and `achates fixtures lean` write for it today is the second reading's document and the second
   emitter's text, and agrees with the JVM (2,170 runs).

**The three refusals the request names.** `CallStatic#callPick` and `Calls2#useZ` are refused with `UNSUPPORTED_INSN:invokestatic`
alone: L19 refuses the call at step 1 because the callee's descriptor has a `Z` parameter, and the callee is itself in `M*` and
linked, so step 4 adds no `UNKNOWN_EXTERNAL`. `Calls2#zArgJdk` and `RefJoin`'s four callers have `UNKNOWN_EXTERNAL:<callee>` rows
beside the L19 row because their callees are not on the class path (`java.lang.Boolean#hashCode(Z)I`, `String.valueOf`) or are
refused (`make`, `use`); the second reading gives the same rows, offsets and order. The goldens are right and the headers agree.

**Fixtures filed** (`tests/fixtures/review/M2-T6a/`): `run.sh` (the gate part, about 12 CPU s alone on the gate's C1 JVMs: checks
1, 3, 4 and 5; `--deep` adds check 2, about 160 CPU s), `tools/M2Goldens.java`, `tools/Reemit2.java`, `README.md`, and
`EmitShapes.java` (`compilers: javac, ecj`, `milestone: M2`, `ACCEPT`, `diff+monitor`, method parts with bounds): a recursive method
whose parameter is spelled like the first component of its own Lean name (`review` → `review_`); a `boolean` method with a
`return` inside a loop; a division before a loop and one inside it; a loop whose body ends in an `if` with both arms completing;
a method without parameters that has a loop, called from a loop, once as a dropped call; a `boolean` parameter's copy as a loop
parameter; a `switch` in a loop with `continue`, `return` and `break` arms; a join point of a recursive method that reads nothing
(`(_ : _root_.Unit)`, `join1 ()`); a `long` dummy (`0#64`); a return from the inner of two loops. **Its goldens are triage's to
write** (the gate's golden step lists it as missing in M2 and fails from M3).

**Also changed.** `tests/fixtures/review/M2-T1a/tools/Spec2.java`: `Spec2.extraClassPath` (the JVM of `compare` sees the stdlib
jar for a `kotlinc` fixture whose closure reaches it: `kotlin/tricky/KtStep.kt`, whose golden models `kotlin.internal.
ProgressionUtilKt#mod` and `differenceModulo` and refuses `getProgressionLastElement`, as 7.1 says for a class on the class
path). `tests/fixtures/review/M2-T2b/NopCallee.asm`: the header of `voidCallee(I)V` said `reason: UNSUPPORTED_TYPE`; section 7 gives
`UNSUPPORTED_TYPE:V` and `UNSUPPORTED_INSN:return` at 0, which the golden and the second reading both have; the M2-T2b review
set's header now lists both (a reviewer's fixture, no verdict changed; the rule of fixture-format 3.2 that a second code is a
finding is for a test writer's fixture against the tool, and here the text itself gives both codes).

**Tried and did not break it.** Every golden under the two independent derivations and the JVM (above); the ECJ variants
that differ from javac's (dead stores popped, folded booleans, inlined constants); kotlinc's `nop`s, `when` chains, ranges
through the stdlib's `ProgressionUtilKt`, `tailrec` loops; the assembler listings (`goto_w`, `lookupswitch` with unsorted keys,
version-49 dead code, irreducible cycles, `jsr`/`ret`); the closure's records for callees judged by no part; refusals with
several rows in the order of section 7; overloads (`f_I_I`, `f_II_I`, `f_J_J` with their loops in one block); methods that take
`Unit`; 33-level nests with outlines and their return exits propagated through two tuples; join points with no parameter;
`Z` methods with joins; the four words and the globals in names; and the live shapes of `EmitShapes.java`.

**What the text does not say** (notes for the owner of `docs/naming.md`; the bytes are the approved emitter's, and these are the
readings the second emitter needed to reach them; none is a defect of a golden): (1) a continuation that is only a jump (to a join
point, a loop's repeat, an exit) is written at each site and never shared, where "Continuations and join points" says one jumped to
twice is shared; (2) a join function of a function in a cycle is "a function of the block" only when it calls back into the cycle;
one that does not (`RecursionFibBounded.fib.join1`) is an ordinary `def` before the block, called from the root; (3) a region
with no result component returns `JResult Unit` and is bound `let _ ←`, where "Loops and outlined blocks" says no component is
`Unit`; (4) the join functions are numbered per method, function by function in the order of naming's list (the method, its
loops by id, its outlines by id) and in pre-order within each, skipping the continuations of (1); (5) a join function's
parameters are the live-in of its continuation under a liveness of its own function, in which an exit reads only the tuple
components it returns and a loop's repeat reads the loop's parameters (`AlgoGcdIter.gcdBinary.join1 a b`, not `shift`); a local
`jpN` takes the variables assigned in its statement that the continuation reads; (6) the definition of a join point comes after
the division steps and the `selN` binding of its statement, before the `if`; (7) the temporaries `q r sel tag ret b` are numbered
in the order of the IR's text, a region's body before the binders of its call (`Tags.exits.outline0` has `tag1`, the method
`tag2`); (8) the depth-first search of "Recursion and the order of definitions" visits a function's callees in the order of its
text with the arms of every chain of tests (`if … else if … else`) met last to first and a join function at its definition point
(`CallChain`: `step, e5 … e1, weigh, argOrder`; `Outlines.bothArms`: `outline1` before `outline0`); (9) a `switch` with no case
gets no `selN` (the selector's division steps stay, the default is written in place); (10) "an `else if` when `B` is one `if`"
applies to the arm's text, so an empty else arm whose inlined continuation starts with an `if` merges too.

**Gate.** `make t0` green (14.7 s; the first two runs were over budget on the Gradle test step alone, 58.5 s on a host at load 8 to
12, until `./gradlew test` had run once by hand after the new fixture: the fixture tree is an input of those tests). `make gate`:
two runs on a host at load 11 to 23 (4 cores), both **FAILED, over budget** on `diff --profile quick, fixtures + generated`
alone (run 1: cut at 176.6 s and 154.5 CPU s when the 600 s total ran out; run 2: cut at 160.1 s), every other step `ok`, this
set `ok` at 32.9 and 37.8 s wall, 14.2 CPU s both times; `golden IR: 530 document(s), 528 equal, 2 missing (listed)` (the two
are `EmitShapes.java`'s). That is failure M2-T6a (5) of `STATUS.md` (the gate's budget and memoization under the host's load;
triage's runs 1 and 3 and the cold measurement hit it the same way), not a golden: the goldens are approved apart from it, as the
request says.

## Set change (2026-10-03): the gate's rule on a golden that does not exist

Not a review round: a scope change of this set, asked for by the operator after M3-T1a's merge gate failed only at `review
fixtures: M2-T6a`. The judge counted `532 goldens judged ..., 29 missing` and `run.sh` wanted 0 missing; the 29 are the goldens
of the 13 waiting fixtures of `tests/fixtures/review/M3-T1a/` (milestone M3; 13 under javac and ecj or kotlinc, 3 assembled),
which the gate's own golden step lists and does not fail while M3 runs (`achates fixtures golden`, `GoldenIr.compare`: "missing
golden (listed, not failing: a fixture of M3)"; M3-T15a writes them).

**The rule now in the judge** (`tools/M2Goldens.java`, `listOrFail`): a golden that does not exist is listed (`missing ...
(listed, not failed: a fixture of M<m>, the current milestone is M<c>; ...)`, counted in the summary's `missing`) when the
fixture's milestone, read from its first part's `milestone` field as the product reads it, is the current one or later, and is
a `FAIL` when it is earlier. The current milestone is the first `M<n>` after `**Milestone:**` in `STATUS.md` (`-Dmilestone`
overrides; unchanged since the M3-D2spike round 2). The IR document and the Lean package are each one unit: an IR golden that
exists is judged as before even when its Lean package does not exist; a package that exists with a module missing is judged and
fails, as before. Every golden that exists is judged exactly as before: the 532 (M2's 528, `EmitShapes` and `D2Shapes` under
javac and ecj) all pass, 0 failures.

**`run.sh`:** check 1's report accepts any count of listed goldens (`-`) and prints the judge's `missing` lines after its `ok`
line, so the gate's log shows them; the stale block that counted `EmitShapes.java`'s goldens as expected-missing is gone (they
came with M3-S1); the planted run must report `0 missing` (every planted pair has its goldens in the copy, so every `FAIL`
there is a plant's); new check 5 pins the rule both ways on this set's own `EmitShapes.java` (M2) with `-Dmilestone` given by
hand, so it does not move with `STATUS.md`: against an empty golden tree, `M2` and `M1` list the two goldens and exit 0, `M3`
fails them; with the IR goldens and no Lean package, `M2` judges the IR (2 judged) and lists the package, `M3` judges the IR and
fails the package.

**Runs (foreground, this worktree, host load 7 to 12):** the set before the change FAILED on the 29 (7.3 s wall, 10.1 CPU s);
after it `all ok`, 25.1 s wall, **12.8 CPU s** (check 5 is five short JVMs; cap 60). The two sets that compile this judge
still pass: `review/M3-S1` (27.5 s, 16.3 CPU s) and `review/M3-D2spike` (62.7 s, 27.7 CPU s; its check 5 relies on the judge
under `-Dmilestone=M2` reporting D2Shapes's M3 header as selecting no method, which this change does not touch: those goldens
exist). No fixture, golden, verdict or trusted path changed.

## Set change (M5-F4 reviewer step of decision "M5-F4, review round 1: F1 and F2", item 3.2, 2026-10-09): U+FFFD in a detail

On branch `M5-F4` this set failed one check (the goldens: 1482 judged, 1 failure): `assembler/java/spec/NamesDetailControl`'s IR golden
writes the callee id `spec.Gone#m<U+0085>()I` of an `UNKNOWN_EXTERNAL` with U+FFFD, as `docs/ir-spec.md` section 7 says, and
`review/M2-T1e/tools/Linked.java`'s second reading wrote U+0085. `Linked` now replaces as section 7 does (`docs/reviews/M2-T1e.md`, the
set change of the same day). Alone on the branch: all ok, 1482 goldens judged, 0 failures (88 s wall). No file of this set changed. The
set had not run on the branch before: the gates of the test writer, triage and review round 1 were cut over budget before it.
