# Reviewer fixtures for M2-T2b (`nop` in the block form, `frontend/lift`)

Filed by the reviewer on 2026-10-02 against branch `M2-T2b` (docs/ir-spec.md L21, the `nop` row of section 6's table, the
unreachable row of section 7, as implemented by `Refusal.translatable` and `Translator.step`). Verdict in `docs/reviews/M2-T2b.md`.

**Property.** A `nop` is an instruction like any other for the cut (L14), the offsets, the lines (L10) and the reachability
search of section 7, and it is nothing for the stack and the statements: the lifter writes no statement, pops and pushes no
entry, and gives no reason for a `nop` that a path reaches; a `nop` that no path reaches is the unreachable row at its own
offset. So the structured body, the locals and the statement lines of a method are those of the same method with its `nop`s
taken out, with the two exceptions L21 and L19 state (a flush after a block that ends in a `nop` takes the `nop`'s line; a
`nop` between a call and its `pop` keeps the call's temporary), and the document runs as the JVM runs the class (section 4).
Since C1-S2-f4 (decision "C1-S2-f4", L21's first bullet), one more: *L21's case*, a cycle of trivial blocks (13.1) that, after
threading, the arms from outside it reach at two or more of its blocks, the blocks reached starting at labels that only `nop`s
separate. With the `nop`s it has two or more entries and the method is `IRREDUCIBLE_CFG` (13.2); without them it has one, an
empty `loop` (3.3), and the method is lifted unless another part of it is refused. Off the case every comparison stays exact.

**Run.** `tests/fixtures/review/M2-T2b/run.sh [--deep] [<repo root>]` (the gate runs it without `--deep`, `make deep` with
it). Needs `java`, `javac` (the pinned JDK 21), Gradle (`./gradlew`: the four jars, and the runtime class path of
`frontend/fixture` through `tools/runtime-classpath.gradle`, which is the pinned kotlinc, its dependencies and `kotlin-stdlib`)
and the pinned ASM and Jackson jars in a Gradle dependency cache. The judges are the M2-T1a review's tools (`../M2-T1a/tools`:
Relift2, the second lifter and structurer written from the text, **with L21 added by this review**: `NOP` translated as
nothing; Spec2; Shapes; Judge), the M2-T1d review's (`Gen`, `Blocks`), the M2-T1e review's `Linked` (`liftDocument` with the
closure against the second reading with 7.1 and L19's linking, the JVM and the JVM's linking), the M2-T2a review's `Structure`
(the per-class judge: expected bytes, Relift2's bytes, Spec2's rules, the 13.8 counts, the JVM) and:

| Tool | What it is |
|---|---|
| `tools/Nop.java` | The driver: `kt` (a `.kt` file compiled by the pinned kotlinc in the process, `achates.fixture.Compilers`, then `Linked.doc` on the primary's functions and the strip check), `strip asm|kt` (the document of the class against the document of the same class with every `NOP` node removed, labels, line numbers and the local variable table kept, frames recomputed: lifted methods equal in body, locals and lines but for the two exceptions above, which it notes; refused ones equal in codes and details unless a reason named the `nop`), `built` (ASM-built methods with line numbers, the exact claims of L21), `graphs` (the M2-T2a review's random control-flow graphs with `nop`s sprinkled in: after labels, between operands, between a selector and its switch, before gotos and returns, `nop`-only blocks that fall through, `nop; goto` blocks; `Structure.one` and the strip check). |
| `tools/runtime-classpath.gradle` | A Gradle init script that prints the resolved runtime class path of `frontend/fixture` (the compilers as the fixture build runs them). |
| `tools/Klass.java` | The class (i) to (iii) of L21's third sub-bullet (C1-S2-f4, round 2), read from the class file with its `nop`s by the set's own reading, never from the product: (i) an empty exception table; (ii) no LocalVariableTable entry of a slot that starts after `nop`s alone (one or more) that follow the lowest-offset store of a pair (slot, type), the type of an `astore` the analysis' type of its value and an `astore` of `null` the pair L22 gives it, or, for a parameter's slot (the receiver's included), after the `nop`s that open the code; (iii) the set's own analysis (an ASM `Analyzer` over L22's and L30's types, merges as L30 says, an uninitialized object its `new`'s class type) gives each `nop` that is the first or the last instruction of a block (L14's leaders, its own cut) no reference on the stack and no local of a primitive-array or object-class type, slot 0 of an instance method at its own class's type aside; an object class is a class of the run's map whose superclasses up to `java/lang/Object` are in the map. Also the facts of the class file that the six cases name (the dead instructions, the blocks that end with a `nop` and their lines, the calls that `nop`s separate from L19's `pop`, case 5's `ldc`s). `KLASS_PLANT=widen` and `=narrow` plant its reading. |
| `tools/Cycles.java` | L21's case read from the class file with its `nop`s (C1-S2-f4), never from the product: Relift2's cut (steps 1 and 2, L14, L15), 13.1's threading written again, the cycles of trivial blocks and their entries (the blocks of a cycle that a threaded arm of a live block outside it reaches); a member when two or more entries start at labels that only `nop`s separate (every instruction from the first instruction of the lowest entry up to that of the highest is a `nop`); "both" when a cycle has two entries and is no member (refused both ways). Also the offsets that no path reaches (Relift2's successors), for the dead-`nop` excuse. `CYCLES_PLANT=widen` and `=between` plant its reading (an environment variable: the lifter refuses a `-D` it does not know, L12). A method outside Relift2's reading (M3 and later) reads as no member, so the exact comparison applies to it: a member there would fail, never pass unseen. |

**In the gate and in the deep tier** (M2-R1: a set has 60 CPU-seconds in the gate). The gate runs 150 random graphs of up to
15 blocks and 40 of up to 40 (600 and 150 with `--deep`), 60 inputs a method against the JVM (`-Dinputs=60`; 300 otherwise),
100,000 interpreter steps before an input is skipped as diverging (`-Dsteps`; 500,000 otherwise), on a C1-only JVM with the
serial collector; every fixture, the built cases, the strip checks and the five plants run in the gate. Measured alone from
the root in the agent container: 33.2 CPU s (45 s of wall), of which the in-process kotlinc compile is about 8.

**Header.** Each `.asm` and the `.kt` file start with the `// achates-fixture` marker and a `docs/fixture-format.md` header:
`source: promoted:review-M2-T2b`, `feature` equal to the file's stem, `compilers: assembler` or `kotlinc`, `milestone: M2`,
`verdict: ACCEPT` with `evidence: diff+monitor` in the file part and `REJECT` triples in the method parts that are refused
(`NopIrreducible.asm`: `REJECT`, `reason: IRREDUCIBLE_CFG`, `evidence: none` in the file part). `tools/` and `expected/` carry
no marker. `expected/<Name>.ir.json` is the document the trusted pipeline writes today, which equals what Relift2 (with L21)
and Linked's second reading give and what this reviewer read from L21 by hand for each point below; it is what `achates
extract` must write for the fixture once M2-T2c wires `liftDocument` in (the set waits for M2-T2c, M2-T3b and M2-T3c in
`STATUS.md`).

| File | What it pins |
|---|---|
| `NopCuts.asm` | L21 with L14 to L19 and 13.1: `nop`s between the operands of `if_icmp`, `iadd` and `lcmp` and across `dup`; block 0 a loop header that starts with two `nop`s; block 0 a `nop` alone that a back edge targets (trivial, threaded to the header at offset 1); a `nop; goto` block to itself (a cycle of one trivial block, entered for a negative input and never left: its `bound` is `0..2147483647`, exactly the inputs on which the method ends, since the gate's `diff` runs the part and a timeout is never a pass; round 2); a `nop` before the selector and one between the selector and the `tableswitch`, arms that start with one or two `nop`s (keys 0 and 2 share one), an arm that is `nop; goto default` (its key left out); three `nop`s that move a `tableswitch`'s padding; `invokestatic; nop; pop` and `pop2` (the temporary kept, `load t` dropped) beside `invokestatic; pop; nop` (the statement `call`); a block that ends in a `nop` and falls into a join with a value on the stack (the flush after it); a `nop` after a return that a jump targets; a `nop`-only block reached by a jump and by fall-through; the loop header at a `nop` before an `iinc`; a `Z` parameter (entry block) with a `nop` header at offset 0. |
| `NopIrreducible.asm` | `IRREDUCIBLE_CFG` at the `nop` that starts the block 13.2 names (`at` 4, not the `iinc` at 5), and at the first instruction of the named block when the entries go through `nop; goto` blocks (`at` 12). |
| `NopDead.asm` | Section 7's unreachable row with `nop`s (version 49 keeps the dead code): a dead `nop` at 2 (`UNSUPPORTED_INSN:nop`), a dead `iconst_1` before a dead `nop` (`iconst_1` at 2), a live `nop` at 0 and dead code later (`iconst_1` at 3), a dead `nop` after a `goto` (at 3), a `nop` beside an `i2b` (the `i2b` alone), and a method whose only odd instructions are `nop`s (lifted). |
| `NopCallee.asm` | 7.1 through `liftDocument`: a callee with three `nop`s is in `M*` and its caller is modeled with the call; a callee refused for a dead `nop` makes its caller `UNKNOWN_EXTERNAL`; a caller of a `void` callee with a `nop`-headed cycle entered twice is `UNKNOWN_EXTERNAL` and `IRREDUCIBLE_CFG` at the `nop` (the shape form of L19 runs the same translation). |
| `Nops.kt` | kotlinc 2.4.20's own layouts: `while (true) {` as the first instruction of a function (the `nop` at offset 0 is the loop header) and in a function of `Long` and `Boolean` parameters, `when {` without a subject, a `when` of constants and ranges in a loop with `break` and `continue`, `break@outer` from a `when`, an `if` expression whose arms call functions of the file, `repeat` with `return@repeat`, a labeled `run`, `repeat` inside `repeat`, `continue` in `do`/`while`, empty `then` blocks, `tailrec` with a loop and a `Boolean`, empty and negative ranges, a closed range to `Int.MAX_VALUE`, blank lines around an `if`, calls whose results are ignored, `maxOf` beside a `nop` (`UNKNOWN_EXTERNAL`, the `nop` no reason), a user's `inline` function and its call site. kotlinc writes 8 `nop`s in 7 of the 22 functions; 21 are lifted and agree with the JVM on 2,156 runs. |

**Also run for the review, not in `run.sh`** (scratch under `build/review-M2-T2b/`): 300 and 60 random graphs with `nop`s
at the full sizes; a loop of 40,000 `nop`s (the backward branch becomes `ifle; goto_w`): lifted, Relift2's bytes, the JVM, and
the same document as without the `nop`s.

**M4-T2a reviewer step (2026-10-07).** `NopCallee#nopHeadedShape` calls `voidCallee(I)V`, which M4's L19 links (V is a return type of a callee
from M4): the record is `IRREDUCIBLE_CFG` at 9 alone (the header's part is `milestone: M4`, and `expected/NopCallee.ir.json` lost the
`UNKNOWN_EXTERNAL`). The second reading is Linked's, scoped to M4 (M2-T1e).

**M5-T2c reviewer step (2026-10-09).** Nops.kt: usesMaxOf's `maxOf` is `Math.max(II)I`, which E2 links from M5: the part is `milestone: M5`, ACCEPT (line counts kept), and `expected/Nops.ir.json` is the product's golden (= the second reading with E2, Spec2 with the row's model, the JVM).

**C1-S2-f4 reviewer step (2026-10-12).** The operator's sweep found graph 346 of `--deep` changed without its `nop`s (C1-S2-f3's
F1): with them `IRREDUCIBLE_CFG`, without them lifted. The decision kept 13.1 and gave L21's first bullet its case; this set now
reads the case by class. The verdict, with the findings on the text, is in `docs/reviews/C1-S2-f4.md`.
- *Membership* comes from the class file with its `nop`s (`tools/Cycles.java`). The strip check (`Nop strip`, the `kt` and
  `built` modes) and the graphs ask it for every method. On the case: with the `nop`s the record must be refused
  `IRREDUCIBLE_CFG` (and, in the graphs and in `structure asm`, equal Relift2's); without them `Cycles` must read no member and
  as many cycles refused both ways as with them (the merged cycle has one entry), and the class without its `nop`s is judged
  whole (graphs: `Structure.one` on the stripped class, Relift2's bytes, valid, 13.8, the JVM; `NopCycles.asm`: `Structure.judge`
  against `expected/NopCycles.bare.ir.json`). An input that reaches the cycle never returns: Spec2's interpreter counts every
  iteration of an empty `loop` and skips the input on both sides (diverging), and the bounds of `NopCycles.asm` keep the JVM's
  inputs on the guard's path. The graphs' summary counts the case apart (`--deep`: 2 of 600, graph 346 lifted without, graph
  308 refused without for another irreducible part of statement blocks).
- *Off the case* every comparison is as before, and one excuse is narrowed to the text: a refusal that names a `nop` is passed
  over only when it is `UNSUPPORTED_INSN:nop` at a `nop` that no path reaches (L21's fourth bullet). Before, any reason with the
  detail `nop` was, and a type row of step 3 that names the first instruction of a block can name a `nop` that a path reaches
  (the C1-S2-f4 review's F2); none of this set's methods has one.
- *`NopCycles.asm`* (unmarked: a marked review fixture of an old milestone needs the product's goldens) holds the shrunk case and
  its neighbours, each declared with a `// case:` line that `Nop strip` checks against `Cycles` (a file without such lines may
  hold no member). Offsets are those with the `nop`s; `expected/NopCycles.ir.json` (with) and `expected/NopCycles.bare.ir.json`
  (without, `Nop.stripped`) are the product's bytes, equal to Relift2's and to the reviewer's derivation from 13.1 to 13.5:

  | Method | Case | With the `nop`s | Without |
  |---|---|---|---|
  | `branchArms` (MinCycle, guarded) | member | `IRREDUCIBLE_CFG` at A (8): C→A retreats, B reaches C without A | `if (p0 < 0) {return p1}`, `if (p0 == 0) {} else {}` (both arms of B1 to the merged block, two edges: labeled, the `if` empty), `loop {}` |
  | `switchKeys` | member | at A (28) | keys [0, 1] one group: `if (p0 >= 0) {switch {case [0,1]: loop {}; default: []}}`, `return p1` (R labeled, reached from block 0 and the default) |
  | `switchKeyAndDefault` | member | at A (24) | key 0 goes where the default goes and is left out: `if (p0 < 0) {return p1}`, `switch p0 {default: loop {}}` |
  | `gotosFromTwoBlocks` | member | at A (20) | `if (p0 < 0) {return p1}`, `if (p0 == 0) {p1 += 2} else {p1 += 1}`, `loop {}` |
  | `threeOverTwoNops` | member | at A (32) | keys [0, 1, 2] one group, as `switchKeys` |
  | `memberAndIrreducibleElsewhere` | member | at A (8), the lowest of the two bad targets | at X (18): the cycle of X and Y (statement blocks) stays irreducible |
  | `nopsAndAnInstruction` | both | at A (32) | at AB (32): AB and D are two entries |
  | `gotoBeforeNopEntry` | both | at A (8): entries A (a `goto`) and B2 (B, a `nop`, threads to B2) | at A (8) |
  | `reachedOnceNopsInside` | none | `if (p0 < 0) {return p1}`, `if (p0 == 0) {} else {}`, `loop {}` | the same |
  | `groupInCycleEnteredOnce` | none | `if (p0 < 0) {return p1}`, `loop {}` (G, a `goto`, threads to B; A and B in the cycle, one entry) | the same |
  | `groupOutsideCycles` | none | `if (p0 == 0) {} else {}`, `p1 := p1 + 3`, `return p1` | the same |
  | `groupIntoAnotherCycle` | none | as `reachedOnceNopsInside` (A and B thread to C, the cycle C, D has one entry) | the same |
  | `startsWithNops` | none | `loop {p0 := p0 + -1; if (p0 <= 0) {break}}`, `return p0` (block 0 trivial, stays the entry, `code(0)` = `gen(H)`) | the same (block 0 the header) |
  | `startsWithNopsIntoCycle` | none | `loop {}` | the same (block 0 in the cycle) |
  | `nopBetweenBranchAndTarget` | none | `if (p0 == 0) {} else {}`, `return p1` | the same |
- *Plants* (section 6 of `run.sh`, in the gate): two scratch copies of the product's `Graph.java`, each one line changed and
  compiled ahead of the jar, and two of the set's own reading. Each must fail: threading that passes a block of `nop`s alone
  first (the decision's reading (ii-a): the case lifted with its `nop`s; `Nop strip` on `NopCycles.asm`: "not refused
  IRREDUCIBLE_CFG"); threading that keeps a trivial block that goes on into the next (a change off the case; `Nop strip` on
  `NopCuts.asm`: `nopBlock0BeforeHeader` "differs without its nops"); `CYCLES_PLANT=widen` and `CYCLES_PLANT=between` (the
  declared "both" methods read as members).
- *Runs on branch `C1-S2-f4`* (alone, in the foreground; host 1-minute load 5 to 8):
  - `run.sh .`: all ok, 28.2 s wall, 39.5 CPU s (cap 60);
  - `run.sh --deep .`: all ok, 52.1 s wall, 97.8 CPU s;
  - `scripts/gate.sh --prove-reads M2-T2b`: passes with only what it declares.

**C1-S2-f4 reviewer step, round 2 (2026-10-12).** The round-2 text (`6172f1a6`) narrows L21's claim to a class proven by
construction, (i) to (iii), with six exact cases inside it and "can differ, both sound" outside. The set follows it by class; the
verdict, with this round's findings on the text, is in `docs/reviews/C1-S2-f4.md`.
- *Membership* (`tools/Klass.java`, above) is asked for every method of every strip check and every random graph. Each file
  declares its methods' class: `// claim: <method><desc> inside|outside` header lines (`*` for all), or, with none, every method
  inside. The marked fixtures keep their headers (the harness parses them; an unknown key is an error), so they use the default;
  `NopCycles.asm` too. A method read otherwise than declared fails. Every gate graph must read inside.
- *Inside* the strip check is exact but for the six cases, each excused only as the text states it: case 1, `at` everywhere and
  the `line` of an `IRREDUCIBLE_CFG` whose `at` (with the `nop`s) is a `nop`; case 2, the line of an `assign` to a stack variable
  `s<i>` (the flush), only as the pair (line of a `nop` that ends its block, line of that block's last other instruction) read
  from the class (not the temporaries the flush needs: the round-2 review's F5); case 3, `assign(t, call)` for the statement
  `call` with the same target, arguments and line, `t` out of the locals, every other temporary `t<j>` one lower for each such
  `t` below it, and no more of them than the class has calls that `nop`s alone separate from their `pop` in one block; case 4,
  `UNSUPPORTED_INSN:nop` at the lowest-offset dead instruction when it is a `nop`, against step 2's reason at the lowest other
  dead instruction, or, when there is none, step 3's reasons beside the same others (lifted only when none is left); case 5,
  `UNSUPPORTED_INSN:ldc` at an `ldc` of a `String` that `nop`s alone separate, in one block, from L29's or L35's call, then as
  case 4; case 6, `Cycles` as in round 1. "Other methods" (7.1): an `UNKNOWN_EXTERNAL` that names a method of the class whose
  verdict the `nop`s change. Anything else fails.
- *Outside* no equality is asked; the strip check counts the method and says why it is outside. `NopOutside.asm` (unmarked; its
  own assembler in `Nop.java`, `assemble`: Shapes plus `newarray` and the directives `;@line`, `;@var`, `;@catch`) holds one
  method for each difference the text names outside the class, all declared outside; both of its forms are judged whole
  (`Structure.judge`: the class loads and verifies, the bytes of `expected/NopOutside.ir.json` and
  `expected/NopOutside.bare.ir.json`, Relift2 on the records of M2, Spec2's rules, 13.8, the JVM on the lifted records of M2).
  The documents are the product's bytes, equal to the reviewer's derivation from the texts (L15, L22, L35, 2.5, section 7, 13.1
  to 13.5, V-LOC-1), worked block by block:

  | Method | Outside by | With the `nop`s | Without |
  |---|---|---|---|
  | `nullEntryNopBlock` (F1) | (iii): `null` on the stack at N (22) | N (`nop` alone) is not trivial: L15's exit writes `s0 := null` (`[I`, K's frame) at the `nop`'s line 15; B2 and B3 are trivial and B1's two arms thread to N (two edges: N labeled under B1): `if (p0 == 0) {newsize; t1 := newarray [I; s0 := t1} else {if (p1 == 0) {} else {}; s0 := null}`, `return s0` | B2 and B3 flush `s0 := null` each (lines 12 and 13, K's frame `[I`): `if (p0 == 0) {...} else {if (p1 == 0) {s0 := null @13} else {s0 := null @12}}`, `return s0`; `s0` is created before `t1` (2.5's walk) and `locals` is `[t1, s0]` by the text (V-LOC-1) |
  | `nullEntryRefusedWithout` (F1d) | (iii): `null` at N (28) | P's successors give `[J` (J) and `null` (N): `s0 := null [J`; N flushes `s0_1 := null [I`; B3 and B7 labeled, row 6 at block 0 (the fall arm ends in a return): `block 0 {if (p0 != 0) {...; l3 := s0; return p0}; t2...; s0_1 := t2}`, `l2 := s0_1`, `return p1` | P's successors give `[I` (K) and `[J` (J): `UNSUPPORTED_INSN:iflt` at 10 (L15's exit row) |
  | `typeRowNamesNop` (F2) | (iii): another reference (`[I` and `[J` merged) at M (13) | `UNSUPPORTED_INSN:nop` at 13 (L15's entry row) | `UNSUPPORTED_INSN:pop` at 13 |
  | `exceptionEntryAtNopBlock` (F2b) | (iii): two exception entries at 8 and 9 | L35's row at block 0's end (`ifeq` 5), at the `nop` block 8 (start and end: one reason), at M's start (`nop` 9); the `athrow`'s operand crossed a block, so it is no exception entry (`athrow` 13) | `ifeq` 5, `invokespecial` 8 (M's first instruction), `athrow` 11 |
  | `nullStoreReadsNopFrame` (note 13) | (iii): `[I` in slot 1 at the `nop` that ends its block (8) | slot 1 has `[I` (8) and `[J` (18): `UNSUPPORTED_INSN:astore` at 10 (L22) | only `[J` (at the `goto`): `l1_1 := null`; `if (p0 == 0) {t2 := newarray [J; l1_1 := t2} else {t1 := newarray [I; l1 := t1}`; names by the walk (`t1`, `l1`, `l1_1`, `t2`), `locals` by the text |
  | `lvtLocalAfterNop` (note 13) | (ii): `x` starts after the `nop` after the store at 1 | `l1` | `x` |
  | `lvtParamAfterNop` (note 13) | (ii): `a` starts after the opening `nop` | `p0` (line 30) | `a` (line 30) |
  | `handlerRangeWithNop` | (i) | `EXCEPTION_HANDLER` at 5 | at 4 |

  `lvtParamAfterNop` carries a line at offset 0: **the M2-T1a review's Relift2 reads 2.5's "the entry for its slot that starts at
  offset 0" as the entry that starts at the first label of ASM's list**, so on the same method without that line (Probes4's
  `S13-lvtParamAfterNop`) it names the parameter `a` with the `nop` where 2.5 and the product give `p0`. The defect is that tool's
  (review/M2-T1a, not this task's paths), recorded in the verdict; the line puts a label at 0 and both readings meet the text.
- *Plants* (section 6, besides round 1's four): `KLASS_PLANT=widen` on `NopOutside.asm` (its 8 methods "declared outside, and
  Klass reads it inside"); `KLASS_PLANT=narrow` on `NopCycles.asm` (its 15 methods "declared inside, and Klass reads it
  outside") and on 8 random graphs ("every graph is inside the class"). Round 1's `keep` plant now fails as "is inside the class
  (i) to (iii), and it differs without its nops".
- *The summary* (`run.sh`'s last section) adds the fixture methods read inside and outside and the graphs read inside.

**C1-S2-f4 reviewer step, round 3 (2026-10-12).** The round-3 text (`1fbbb940`) defines taking the `nop`s out exactly, on a
domain (the classes that the pinned JVM loads and links with their `nop`s and without them), and takes the smallest class that
holds every shape this set builds. The set follows it by class; the verdict, with this round's findings on the text, is in
`docs/reviews/C1-S2-f4.md`.
- *The transform* (`Nop.stripped`) is the text's: every `NOP` removed, labels move with the instructions (so every offset of
  the class file moves to the same instruction, a `nop`'s to the next other one), the LineNumberTable in the order of the old
  offsets (ASM writes the instruction list's order, one offset's entries in the table's order), the LocalVariableTable in its
  order, of the StackMapTable frames that fall on one instruction the last kept (read expanded, written as they are: nothing
  recomputed, where rounds 1 and 2 recomputed them), `max_stack` and `max_locals` kept. Every document of rounds 1 and 2 is
  unchanged under it.
- *The domain* (`Klass.domain`) is asked of the pinned JVM in L12's form (a fresh loader with the platform loader as parent,
  `Class.forName(name, false, loader)`, then the lookup of the static `achates;link()V`: linked when it answers
  NoSuchMethodException caused by NoSuchMethodError), for every class of a file with and without its `nop`s, by the strip check,
  the built class and every random graph. The set builds no class outside it; a file outside would not be compared (the
  summary counts such files, and must count none).
- *Membership* (`tools/Klass.java`): (i) as before; (ii) no LocalVariableTable entry starts right after a `nop` (at the
  instruction that follows one); (iii) at every instruction that a path reaches, the set's own analysis gives each stack entry
  `I` or `J` and each local `I`, `J` or `TOP`. `KLASS_PLANT=round2` reads round 2's (iii) instead (a reference at a `nop` of a
  block's edge only).
- *Inside*, the strip check is round 2's but for case 2, which now excuses the flush's temporaries too: an `assign` to a
  temporary that opens the flush's run (temporaries, then `assign(s_i, e)`, L15), at the pair of lines the case names; and
  *Other methods*, which now excuses an `UNKNOWN_EXTERNAL` only when another method's `nop`s can change the callee's verdict
  (the callee, or a method it calls, other than the method judged, holds a `nop`): the text names no channel through a method's
  own verdict (the round-3 review's F9).
- *NopOutside.asm* gains three methods, declared outside, both forms derived and judged whole as before:

  | Method | Outside by | With the `nop`s | Without |
  |---|---|---|---|
  | `refAwayFromNops` | (iii): `[I` on the stack at the `arraylength` (7), away from the `nop` at A (9), whose frame holds an `int` | `if (p0 != 0) {check.newsize(2); t1 := newarray [I 2; check.nonnull(t1); p0 := alen(t1)} else {}`, `return p0` (13.5 row 2: the taken arm is empty) | the same |
  | `floatAtNopBlock` (the round-2 review's F4) | (iii): a `float` at M (13), a `nop` that starts a block | `UNKNOWN_EXTERNAL:review.NopOutside#g()F` at 4 and 10 (g has no model), `UNSUPPORTED_INSN:nop` at 13 (L15's entry row on L19's form) | the same, `UNSUPPORTED_INSN:pop` at 13 |
  | `g` | (iii): a `float` on the stack at the `freturn` | `FLOAT:F`, `FLOAT:fconst_0` at 0, `FLOAT:freturn` at 1 | the same |
- *Plants* (section 6, besides round 2's): `KLASS_PLANT=round2` on `NopOutside.asm` must fail on each of the three ("declared
  outside, and Klass reads it inside"). `KLASS_PLANT=widen` (11 methods) and `=narrow` stay.
- *The summary*: "class: 77 fixture method(s) inside, 11 outside; 190 random graph(s) inside, 0 outside; 0 file(s) outside the
  domain" (`--deep`: 750 graphs inside). Every shape of round 2 is still inside, compared exactly but for the six cases.
- *Runs on branch `C1-S2-f4`* (alone, in the foreground; 1-minute load 0.5 to 1.8): `run.sh .` all ok, 22.0 s wall, 40.5 CPU s
  (cap 60); `run.sh --deep .` all ok, 35.7 s wall, 96.7 CPU s (600 graphs: 598 unchanged, 2 in case 6, graph 346 lifted without
  and graph 308 refused without for another part); `scripts/gate.sh --prove-reads M2-T2b` passes with only what it declares.

**C1-S2-f4 reviewer step, round 4, the person's (2026-10-12).** The round-4 text (`81fdf06b`) narrows the class by one clause
for each of round 3's findings and for each channel of the architect's two walks, and adds to the domain that each link of the
class that the tool can ask for gives the class without its `nop`s the same outcome. The set follows it by class, as the plan's
step 2, round 4 asks; the verdict, with this round's finding on the text (F10, a link of a class below the method's class, which
verifies its code too), is in `docs/reviews/C1-S2-f4.md`.
- *Membership* (`tools/Klass.java`), read from the class file with its `nop`s, by the set's own reading: (i) also "not named
  `<clinit>`", whatever the descriptor and flags; (ii) also "no LocalVariableTable entry named `t<k>`" (`t` and a decimal
  number from 1, no leading zero: `t0`, `t01`, `t1_1` and `T1` are no temporary's form); (iv), new: no call (`invokestatic`,
  `invokespecial`, `invokevirtual`, `invokeinterface`, reached or not) names a method with a parameter of type `Z`, `B`, `S`
  or `C`, and no chain of calls in the class map leads from the method back to it. A call's callees are 7.1's: L19's method of
  `owner` itself, L33's constructor, and for L34 the method resolution finds from `owner` up and every method of that name and
  descriptor that a class below `owner` declares (an over-reading only narrows; the set has no instance call). `KLASS_PLANT=round3`
  reads round 3's class (none of the round-4 clauses); `round2` reads round 2's (iii) without them too; `widen` and `narrow` stay.
- *The domain* (`Klass.domain`) also asks L38.4's form, for each class that L38.2's class clauses let the tool ask it of (a
  class, not an interface, that directly extends `java/lang/Object` and declares no superinterface): the class alone, from its
  bytes, in a fresh loader whose parent is the platform loader, linked or not, the same both ways. L12's form stays (linked
  both ways). Neither form counts L12's work W: the set's classes are far below its bound.
- *Inside*, the strip check is round 3's, with a temporary's name read exactly (`t[1-9][0-9]*`: a local named `t01` is no
  temporary, which the round-3 check took for one).
- *NopOutside.asm* gains two methods, declared outside only by a round-4 clause, both forms derived by hand and judged whole:

  | Method | Outside by | With the `nop`s | Without |
  |---|---|---|---|
  | `lvtLocalNamedTemp` | (ii): the LocalVariableTable names slot 1 `t1` | `t1 := lvtLocalAfterNop(p0)` (case 3's `t`), `t1_1 := 5` (2.5's *Unique*: the table's `t1` is taken), `return t1_1`; locals `t1`, `t1_1` | `lvtLocalAfterNop(p0)`, `t1 := 5`, `return t1`; locals `t1` |
  | `selfCallOnce` | (iv): its call reaches itself | `if (p0 >= 0) {return p0} else {}` (13.5, row 4: the taken arm is not larger), `t1 := selfCallOnce(p0 >>> 1)`, `return t1` | the same |
- *Plants* (section 6, besides round 3's): `KLASS_PLANT=round3` on `NopOutside.asm` must fail on each of the two ("declared
  outside, and Klass reads it inside").
- *The summary*: "class: 77 fixture method(s) inside, 13 outside; 190 random graph(s) inside, 0 outside; 0 file(s) outside the
  domain" (`--deep`: 750 graphs inside, so all 827 of the set's methods are inside round 4's class and in its domain).
- *Runs on branch `C1-S2-f4`* (alone, in the foreground; 1-minute load 1.1 to 2.3): `run.sh .` all ok, 22.1 s wall, 41.4 CPU s
  (cap 60); `run.sh --deep .` all ok, 38.0 s wall, 98.4 CPU s (600 graphs: 598 unchanged, 2 in case 6, one lifted without);
  `scripts/gate.sh --prove-reads M2-T2b` passes with only what it declares (81.5 s).

**C1-S2-f4 reviewer step, round 5, the person's fifth (2026-10-12).** The round-5 text (`4e259a6f`) answers F10 with a
condition on the method's code, read from the class file, in place of the domain's clause on the tool's links: at version 51
and above, no StackMapTable frame that taking the `nop`s out does not keep, and no type state at a `nop` in an exception-table
range, names a class; below 50, no path reaches a `nop`, or the code that a path reaches holds no reference; nothing at 50. The
set follows it by class, as the plan's step 2, round 5 asks; the verdict (approved) is in `docs/reviews/C1-S2-f4.md`.
- *The domain* (`Klass.domain`, `Klass.condition`) is L12's form linked both ways (unchanged) and the condition, read from the
  class file with its `nop`s by the set's own reading: a frame at a `nop` is dropped when another frame falls on the same next
  instruction that is not a `nop`; the type state at a `nop` in a range is its frame, or else the state of a straight walk of
  JVMS 4.10.1 from the last frame before it (or the method's initial frame) through ASM's basic interpreter with the reference
  types kept (`Klass.Typed`; a walk that meets an instruction with no fall-through is read as naming a class); "names a class"
  reads a class or interface type (`java/lang/Object` among them) or an array whose element type (JVMS 2.4) is one; below 50
  the set's analysis says which `nop`s a path reaches and whether a reached frame holds a reference. In the domain, the text's
  consequence is checked, and a difference is a failure of the text, never a class outside: L12's form defines the same
  classes both ways (`Klass.Loader` records its definitions; another order of the same classes is a note), and L38.4's form
  gives the same outcome both ways for each class that L38.2's class clauses admit; neither is asked of a class whose L12
  V(T) holds a class of version 50 (the JVM's choice first). `KLASS_PLANT=round4` reads round 4's domain (L12's and L38.4's
  forms, no condition); `round3`, `round2`, `widen` and `narrow` stay.
- *NopDomain.asm*, new, declares itself outside the domain (`// domain: outside`, read by `Nop.domainClaim`; a file that
  declares nothing is in it): one method whose frame at a `nop` (a String on the stack) falls on an instruction with a frame of
  its own and is dropped. Both forms load and link alike, in L12's form and alone, and define the same classes (none): only
  the condition leaves it out. It is not compared. The declaration must agree with the set's reading both ways: a declared
  file read inside the domain fails, and a file outside without a declaration is counted and must be 0.
- *Plants* (section 6, besides round 4's): `KLASS_PLANT=round4` on `NopDomain.asm` must fail ("declared outside the domain, and
  Klass reads it in it").
- *The summary*: "class: 77 fixture method(s) inside, 13 outside; 190 random graph(s) inside, 0 outside; 1 file(s) declared
  outside the domain, 0 undeclared" (`--deep`: 750 graphs inside, so all 827 of the set's methods are inside the class and in
  the round-5 domain), and the condition's counts over everything the set read (`domain counts:`): with `--deep`, frames at
  `nop`s 3,505 (330 dropped, 3,175 kept), of which NopOutside's 6 and NopDomain's 1, so the set's own 3,498 (327 dropped, 3,171
  kept), their entries int 13,921, long 3, top 1, and from the two outside files alone class 2, float 1, null 2, uninitialized 2;
  `nop`s in a range 1 (NopOutside's `handlerRangeWithNop`); methods below 50 with `nop`s 11, with a reached `nop` 7, none with a
  reached reference. No link defined its classes in another order.
- *Runs on branch `C1-S2-f4`* (alone, in the foreground; 1-minute load 2.2 to 4.4, an architect's probes beside): `run.sh .`
  all ok, 24.7 s wall, 41.7 CPU s (cap 60); `run.sh --deep .` all ok, 41.3 s wall, 99.4 CPU s (600 graphs: 598 unchanged, 2 in
  case 6, one lifted without); `scripts/gate.sh --prove-reads M2-T2b` passes with only what it declares (72.7 s).

**M6-T1c owner update (2026-10-21).** The product's lifter reads each analysed kotlinc class's metadata through `frontend/kotlin` (docs/ir-spec.md 6a, KN1): `run.sh` builds `:frontend:kotlin:jar` and puts it and the pinned `kotlin-metadata-jvm` on the class path (without them `Nops.kt`'s lift threw `NoClassDefFoundError: achates/kotlin/MetadataFacts`). `Nops.kt` has no flagged member: no pin moves.
