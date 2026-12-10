# Reviewer fixtures for M3-T3b (the checker v1, `frontend/own`)

Filed by the reviewer on 2026-10-04 (round 1) against branch `M3-T3b` (`main` merged at `48b9c67`). Verdict in
`docs/reviews/M3-T3b.md`.

**Property.** For every method that `achates.own.OwnChecker` accepts, the value model of `docs/ownership.md` section 2
and the JVM end the same way and agree on every execution that satisfies `A` (the result, every parameter's final value,
the exception class, the shape rule), `writes` holds every parameter an execution writes, and the entry's members are
those of section 8 (`assumes` in order, `hazards`, `callees`, `returns`, `lean`); for every method it rejects, the
reasons are the codes and lines the text gives; and the resolution of section 9 names, at every use, the object the
local holds.

**Run.** `tests/fixtures/review/M3-T3b/run.sh [--deep] [<repo root>]` (the gate runs it without `--deep`, `make deep`
with it). Needs `java`, `javac` (the pinned JDK 21), `./gradlew` (it builds the jars of `frontend/own` and
`frontend/ir`, so the gate runs it after its own Gradle build) and `bin/achates` (its install gives the `lift` and
`fixture` jars, the ASM jars, ECJ and the Kotlin stdlib). The product lifter refuses arrays until M3-T1c, so the
documents come from the author's scratch lifter and the judge is the product checker on their bytes:

| Tool | What it is |
|---|---|
| `docs/notes/ir-spec-check-m3/src` | The author's scratch lifter and structurer of M3-T1a (compiled beside the tools). |
| `docs/notes/ownership-v1/src` | The author's prototype checker `OwnCheck` (twelve planted faults under `OWN_MUT`) and the value model `OwnModel`, the interpreter of section 2 (roots, trees, bindings read at the use, the move). |
| `tools/Judge.java` | The driver. For each file: compile (javac, ECJ or kotlinc), lift with the kit, run `OwnChecker.check(bytes)`; compare each method's verdict and reason set with its header part (`docs/fixture-format.md` 3.2); run every accepted method with `int` and `int`-array parameters on the JVM and in `OwnModel` on inputs that satisfy `A` (the result, the parameters after, the exception class, the forest, the unwritten parameters unchanged, and the model's dynamic binding at every use against the product's resolution entry); compute `assumes`, `hazards`, `callees`, `returns`, `externals` and `lean` again from the IR and compare them with the entry; write `<Name>.own.txt`. `-Djudge=proto` takes the verdicts from the prototype instead (the power check); `--random <seed> <n> <m>` judges `Gen3b`'s programs. A note (never a failure) is printed where the prototype and the product disagree. |
| `tools/Gen3b.java` | A generator of the shapes the author's `GenOwn` does not write: nested loops with labeled `continue` and `break`, `do`/`while`, labeled blocks, `switch` with fall-through inside a loop, returns hoisted out of nested loops, chains of moves in loops, nests of 33 or more `if`s (an outline) inside a loop. |
| `expected/<compiler>/<Name>.own.txt` | The product's lines, pinned byte for byte: verdict, reasons with lines, `lean`, `reads`, `writes`, the kind of the result, `callees`, `assumes`, `hazards`; or the message with which the product refuses the whole document. |

What `run.sh` checks: (1) every `.java` under javac and ECJ, and the `.kt` under kotlinc with `--deep` or `KOTLIN_LIB`:
the header, the JVM against the model, the members, the pins; (2) random programs (12 of 8 methods in the gate; 300
under javac and 200 under ECJ with 100 inputs a method under `--deep`); (3) with the prototype as the judge and one of
its planted faults, some fixture that passes in check 1 must fail (two faults in the gate, all twelve under `--deep`).

**The fixtures** (`// achates-fixture`; they wait for M3-T1c, M3-T3c, M3-T4b and the rest of the M3 pipeline,
`STATUS.md` "Waiting fixtures", and are then judged by the product like any fixture). No program of this review made
the product accept a method whose model diverges from the JVM, and none made the product and the prototype disagree;
the files pin the shapes the request names so that a later change of the checker meets them:

| File | What it presses |
|---|---|
| `Switches.java` | Question 1: `switch` (no fall-through in the IR; the structurer's `block` and `break`): the arms bind one slot or two; a fall-through arm moves a fresh array into the arm that writes through the moved local; a switch inside a loop with `continue` and `break` in its arms, the reborrow remade each pass or covered by an arm's move; a selector that reads a parameter's length; fresh arrays from every arm; a maybe-null three-way join (both codes); arms that return leave only the default's binding at the join. |
| `OutlineLoop.java` | Question 1: 34 nested `if`s inside a `for`, so the structurer cuts an outline into the loop's body: a write through the reborrow inside the outline; a move inside it that covers the reborrow's slot (`AMBIGUOUS_PATH` after the nest); a `continue` from the outline after an index increment; a fresh array allocated and moved inside the outline and written after it; an inner loop inside the outline with a labeled `continue` to the outer loop. |
| `Chains.java` | Question 1: a chain of moves in a loop (a fresh row into a fresh matrix into `z[i]`, the row's binding rewritten twice, both locals written); a row of the fresh matrix following it; the row local carried into the next pass (two paths at the head, and at the exit); a `return` hoisted out of two loops before the row's move (`ACCEPT`, fresh) and after it (`ALIAS_RETURN`, with a monitor witness); a labeled `continue` to the outer loop past an inner loop that moves rows into slots the outer reborrow may name; `do`/`while` with a move each pass. |
| `Assigned.java` | Question 4 (the stop on a use with no binding): a reference local assigned on every path to its use through a switch, a `while (true)` left by `break`, two arms, a loop left by `return` or `break`, an arm in the state ⊥ after a certain NullPointerException, the dead arm of a null test. The analysis reaches no use with no binding (as V-USE-2 says); the `⊥` arm's assignment leaves the join to the live arm. |
| `Lengths.java` | Section 4, "Index expressions", and section 8: `alen` of a parameter's own array in the index, the parameter reassigned after the last use (`ACCEPT`), in the dead arm before it, the array's own length with the array rebound; the slot's index reading the moved array's length; a row of a fresh matrix returned and a fresh array moved into a fresh matrix and returned ("fresh"); a write in the dead arm of a null test in `writes`; a parameter only null-tested in neither list; the copy of section 11; a `null` stored then the slot refilled. |
| `Callees.java` | Section 8, "Callees", through the product's closure: a caller of a rejected method is `UNKNOWN_EXTERNAL` with the callee's id at the call's line, its caller follows; an accepted callee listed once from a loop. |
| `Hazards.java` | Section 8: the four hazard words in order from a shift, a long division, `(byte)` and `(int)`, and a byte array; `in_range` for `boolean`, `byte`, `short` and `char` parameters; `division` from a `check.divisor` alone; `narrow-array` from a `char[]` written and a `short[]` read; the row read of a `[[B` is no narrow element. Narrow parameters are not the kit's model's: judged without the JVM (`// judge: no-model`). |
| `OverloadScalar.java` | Question 5 (`lean`): overloads with `I`, `J` and `Z` get the suffix (`f_I_I`, `f_IJ_I`, `f_Z_I`); an accepted method whose overload is rejected still needs it. |
| `Shapes.kt` | The Kotlin twins (`when` over an int, `continue@outer`, `do`/`while`, a move each pass), under `--deep` or `KOTLIN_LIB`. |

**The programs without a header** (no method has a verdict; the pin carries the refusal of the document or the verdict):

| File | What it pins |
|---|---|
| `Overload.java` | Question 5: `f(int[])` and `f(int[][])` are overloads with an array type in the descriptor. Until M4-T4b `docs/naming.md` had no letter for it and the product refused the whole document (`g` included). Since M4-T4b ("Overloads": the descriptors verbatim, rule 2 quoting) the pin has three entries, `review.Overload.«f_[I_I»`, `«f_[[I_I»` and plain `g`, derived from the text by the M4-T4b reviewer step; `tools/Judge.java`'s `lean` check quotes a suffixed component that is not `[A-Za-z][A-Za-z0-9_]*`. |
| `PlainNest.java` | Question 3: twenty plain loops, one inside the other: about 2^20 × 12 = 12,600,000 judgements (a loop with no changing binding takes two passes), past the limit of 1,000,000: the document is refused, `other` included. Sixteen such loops are about 790,000 and pass. |
| `LimitNest.java` | Question 3: twelve loops each with a row reborrow: about 450,000 judgements (the first pass of each outer loop costs its inner loops three passes, the later ones two), under the limit, accepted. A thirteenth loop would be about 900,000. |

**Since M5-T1b's reviewer step (2026-10-09; `docs/reviews/M5-T1b.md`, "Reviewer step").** The IR has the place `static` and the checker the root `S(F)` of an
extracted constant since M5 (`docs/ir-spec.md` 3.1, `docs/ownership.md` 2). `Judge.place` throws on a static place ("a construct of
M5 reaches a test written for M3"), as it does on a field place, and `Judge.show` throws on a root `S(F)`, which has no index and would
otherwise print as `A0`, the first allocation. The kit lifter writes neither, so no verdict moves. Every other check unchanged.

**M6-T1e reviewer step (2026-10-20).** KN4 (section 4) accepts `Callees.rejectedCallee`, `caller`, `callerOfCaller`, `OverloadScalar.h` and `g(II)I`: their headers (one line for one) and their four pins move. `tools/Judge.java` reads the resolution's `M(p)` (an UNUSABLE binding for the kit's model: at a test the snapshot decides, E2; the refined uses carry `Ref`), and `expected/m6.txt` gives the v1 reading of the moved parts for `-Djudge=proto`, so check 3 is not vacuous.
The gate part's JVMs run one at a time, with one processor and the full JIT: the branch's checker takes 2.3 to 3.5 times the CPU per judgement on LimitNest and PlainNest (the same judgements), 28.8 to 30.4 CPU s alone on lane L2 against 41.3 before (docs/reviews/M6-T1e.md, O5).
