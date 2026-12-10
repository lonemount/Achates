# Reviewer fixtures for M2-T1a (`docs/ir-spec.md`: control flow and static calls)

Filed by the reviewer on 2026-10-01 against branch `M2-T1a` (the spec of M2-T1a with `frontend/ir` of M2-T1b). Verdict in
`docs/reviews/M2-T1a.md`.

**Property.** For every method that a lifter and a structurer following sections 6, 7 and 13 give a body, the outcome of the IR
under section 4 is the JVMS outcome of the bytecode for every argument tuple (booleans 0 or 1); the document is valid under
sections 10 and 10a and canonical under section 9; the same class file gives the same bytes whoever implements the text; a
valid document is never refused by a reader (J = 256); a reducible graph is never refused for its shape, and no method is
refused for its nesting; a method outside the subset gets the reasons of section 7 and no body.

**Run.** `tests/fixtures/review/M2-T1a/run.sh [--deep] [<repo root>]` (the gate runs it without `--deep`, `make deep` with it;
"In the gate and in the deep tier" below). Needs `java`, `javac` (the pinned
JDK 21), the pinned ASM jars in a Gradle dependency cache or the CLI's install, and `bin/achates` (`validate-ir`). The lifter
and the structurer of M2 do not exist yet (M2-T1d, M2-T1e, M2-T2a), so the judge is the reviewer's own reading of the text:

| Tool | What it is |
|---|---|
| `tools/Spec2.java` | A strict JSON reader (V-SYN-1), the canonical writer of section 9 for every node of M2, the rules of sections 10 and 10a as this reviewer reads them, and an interpreter of section 4 (completions, calls, loops, outlines) compared with the JVM by reflection on edge values, the model first so that an input it cannot finish is skipped on both sides. Written from the text, not from `frontend/ir` or the author's scratch kit. |
| `tools/Relift2.java` | A second lifter and structurer: sections 2, 6 (L1 to L20), 7 (with 7.1's `M*`) and 13 (threading, order, dominators, loops, regions, units, `gen`/`within`/`code`, the `if` rule, outlining, numbering), written from the text alone. ASM's `Analyzer` gives the frame at a block's entry (L15). |
| `tools/Shapes.java` | An assembler for the listings of `docs/fixture-format.md` section 7 (the subset the shapes need; frames computed for class version 50 and later, as the format says), and the judge of the `.asm` fixtures here. |
| `tools/Deep.java` | The documents that press the reader's bounds (3.5, section 9). |
| `tools/Judge.java` | The driver: `examples`, `patches`, `fixture`, `lift`, `liftasm`, `asm`, `deep`, `validate`. |

What `run.sh` checks: (1) every `m2-…` example of section 11 is strict JSON, canonical, valid, is what Relift2 gives for its
printed source byte for byte, and agrees with the JVM under Spec2's interpreter; the ten M1 examples are canonical and valid
under the M2 reader; (2) the 82 patches of sections 10 and 10a each make Spec2 report the rule they name; (3) every fixture
here lifts under Relift2 to `expected/<Name>.ir.json` byte for byte, the expected documents are canonical, valid under Spec2
and under `achates validate-ir`, and Spec2's interpreter agrees with the JVM on every lifted method; (4) the deepest valid
documents (195 and 197 levels of JSON), a nest of exactly 32 levels, and chains of 3,000 and 65,536 outlines are accepted by
`validate-ir`; (5) each document of `invalid/` is refused by `validate-ir` and by Spec2 with the rule in its name; (6)
planted errors in copies of the expected documents are refused or caught.

**In the gate and in the deep tier** (M2-R1, 2026-10-02: a set has 60 CPU-seconds in the gate, decision "M2-S2"; a check moves,
none is dropped). The gate runs every check above on fewer inputs: 60 inputs for each method in the comparison with the JVM
(`-Dinputs=60`; 300 otherwise), 100,000 steps of Spec2's interpreter before an input counts as diverging and is skipped on both
sides (`-Dsteps`; 500,000 otherwise), three of the six deep documents (`chain-3000`, `deepest-body`, `nest-32-outline`), two of
the five planted errors (`Divs`, `Loops2`) beside the planted change of meaning in `Guards`, and the tools on a C1-only JVM with
the serial collector (`-XX:TieredStopAtLevel=1 -XX:+UseSerialGC`, as the gate runs the CLI: a third to a half less CPU on these
short runs; `JAVA_OPTS` the same way for `validate-ir`). `run.sh --deep` runs every check at its full size with the JVM's
defaults: 300 inputs, 500,000 steps, all six deep documents, all five plants. Measured alone from the root in the agent
container (a quota of two cores), CPU as user + system seconds of the set's processes: before, 62.8 CPU s (39.7 s of wall at
host load 12); the gate part now, 34.3 CPU s (40.1 s at load 16, host CPU pressure 60 to 80 %) and 36.2 CPU s (29.5 s at
load 2). The costs that remain are the 33 starts of `achates validate-ir` (one document each, about 0.55 CPU s) and the 20 of
the judge.

