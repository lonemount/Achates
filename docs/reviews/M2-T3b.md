status: approved

# Review request: M2-T3b, the emitter's control flow (`frontend/emit`)

**Diff range:** `main...M2-T3b`.

Trusted code: `frontend/emit/src/main/java/achates/emit/` (`Flow`, `Doc`, `Fn` and `Translator` are new; `LeanEmitter` is changed: the function table, the order of definitions, join points as functions, fuel, the thread with a large stack; `LeanNames` is not). The documents that say what it means: `docs/naming.md` "Control flow (M2)" and the names under "Names", decision "M2-T3b" in `docs/decisions.md`, `docs/notes/emitter-m2.md` (what Lean does with these shapes: read it before judging the shape of the text), `docs/notes/emitter.md` "M2-T3b".

**Implements:** `docs/ir-spec.md` sections 3.3 and 3.5 (the statements and their meaning, labels, outlines), 4 (completions: the meaning that the model must have), 5 (order of effects, rules 1 to 7: no step is moved, merged, dropped or repeated); PLAN §6.3 (the loop function's tuple: written variables, then the live locals, then the exit tag; `Class.method.loop<id>`), §4 D2 (`partial_fixpoint` with `div` as the bottom; the fuel fallback) and D7 (no theorem, no proof obligation in generated code); decision "M2-T3a" item 9 (`partial_fixpoint` only on a function of a cycle).

**Run it** (the agent image, from the repository root):

```
./gradlew -q :frontend:emit:test                     # 2 to 4 minutes: ControlFlowTest, FlowTest, ControlFlowRunTest, RandomFlowRunTest, and the M1 tests unchanged
./gradlew -q :frontend:emit:deepTest                 # RandomFlowRunTest at 540 methods (3 min), ScaleFlowTest (8 min): the numbers of docs/notes/emitter-m2.md
python3 docs/notes/emitter/mutate-m2.py <a scratch copy of the tree> [prefix]    # the mutants (the list at the end of this file)
achates fixtures golden                               # unchanged: the 68 documents and 340 modules of M1 give the same text
make gate
```

## What to attack

The task's question (`plan/M2.md`): **which loop or exit does the emitter get wrong** (an exit tag swapped, a tuple in the wrong order, a variable live after a loop that is not returned)? A wrong model here is silent: Lean accepts a stale variable. Build documents that make the following disagree with the JVM, or with section 4 of the spec:

1. **Liveness and the tuple** (`Flow.analyze`, `Translator.region`). A region hands back `live ∩ written` at each exit, and takes `liveIn ∩ mentioned`. Is there a variable that is live after a region, written in it and left out of the tuple (on the normal exit, on an outer `break`, on a `continue` of an outer loop)? A variable that is live through a region and written on only some paths of it? Two loops that write the same variable, an inner loop whose `break` leaves two loops? A `continue` of an outer loop from inside an outlined block inside a loop?
2. **Exits and tags** (`Flow.jumpsOut`, `Translator.region`, the chain of tests on the tag). The order is: the normal exit, the outer `break`s and `continue`s in order of first occurrence, the return. A region with no exit at all is given the return. Can two exits share a tag, can an exit lose its target (a `break` of a block that a loop is the last statement of: then the exit and the normal exit go to the same code, and that code is a join point used twice)?
3. **Join points** (`Doc.Cont`, `Translator.compound`, `LeanEmitter.liftJoins`). The code after a compound statement is written once: inline when one path reaches it, a local function when two do, a function of the block when the function is in a cycle. Does a path run the code after the statement twice or not at all? Does a join take a variable that is not bound where it is called (the first version took the live variables the function did not have; `bound`)? Does a lifted join miss a variable that its code reads?
4. **Variables.** An assignment is a new `let` of the same name; a join takes the variables its paths may have assigned. A variable that an `if` assigns in one arm only and that is read after it is, by V-USE-2, assigned before the `if` too: is there a document where it is not?
5. **Names** (`LeanEmitter.function`, `Scope`). A recursive reference has no `_root_` (Lean does not resolve it): a variable spelled like the first component of the name must not hide it. Is there a spelling that still hides a function of a block (a parameter `p` of a method of class `p.A.B`, a local named `jp1` or `tag1` or `ret1` or `sel1` or `fuel`, a class `a` with a method `b` and a method `b.loop0`)?
6. **The unit parameter** (`Translator.takesUnit`, `Fn.unit`). A function without a parameter is a constant that the compiled program evaluates when it starts. The rule: a loop or outline function with no parameter, and a method with no parameter that has a loop, a call or an outlined block, takes `(_ : Unit)`. Is there a zero-parameter function that can fail to end or take a long time and is a constant (a method with only an `if` and a `switch`: no loop, no call; a callee that is a constant and has a throwing division)?
7. **Recursion and the order** (`LeanEmitter.components`, `recursiveFns`). One `partial_fixpoint` per function of a cycle and none elsewhere (the build rejects Lean's warning for any other). A method called by a function of a cycle and not in it is written before the block; a join that is not in the cycle is a plain `def`. Is a cycle missed (a call through a join, an outline, a loop inside an outline) or invented?
8. **Fuel** (`Options(false, FUEL)`). `div` where the function has run out of fuel, the constant 2^40 from outside the block. Can a model give `div` for a program the JVM finishes, within the 2 s of D13? Does the bridge pass the fuel to a zero-parameter method? Is a variable called `fuel` renamed in every function?
9. **What it does not do**: `--split-files` is still refused with M1's message (`frontend/cli/.../LeanCommandTest.java:121` asserts "comes with M2", a file builder-trusted may not change; `STATUS.md`, "Findings"). `achates lean` does not pass the option for fuel (an untrusted builder's file; M2-S3 decides D2).

## Evidence in the diff

- `ControlFlowTest` (19, fast): the text of the eight `m2-…` examples of the spec in both modes, 32 files in `src/test/resources/m2/` (`-Pregenerate` rewrites them; review the diff like a golden), and hand-built shapes: a loop with one exit (no tag), with three exits (tuple of variable, return value, tag; dummies), with none, join points local and as functions, a switch (keys at `MIN` and `MAX`, several keys, an expression selector computed once, no cases), an outline, a chain of 1,000 outlines, mutual recursion, the renaming of `p`, the unit parameter, fuel, the refusals by name.
- `FlowTest` (7, fast): live sets, written and mentioned sets, exits, completion, an outline, worked by hand.
- `ControlFlowRunTest` (one Lean package for each mode): the 7 Java examples of `m2-…` built and run on edge and small values against the JVM (their source is compiled by the test) and against the interpreter of section 4 (`IrInterp`, from the spec); and the shapes the text tests cannot show: a method that never ends next to methods that answer (the executable must start), a recursive method whose parameter is `p` in class `p.A`, eighteen join points in a row in a loop (the build is limited to 150 s; with local functions it takes minutes), two million iterations in 256 KB of stack, a switch of 200 cases.
- `RandomFlowRunTest`: random documents (`RandomFlow`, written from the spec rules, none of the emitter's code) with branches, switches, blocks, loops, `break`/`continue`/`return` from any depth, calls, recursion and outlined blocks, built in fuel mode: 54 methods in the gate, 540 in the deep tier, every row equal to the interpreter.
- `ScaleFlowTest` (deep): D2 at scale, `docs/notes/emitter-m2.md` "Numbers".
- `docs/notes/emitter/mutate-m2.py`: the mutants of the control flow (list and results at the end of this file).
- `achates fixtures golden` is unchanged; `tests/fixtures/expected/` is not touched. The differential run (`achates diff`) passes on the 233 methods of the M1 fixtures and generated programs.

## What the author knows is open

- With `partial_fixpoint`, Lean's kernel does not build some valid programs (constants that are large or negative inside a division or a check, in a function of a cycle; a call chain through many methods). The failure is loud (a build error), never a wrong model; the numbers and the minimal programs are in `docs/notes/emitter-m2.md`; M2-S3 decides D2 from them. Fuel builds every document tried.
- The tail calls between the functions of one block rest on the C compiler turning sibling calls into jumps (`docs/notes/emitter-m2.md`, "Compiled code keeps the tail calls"; two million iterations and 10 million for a mutual pair run in 256 KB).
- `IrInterp` and `RandomFlow` are one reading of section 4; an independent second reading (the reviewer's) is the best check of the model's meaning. The JVM is the oracle only for the examples of the spec.

## Mutants of the control flow

`python3 docs/notes/emitter/mutate-m2.py <scratch copy of the tree> [label prefix]`: 71 one-line mutants (29 of `Translator`, 19 of `Flow`, 6 of `Doc`, 17 of `LeanEmitter`; the list is the script's), 70 killed and one equivalent. Run on 2026-10-02: 67 of 72 killed at first; the five survivors:

| mutant | what it did | result |
|---|---|---|
| `t-payload-cont-as-brk` | a `continue` of an outer loop hands back the variables live *after* that loop, not at its head | killed by `aContinueOfAnOuterLoopHandsBackWhatTheHeadOfThatLoopReads` (new), and run by `ControlFlowRunTest` |
| `t-after-no-written` | a variable that a branch assigns is not bound after it, so the join after the next branch does not take it | killed by `aVariableThatABranchAssignsIsAParameterOfTheJoinAfterTheNextBranch` (new) |
| `f-completes-loop` | a loop nothing leaves is taken to complete: an outline that ends in one gets an exit and a tag that cannot be taken | killed by `anOutlineThatEndsInALoopNothingLeavesCanOnlyReturn` (new) |
| `t-bound-after-no-comps` | the components of a region's tuple are bound after it | a line that nothing needed (a component that matters is live after the statement and bound already): removed with its table, the mutant too; read `Translator.compound` and say if the argument is wrong |
| `t-dead-rest-allowed` | the check that the code after a statement is reached is switched off | equivalent: V-BODY-1 is checked before anything is written (`codeAfterAStatementThatCannotCompleteIsRefusedBeforeAnythingIsWritten`) |

A kill by `theExamplesOfM2HaveTheTextOfTheirFiles` is a change of the text of a reviewed file; a kill by `ControlFlowRunTest` or `RandomFlowRunTest` is a result that differs from the interpreter of section 4. If you can write a mutant of the control flow that none of the tests sees, it is the finding to file.

## Review, round 1 (reviewer, 2026-10-02): approved

**Property.** For every valid document the emitted Lean has the meaning of section 4: on every input the built program returns,
throws or diverges as the IR does (and as the JVM does for the bytecode the IR came from). A loop or outlined block hands back, at
each exit, the current value of every variable the code it returns to reads, the caller goes on with the exit that was taken, a
join point runs once on each path with the values those paths assigned, no step is moved, merged, dropped or repeated (section
5), and `partial_fixpoint` is on every function of a cycle and nowhere else, so M2-T3a's check passes with `F` equal to the
number of `partial_fixpoint` lines.

**Fixtures filed:** `tests/fixtures/review/M2-T3b/` (`run.sh` in the gate, `--deep` for the larger random runs; README has the
table). The driver `tools/Emit.java` reaches the trusted code only through `LeanEmitter.emit`; the documents come from javac and
Relift2 (the M2-T1a review's lifter and structurer, written from the spec; the trusted structurer is not on this branch), from
hand-written JSON and from two random generators; the oracles are the JVM and Spec2's interpreter of section 4 (an independent
reading, as the request asks). Every package is built in both modes of D2 and run on edge and random inputs.
- `Exits.java` (12 methods): breaks and continues across one, two and three loops; a variable only the outer loop's update reads
  through `continue outer`; a loop that is the last statement of a labeled block (two exits to one join); a loop only a return
  leaves; long and boolean tuple parts; a switch in the inner loop whose arms continue the outer loop, break it and return.
- `Switches.java` (9): fall-through, keys at `MIN` and `MAX`, a selector with a division, a selector the arms assign, nested
  switches in a loop with `continue`, a ladder with the default first, a switch in a long loop.
- `Calls.java` (21): cycles through a loop (ping/pong, viaLoop/back), a callee of a cycle outside it, constants that throw or call
  (`zeroDiv`, `viaConst`), zero-parameter methods with a loop, boolean callees, parameters named `fuel`, a dropped call that throws,
  a division in an argument.
- `Joins.java` (7): joins inside joins, a 36-level nest (outlined), chains of diamonds, a join reached from an inner loop's exit.
- `Names.java`, `FuelPkg.java`, `Jp1Pkg.java`, `P.java`, `Overloads.java`: variables spelled `jp1`, `tag1`, `ret1`, `sel1`, `fuel`,
  `q1`, `r1`, `b1`, `t1`, `join1`, `loop0`, `outline0`; packages `fuel` and `jp1`; a parameter `p` (and `P`, `f`) of `p.P.f` in a
  cycle; overloads with loops calling each other; boolean parameters in loops and switches.
- `Tags.java`: a loop with 20 exits through 18 nested labeled blocks, each read by different code. `Long.java`: 160 guarded
  returns in a row in a loop and outside (160 nested `else`s build in 46 s with `maxRecDepth 16384`).
- `ir/*.json` (`tools/mkir.py`): loops nothing leaves (an empty body, a body that only continues, an outline that ends in one: the
  `f-completes-loop` shape), outlines in loops in outlines with `continue` and `break` of outer loops and returns, a block broken
  from inside an outline, tuples of longs and booleans with dummies, zero-parameter methods that loop, outline or sit in a cycle
  (the bridge passes `«#fuel»` to `q.D.zc`), empty `if` arms and an empty block, a switch with only a default, a loop whose first
  statement is its break (`JResult Unit`), a loop and a join that take `()` in one cycle.
- `tools/RandJava.java`: random structured Java (labels, `break`/`continue` of any enclosing label, switches with fall-through and
  the default anywhere, calls with a depth that counts down, 33+-level nests that get outlined); Gen (M2-T1d): random bytecode.
- Planted errors in the text emitted for `Exits.java` (a swapped exit tag, a live component replaced by a dummy, a write lost
  before a join) build and are caught by the rows, so the judge is not vacuous.

**What was tried and did not break it.** 11 Java fixtures (69 methods) and 5 documents in both modes, every row equal to the
interpreter and the JVM; 160 random Java programs (about 640 methods) and 48 random bytecode programs in both modes, the same
(`--deep`; the gate runs 16 and 12 in fuel mode); every fixpoint package passes `#assert_all_jresult_fixpoints_in` with `F`
equal to the count of lines (95 in one package of the fixtures); two emissions of a document are identical; `--split-files` is
refused with M1's message. Read and not broken: the liveness (least solution, loops iterated to a fixpoint), `live ∩ written` at
each exit against V-USE-2 (a variable live at an exit and not written on that path is live at the region's entry, so it is a
parameter), `bound` for a lifted join (a variable live after a statement and not bound is live only further out and not written,
so the tuple never reads it), the exit order and the chain of tests, `Doc.named` against the written text, Tarjan's order,
`liftJoins` (a join is lifted when its enclosing function is in the cycle; a lifted join outside the cycle is a plain `def`
before the block), the reserved first components (Lean resolves `fuel.FuelPkg.f fuel …` to the block's function with a local
`fuel` in scope, so the package `fuel` builds), fuel passed inside a block and the constant from outside. A shadowing through an
open namespace (`p.p.P.f.join1` read for `p.P.f.join1`) needs a second class `p.p.P` in the same package, which one fixture file
cannot hold, so it was not filed. The `t-bound-after-no-comps` argument (a component that matters is live after the statement and
already bound) holds: `bound ∩ live` is what the join takes, and a variable written in the statement and live after it is in
`takes`.

**For M2-S3 (D2), seen in the deep run:** one of the 20 random-Java packages (16 methods; sources kept in
`tests/fixtures/review/M2-T3b/d2/`) does not build in fixpoint mode: Lean was killed after 391 s on `Funs` (exit 137), the shape of
`docs/notes/emitter-m2.md` item 3 (`2147483647` and `-2147483648` in divisions inside functions of a cycle). The same document
builds in fuel mode in 8.6 s and every row equals the JVM. Loud, not a wrong model, and already in the request's open items; the
driver counts such a package and judges it with fuel, so the deep tier stays a check of meaning. The other 19 packages built with
`partial_fixpoint` (the slowest in 30 s).

**Not covered here:** ECJ and kotlinc shapes (not wired on this branch; the emitter reads validated IR, which both lifters must
produce), the trusted structurer's own shapes (M2-T2a is not on this branch; M2-T2c activates the fixtures through it), wall-clock
limits (none in this set). `run.sh` takes about 2.5 min on this host at a load near 10 (five driver runs in parallel; 12 min at a load of 40 with the deep batch beside it), `--deep` about 45 min.
