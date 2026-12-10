status: approved

# Review request: M2-T2b — the structurer and the lifter on ECJ and kotlinc output

**Author:** builder-trusted, 2026-10-02. **Diff range:** `main...M2-T2b` (main was merged into the branch in the second round and again after it, M2-F3b and M2-F8 among the commits, so the range is this task's own commits). **Two rounds.** *Round 1* (before the architect's answer on `nop`): the task found nothing to fix in `frontend/structure/src/main` or `frontend/lift/src/main`; it changed tests (`frontend/lift/src/test`, `frontend/structure/src/test`, the Kotlin sources under `src/test/resources`), one `build.gradle.kts` line in each module, `docs/decisions.md` (entry "M2-T2b"), the two notes ("ECJ and kotlinc (M2-T2b)") and `STATUS.md`. *Round 2* (decision "M2-plan2" item 2, `plan/M2-tasks.md` M2-T2b, "`nop`"): **kotlinc's `nop` is translated as no statement. This is a change of the spec and of the trusted lifter, and it is what this review is asked about first** (next section). Files of round 2: `docs/ir-spec.md` (the row of section 6's table, rule **L21**, `nop` out of section 7's list and a clause in its unreachable row, one sentence in L19, the header and the intro of section 6), `frontend/lift/src/main/java/achates/lift/Refusal.java` (4 lines: `NOP` is translated in `Subset.BLOCKS`; the class comment) and `Translator.java` (`case Opcodes.NOP -> { }`), the tests below, `docs/decisions.md` (item 6 of "M2-T2b"), the notes and `STATUS.md`. No fixture, no golden, nothing under `docs/promise/**`, no `assumes` word. `Lifter.lift` (M1's frozen subset) is not changed and still refuses `nop`.

## What changed

| File | Content |
|---|---|
| `frontend/lift/src/test/java/achates/lift/Compile.java`, `frontend/structure/src/test/java/achates/structure/Compile.java` | `Compile.with(compiler, fileName, source)` runs `achates.fixture.Compilers.compile` (ECJ, kotlinc or javac as the fixture build runs them) and reads the class files; `Compile.classPath(compiler, classes)` puts the pinned `kotlin-stdlib` behind a Kotlin class. |
| `…/lift/Built.java`, `…/structure/Pipeline.java` (`Built`) | The classes of one compiler, its `Ir.Compiler` and the class path the lifter reads them from. |
| `…/lift/BlockLift.java`, `…/structure/Checks.java`, `Jvm.java` | Overloads that take a `Built` (the `Map`-based ones delegate with javac); `Jvm.inputs` with bounds (`docs/fixture-format.md` 9.2); `Checks.refusedForKnownReasons` and `deadInstruction` (below). |
| `…/lift/OtherCompilersTest.java` (19 tests) | The sources of `BranchesTest`, `SwitchesTest`, `CallsTest` under ECJ; Kotlin counterparts (`src/test/resources/kotlin/Branches.kt`, `Calls.kt`); `tailrec` (also with a `Boolean` parameter: the entry block before the loop); mutual recursion; `Layouts.kt` (16 layouts in which kotlinc writes a `nop`: refused with exactly the reasons and offsets `javap` gives); `Ranges.kt` (`step`); names of inline locals; lines. `BranchesTest`, `SwitchesTest`, `CallsTest`: three `SOURCE` constants are package-private and the lists they run are static members. |
| `…/structure/ShapesTest.java`, `resources/shapes/Shapes.kt` | `Shapes.java` under ECJ (40 methods) and `Shapes.kt` under kotlinc (63 functions); the shape each layout gets (`Show`: an ECJ `while` and `for` are the same loop as javac's; a closed Kotlin range needs a `block`; `tailrec` is a `loop` first; a `when` is a `switch` or a chain). |
| `…/structure/RandomKotlin.java`, `RandomProgramTest.java`, `RandomJava.java` | A random Kotlin generator; the random tests under ECJ and kotlinc, with and without calls, and a deep-nest run; `RandomJava`'s dead `do` condition (one line). |
| `…/structure/OutliningTest.java` | The else-if chain and the nest of loops under ECJ and Kotlin, and a Kotlin `when` of 30 ranges. |
| `…/structure/FixtureTreeTest.java` (deep tier) | Every fixture of `tests/fixtures/{java,kotlin}` (waiting ones included), built with each compiler of its header, lifted with the closure and structured in process, checked against its header. |
| `docs/decisions.md`, `docs/notes/*.md`, `STATUS.md` | Decision "M2-T2b"; the notes (with the deep-tier numbers); Findings, "Needs a human" and the Done line. |

## Spec sections implemented

Round 1 changed none: it is the check of section 13 (13.1 to 13.8) and L14 to L20 on the output of the two other compilers, and of section 7's refusals on what they write (unreachable code, calls into the standard library, a `boolean` argument). `docs/fixture-format.md` 3.1, 3.2, 5 and 9.2 for `FixtureTreeTest`. **Round 2 implements and changes `docs/ir-spec.md` section 6 (table row `nop`; L21; the sentences in L19 and the intro) and section 7 (the list of refused instructions; the unreachable row), for decision "M2-plan2" item 2.**

## Round 2: the question about `nop` (`plan/M2-tasks.md`, M2-T2b, "`nop`")

**Can a `nop` move a block cut, a line, an offset or a reason the record shows?** The builder's answer is in L21 (read it first) and in the five places below; each has a test that a reviewer can extend with a listing of their own (an `.asm` through `achates extract` shows the lifter's answer only for M1's subset until M2-T2c; `Lifter.liftBlocks` and `Lifter.liftDocument` are the block form's):

