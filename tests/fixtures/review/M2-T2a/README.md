# Reviewer fixtures for M2-T2a (the structurer, `frontend/structure`)

Filed by the reviewer on 2026-10-02 against branch `M2-T2a` (docs/ir-spec.md section 13 as implemented by `Graph`, `Regions`,
`Build`, `Finish` and `Structurer`). Verdict in `docs/reviews/M2-T2a.md`.

**Property.** For every block form the lifter writes, the structurer gives the document that section 13 writes for it (the same
bytes whoever implements the text: threading, the order, the loops, the units and labels, `gen`/`within`/`code`/`doBranch`,
the rule of 13.5, the cut of 13.6, the numbering and `locals` of 13.7), or the refusal `IRREDUCIBLE_CFG` at the block 13.2
names, exactly when the graph after threading is not reducible; the document runs as the blocks run (section 4 against the
JVM), holds every statement of every block once, in order and together, and is valid under sections 10 and 10a.

**Run.** `tests/fixtures/review/M2-T2a/run.sh [--deep] [<repo root>]` (the gate runs it without `--deep`, `make deep` with it;
"In the gate and in the deep tier" below). Needs `java`, `javac` (the pinned
JDK 21), Gradle (`./gradlew`, to build the three jars) and the pinned ASM and Jackson jars in a Gradle dependency cache. The
judges are the M2-T1a review's tools (`../M2-T1a/tools`: Relift2, a second structurer written from the text alone; Spec2, the
rules and the interpreter of section 4; Shapes, the assembler), the M2-T1d review's generator (`../M2-T1d/tools/Gen.java`) and:

| Tool | What it is |
|---|---|
| `tools/Structure.java` | The driver: `asm`, `java` (a fixture through `Lifter.liftDocument` with `Structurer::structure` as its callback, the closure on, as the product's `Lifting.document` lifts a fixture (M4-R1; `Lifter.liftBlocks` and `Structurer.structure(List)` before): expected bytes, Relift2's bytes with its 7.1, Spec2's rules, what the structurer was asked (once per method that steps 1 to 3 accept, in id order, with `Lifter.liftBlocks`'s form), the 13.8 counts, the refusals of 7.1 (`IRREDUCIBLE_CFG` as the structurer answered, `UNKNOWN_EXTERNAL` of callees that are absent, refused or that no call node may name), the JVM), `print`, `random` (Gen's programs), `graphs` (random control-flow graphs of blocks with arbitrary jumps, switches, trivial blocks and cycles entered anywhere: the same bytes or the same refusal at the same offset as Relift2, and the JVM), `deep` (nests of ifs and of loops from bytecode). |

**In the gate and in the deep tier** (M2-R1, 2026-10-02: a set has 60 CPU-seconds in the gate, decision "M2-S2"; a check moves,
none is dropped). The gate runs every check on fewer inputs: 60 inputs for each method against the JVM (`-Dinputs=60`; 300
otherwise), 100,000 steps of Spec2's interpreter before an input counts as diverging and is skipped (`-Dsteps`; 500,000
otherwise), 100 of Gen's programs and 150 random graphs of up to 15 blocks and 40 of up to 40 (400, 600 and 150 otherwise, the
same seeds), and the tools on a C1-only JVM with the serial collector (as the gate runs the CLI; a third to a half less CPU on
these short runs). Every fixture, the nests (400 ifs; 66 loops since C2-T1zc, "Sizes" below) and all seven plants run in the gate. `run.sh --deep` runs every check at its
full size with the JVM's defaults. Measured alone from the root in the agent container (a quota of two cores), CPU as user +
system seconds of the set's processes (the Gradle daemon's share, read from `/proc`, was under 1 s): before, 80.5 CPU s (62.0 s
of wall at host load 10); the gate part now, 25.9 CPU s (29.9 s at load 14, host CPU pressure 60 to 80 %) and 28.6 CPU s
(22.8 s at load 5).

