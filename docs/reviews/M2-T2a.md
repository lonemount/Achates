status: approved

# Review request: M2-T2a — the structurer (`frontend/structure`)

**Author:** builder-trusted, 2026-10-02. **Diff range:** `main...M2-T2a`. The branch starts from `main` after M2-T1d (`1d14362`), so the range is this task's own commits: `frontend/structure/**` (new), `docs/ir-spec.md` (two sentences), `docs/decisions.md` (entry "M2-T2a"), `docs/notes/structure.md` and `docs/notes/structure-mutants/`, `STATUS.md`. Nothing else changes: no lifter code, no fixture, no golden, nothing under `docs/promise/**`, no `assumes` word.

## What changed

| File | Content |
|---|---|
| `frontend/structure/src/main/java/achates/structure/Structurer.java` | **New.** The API: `structure(List<BlockForm.Method>) → Ir.Document` (validated before it returns) and `structure(BlockForm.Method) → Ir.Method`; a lifter refusal passes through; `IRREDUCIBLE_CFG` is the only refusal written; everything else that goes wrong is a `StructureFailure`. Runs on a thread with a 256 MiB stack. |
| `…/Graph.java` | **New.** 13.1 jump threading (one pass with a memo; the switch regrouped after it), 13.2 order, dominators, retreating edges, reducibility. Iterative, no recursion. |
| `…/Regions.java` | **New.** 13.2 loops (Tarjan's collapse with a union-find), 13.3 units, region graphs, their dominator trees and the labeled children. Each arm is given to the region of the smallest loop that holds both its ends. |
| `…/Build.java` | **New.** 13.4 `gen` / `within` / `code` / `doBranch` and 13.5's `if` rule, as a transcription; `Arr` (a linked list that knows its size and whether it completes). |
| `…/Finish.java` | **New.** 13.6 outlining (heights memoized, cuts in order), 13.7 numbering of labels and the order of `locals`. |
| `…/StructureFailure.java`, `IntList.java`, `package-info.java`, `frontend/structure/build.gradle.kts` | New. The module depends on `:frontend:ir` and `:frontend:lift`; its tests on `:frontend:fixture` (the `.asm` assembler). |
| `frontend/structure/src/test/**` | 99 fast tests and 8 deep ones (below). `LiteralStructurer` is a slow literal reading of section 13; `Oracle` is T1/T2 reducibility and 13.2's definitions written the slow way; `Interp` runs the block form and the structured form with a trace. |
| `docs/ir-spec.md` | **Wording only, two sentences:** 13.1 (the switch is grouped after threading: what the reviewer's documents and the scratch kit already do) and 13.8 ("a block that no arm reaches" is a failure of the tool, since nothing is dropped). No byte of any example changes. |
| `docs/decisions.md`, `docs/notes/structure.md`, `docs/notes/structure-mutants/` | Decision "M2-T2a"; the notes (what the code does and where it is not the text, what was checked, what is not covered); the 54 mutants and `mutate.py`. |

## Spec sections implemented

`docs/ir-spec.md` section 13 (13.1 to 13.8), with 3.3 to 3.5 (the constructs, nesting, labels, outlines), L14 to L20 (what the lifter hands over), section 7 (`IRREDUCIBLE_CFG`, its `at` and `line`), sections 10 and 10a (the output is validated). PLAN §6.1, §7.

## The reviewer's question (`plan/M2.md`, M2-T2a)

**Which control-flow graph shape does the structurer accept but structure wrongly?** "Wrongly" is any of: a run that differs from the blocks' run (a statement early, late, twice or not at all, a jump to the wrong label), a document that is valid and not the one section 13 writes (a label, a block, an `if` arm or a cut in another place), a reducible graph that is refused, an irreducible one that is structured.

## Where to push

1. **The policy of section 13 is fixed text, so the bytes are the spec's.** The author's own reading agrees with itself in two forms (`LiteralStructurer`, a port of the M2-T1a scratch program, and this code); a second reading by someone else is what this review adds. Where the two forms could share a misreading: the order of `labeled children` (descending reverse postorder number of their entries), the `loop-exit` entry for a loop unit with exactly one labeled child, `y = k` before the lookup in `ctx`, rule 4 of 13.5 (the smaller array stays, a tie keeps the taken arm), the level at which the cut happens (31), and `locals` (2.3: body first, then the outlines in id order; the scratch driver put the outlines in place).
2. **Jump threading before the grouping of switch keys** (13.1, the wording I added): a case that is only `goto END` threads to END, which is usually the default's target. Try a `tableswitch` whose arms are chains of trivial blocks that end in different blocks, and a default that is itself a trivial block.
3. **Loops.** The loop search is not the text's ("every block from which a source of a back edge is reached without passing the header"): it is Tarjan's collapse. Tried against the literal reading on 60,000 graphs; please try graphs with a header that is also a join, a loop whose header is block 0, two loops that share their exits, a loop with no exit, a loop with a `continue` out of an inner loop, and irreducible graphs that become reducible after threading (`Threaded.asm` is one).
4. **A block that no arm reaches** is a failure (new in 13.8). The lifter never writes one; check that no input of the lifter can reach it (a trivial block that no arm reaches is still dropped).
5. **The nest.** `Finish` cuts at level 31 and numbers after the cut; the ids of the outlines are in the order of the cuts. `OutliningTest` compares every cut with a literal reading of 13.6 on the nest rebuilt from the output (`LiteralOutline.inline`). Try a `switch` in a nest (a case body is two levels deeper than an `if` arm in the JSON, one in the levels), a `block` whose `break` is in an outline, an outline that is itself over 32 levels, and a method that nests 66,000 levels (the validator's own chain bound).
6. **The refusal.** `IRREDUCIBLE_CFG` has the `at` and `line` of the lowest-numbered block that is the target of a retreating edge that is not a back edge, after threading (13.2); `Oracle.irreducibleAt` computes the same from the definitions, on 30,000 graphs. The refused record has this one reason; the closure's `UNKNOWN_EXTERNAL` (7.1, step 4) is added by the command line after the structurer's verdict (decision "M2-T2a", item 3).
7. **Time and stack.** The output is linear in the input (13.8) and so is the time (`DeepGraphsTest.largeMethods`: 10,000 loops in a row, a nest 8,000 loops deep, 12,000 joins, a 20,000-key switch). The construction is recursive and runs on a 256 MiB thread; the cut and the numbering recurse over the nest, and so does the validator.

## Evidence

- **`./gradlew -q :frontend:structure:test`**: 99 tests, about 10 s of test time (they run one after another; the machine was loaded). `:frontend:structure:deepTest`: 8 tests, about 6 minutes.
- **Documents written before it, byte for byte** (`ExpectedDocumentsTest`): the 8 `m2-…` examples and the 14 documents of the M2-T1a reviewer, 106 of 139 methods (the rest call a static method, which the lifter's block form does not translate until M2-T1e); the test compares them with no change when it does.
- **Against a slow literal reading of section 13** (`LiteralDifferentialTest`): the same bytes, or the same refusal at the same offset and line, on 1,340 random graphs (reducible and arbitrary, with trivial blocks) in the fast tier and 60,500 in the deep tier.
- **Random graphs run** (`GraphsTest`): a reducible graph's structured method runs the same trace as its blocks on 60 argument pairs; an arbitrary graph is refused exactly when T1/T2 says it is irreducible, at the offset the definitions give. 20,000, 30,000 and 10,000 in the deep tier. 13.8's counts (each statement once, in order and together; at most one `if` or `switch` for each branch or switch, a `loop` and a `block` for each block at most, a jump for each arm at most).
- **`javac`'s patterns against the JVM** (`ShapesTest`, 40 methods) and **random Java** (`RandomProgramTest`, `RandomJava`: 3,000 methods at depth 4 and 300 at depth 40, deep tier), each against the JVM's outcome and the block form's trace. `javac` 21 wrote classes that HotSpot rejects for some of the deep nests (`VerifyError: Inconsistent stackmap frames`); the test counts and skips them.
- **Mutants** (`docs/notes/structure-mutants/mutate.py`): 55 edits of the main code, 50 caught, 5 equivalent (arguments in `docs/notes/structure.md`). Two of the equivalent ones say something about the spec: the dedupe sentence of 13.3 has no effect (a unit only a loop unit reaches is labeled by its dominator), and a test I had written in the loop search was dead and is gone.
- **`make t0`** passes on every commit. **`make gate`** on the last commit: every step ok, 395.5 s (`STATUS.md`, the M2-T2a line). The deep tier on the same code: 8 tests, 0 failures, 373 s.

## Not covered

- ECJ and `kotlinc` output (M2-T2b); calls (M2-T1e; the interpreters and checks handle them, no test has one); a second reading by someone else (this review); methods near 64 KB from bytecode (the scale tests are in blocks: 20,000 arms of a switch, 12,000 blocks in a chain).
- **Fixtures wanted from the test writer** (none written here): a Java method with a `switch` of many `case X: break;` arms next to a `default` (the keys that thread to the default's target), and a `switch` whose `default` is a trivial block; an `.asm` method that is irreducible after threading as well (`Refusals.asm` and `m2-irreducible` have the one shape each).

---

## Review (round 1): approved

**Reviewer**, 2026-10-02, on `main...M2-T2a` at `b068f48`. Fixtures: `tests/fixtures/review/M2-T2a/` (README there; `run.sh` in the gate,
about 55 s; the set waits for M2-T2c, M2-T3b and M2-T3c in `STATUS.md`).

**The property.** For every block form the lifter writes, the structurer gives the document that section 13 writes for it, byte for
byte (threading, the order, the loops, the units and labeled children, `gen`/`within`/`code`/`doBranch`, the rule of 13.5, the cut of
13.6, the numbering and `locals` of 13.7), or `IRREDUCIBLE_CFG` at the block 13.2 names, exactly when the graph after threading is
not reducible; and the document runs as the blocks run, holding every statement once, in order and together (13.8).

**What was read.** The five trusted sources against section 13 line by line (the transcription of `gen`, `within`, `code`,
`doBranch`, `mkIf`, the cut and the numbering is literal; the parts that are not the text are the memoized threading, Tarjan's
collapse for the loops, the arms bucketed by the smallest loop that holds both ends, the per-block `ctx` stacks, and the linked
arrays with their sizes and `completes`). Each of these was argued equal to the text (the memo answers each block as the walk from
it would; a reducible graph's loop is entered only at its header, so the preds of a collapsed header suffice; an arm gives an edge
in exactly the region of the lowest loop that holds both ends; the per-block stack is the innermost entry; the sizes count held
statements and `completes` is 3.3's list) and then tested, below. The two sentences added to the spec say what the M2-T1a scratch
structurer and the reviewer's documents already did; no example byte changes; no golden changes; nothing under `docs/promise/**`;
no `assumes` word.

**The second reading.** `tools/Structure.java` runs the trusted pipeline (`Lifter.liftBlocks`, `Structurer.structure`,
`IrWriter.text`) beside Relift2, the M2-T1a review's structurer written from the text alone, and beside Spec2's rules and its
interpreter of section 4 against the JVM, on:

- the six fixtures filed here (the shapes the request's "where to push" lists, and more: 54 methods, every one read by hand against
  the text at the point it pins, and every one the same bytes under both structurers, valid, agreeing with the JVM);
- 2,000 of the M2-T1d generator's programs (structured, values on the stack across joins and headers), 3,000 random control-flow
  graphs of up to 15 blocks and 2,000 of up to 40 (arbitrary gotos, branches, switches, trivial blocks, cycles entered anywhere;
  about 1,900 of the 5,000 refused): the same bytes or the same refusal at the same offset under both structurers, valid, 13.8's
  counts, the JVM agreeing on every structured one;
- nests of 3,000 ifs and 3,000 loops from bytecode (96 outlines each, JSON nesting 70, 2 s and 14 s).

**Fixtures filed** (`tests/fixtures/review/M2-T2a/`, each with `expected/<Name>.ir.json`, the bytes the trusted structurer writes today,
equal to Relift2's and to the hand reading):

| File | Pins |
|---|---|
| `SwitchThreads.asm` | 13.1's grouping after threading: `case: break` keys beside a default (left out), a trivial default, chains of trivial blocks ending in the same block (one case, two keys) or in others, every key threading where the default threads (`cases` empty, the join inside `default`), a default threading to a key's block, MIN and MAX keys of a lookupswitch, a switch in a loop whose `continue`s and `break` are gotos to gotos, a loop whose only back edge is a switch's default. |
| `LoopShapes.asm` | A header that is block 0; a header that is a join (no `block`: the taken arm to the header is the array's end); two loops sharing one exit (the second `loop` breaks the enclosing `block`); exits that are all returns, with a `continue` of the outer loop from the inner; an inner loop breaking to the outer loop's exit; a trivial block 0; two back edges; a loop exit that is also a branch's arm before the loop. |
| `IfRule.asm` | 13.5's size counts held statements (a 3 against 3-held-in-2 tie keeps the taken arm; 4 against 5-held-in-3); rule 1 at a join with three edges in; two `break`s of one `block` from one branch (a tie: the taken `break` stays inside); rule 2 with the header as the taken arm; arms meeting at a join inside a loop; a block after a loop with both arms to the join. |
| `Irreducible.asm` | `IRREDUCIBLE_CFG` and its `at` after threading: a cycle entered through trivial blocks (13), a cycle of two trivial blocks entered at both (7; the letter of 13.1 and 13.2, see below), an inner cycle entered twice from a reducible outer loop (10), two switch keys into one cycle (24). |
| `SwitchBreaks.java` | The javac switches the request asks the test writer for: `case X: break;` arms beside a default with code, a default that only breaks, every arm breaking, `continue`/`break`/`break label`/`continue outer` and returns as arms, a case falling into a default that breaks, a nested switch breaking the outer switch's labeled block. |
| `Nest.java` | 13.6 and 13.7 with exact levels: a switch at level 31 (three cuts, cases then default), a switch at level 30 with a cut in a case, a `break` of a body `block` from an outline, a chain of three outlines, a local first assigned in an outline (`locals` is `[u, t]`: the body first), a loop cut at level 31 (its `break` is of the enclosing `block`), exactly 32 levels. |

**What was tried that did not break it.** Threading: chains, cycles of trivial blocks, trivial block 0, a trivial default, keys
threading to the default's target and to each other's (the switch's arms shrink accordingly, so a block reached by one surviving
arm is unlabeled). Loops: a header at block 0 and after a `Z` entry block (M2-T1a's `EcjLoop`), headers that are joins, shared
exits between siblings and between nested loops, a loop with no exit arm (exits only by returns), `continue` of the outer loop
from the inner, switch back edges, two back edges, graphs reducible only after threading (M2-T1a's `Threaded`), irreducible cycles
entered from a loop body, from a switch and through trivial blocks. The `if`: every rule, the tie, nested sizes. The nest: cuts in
cases and defaults, in loop bodies, chains of outlines, labels through outlines, `locals` across an outline, exactly 32 levels.
Scale: 3,000-level nests and 40-block random graphs. Determinism: every document twice. A block with statements that no arm reaches
(13.8, new) cannot come from the lifter: after threading every arm goes to a non-trivial block or into a cycle of trivial ones, and
the lifter refuses unreachable instructions (section 7, step 2), so no class file reaches that failure; it was not forced.

**Two quick hand predictions of mine were wrong and the tool was right**, which is the point of the differential: `doBranch` tests
`y = k` before the `ctx` lookup (so a jump to the labeled child that follows is empty and no `block` is written when nothing breaks to
it: `LoopShapes.headerIsJoin`), and a block whose two arms both leave a loop cannot reach the back edge and so is not in the loop
(`IfRule.exitBothArmsToJoin`). Both follow the text as written.

**For the next edit of the spec (no finding against the code).** A cycle of trivial blocks entered at two points is refused by the
letter (13.1 answers each block of the cycle with itself, and 13.2 then sees two entries): `Irreducible.trivialCycleTwoEntries`
pins it. Since such a cycle is an empty endless loop whichever block it is entered at, the next edit may want to say that a cycle of
trivial blocks is one block for threading; the fixture changes with the text if it does.

**Verdict:** approved. No filed fixture fails against the branch; no golden changed; `docs/promise/**` untouched; no new `assumes`
word. `make t0` green with the set; `make gate` result in `STATUS.md` (the M2-T2a review line).

## Set change (M4-R1): the driver brought to the product's entry

**Reviewer**, 2026-10-05, branch `M4-R1` (task M4-R1 of `plan/M4-tasks.md`; STATUS "Findings", the entry routed at M4-plan). No
trusted path changes; the set's driver, one fixture, its expected document, `run.sh` and the README do. Verdict of the set: green.

**What was wrong with the driver.** `tools/Structure.java` lifted with `Lifter.liftBlocks`, left out every method the lifter
refused at an `invokestatic` ("calls, M2-T1e: skipped") and gave the rest to `Structurer.structure(List)`, which validates the
document it returns. The product never ran that: `Lifting.document` calls `Lifter.liftDocument`, which asks the structurer about
each method and applies 7.1 to its verdict too (an irreducible method is out of `S0`, so its callers are refused with
`UNKNOWN_EXTERNAL`). Under the old driver a class with a caller of an irreducible callee stopped the whole set at V-CALL-2
("`review.IrreducibleCallee#cycle(I)I` is not the id of a lifted method of this document", reproduced on the old driver from
`git show`), and a method refused for a `Z` argument was not judged at all.

**What the driver does now.** `asm`, `java` and `print` lift through `Lifter.liftDocument` with the closure on (as the goldens are
made) and `Structurer::structure` behind a recording callback (`Capture`), so every check runs on the document `achates extract`
writes; `random`, `graphs` and `deep` do the same on their one method. New checks, beside the old ones (expected bytes, Relift2's
bytes with its own 7.1, Spec2's rules and canonical form, the 13.8 counts, the JVM with the callee run in the model):
- the records are the entries, in the order of 2.1, and the entries reversed with one repeated give the same bytes;
- the structurer was asked once for each method that steps 1 to 3 accept, in the order of the ids, with the block form that
  `Lifter.liftBlocks` gives for a translated method (the form the M2-T1d set judges), and for no method the lifter refuses at
  those steps (a `Refused` of `liftBlocks` whose reasons are all `UNKNOWN_EXTERNAL` may be asked: its body or L19's form is
  behind its callee's refusal);
- a refused record of a method the structurer was asked about lists the structurer's answer exactly (one `IRREDUCIBLE_CFG`, at
  the start of a block other than block 0 with that block's line, or none) and otherwise only `UNKNOWN_EXTERNAL` of callees
  that are absent, refused, or that no call node may name (V-CALL-1: parameters `I` and `J`, result `I`, `J` or `Z`); a body
  the structurer gave is refused only by such a callee.

**Fixture filed.** `IrreducibleCallee.asm` (twelve methods, four `ACCEPT` and eight `REJECT`, `expected/IrreducibleCallee.ir.json`
equal to the trusted bytes, to Relift2's with its 7.1, to the product's `achates fixtures ir` output byte for byte, and to the
hand reading of 7.1 and L19): a reducible loop calling an irreducible method (`UNKNOWN_EXTERNAL` alone; the structurer gave a
body), its caller one step further, an irreducible method whose callee is in `M*` (`IRREDUCIBLE_CFG` alone: the call is
satisfied), one whose callee is irreducible (both), calls in a loop and a switch run against the JVM, an `invokestatic` with a
`Z` parameter (`UNSUPPORTED_INSN:invokestatic` and no `UNKNOWN_EXTERNAL`, L19 "What is refused", the case the driver skipped), a
callee not on the class path, and a `()V` callee that cannot have a model (the structurer asked on L19's form). A seventh plant
in `run.sh` (the `UNKNOWN_EXTERNAL` of `callsCaller` naming its callee's callee) is refused. **It carries no marker:** a marked
review fixture needs its goldens, which the reviewer cannot write (`tests/fixtures/expected/` is not in the allowlist). With
`milestone: M2` the product's golden step fails it; with `M4` that step lists it as missing, not failing (`achates diff` ran its
four accepted methods: 123 rows, 0 mismatches), but the M3-D2spike set's check 5a ("every review fixture of a milestone at most
the current one has its goldens", skipping only fixtures under a waiting line of STATUS, which only the architect writes) failed
the gate at `review fixtures: M3-D2spike` with six `no ... golden` lines. So the file is the reviewer's own listing, as
`review/M3-T3b`'s `Overload.java`, `PlainNest.java` and `LimitNest.java` are: judged by `run.sh` through the driver, its header
complete and ready for promotion by a person (STATUS "Needs a human"). Checked once by hand at M4-R1: the product's
`achates fixtures ir` on the marked file gave `expected/IrreducibleCallee.ir.json` byte for byte.

**What was tried that did not break it.** The seven fixtures, 100 generated programs, 190 random graphs and the nests through
the new entry: every check that passed under `liftBlocks` passes under `liftDocument` with the same bytes, so for a class
without calls the two entries agree. The old driver on the new fixture stops (above). `boolArg` under a reading where the `Z`
call also gives `UNKNOWN_EXTERNAL`: the trusted document and L19's text agree against it (no `UNKNOWN_EXTERNAL` for the `Z`
parameter: the callee is in `M*`), and the check of the driver takes that reading. Set alone: 21 CPU s (user + system of its
processes, `-XX:ActiveProcessorCount` not set, the run of `run.sh .`), under the 60 s cap.

**Gate.** `make gate` twice on branch `M4-R1`. The first run (at `93bd7ad5`, host load 12 to 17) failed at
`review fixtures: M3-D2spike` (its check 5a, six `no ... golden` lines for the marked `IrreducibleCallee.asm`; `M3-T12` and the
build of generated code cancelled), which the markerless listing settles. The second (at `8fe193d7`, foreground via a detached
process, host load 24 falling to 4): **ok, total 330.5 s of 600**, exit 0, nothing over cap or cancelled, every probe factor 1.00 to
1.03. The rows that ran (the rest memoized):

```
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
golden IR and Lean of the fixtures           ok                 38.2    441.9     12.0
review fixtures: M1-S1                       ok                 70.6    363.3     37.9     1.00     37.9   309/19751ms
review fixtures: M2-T2a                      ok                 39.9    403.4     21.1     1.00     21.1    173/8700ms
review fixtures: M2-T6a                      ok                 28.7    318.4     16.7     1.00     16.7   113/6806ms
review fixtures: M3-D2spike                  ok                 97.5    407.1     34.6     1.00     34.6   404/23073ms
review fixtures: M3-S1                       ok                 46.3    356.0     19.3     1.00     19.3   203/13494ms
review fixtures: M3-T12                      ok                 73.9    515.8     16.8     1.00     16.8   360/16700ms
review fixtures: M3-T18                      ok                  0.3    308.1      0.0     none      0.0       3/316ms
review fixtures: M3-T1c                      ok                 34.5    441.8     25.0     1.00     25.0   262/16350ms
review fixtures: M3-T3b                      ok                 51.7    515.7     32.9     1.00     32.9   266/10749ms
review fixtures: M3-T3c                      ok                 68.1    463.4     27.3     1.00     27.3   383/23563ms
review fixtures: M3-T6                       ok                 60.5    379.3     21.4     1.00     21.4   278/16483ms
build of generated code                      ok                 67.7    516.0     21.2
conformance --profile quick                  ok                 15.3    394.8      6.2
determinism check (extract, lean twice, cmp) ok                 73.9    515.9     26.2
diff --profile quick, fixtures + generated   ok                 91.9    448.0     32.6
evidence --all                               ok                 38.3    309.5     25.4
coverage rule (achates coverage)             ok                  4.3    584.7      1.4
total                                        ok                330.5    600.0
```