1. **The cut.** `nop` is no leader by itself and never ends a block (`Flow.endsBlock`, `Translator.leaders` are unchanged). A `nop` that a jump targets, or that follows a jump or a return, starts a block; a block of `nop`s alone has no statement and goes on into the next, so it is *trivial* (13.1) and threading takes it out of the form. **Claim**: the structured body, locals and statement lines of a class file are those of the same class file with its `nop`s taken out. Tested on the 16 layouts of `Layouts.kt` (`OtherCompilersTest`: statements, locals and parameters equal as block forms), on the 7 natural-layout functions of `Shapes.kt` (`ShapesTest.aNopOfKotlincIsNoStatementAndNoBlock`: `Ir.Lifted` equal after structuring), and by running the 1,000 + 1,120 random Kotlin functions, 777 of which hold a `nop`, against the JVM. Try: a `nop` between the two operands of an `if_icmp` (an expression that crosses it), a `nop` as the first instruction of a `switch` arm that other keys share, a `nop` that is both the target of a back edge and the first instruction of the method (block 0), a method whose only blocks are `nop; goto` (an empty loop), a `nop` before the `tableswitch` padding.
2. **An offset.** A block's `at` is the offset of its first instruction, the `nop` when it starts with one (`aBlockThatStartsWithANopHasItsOffsetAndItsLine`: `iconst_0; istore_1; nop; iinc …` has its loop header at 2, not 3). It is read for one thing, the `IRREDUCIBLE_CFG` reason of the structurer (`Structurer.java:69`; no other use of `Block.at()` or `Block.line()` in `frontend/structure/src/main`). A reason's `at` for any other row is the instruction's own offset, which a `nop` does not change. **Question for the reviewer:** is "the `nop` that begins a block" the right `at` for that reason, or should it be the first instruction that is not a `nop`? The builder chose the first so that `at` is the start of the block that L14 cuts; a method that is irreducible with a `nop` at the head of the lowest named block shows the `nop`'s offset.
3. **A line.** A statement's line is L10's for its own instruction: a `nop` neither gives nor takes one. A block's `line` is its first instruction's (the `nop`'s, for the reason above). **The one statement whose line a `nop` can set is a flush (L15)**: it takes the line of the last instruction of the block, so a block that ends in a `nop` and falls into a join with a value on the stack gets the `nop`'s line on `s0 := …` (`aFlushAfterANopAtTheEndOfABlockTakesTheLineOfTheNop`). If "the last instruction that is not a `nop`" is better, it is a one-line change in `Translator.flush` and one sentence in L21; say so.
4. **A reason.** Step 1 gives no reason for a `nop`; a method whose only reason was a `nop` is lifted, and a method with another reason loses the `nop`'s (`aNopBesideAnotherRefusedInstructionGivesOnlyTheOtherReason`). A `nop` that no path reaches is still `UNSUPPORTED_INSN:nop` from step 2 when it is the lowest dead instruction, and a dead `iconst_1` before a `nop` is `UNSUPPORTED_INSN:iconst_1` (a method with dead code and a `nop` that something reaches used to report the `nop` and now reports the dead instruction: the reason of the same refused method can change, never from refused to lifted for code that never runs). **Dead code stays refused, as the architect left it** (ECJ's dead `goto`).
5. **The instruction after a call.** `invokestatic; nop; pop` keeps the result in a temporary (`assign(t, call)`), where `invokestatic; pop` writes the statement `call`: the code is the same for the JVM, and the IR has one more local (`aNopBetweenACallAndItsPopKeepsTheCallResult`, compared with the JVM with the callee).

Also look at: the **M1 subset** (`Refusal.translatable(insn)` with `Subset.M1`) is deliberately unchanged, so `achates extract` (which calls `Lifter.lift` until M2-T2c) still refuses a `nop`, and the gate's `achates diff` agrees with the four `REJECT UNSUPPORTED_INSN:nop` parts of M2-F2 until M2-T2c wires `liftDocument` in; `FixtureTreeTest` (which already calls `liftDocument`) finds those four lifted and lists them in `OPEN_FINDINGS`, with eleven more disagreements that the fixtures of M2-F8 bring (below, "After the third merge"). Whether the M1 subset should translate it too is a question of M2-T2c's timing, not of soundness.