**Header.** Each `.java` and `.asm` file starts with the `// achates-fixture` marker and a `docs/fixture-format.md` header:
`source: promoted:review-M2-T1a`, `feature` equal to the file's stem, `compilers: javac` or `assembler`, `milestone: M2`,
`verdict: ACCEPT` with `evidence: diff+monitor`, method parts for the refused methods (`REJECT`, `evidence: none`) and
for the loops' `bound`s. The files under `tools/`, `expected/` and `invalid/` carry no marker. `expected/<Name>.ir.json` is
the document that `achates extract` must write for the fixture compiled or assembled alone, with the file's methods as
entries (every static method of the primary class, as section 11 takes them): the goldens of these fixtures, when triage
writes them (M2-T6a), must equal these bytes, or the review of the structurer says why not.

| File | What it pins |
|---|---|
| `Joins.java` | L15, the stack at a join: a value held across a join and read after a local it reads changed (`heldAcrossStore`, `armAssign`, `twoLevels`), nested ternaries (`nested`), booleans from comparisons (`asInt`), a short circuit of three terms (`chain`: a `block` with breaks), a long under an int (`longUnder`), a division in an arm (`condDiv`). |
| `Loops2.java` | 13.3, 13.4: three exits (`threeExits`), labeled `continue middle`, `break outer`, `continue outer` from the innermost of three loops (`labeled`), do/while in a for (`doWhileInFor`), a loop no break leaves (`whileTrueReturn`), `continue` as the end of an arm (`bodyIsIf`), a break after an inner loop (`breakOuterAfterInner`), an `lcmp` test (`longCounter`), a switch in a loop (`switchContinue`), `continue outer` from a do/while (`continueOuterFromDo`). |
| `Switches.java` | L18, 13.1: fall-through chains (`fallChain`), `case 3: default:` (key 3 left out, `defaultShared`), one case with three keys (`allSame`), a switch with no case (`onlyDefault`: `cases` empty), a nested switch, MIN and MAX keys (`sparseExtremes`), a division in the selector (`selectorDivides`), a switch expression, arms that return, break and fall out (`returnsAndBreaks`), a default written first and falling into a case (`defaultFirst`). |
| `Calls2.java` | L19, 7.1, section 5: argument order (`argOrder`), an argument that assigns a local another argument reads (`argStore`: L3's temporary), a popped long result (`dropLong`), a `Z` callee (`boolCallee`), a call in a loop test and as a selector, direct and mutual recursion; the refusals: a JDK callee (`viaJdk`), transitively (`viaVia`), a `Z` parameter (`useZ`: `UNSUPPORTED_INSN:invokestatic`, while `zp` itself is lifted), both reasons at one instruction (`zArgJdk`: `UNKNOWN_EXTERNAL` sorts first), a callee refused for `FLOAT` (`callsFloat`), a cycle with a refused member (`cyc1`, `cyc2`). |
| `Guards.java` | 13.5, one method per rule: `guards` (rule 4, a flat row of guard clauses), `elseReturn` (rule 4, the else is shorter and stays inside under the negated condition), `thenBigger`, `nestedElseIf` (rule 7), `emptyThen` (rule 2), `bothEmpty` (javac keeps the test: both arms to one block, rule 1), `breakInThen` (rule 5), `continueInElse` (rule 6), `equalSizes` (rule 4, "not larger": the taken arm stays). |
| `Divs.java` | V-DIV-1 across blocks: the check is an earlier statement of the array that holds the division, in a condition, a selector, call arguments, an arm, a loop body that reassigns the divisor, a loop test, a long division under a ternary, and after a loop (`remAfterBreak`). |
| `Outlines.java` | 3.5, 13.6: 34 nested ifs (one outline), both arms deep at level 31 (two outlines, in the order of the arms), a loop body 33 deep, deep switch cases (cuts inside two cases), exactly 32 levels (no outline), a `break` of a loop from inside an outline (`breakThroughOutline`: the label is in scope in the outline's body). |
| `LoadBeforeStore.asm` | A load of a slot whose first store has a higher offset: the method verifies and the spec lifts it (2.5 names the local from "its first store"; nothing refuses the order). **The author's scratch lifter fails on it** (`docs/notes/ir-spec-check-m2/`, `loadSlot`: "that nothing gave"): M2-T1d's lifter must not, and the next edit of 2.5 should say "the lowest-offset store". |
| `Pop2AfterIntCall.asm` | L19's statement form: `pop2` after an int call is L2's `pop2` (the parentheses of L19 are conditions), `pop2` after a long call is the statement form, a pop that is not the next instruction, a pop that is a jump target (a block of its own, the result through `s0`). |
| `StackJoin.asm` | L15 on shapes no compiler writes: `swap` in one arm, a long under an int, a loop header entered with a value on the stack (`headerStack`: L3 stores the pending `s0 + x` before `iinc`), a terminator operand that reads `s0` while the flush assigns it (`cmpReadsStackVar`), different expressions over one held entry (`dupJoin`), two entries read in the other order (`twoDeep`), `dup_x1` and `swap` before a branch whose arms store into the slots the entries read (`permute`). |
| `Threaded.asm` | 13.1 before 13.2: a graph that is irreducible before threading and a self-loop after it (`irreducibleBeforeThreading`: lifted, with `if c { } else { }` for the branch whose arms meet), a cycle of trivial blocks (`trivialCycle`: `loop 0 { }`, an empty body), both arms to the next block (`branchSame`), gotos to gotos (`gotoChain`). |
| `Refusals.asm` | Section 7 on a version-49 class (no frames, dead code kept): code after a return that a jump reaches is lifted (`afterReturnTarget`); `IRREDUCIBLE_CFG` inside a reducible loop and the lowest of two bad blocks (`innerIrreducible`, `lowestBlock`, both `at` 4); dead code after a goto (`UNSUPPORTED_INSN:iload`, step 2), dead code not reported when the scan found `aconst_null` and `athrow` (step 1), a dead `iconst_m1` after a switch's arms. |
| `EcjLoop.asm` | L14, 13.2: ECJ's loop layout (the same IR as javac's `while`), block 0 as a loop header without a `Z` parameter, the entry block with one (`zHeader`), a test at the bottom with an exit in the middle, two back edges into one header. |
| `SharedExit.asm` | 13.3, 13.4: two loops sharing an exit block, a tableswitch key to the default's block and one to the block after the switch (left out; an empty case body), every key to the default (`cases` empty), exits of an inner loop to three levels, a loop in a switch arm. |
| `invalid/*.ir.json` | One rule each, named by the file; the first four are the places where `docs/notes/ir-module.md` says the spec has two readings (V-SYN-4 and a call's argument of depth 64, an empty outline body, a `Z` copy not first, a call target that is not an id); then a break to a label of an outline it is not in (V-LBL-2), a statement after an endless loop (V-BODY-1), a stack variable assigned in one arm (V-USE-2), a check in the enclosing array (V-DIV-1). |

**Also run for the review, not in `run.sh`** (scratch under `build/`, reproducible from the notes in `docs/reviews/M2-T1a.md`):
3,000 random bytecode-level control-flow graphs (values on the stack across joins and loop headers, shared exits, switch
defaults equal to case targets, arbitrary block layout, `long` and `lcmp`) through the author's scratch kit against the JVM
(none refused, all valid, no mismatch in 284,525 runs) and through both readings (the kit's bytes and Relift2's agree on all
2,995 that verify); 150 of the author's random Java programs through both readings (123 compile; all agree); the 68 M1 goldens
through Relift2 (66 identical; `review/M1-T1a/Refuse` and `review/M1-S1/Mixed` differ as section 0 says).

**M5-T1d dry run (reviewer, 2026-10-10).** tools/M5Scope.java names the records of M5, outside the M2 readings (review/M2-T1e's
`Linked.m3Ids` starts from them): a `static` place (an extracted read in a lifted method), a `CLINIT_SIDE_EFFECT` row, or a `getstatic`
at which the trusted record lacks M2's generic row `UNSUPPORTED_INSN:getstatic` (L38 links that read). An unlinked read keeps the generic
row on both sides and its record is still compared byte for byte. Which reads L38 links is review/M2-T6a's tools/l38/Reads6a.java's to
judge, from the text (review/M1-S1's Statics5), at every `getstatic` of every golden.

**M4-T2a reviewer step (2026-10-07).** `tools/M4Scope.java` is the scope of the M2 readings since the lifter of M4 is the default (the
instructions, class types, codes and widened L19 calls of M4; the records of M4 by their content; an `UNKNOWN_EXTERNAL` of a callee
outside the reading is undecided). Linked (M2-T1e), Blocks (M2-T1d), Structure (M2-T2a), M2Goldens (M2-T6a) and Nop (M2-T2b) read it;
every set that compiles this directory compiles it. Headers changed from the M4 text: `Calls2#useZ` (`zp(a > 0)`: the argument is a
stack variable that holds 1 or 0, in range of `Z` by 3.2.3) is ACCEPT and `zArgJdk` is `UNKNOWN_EXTERNAL` alone (L19 takes a `Z`
parameter: no `UNSUPPORTED_INSN:invokestatic` beside the platform callee); `Refusals#deadNotReported` is `UNSUPPORTED_INSN:iload` (from M4
an `athrow` of a null entry is a type row of step 3, so the scan finds nothing and step 2 reports the dead `iload` at 8).

**M5-T2c reviewer step (2026-10-09).** E2 of ir-spec 7.2 for the sixteen scalar rows (`Spec2.E2_SCALAR`): V-CALL-2 takes a row that has no record (a target with a record is that record); the interpreter runs each row by `Spec2.jdkScalar`, written from naming.md's "Behaviour on the pinned JDK" bit by bit (no JDK call); `Relift2.lift`'s 7.1 links a row by E2 (a Methodref, no record). Calls2's viaJdk, viaVia, cyc1 and cyc2 are lifted from M5 (header parts `milestone: M5`, ACCEPT; cyc1/cyc2 bounded like rec; line counts kept). `expected/` keeps the M2 reading it was written as (frontend/lift's and frontend/structure's ExpectedDocumentsTest read it as M3 documents, Dialect.M3, with no E2): Judge fixture compares Relift2 without E2 with it, and requires the reading with E2 to differ in exactly those four records (`Judge.MOVED_BY_E2`; each then equals the product's golden, review/M2-T6a), to be valid and to agree with the JVM. The section-11 examples are read without E2 (section 0: m2-calls is M2's extraction); with E2 exactly hyp and viaHyp move, and that document is valid.