**Header.** Each `.java` and `.asm` file but `IrreducibleCallee.asm` (above) starts with the `// achates-fixture` marker and a
`docs/fixture-format.md` header: `source: promoted:review-M2-T2a`, `feature` equal to the file's stem, `compilers: javac` or
`assembler`, `milestone: M2`, `verdict: ACCEPT` with `evidence: diff+monitor` (`Irreducible.asm`: `REJECT`, `reason:
IRREDUCIBLE_CFG`, `evidence: none`; `IrreducibleCallee.asm`: the same header after its five comment lines, method parts, four
`ACCEPT` and eight `REJECT`), and
method parts with `bound`s for the loops (`guardThenLoop` counts p1 down to p0 - 1, so its bounds keep p1 >= p0 since M2-T2c, when
`achates diff` began to apply them). `tools/` and `expected/` carry no marker. `expected/<Name>.ir.json` is the document
the trusted structurer writes today, which equals what Relift2 gives and what this reviewer reads from section 13 by hand for
each of the points below; it is what `achates extract` must write for the fixture once M2-T2c wires the structurer in (the set
waits for M2-T2c, M2-T3b and M2-T3c in `STATUS.md`).

| File | What it pins |
|---|---|
| `SwitchThreads.asm` | 13.1, the switch grouped after threading: keys that are only `goto END` beside a default that goes to END (left out), a default that is itself trivial, chains of one or two trivial blocks that end in the same or different blocks (one case with keys 0 and 2), every key threading where the default threads (`cases` empty, the join's code inside `default`), a default that threads to a key's block (the key left out), a lookupswitch with MIN and MAX whose MIN merges into the case of −5, `continue`s and a `break` written as gotos to gotos in a switch inside a loop (two of the switch's arms leave the loop, since the blocks they reach cannot reach the back edge), a loop whose only back edge is a switch's default arm, two keys to one block, one through a trivial block. |
| `LoopShapes.asm` | 13.2 to 13.4: a header that is block 0 with a back edge from itself; a header that is a join of two forward arms (no `block` is written: the taken arm to the header is empty since the header is what follows); two loops in a row that leave to one block (the second `loop` has no exit entry and breaks the enclosing `block`); a loop whose exits are returns, with an inner loop whose test is a `continue` of the outer loop; an inner loop that breaks to the outer loop's exit; a trivial block 0 (javac's `while` layout); two back edges and a `continue` through two gotos; a guard that returns before a loop; a loop's exit block that is also the taken arm of a branch before the loop. |
| `IfRule.asm` | 13.5: the size of an array counts the statements it holds (`nestedSizeTie`: 3 against an `if` holding a return plus a return, a tie, the taken arm stays; `nestedSizeWins`: 4 against 5 held in 3); both arms to the block that follows (rule 1, no `block`); a branch whose two arms are `break`s of one `block` (rule 4 ties, the taken `break` stays inside and the other follows); the taken arm is the header (rule 2, negated); arms that meet at a join inside a loop; a block after a loop whose two arms go to the join. |
| `Irreducible.asm` | 13.2 and section 7 after threading: a cycle entered through trivial blocks on both sides (`at` 13, the lowest-numbered target of a retreating edge that is not a back edge), a cycle of two trivial blocks entered at both (each answers itself under 13.1; refused at 7), an inner cycle entered twice from a reducible outer loop (`at` 10), two switch keys that enter one cycle at different blocks (`at` 24). |
| `SwitchBreaks.java` | What javac writes for the switches the review request asks for: `case X: break;` arms beside a default with code (the keys thread to the join, one case with an empty body), a default that only breaks (its block is trivial), every arm breaking (`cases` empty), breaks before and after the default, `continue` and `break` in a switch in a `for`, a labeled break of the loop from a switch arm, `continue outer` from a switch in an inner loop, a case falling into a default that breaks, a nested switch that breaks the outer switch's labeled block (`break 0` from inside the inner switch, whose own join is what follows it), returns and continues as arms. |
| `IrreducibleCallee.asm` | (M4-R1) 7.1's last paragraph, the structurer's verdict in `S0`, as `Lifter.liftDocument` applies it: a reducible loop that calls an irreducible method is `UNKNOWN_EXTERNAL` alone (`callsCycle`; the structurer gave it a body), its caller one step further (`callsCaller`), an irreducible method whose callee is in `M*` is `IRREDUCIBLE_CFG` alone (`cycleCallsTwice`), one whose callee is irreducible has both (`cycleCallsCycle`), calls in a loop and a switch are call nodes run against the JVM (`callsTwiceInLoop`), a call with a `Z` parameter is `UNSUPPORTED_INSN:invokestatic` and no `UNKNOWN_EXTERNAL` (`boolArg`, L19; the case the driver skipped before M4-R1), a callee not on the class path (`callsAbs`), a `()V` callee that cannot have a model, the structurer asked on the form of L19 (`voidInLoop`). The old driver stops on this file at V-CALL-2 (`Structurer.structure(List)` validates), the new one judges every method. **No marker:** it is the reviewer's own listing (`docs/fixture-format.md` section 1), judged by `run.sh` only, because a marked review fixture of the current milestone without goldens is listed by the product's golden step but failed by the M3-D2spike set's check 5a, and the reviewer cannot write `tests/fixtures/expected/`. Its header is complete and ready for promotion (the marker as line 1, the goldens and evidence results in the same commit, by a person: STATUS "Needs a human"); the product's `achates fixtures ir` on it gave `expected/IrreducibleCallee.ir.json` byte for byte at M4-R1. |
| `Nest.java` | 13.6 and 13.7, written out so that the levels are exact: a switch at level 31 whose case bodies and default are cut (outlines 0, 1, 2 in the order of the arms), a switch at level 30 with a cut inside a case body, a `break` of a `block` of the body from inside an outline, a nest of 95 levels cut three times in a chain, a local first assigned inside the cut array and again after the nest (`locals` follows the text with the body first: `[u, t]`), a loop at level 31 whose body is cut (its `break` is of the enclosing `block`, in the outline), and exactly 32 levels (no outline). |

**Also run for the review, not all of it in `run.sh`** (scratch under `build/`): 2,000 of Gen's programs, 3,000 random graphs
of up to 15 blocks and 2,000 of up to 40 blocks (1,500 of them refused, at Relift2's offset), nests of 3,000 ifs and 3,000
loops (96 outlines each, JSON nesting 70, 2 s and 14 s), every one with the same bytes as Relift2 and the JVM agreeing.

**M4-T2a reviewer step (2026-10-07).** `Structure.M3` reads the M4 scope too (M2-T1a/tools/M4Scope; the same changes as M2-T1e's Linked).
`IrreducibleCallee.asm`: `boolArg` (`flag(c ? 1 : 0)`: the stack variable is in range of `Z`, 3.2.3) and `voidInLoop` (a `()V` callee) are
modeled from M4; the unmarked header says so (two more ACCEPT parts, `voidInLoop` with a bound), and `expected/IrreducibleCallee.ir.json`
pins the two bodies.

**M5-T2c reviewer step (2026-10-09).** IrreducibleCallee.asm: callsAbs's `Math.abs` links by E2 from M5: its part is `milestone: M5`, ACCEPT with a bound, and `expected/IrreducibleCallee.ir.json` holds its body (the trusted document = Relift2's with E2, valid under Spec2, agreeing with the JVM).

## Sizes (C2-T1zc, reviewer, 2026-11-22)

**The instruction.** The person to the operator, 2026-11-21 about 18:02 -0800: "make sure all the generated test cases are closer to real life code and don't go too extreme which wastes resources". Decision "C2-T1zb" makes it a rule (every generated test input within the sizes real code reaches: a method of at most about 800 statements) and names this set: the 400 nested loops, brought to the cheapest nest past the IR's nesting of 32 within about 800 statements. The set's reviewer made the change; no comparison, rule of a result or verdict changed.

**What changed.** `tools/Structure.java deep <ifs> <loops> <tmp>` takes the two nests' levels apart; `run.sh` runs `deep 400 66`. The nest of 400 loops was 2,000 statements (five a level) with 12 outlines; the nest of 66 loops is 334 statements with two outlines, the second cut inside the first's body. The nest of 400 ifs is 414 statements with 12 outlines, within the envelope, and stays.

**The purpose it keeps.** The structurer's outlining of deep nests from bytecode: past the IR's nesting of 32 the body is cut into an outline, and again inside that outline; the document is valid, has Relift2's bytes, and agrees with the JVM. 66 loops is the cheapest nest that makes both cuts (33 loops make one). `Nest.java` holds the exact levels of the rule as before. No check of the set needs a size above the envelope, so none is kept there.