**Tests of round 2.** `NopTest` (9, assembled: no statement, the loop header, a `nop` beside another target, the flush, the call, the operands of a comparison, a switch after 0 to 3 `nop`s, a dead `nop`, a `nop` beside another reason); `OtherCompilersTest` (20: the 16 layouts lifted, equal to the stripped class and to the JVM; the header block of `while (true)`; the `step` callee's reasons without the `nop`); `ShapesTest` (the strip test and 7 more functions); `RandomKotlin` writes half of its functions in the natural layout (every layout of the finding) and `RandomProgramTest` counts the ones with a `nop`; `FixtureTreeTest`'s `OPEN_FINDINGS` (the four parts of M2-F2 in round 2; fifteen entries after the third merge, below). `Nops.strip` is ASM's tree API removing the `NOP` nodes and keeping labels, line numbers and the local variable table, with `COMPUTE_FRAMES`: a defence is that both the original and the stripped class are run against the JVM as well.

## The reviewer's question for round 1 (`plan/M2-tasks.md`, M2-T2b)

**Which control-flow graph shape does the structurer accept but structure wrongly, for the output of ECJ and kotlinc?** And the soundness side of the same question: **which pattern of either compiler does the lifter accept and translate to something that is not the JVM's run?** The builder found none (below); the review is a second try from the compilers' side.

## Where to push

1. **ECJ's layouts that javac does not write**: the test of a loop at the bottom (`goto T; B: body; T: test`), `switch` with its own `goto` chaining (it leaves unreachable `goto`s: the lifter refuses those methods by step 2), conditional jumps for `&&`/`||`/`?:` (two tests to two constants), `final` locals and constant folding, `switch` on a constant selector (ECJ drops the other arms' code), `do`/`while` with `continue`. Try loops whose test stores a local that the body reads (`while ((x = f()) > 0)`) inside a `switch` arm inside another loop.
2. **kotlinc's**: `for (i in a..b)` with a closed range at both ends of `Int` and `Long` (the test at the bottom, `if (i == last) break`), `downTo` with a negative start, `until` with an empty range, `repeat` with `return@repeat` and a non-local `return`, a `when` mixing constants and ranges (a `switch` over the constants only, the rest a chain), `when` with `break` and `continue` inside a loop, `tailrec` with a `Boolean` or `Long` parameter and with a loop inside it (the loop's header is not block 0 then), `if` as an expression whose arms hold a call, inline functions of the user's (`$i$f$…` names), labeled `break@outer` out of a `when`. The generator `RandomKotlin` covers the list but not a `tailrec` function, a user's inline function, or `Boolean` or `Long` parameters.
3. **`Checks.refusedForKnownReasons`** hides a refusal in the random tests: one whose every reason is `UNSUPPORTED_INSN:nop`, or `UNSUPPORTED_INSN:<m>` where `<m>` is the mnemonic of the lowest instruction that ASM's `Analyzer` gives no frame, or `UNKNOWN_EXTERNAL` of such a method. Look for a way that it hides a real defect: a method with dead code that is also refused for a wrong reason, or a `nop` that the lifter should have translated.
4. **`FixtureTreeTest`** compares an `ACCEPT` method with the JVM on the edge values inside its `bound`, with the interpreter's budget as an escape (`past the budget`: 117 of 328,684 runs, all deep recursion). A mismatch it cannot see is one that only a value outside the edge set shows.

## Evidence

