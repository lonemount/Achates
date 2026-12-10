# How `docs/ir-spec.md` was checked for M2 (M2-T1a)

The spec is prose, so, as in M1 (`docs/notes/ir-spec-check.md`), its rules were written down twice: once as the text, once as programs, and the programs were run against the JVM. This time the programs are Java (PLAN §1.3), outside the Gradle build, and they are kept in `docs/notes/ir-spec-check-m2/` so that the reviewer and M2-T1b, M2-T1d, M2-T2a can repeat the runs and compare what they write with what the spec's rules give. JDK Temurin 21.0.12.1, ASM 9.10.1, `javac --release 21 -g`. Nothing here is code to copy into `frontend/*`: it works on JSON maps, skips the refusals that need the class path, and was written to find out whether the rules are implementable and what they give.

## 1. What the scratch programs are

| File | What it is |
|---|---|
| `BlockLifter` | a literal reading of L1 to L20 and the scan of section 7: blocks, the entry block, stack variables and the flush, `cmp`, `lcmp`, switches, calls, the refusal rows. Reuses `Code`, `TypeAnalysis`, `Names` of `frontend/lift` (package-private, so the scratch classes are in the package `achates.lift`) |
| `Structurer` | section 13: threading, order, dominators, loops, regions and units, the construction, the `if` rule, outlining, numbering |
| `Proto` | the driver: the closure and `M*` of 7.1, the document, comparison with the JVM (reflection on the compiled class, edge values as a product over the parameters, a bound for recursive methods) |
| `Validator` | sections 10 and 10a, with the rule ids and pointers the spec names (not the validator of `frontend/ir`) |
| `Interp` | the semantics of section 4 for structured IR |
| `Json` | a strict reader and the canonical writer of section 9 (layout included) |
| `Gen` | random Java with control flow (below) |
| `AsmCases`, `DeepCases`, `Worst` | hand-assembled shapes, nests of 5 to 100 levels, the deepest valid document |
| `SpecCheck`, `PatchCheck`, `ExampleGen`, `GoldenCheck` | the examples of section 11 and the patches of 10 and 10a read from the spec; the documents of the examples from their sources; the goldens of M1 on `main` |

`docs/notes/ir-spec-check-m2/run.sh` builds and runs them (`run.sh build`, then `run.sh run SpecCheck docs/ir-spec.md m2`, and so on; it needs `./gradlew :frontend:lift:classes :frontend:ir:classes` first).

## 2. Checks and results

| # | Check | Result |
|---|---|---|
| 1 | The ten M1 examples, from the sources printed next to them, through the M2 pipeline | nine are written **byte for byte**; `refused` differs in `abs` (translated), as the spec says. Every one is valid under sections 10 and 10a and equal to the JVM on edge inputs |
| 1b | The 68 goldens of M1 on `main` (`tests/fixtures/expected/ir`, `GoldenCheck`): validated under the amended rules, and the fixtures' class files (`build/fixtures/javac`) lifted by the M2 pipeline | all 68 valid; **66 identical byte for byte**; the two that differ are `review/M1-T1a/Refuse` (`nb` is lifted) and `review/M1-S1/Mixed` (`viaHelper` is lifted), the reviewer fixtures whose methods M2 translates (`plan/M2-tasks.md`, M2-T2c) |
| 2 | The seven Java examples of M2 | each is the pipeline's output for its printed source, byte for byte; valid; equal to the JVM (several thousand runs); each writes back to the same bytes through the reader and the writer |
| 3 | The patches of the "Violation" column | **44 of 44** of section 10 (the M1 violations, under the amended rules) and **38 of 38** of 10a are reported by the rule they name (the V-RSN-3 patch of M1, `"IRREDUCIBLE_CFG"`, stays a violation because that code has no `detail`) |
| 4 | Random programs: `if`, `else if`, ternaries (also as values and as conditions), `&&`, `||`, `!`, boolean values from comparisons, `for`, `while`, `do`/`while`, `for(;;)` with `break`, labeled `break` and `continue`, `return` in loops, dense and sparse `switch` with fall-through, a `default` anywhere and `continue` inside, `switch` expressions, calls of `int`, `long` and `boolean` methods, recursion, mutual recursion, `int` and `long` arithmetic with divisions that throw. The Java is written by `Gen` (`Gen <seed> <programs> <methods>`); a program that `javac` rejects for reachability is skipped | 2,500 programs (seeds 200000 to 202499; 8 methods and 6 helpers each, with 422 more skipped because `javac` rejected them): **29,092 methods lifted, none refused, 2,569,492 runs, no mismatch, every document valid** and writing back to its bytes; at most 49 levels of JSON. Earlier batches of the same generator, before the size rule of 13.5 and the rename of `outline`, gave the same: 2,500 programs, 29,148 methods, 2,582,453 runs; 1,500 programs, 17,010 methods, 1,505,890 runs; 800 programs, 9,002 methods, 791,657 runs (before jump threading) |
| 5 | Hand-assembled (`AsmCases`): ECJ's layout of a loop (`goto test; body; test: if … goto body`); a loop whose block 0 is the header, with a `Z` parameter; a self loop; a stack with a `swap` at a join and one with a `long` under an `int`; unreachable code; calls (popped result, `Z` return, `Z` parameter, the JDK, transitive) | all as the spec says: the ECJ layout gives the same IR as `javac`'s `while`; the irreducible graph is refused at offset 4; each lifted method equals the JVM |
| 6 | Nests (`DeepCases`): `else if` chains of 5 to 100 arms, nested `if`s (5 to 70), nested loops (5 to 40) | outlines appear at 32 levels and over (one at 32 to 40 arms, two at 70, three at 100), none below; every document valid and equal to the JVM; a row of 60 guard clauses and a `switch` of 300 cases (`big.java`) are flat and valid |
| 7 | The deepest valid document (`Worst`): 32 levels of `switch` cases, a call whose argument is 63 deep | 195 levels of JSON in `body`, 197 in an outline: the numbers of 3.5. Calls with arguments and conditions 63 to 70 deep (`deepcall`) get temporaries by L13 and keep every statement at depth 64 or less |
| 8 | The tests of the modules that read the spec | `./gradlew :frontend:ir:test` (39 tests) passes with the new spec; `:frontend:lift:test` and `:frontend:emit:test` pass after `GoldenTest` and `SpecExamples` read the M1 examples only |
| 9 | Lean | `partial_fixpoint` accepts and runs a loop with a join function that recurses and a non-tail `if` with `let mut` (`docs/notes/ir-spec-m2.md`, section 4) |

