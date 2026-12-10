# `docs/ir-spec.md` for M2: why the IR looks like this (M2-T1a)

Written by the trusted builder on 2026-10-01 (branch `M2-T1a`) for decision "M2-T1a" in `docs/decisions.md`. It says where the M2 text is, what each construct is for, which alternatives were rejected, what was found by running things, and what the next tasks must take from the spec. `docs/notes/ir-spec-check-m2.md` says how the spec was checked.

## 1. Where the M2 text is

| Section | What M2 added or changed |
|---|---|
| 0 | the M2 subset; M2 keeps `achates-ir/0.1`, and why |
| 2.3, 2.5 | the member `outlines`; the names `s<i>` and the order in which names are given |
| 3.2.1, 3.2.2 | `lcmp`; the condition `cmp` and its negation |
| 3.3 | `call`, `if`, `switch`, `loop`, `block`, `break`, `continue`, `outlined`; when a statement can complete normally |
| 3.4, 3.5 | depth of `cmp` and of a call (a level, L13 stores a deep argument); levels (32), labels, outlines; the deepest document (197 levels of JSON) |
| 4, 5 | completions, calls, the *assigned* analysis; effects of calls, conditions and the structurer |
| 6 | the table, L8, L9, L13; **L14 to L20**: blocks, the stack at a join, branches, `goto`, switches, calls, returns |
| 7, 7.1 | the new reasons (`UNKNOWN_EXTERNAL`, `IRREDUCIBLE_CFG`), the four steps, the closure, the spelling of `detail` |
| 8 | the reserved table without the constructs M2 defines |
| 9 | numbers, members, layout and order of arrays for the new nodes; the reader's bound |
| 10, 10a | amended rules (text only: no patch of section 10 changed); the rules of M2 with their patches |
| 11 | the examples `m2-…` |
| 12 | A1 (calls), A7 (class initialization), A8 (stack depth) |
| 13 | the structurer: block form, regions, construction, the `if` rule, outlining, guarantees |

Left alone, as the task says: L12's paragraph on the analysis and open item A6 (M2-T1c edits them).

## 2. The questions and the answers