- **`./gradlew -q :frontend:lift:test :frontend:structure:test`**: green (fast tier of `frontend/structure`: 17.9 s of test time; `OtherCompilersTest` 3.6 s). **`make t0`** passes on every commit; **`make gate`** on the last commit: in the Done line of `STATUS.md`.
- **Deep tier** (`:frontend:structure:deepTest`): `FixtureTreeTest` passes with its open findings (below, "After the third merge"); the random runs (ECJ: 120 classes of 25 methods and 300 of 10 with calls; kotlinc: 100 classes of 25 functions, 200 of 10 with calls, 60 deep nests): the table is in `docs/notes/structure.md`, "Deep-tier runs".
- **Findings** (`STATUS.md`): ECJ's unreachable `goto`; the four `REJECT UNSUPPORTED_INSN:nop` parts of M2-F2, lifted since round 2; the eleven of the third merge (below). (`CallStatic#callPick` of rounds 1 and 2 is resolved: M2-F3b made it a `REJECT UNSUPPORTED_INSN:invokestatic`, which is what the lifter says.) **Needs a human**: whether the lifter ignores unreachable code (the architect's: it changes step 2). The `nop` half was answered by decision "M2-plan2" item 2 and is round 2.
- **Round 2 deep tier** (main of that day: the numbers of the second merge): `FixtureTreeTest` 197 fixtures, 846 parts, 2,387 `ACCEPT` and 7 `REJECT` methods, 286,771 runs, 7 open findings (`callPick` ×3, the four `nop` parts); kotlinc random 1,000 of 1,000 functions checked (448 with a `nop`; 82 were left out in round 1), with calls 1,120 of 1,120 (329); ECJ random 2,789 and 4,073 as before (no `nop` in ECJ's output). Tables in `docs/notes/structure.md`.
- **After the third merge** (`git merge main` after M2-F3b, M2-F8 and the Kotlin twins of M2-F6; no fixture edited, no `src/main` file changed; the only code change is `FixtureTreeTest`'s list and one line that prints each failure): `FixtureTreeTest` **267 fixtures, 970 parts, 2,816 `ACCEPT` and 139 `REJECT` methods, 328,567 runs** (117 more past the interpreter's budget, deep recursion), **15 open findings, all of Kotlin files**. (1) The three `callPick` disagreements are gone (M2-F3b). (2) The four `nop` parts of M2-F2, as in round 2. (3) **Six methods of M2-F8's `UnsupTryCatch.kt` and `UnsupTryFinally.kt`** (`safeDiv`, `safeRem`, `safeLongDiv`; `returnInTry`, `doubleInTry`, `longInTry`): the header lists `UNSUPPORTED_INSN:nop` among the details and the pipeline no longer writes it (L21); the codes are as the header says and the other details too. The test-writer step of this task decides them with the four. (4) **Five methods that kotlinc writes beside the ones the file is about, which the file's whole-class `REJECT` also judges** (`docs/fixture-format.md` section 4, "No method part": every non-synthetic method of the primary class): `UnsupLambdaKt#addOne$lambda$0(I)I`, `capture$lambda$0(II)I`, `twoArgs$lambda$0(II)I` are plain `y + 1`, `y + k`, `p * q` and are **lifted** (the header says `INVOKEDYNAMIC` and three `UNSUPPORTED_INSN`); `UnsupMethodRefKt#viaAbs$abs(I)I` and `viaSum$sum(II)I` call `Math.abs` and `Integer.sum` and are **`UNKNOWN_EXTERNAL`** (L19, section 7; the header's codes are `INVOKEDYNAMIC` and `UNSUPPORTED_INSN`). The pipeline follows the spec in both: this is for the test writer and the architect (a method part that names the methods the file is about, or headers that list these too), not a soundness finding. Nothing here changes a question of this review. Tables: `docs/notes/structure.md`. `make gate`: in the Done line of `STATUS.md`.

## Not covered

- A second reading by someone else (this review). Kotlin `object`s, `companion object`s, `@JvmStatic`, default arguments (`f$default`), `inline` classes: references and instance methods, M3 and M4. Kotlin `Long`/`Boolean` in the random generator beyond a `Long` comparison and a `Boolean` flag.
- kotlinc's other versions and flags: the pinned 2.4.20 with the flags of `docs/fixture-format.md` section 5 only (`-jvm-target 21`, K2's code generation; a K1 or `-Xno-optimize` build writes other layouts).
- Fixtures the test writer could add: a Java source that ECJ compiles with a dead `goto` (a `switch` whose last arm returns, inside the `then` branch of an `if`/`else`; `compilers: ecj`, `REJECT UNSUPPORTED_INSN:goto`, which `docs/fixture-format.md` 3.2 lets name its detail), and a Kotlin file with a `tailrec` function that has a loop and a `Boolean` parameter.

---

## Review (round 1): approved

**Reviewer**, 2026-10-02, on `main...M2-T2b` at `a51703c`. Fixtures: `tests/fixtures/review/M2-T2b/` (README there; `run.sh` in
the gate, about 45 s of wall and 33 CPU s alone, of which the in-process kotlinc compile is 8; `--deep` runs the random graphs at
full size; the set waits for M2-T2c, M2-T3b and M2-T3c in `STATUS.md`, as the architect listed it).

**The property.** A `nop` is an instruction like any other for the cut (L14), the offsets, the lines (L10) and the reachability
search of section 7, and nothing for the stack and the statements: no statement, no entry, no reason for a `nop` that a path
reaches; a `nop` that no path reaches is the unreachable row at its own offset. So the structured body, locals and statement lines
of a method are those of the same method with its `nop`s taken out, but for the two exceptions L21 and L19 state (a flush after a
block that ends in a `nop` takes the `nop`'s line; `invokestatic; nop; pop` keeps the call's temporary), and the document runs as
the JVM runs the class.

**What was read.** The two changed sources against L21 and the rules it leans on: `Refusal.translatable` takes `NOP` in
`Subset.BLOCKS` only (M1's subset frozen, as stated); `Translator.step` has the empty case, and everything around it is unchanged
and gives L21's answers for the right reasons: `leaders` and `Flow.endsBlock` make a `nop` a leader only as a target or after a
jump, a switch or a return; `translateBlock` sets `currentLine` for each instruction before the terminator's flush, so a trailing
`nop` is what the flush reads, and a block's `at` and `line` are `code.offset[first]` and `code.line[first]`; `call` compares the
opcode of `code.insns[i + 1]`, which is the `nop` and not the `pop`; the untranslated-caller form (`Translator.shape`) runs the
same `step`, so a `void` callee's caller with `nop`s is asked about the same blocks; `Flow.reachable` and step 2 treat it as any
instruction; `Code.line` is L10 by offset; the structurer reads a block's `at` only for `IRREDUCIBLE_CFG`. The spec change: the
table row, L21, the two clauses of section 7, the sentence in L19, consistent with L14 to L20 but for the two wording points
below. No golden changes, nothing under `docs/promise/**`, no `assumes` word, no fixture edited.

**The second reading.** Relift2 (the M2-T1a review's lifter and structurer, written from the text) got L21 in two lines (`NOP` in
its translated set and an empty case in its step), which changes nothing for a class without a `nop`; every earlier review set is
unchanged. The trusted pipeline then equals it, and Linked's second reading (7.1 and L19's linking) with it, on everything below.

**Fixtures filed** (`tests/fixtures/review/M2-T2b/`, each judged against expected bytes, the second reading, Spec2's rules, the
13.8 counts and the JVM; five planted errors show the comparisons are not vacuous):

- `NopCuts.asm` (17 methods): `nop`s between the operands of `if_icmp`, `iadd`, `lcmp` and across `dup`; block 0 a loop header
  that starts with `nop`s; block 0 a `nop` alone that a back edge targets (trivial, threaded to the header at offset 1); a
  `nop; goto` block to itself; `nop`s before the selector, between it and the `tableswitch`, at the start of arms that keys
  share, an arm that is `nop; goto default` (its key left out), three `nop`s that move the padding; `invokestatic; nop; pop` and
  `pop2` beside `invokestatic; pop; nop`; a flush after a trailing `nop`; a `nop` after a return that a jump targets; a `nop`-only
  block reached by a jump and by fall-through; a `Z` parameter (entry block) with a `nop` header at offset 0.
- `NopIrreducible.asm`: `IRREDUCIBLE_CFG` at the `nop` that starts the named block (`at` 4, not the `iinc` at 5), and through
  `nop; goto` entries (`at` 12).
- `NopDead.asm` (version 49): a dead `nop` (`UNSUPPORTED_INSN:nop` at 2), a dead `iconst_1` before a dead `nop`, a live `nop` with
  dead code later, a dead `nop` after a `goto`, a `nop` beside an `i2b` (the `i2b` alone), and a method of live `nop`s (lifted).
- `NopCallee.asm` (through `liftDocument` with the closure): a callee with `nop`s is in `M*`; a callee refused for a dead `nop`
  makes its caller `UNKNOWN_EXTERNAL`; a `void` callee's caller with a `nop`-headed cycle entered twice is `UNKNOWN_EXTERNAL` and
  `IRREDUCIBLE_CFG` at the `nop`.
- `Nops.kt` (kotlinc 2.4.20 in the process, 22 functions, 8 `nop`s in 7 of them): `while (true) {` as the first instruction (the
  `nop` at offset 0 is the loop header), the same with `Long` and `Boolean` parameters, `when {`, a `when` of constants and ranges
  in a loop with `break` and `continue`, `break@outer` from a `when`, `if` expressions with calls, `repeat` with `return@repeat`,
  a labeled `run`, nested `repeat`, `continue` in `do`/`while`, empty `then`s, `tailrec` with a loop and a `Boolean`, empty and
  negative ranges, a range to `Int.MAX_VALUE`, `maxOf` beside a `nop` (`UNKNOWN_EXTERNAL`), an `inline` function and its call
  site; 21 lifted, 2,156 runs against the JVM.
- `tools/Nop.java built`: ASM-built methods with line numbers: the header block at offset 2 with the `nop`'s line, the flush after
  a `nop` at line 23 (22 without it), `IRREDUCIBLE_CFG` at 4 with the `nop`'s line, `t1 := call` at the call's line with no
  statement at the `nop`'s or the `pop`'s, a `nop` with a line of its own between two statements, a `nop` that carries the entry.
- `tools/Nop.java graphs`: the M2-T2a review's random control-flow graphs with `nop`s sprinkled in (150 and 40 in the gate, 600 and
  150 deep; 300 and 60 for the review, 245 lifted, the rest refused as Relift2 refuses them), and the strip check on each.