## 3. What changed in the spec because of a run

Each of these was a case where the first wording was wrong. They are why the rules read as they do.

1. **The entry block.** L7's copies were first the first statements of block 0. A method whose first instruction is a back-edge target (`AsmCases.zloop`) would run the copy again at each turn and reset the parameter. They are now a block of their own (L14).
2. **Jump threading** (13.1). `javac` writes `continue outer` as a `goto` that jumps to the update, and a trivial block of one `goto` was a labeled unit of its own: `find` had two labels for one place. The cost of not threading is a `block` per `break` and `continue`.
3. **Keys that go where the default goes** (13.1). A `tableswitch` over 1 to 7 with the source keys 1, 2, 5, 7 had a case for 3, 4 and 6 with an empty body and a second edge into the default's block.
4. **The order of `locals` and of label ids** was first taken in the order that the validator walks the statements (an outline expanded where it is used). The structurer writes ids by the order of the text and the two disagreed when something with a label follows an `outlined` statement. Both are now the order of the text (V-LBL-1, V-LOC-1).
5. **V-DIV-1 across arrays.** The first idea was that an enclosing array's check guards a division in a nested array. With loops, a check before the loop does not guard a division in it whose divisor is assigned later in the body. The rule is the same array; the lifter's output satisfies it because a division and its check are in one block, and the structurer keeps a block together, also when it cuts (13.6).
6. **The rule of the `if` when both arms jump.** With the taken arm always kept inside, 60 guard clauses `if (a == k) return n;` became a nest 60 deep (`javac` jumps to the rest of the method), and outlined. The arm with fewer statements stays inside now (13.5, row 4); `clamp` and `cmp` of `m2-branch` are flat.
7. **The member `outlined.block`** was renamed `outline`, so that it cannot be read as the construct `block`.

## 4. What this does not cover

- **ECJ and `kotlinc` output.** ECJ is not in the offline cache, and the Kotlin compiler in the Gradle distribution is 1.9, not the pin. The ECJ layout of a loop was assembled by hand; Kotlin's `when`, ranges, `tailrec` and `inline` are M2-T2b's, and so is every pattern that is reducible and still refused.
- **The scratch validator, the interpreter and the rules share an author.** The JVM is the independent judge of meaning; the byte layout (section 9) and the rule table have no such judge, and the reviewer is asked to read them.
- **Calls across classes, calls through `--closure`, calls to a method of a class that is not the entry's**: only calls inside one class were run. The closure (7.1) is a fixed point over ids and was exercised by `calls` and `m2-calls` (`UNKNOWN_EXTERNAL` through a refused callee and through the JDK).
- **Any Lean on the examples.** The emitter's M2 part is M2-T3b.
- **Lines** of the new statements: the examples carry the lines `javac` gives; a class without a LineNumberTable was run only in `AsmCases`.
- **Methods near the limits**: a method with 65,000 bytes of code, a `switch` with 100,000 keys, nesting of 1,000 levels. The output is linear by construction (13.8); only a 300-key switch, a 60-guard method and nests to 100 levels were run.

## 5. Reproduce

```
./gradlew :frontend:lift:classes :frontend:ir:classes
docs/notes/ir-spec-check-m2/run.sh build
docs/notes/ir-spec-check-m2/run.sh run SpecCheck docs/ir-spec.md m1       # the ten M1 examples
docs/notes/ir-spec-check-m2/run.sh run SpecCheck docs/ir-spec.md m2       # the M2 examples
docs/notes/ir-spec-check-m2/run.sh run PatchCheck docs/ir-spec.md 10.     # and 10a.
docs/notes/ir-spec-check-m2/run.sh run GoldenCheck .                      # after `achates fixtures build`
docs/notes/ir-spec-check-m2/run.sh run Gen 1 200 8                        # seed, programs, methods each
docs/notes/ir-spec-check-m2/run.sh run AsmCases                           # PRINT=1 shows the documents
docs/notes/ir-spec-check-m2/run.sh run DeepCases
BOUND=-5,70 docs/notes/ir-spec-check-m2/run.sh run ExampleGen m2-loops    # EX=<dir> for the sources and the output
```