| Question | Answer | Why, and what was rejected |
|---|---|---|
| What can the structurer write? | `if`, `switch` (no fall-through), `loop` (repeats when its body ends), `block` (a target for `break`), `break`/`continue` by label id, `return`, and `outlined` for cut nests | PLAN §6.1 sketches `if`, `switch`, `loop`, `break`, `continue`. A short circuit (`a && b` with two jumps to one target) and a switch fall-through are not expressible with them without copying code (forbidden: output is linear) or flag variables. `block` + labeled `break` is the standard answer (Ramsey, *Beyond Relooper*, ICFP 2022; WebAssembly's structured control flow). Flags were rejected: they add state that every proof must reason about |
| Is a condition an expression? | No: `cmp` is a *condition*, valid only as the `cond` of an `if` | An expression of type `Z` would put `Z` in bodies, which D10 and V-BOOL-1 keep out. A condition class keeps the old V-KIND-1 violation (`cmp` where an expression stands) a violation, and the Lean side gets `Bool` where it needs it (`if Java.icmplt a b then`) |
| `lcmp`? | A `binop` of type `J J → I`, tested by `cmp` against 0 | Fusing `lcmp; ifge` into one comparison would be an optimization (L9) and a second way to say the same |
| What is on the stack at a join? | Nothing is carried in expressions: every block starts with `load s_i` and every block that goes to another flushes its stack into `s_i` (L15) | A phi form needs every predecessor in view when a block is lifted (back edges come later). Variables make a block's lifting independent of its predecessors, are what Lean's `do`/`let mut` handles, and keep L3's argument (a flush is a sequence of assignments). The cost is a few extra assignments (`s0 := 1; break`), which the examples show |
| Why an entry block for `Z` copies? | The copies of L7 must run once, and block 0 can be a loop header | Found by running: `static boolean h(boolean p, int n) { while (true) { p = !p; … } }` has its first instruction as a back-edge target, and copies inside the loop would reset `p` at each turn (the scratch case `zloop` in `AsmCases`) |
| Dead code | Refuse a method that has an instruction no path reaches: the M1 row ("after the first return") generalized, and equal to it for every M1 method | Dropping dead code silently would be sound but would make "never lifted in part" a judgment call; M1's rule already refused it |
| Calls | `invokestatic` only; callee found in the named class only; closure by a greatest fixed point (`M*`); `UNKNOWN_EXTERNAL`; no `Z` parameters; `Z` return as `I` | A callee with a `Z` parameter could differ from the JVM for a caller that passes 2 (A1, the M1-T3 review): refusing is sound and cheap, and the promise package decides the assumption later. A document is self-contained (V-CALL-2), so the emitter groups calls by strongly connected components inside one document. Resolution in superclasses would need the class path behind the lifter; a call it cannot find has no model, which is sound |
| The result of a call that is popped | The statement `call`, not an `assign` to a temporary | `javac` and `kotlinc` write `invokestatic; pop` for a call used as a statement; the statement is what Lean writes as `let _ ← f x`. Peephole on the next instruction in the same block, fixed in L19 |
| Orientation of an `if` | `then` is the code the JVM jumps to; hoist when an arm cannot complete normally; negate when an arm is empty; when neither arm can complete, the one with fewer statements stays inside (13.5) | It reads against `javap -c` (the stated virtue of L9), needs only the table of negations, and flattens guard clauses and loop exits. Reading the source back is harder (`if (c) A else B` shows `¬c` first), which 13.9 says |
| Nesting | 32 levels; deeper is *cut*, never refused; a cut moves a whole array and leaves one `outlined` statement | Cutting an *array* keeps a check and the statements it guards in one array, so V-DIV-1 (same array) survives. Cutting a statement would have separated an `if` from the checks of its condition |
| V-DIV-1 across arrays | The check must be an earlier statement of the *same* array | The lifter's checks are in the block that uses the division, and the structurer keeps a block's statements together, so this holds; and a rule that looked at enclosing arrays would need a dominance argument for loops (a check before a loop does not guard a division after the loop's own assignment) |

## 3. The structuring algorithm, and where it comes from

Section 13 is Ramsey's translation (*Beyond Relooper*, 2022: dominator tree children that are merge nodes become `block`s, in descending reverse postorder; a branch to a merge node is a `break`, to a loop header a `continue`) with these changes, each found necessary by running it:

- **Loops are regions.** Ramsey's version puts the code that follows a loop inside it (WebAssembly lets a `loop` fall out). Here a `loop` only ends by `break`, so the blocks that follow it must be placed after it: the loop is a unit of its parent region, and the units a loop unit dominates are *labeled* (13.3). The last of them is placed right after the loop (`loop-exit`), the others get `block`s around it. This is the loop-nesting forest of the plan, used as the recursion.
- **The `k` parameter.** A branch to the block that comes next needs no jump. Without it every `if`/`else` that joins would carry a `block` and two `break`s, and every loop body a `continue`. With it the output of ordinary code has none (`m2-branch`, `m2-loops`).
- **Jump threading** on the graph first: `javac` writes `continue` and `break` as a `goto` to a `goto`, and each such block would be a labeled unit of its own (found with `find` in `m2-exits`: two labels for one place).
- **Keys that go where the default goes are not listed.** A `tableswitch` lists every key of its range, those that are not in the source go to the default; listing them makes a case with an empty body and a second edge to the default block.
- **The `if` rule** (hoisting and negation).
- **Outlining** by cutting arrays at level 31.
- **Irreducible** graphs are refused with no splitting, the offset being the lowest target of a retreating edge that is not a back edge.

The ECJ layout of loops (`goto test; body; test: if … goto body`) comes out as the same IR as `javac`'s, because the header is the test block and the structure only depends on the graph (the scratch case `ecj-while`). `kotlinc` was not run (the pinned compiler is wired by M2-T4; the 1.9 compiler in the Gradle distribution is not the pin): **M2-T2b must look for patterns that are reducible and still refused**, and for stack shapes at joins that the flush handles badly.

## 4. Facts found by running

- **Lean accepts a join function that makes the recursive call.** `partial_fixpoint` elaborates and runs both of these (Lean v4.34.1, checked 2026-10-01 in `lean/`):

  ```lean
  def loopA (i : JInt) (acc : JInt) : JResult (JInt) :=
    let jp := fun (x : JInt) => loopA (Java.iadd i 1#32) x
    if Java.iadd i 0#32 == 10#32 then .ok acc
    else if acc == 5#32 then jp (Java.iadd acc 2#32)
    else jp (Java.iadd acc 1#32)
  partial_fixpoint

  def loopB (i : JInt) (acc : JInt) : JResult (JInt) := do
    let mut a := acc
    if i == 3#32 then a := Java.iadd a 10#32 else a := Java.iadd a 1#32
    if i == 10#32 then return a
    loopB (Java.iadd i 1#32) a
  partial_fixpoint
  ```

  `#eval loopA 0#32 0#32` is `ok 0x0000000b#32` and `loopB` gives `ok 0x14#32`. So a `block` can be written as a local function that the `break`s call (a join point), and an `if` in non-tail position inside a loop body is accepted. M2-T3b still confirms this on generated code (its task text) and owns the exit tags.
- **`javac` writes `continue`/`break` as `goto`s to the update or to the end, often a `goto` to a `goto`**; threading removes them. A `for` loop's `continue` is a jump to the update, so it is not a `continue` of the IR (only `continue outer` of a `while` is, `m2-exits`, `count`).
- **ASM** replaces unreachable code by `nop … athrow` when it computes frames (`COMPUTE_FRAMES`), so a hand-assembled dead block shows as two refusals (`nop`, `athrow`) in the scratch run; the analysis gives a null frame for an instruction no path reaches.
- **Block entry stacks** come from the same analysis (`Analyzer` frames), as L1 says; `valueKind` is `I` or `J` for every entry in the programs tried.
- **Reading a `switch`**: `Code.position(label)` gives the instruction a label stands before, which is how the targets of both switches are mapped to blocks; offsets come from M1's `Code`.

## 5. Numbers

- The deepest valid document nests 195 levels of JSON in `body` and 197 in an outline (built and checked valid by `Worst.java`: 32 levels of `switch` cases with a call whose argument is 63 deep, so that the call is the 64th level); the reader's J = 256 stays.
- Outline example: 32 `else if` arms give 1 outline, 40 give 1, 70 give 2, 100 give 3; 31 arms give none.
- Sizes of the examples: 115 to 350 lines each, about 1,400 lines together.

## 6. What the next tasks take from the spec

- **M2-T1b (`frontend/ir`).** Records and writer for every node of 3.2.2, 3.3, 3.5; the reader's walks bounded by J; the validator for the amended rows of section 10 and for 10a, with the same error format. **The machine-read parts moved**, because the tests of `frontend/ir` that read the spec (`SpecDoc`) had to keep passing on this commit (the pre-commit hook runs t0, and a commit that breaks them cannot be made): the examples of M2 are named `m2-…` (a digit, so the old pattern `valid/([a-z-]+)` does not see them) and the rules of M2 are in section 10a (`SpecDoc` stops at the next `## ` heading). Read both, with names `[a-z0-9-]+`; join the violations of one rule id from the two tables (the second table of 10a repeats rule ids of section 10 with `as in section 10`). `m2-irreducible`'s source is an assembler listing (a ```` ```text ```` fence), the others are Java. V-NEST-1 has files, not patches (like V-SYN-4). `V-KIND-1--reserved-statement` of `SpecDoc` replaces a `return` by an `if`: `if` is no longer reserved, take another reserved kind (`store`, `throw`). The tests that count (`44 patches`, `27 rules`, the ten names) become the M1 part of larger counts.
- **M2-T1d, M2-T1e (lifter).** L14 to L20, 7 and 7.1; the block form of 13.1 (its Java records are theirs); `Lifter.lift` keeps today's bytes until M2-T2c. The scratch `BlockLifter` is a working reading of the rules (not to be copied: it uses JSON maps and has no refusal for a verifier failure).
- **M2-T2a (structurer).** Section 13, with the scratch `Structurer` as a working reading; the examples are the tests, and the scratch run is the reference for random programs.
- **M2-T3b (emitter).** A `block` is a join function or an `if` chain; a `loop` is a function per loop with the exits of its `break`s and `continue`s of outer labels as the tag (an exit is a label id or `return`); an `outlined` statement is a call to a function of its own that returns the tag of what leaves it; `call` is a call through the document's functions grouped by strongly connected component. Names are `docs/naming.md`'s to fix. `cmp` gives `Bool`: M2-T3a names `Java.icmpeq` … `Java.icmple` (the six `op`s) and `Java.lcmp`.
- **M2-T3c, M2-T5a.** The generator's tricky tokens and the conformance operations are the six comparisons and `lcmp`.

## 7. For the reviewer

The questions of the task (`plan/M2-tasks.md`, M2-T1a) stand. Places where a mistake is most likely to hide:

1. **L15's flush.** An entry that reads `s_i` must be stored before `s_i` is assigned, and so must the operands of the terminator; check a `swap` before a branch (the scratch case `stack-join`), a `long` under an `int` (`stack-long`), and an entry that is `load s_j` of another position.
2. **13.3's labeled rule.** A unit whose immediate dominator is a loop unit is labeled even with indegree 1; without it the code of a loop exit would be inlined into the loop's own array.
3. **13.4's `k`.** `k` is reset at the start of a loop body (the header) and set to `c1` in the body of a block; a branch from inside a loop to the `k` of the enclosing array is a `break`, not nothing.
4. **13.5's order of cases.** 4 before 5 and 6: when neither arm can complete, the smaller stays inside (found by running: with the taken arm always kept, a row of 60 guard clauses `if (a == k) return n;` was a nest 60 deep, because `javac` jumps to the *rest* of the method; the scratch case is `big.java` in the check note).
5. **13.6.** A cut at level 31 moves an array whose height is at least 2; check an `if` whose arms are both deep, and a `switch` whose cases are.
6. **V-DIV-1 across blocks.** A check is in the block of its division; the flush and L13's stores come after it. `safe` in `m2-values` shows the check in an arm.
7. **The refusal rows.** An instruction after a return that a jump or a `switch` targets is not dead; the unreachable row fires only when the scan found nothing else, so an unreachable `athrow` is reported as the `athrow` it is (the scratch case `unreachable`, where ASM turned the dead code into `nop` and `athrow`).