- The strip check (`tools/Nop.java strip`): every file above, the document against the document of the same class with its
  `nop`s removed (labels, lines and the variable table kept): equal, but for the flush's line and the call's temporary, which it
  notes, and for methods refused for the `nop` itself (the dead code is gone or another instruction without it).

**The builder's two choices.** (2) Keep the `nop` as the `at` of `IRREDUCIBLE_CFG`: 13.2 names "the offset of the first
instruction of the lowest-numbered block", that is the `nop`, the M2-T2a judge requires `at` to start a block, and the strip check
shows that only offsets move; `NopIrreducible.asm` pins it. (3) Keep the last instruction's line for the flush: it is L15's text,
both readings give it, `built flushNop` pins it; kotlinc wrote no such flush in the 22 functions, so it is rare in practice.

**Findings** (wording of L21; no fixture fails, so none is a rejection; for the builder when the text is next touched):

1. L21's cut bullet, "Taking the `nop`s out of a method's code gives the same body after structuring, the same locals and the same
   lines of the statements; only the offsets differ", overstates by its own call bullet: `invokestatic; nop; pop` has the body
   `t := call …` and one more local than `invokestatic; pop` (`NopCuts.asm` `callThenNopThenPop`, `longCallThenNopThenPop2`;
   the strip check notes both). The sentence should except the call before a `nop` and a `pop` as it excepts the flush.
2. "A `nop` gives no line to a later instruction" holds only as L10 holds: when the `nop`'s offset carries the only
   LineNumberTable entry before the next instruction, L10 gives that instruction the entry's line, which is the `nop`'s
   (`built nopCarriesLine`: the `iinc` after a `nop` at line 71 has line 71; the trusted code and Relift2 agree). "No line but
   what the LineNumberTable gives by offset" is what the code does.

**Tried without breaking it.** Everything in the fixtures above, and: a loop of 40,000 `nop`s (the backward branch becomes
`ifle; goto_w`: lifted, Relift2's bytes, the JVM, the same document as without the `nop`s); the random graphs at the full sizes;
`Checks.refusedForKnownReasons` (the builder's test helper, "where to push" 3): with `nop` translated it hides only a dead-code
refusal of the lowest unframed instruction and `UNKNOWN_EXTERNAL`, and a wrong lift behind a dead-code refusal is invisible by
construction (the method is refused), so no fixture; the M1 subset still refuses `nop` through `achates extract`, as the request
says, which the gate's `diff` relies on until M2-T2c. For the test writer's step: the four M2-F2 parts are lifted under L21, and
the `nop` of `while (true) {` carries the line of the brace, which no statement has.

**Note for builders (the reviewer may not write `docs/notes/`).** Running the pinned kotlinc outside Gradle, as
`tools/Nop.java` does through `achates.fixture.Compilers.compile("kotlinc", …)`, needs exactly the runtime class path of
`frontend/fixture`: the jar, ECJ, `kotlin-compiler-embeddable` 2.4.20 and its dependencies (`kotlin-stdlib`,
`kotlin-script-runtime`, `kotlin-daemon-embeddable`, `kotlin-build-tools-api`, `kotlin-reflect` 1.6.10,
`kotlinx-coroutines-core-jvm` 1.8.0, `annotations` 13.0). Sweeping every `org.jetbrains.kotlin/*` jar out of the Gradle caches does
not work: `$GRADLE_USER_HOME` (`/cache/gradle`) also holds the Kotlin DSL's own compiler jars, and two compiler versions on one
class path fail inside `K2JVMCompiler` with `ClassCastException: FirExtensionRegistrarAdapter$Companion cannot be cast to
ProjectExtensionDescriptor`. The set asks Gradle instead, with an init script (`tools/runtime-classpath.gradle`:
`gradle.projectsEvaluated`, guarded against the included `build-logic` build, registers a task that prints
`configurations.runtimeClasspath.resolve()` of `:frontend:fixture`): `./gradlew -q -I <script>
:frontend:fixture:reviewRuntimeClasspath`, about 1.5 s with a warm daemon. A cold `K2JVMCompiler` in the process costs 6 to 8 CPU s
for one file of 22 functions. A `URLClassLoader` with a null parent over kotlinc's output loads `<Stem>Kt` and runs its `Int`
functions without `kotlin-stdlib` on the path, as long as no function's signature mentions a Kotlin type (`getDeclaredMethods`
resolves parameter types: an `inline fun` with a lambda parameter needs `kotlin/jvm/functions/Function1`). K2 writes few `nop`s:
8 in the 22 functions of `Nops.kt`, for `while (true) {`, `when {`, `run lbl@{`, `repeat(n) {` and `maxOf` on their own lines; a
`when` with a subject, `break`/`continue` in loops, empty `then`s and blank lines around an `if` gave none.

---

## Round 2 request (builder-trusted, 2026-10-02, after the approval)

**Diff range:** `main...M2-T2b` as before; since the approval (`8fc3ad0`) it is `8fc3ad0..HEAD`. **No file of `frontend/lift/src/main`, `frontend/structure/src/main`, `docs/ir-spec.md` or `docs/promise` changed since the approval** (`git diff 8fc3ad0 HEAD -- <those paths>` is empty): the text and the code you approved are the ones in the tree. Spec sections: the same, `docs/ir-spec.md` section 6 (L21) and section 7, and `docs/fixture-format.md` 3.2 and 4 for the fifteen parts below. Three things changed:

1. **Main was merged again** (`f9c3390`: M2-T2c, M2-F10, M2-T5a; `frontend/cli`, `affected`, `diff`, `fixture` and `verify` changed, nothing of the lifter or the structurer). **One sentence of the first request is out of date: `achates extract` no longer refuses a `nop`.** M2-T2c wired `Lifter.liftDocument` in (`frontend/cli/.../Lifting.java`), so `extract`, the golden IR and `diff` use the block form that translates `nop` under L21; `Lifter.lift` (M1's subset) is still frozen and still refuses it, and nothing but its own tests calls it. A listing of `nop`s that you give to `achates extract` is now lifted as the trusted pipeline lifts it.
2. **`OPEN_FINDINGS` of `FixtureTreeTest` is empty** (the only file of `frontend/` this step changes: the list and its comment, 4 lines added, 29 removed; no `src/main` file). The deep run on the merged tree before the edit: `fixture tree: 298 fixtures, 1173 parts, 3291 ACCEPT methods, 139 REJECT methods, 417416 runs, 117 runs past the interpreter's budget, 0 failures`, and the test failed on `an open finding is gone or has changed` with `but was: []`, as the test writer said. After the edit it passes (1 min 16 s, compiles memoized). The 117 runs past the budget are the same deep recursion as before. Figures in `docs/notes/structure.md`.
3. **The test-writer step decided the fifteen parts of the old list from L21 and section 7 (commits `bceaa09`, `3aa3db7`; `tests/fixtures/CATALOG.md`: "Notes on the M2-F2 files", the `nop` bullet, and "Notes on the M2-F8 files"). The test writer saw 0 disagreements with the pipeline, and so does the deep run.** The four `nop` parts of M2-F2 are `ACCEPT` (`diff+monitor`): `WhileTrueBreak#ownLine`, `KtWhenNoSubject#signOwnLines`, `KtRepeat#nestedRepeat` (`bound: n in -5..60, m in -5..60`), `KtInlineFun#nestedTwice` (its `REJECT` override lines are gone). The six try methods of `UnsupTryCatch.kt` and `UnsupTryFinally.kt` stay `REJECT` and lose `UNSUPPORTED_INSN:nop` from their headers (as their Java twins). `UnsupLambda.kt` and `UnsupMethodRef.kt` name the parts they are about (`addOne`, `capture`, `twoArgs`; `viaAbs`, `viaSum`), so the whole-class `REJECT` no longer judges the five bodies that kotlinc writes beside them (the three `$lambda$0` are lifted and the two bridges are `UNKNOWN_EXTERNAL`: section 7 and L19, unchanged). Files: `tests/fixtures/kotlin/{spec/UnsupLambda,spec/UnsupMethodRef,spec/UnsupTryCatch,spec/UnsupTryFinally,tricky/KtRepeat,tricky/KtWhenNoSubject,tricky/WhileTrueBreak,tricky/KtInlineFun}.kt` and `CATALOG.md`: comments, headers and the one `nestedTwice` header, no method source.

**For you.** (a) Does each of the four `ACCEPT` verdicts follow from L21 (the `nop` of each is on a path; the rest of each method is in the translated set)? (b) The two wording findings of your round 1 (L21's cut bullet and "a `nop` gives no line to a later instruction") are **not applied here**: they are a change of the spec text and this step changes none; they wait for the next time L21 is touched, unless you want them in this round, in which case say so in the review.

**The gate is red on one step, and not because of this task's code.** `make gate` fails in `diff --profile quick`: 4,092 methods pass, 1 fails, 0 not modeled, 0 errors, and the one is **`review.NopCuts#nopGotoSelfLoop(I)I` of `tests/fixtures/review/M2-T2b/NopCuts.asm`, your fixture**. It is `iload_0; ifne X; iload_0; ireturn; X: nop; goto X` with `// bound: #0 in -2..2`: for four of the five inputs the method never ends, and since M2-T2c wired `diff` to run the set, "a timeout is never a pass" (D13): `4 JVM timeout(s), 4 model timeout(s)`. The model and the JVM agree that it does not end; the bound admits inputs that never end. That is for you to fix in this round (inputs that end, for example `#0 in 0..0`, or another way to judge the part): it is under `tests/fixtures/review`, which this role does not edit, and the merge's gate (`ops/finish`) shows the same failure until it is fixed. I did not re-run `make gate` in this step (its figures are the test writer's last two runs in `STATUS.md`: the first over its 600 s budget in `diff`, the second red on this one method; this step changes a deep-tier test file only). `make t0` is run in the foreground before the commit.

---

## Review (round 2): approved

**Reviewer**, 2026-10-02, on `main...M2-T2b` at `5c5f2c9` (the three things since the approval at `8fc3ad0`: the merge of main
`f9c3390`, the test writer's `bceaa09` and `3aa3db7`, the builder's `5c5f2c9`). `git diff 8fc3ad0 HEAD` is empty on
`frontend/lift/src/main`, `frontend/structure/src/main`, `frontend/{emit,own,kotlin}`, `lean/AchatesExec*`, `docs/ir-spec.md` and
`docs/promise/**`: the text and the code of round 1 are the ones in the tree, and the property of round 1 stands unchanged. No
golden changed without a reason, no `assumes` word is new.

**What was read.** The diff of the merge where the review set meets it (`frontend/cli/.../Lifting.java`: `extract`, the golden IR
and `diff` run `Lifter.liftDocument`, so a `nop` reaches the gate's `diff` under L21; `DiffInputs.lines` with a header's ranges:
the edge values inside the range, `lo`, `lo + 1`, `hi - 1`, `hi`, random rows folded in; `InputGenerator.fold`), `FixtureTreeTest`
(`OPEN_FINDINGS` is `List.of()`, 33 lines, no `src/main` file), the eight Kotlin fixtures (headers and comments only: no method
source line changed) and the two `CATALOG.md` notes.

**(a) The four `ACCEPT` verdicts follow from L21.** Each file was compiled by the pinned kotlinc in the process and judged by
the set's own tools (`tools/Nop.java kt`: `Linked.doc`, then the strip check), outside Gradle and outside the deep tier, from
the text: every function of the four files is lifted by the trusted pipeline and by the second reading (Relift2 with L21, then
7.1 and L19's linking) to the same bytes, valid under Spec2, equal to the JVM on 300 inputs a method (`WhileTrueBreak` 6
methods, 473 runs; `KtWhenNoSubject` 6, 719; `KtRepeat` 5, 428; `KtInlineFun` 9, 1,648), and each file has exactly one `nop`,
which is on a path (a `nop` that no path reaches is refused by step 2, and nothing is refused), and the document of each class
equals the document of the class without its `nop` (0 refused for a `nop`, no flush line, no call temporary). So the `nop` of
`ownLine` is the loop header at offset 0 with the line of the `{`, as `Nops.kt`'s `whileTrueFirst` pins; `signOwnLines`'s is
the first instruction before the chain; `nestedRepeat`'s and `nestedTwice`'s separate inline expansions and leave the bodies
as `KtRepeat`'s and `KtInlineFun`'s other functions have them. The same run on the four other files: the three methods of
`UnsupTryCatch.kt` and of `UnsupTryFinally.kt` are refused by both readings with the same records and none of their three
`nop`s is a reason (the headers without `UNSUPPORTED_INSN:nop` are what section 7 gives); `UnsupLambda.kt`'s three
`$lambda$0` bodies are lifted and `UnsupMethodRef.kt`'s two bridges are `UNKNOWN_EXTERNAL` and link on the JVM (L19's sound
direction), which the files no longer judge since they name their parts, and which `CATALOG.md` states.

**(b) The two wording findings of round 1** wait for the next change of L21, as the builder proposes; neither is a rejection.

**The gate's failure, fixed in the set.** `NopCuts.asm` `nopGotoSelfLoop(I)I` was `iload_0; ifne X; iload_0; ireturn; X: nop;
goto X` with `bound: #0 in -2..2`: it ends on the input 0 alone, a bound of one value is a lint error (`docs/fixture-format.md`
9.2: at least two values), and `diff` applies the bound since M2-T2c, so four of its five inputs timed out on both sides. The
branch is now `iflt X`: the `nop; goto` cycle of one trivial block is still there and still entered (for a negative input), and
the inputs on which the method ends are exactly `0..2147483647`, which is the new bound; no input of the bound diverges and no
input outside it ends, so the bound hides nothing. `expected/NopCuts.ir.json` changes `icmpne` to `icmplt` in that one
record (the second reading, Spec2, the 13.8 counts, the strip check and the set's own JVM check agree, `run.sh` all ok);
`achates fixtures lint` 5 valid; `achates diff --method 'review.NopCuts#nopGotoSelfLoop(I)I' --profile quick`: pass, 269
rows, 0 timeouts. The two STATUS findings on it are resolved.

**`make gate`** (four runs in the foreground). The step that was red is green: `diff --profile quick, fixtures + generated`:
**4,093 methods in 492 units, 4,093 pass, 0 fail, 0 not modeled, 0 error, 1,004,699 rows, 0 mismatches**; `fixtures lint`,
`build`, `golden`, conformance, the determinism check, the coverage rule and every other step ok. **The gate is still red, on
the CPU caps of five review sets** (M2-R1: 60 CPU s a set): `M1-T6` 66, `M2-T1a` 80, `M2-T1d` 80, `M2-T2b` 77, `M2-T3b` 107
CPU s in the last run, every one of them `all ok` on its checks; four of the five are not touched by this branch, and the
first full run (600 s budget exceeded, `diff` cancelled) had `M0-T6` over too. The host (4 cores, this container's cgroup
quota 2 CPUs) showed a load average of 6 to 7 while the gate ran and 0.8 when nothing of this session ran; `run.sh` of this
set alone on the quiet host: **24.8 s of wall, 38.3 CPU s** (user 34.9 + sys 3.4, kotlinc in the process included), under
the cap, as in round 1 (33). The over-cap figures are the five heavy sets running at the same time on two CPUs, not a change
of any set; the gate's second and later runs memoize the green steps and rerun the five together. A fifth run after the commit, started on a host whose load had been under 1.2 for 45 s, reran every step, went over the 600 s budget (`diff` cancelled, `M2-T1d` 73, `M2-T1e` 63, `M2-T2b` 72, `M2-T3b` 101 CPU s) and ended with a load average of 12, which two CPUs cannot produce: the host is shared with other sessions. Recorded in `STATUS.md`
("Needs a human"); the merge's gate decides on its own host.

**Verdict: approved.** The property of round 1 is preserved by a diff that does not touch the trusted code; the test writer's
four `ACCEPT` parts and the six headers without `nop` are what L21 and section 7 give, checked by a second reading; the one
fixture that failed the gate was this set's and is fixed from the bytecode without hiding an input that ends.
