# The depth rule in `docs/ir-spec.md` (M1-T1d): what was written and how it was checked

Written by the trusted builder on 2026-09-30 (branch `M1-T1d`) for decision "IR expression depth" (`docs/decisions.md`). M1-T1c built V-SYN-4 in `frontend/ir` first (`docs/notes/ir-depth.md`); this task writes the rule into the spec, so the spec and `frontend/ir` agree again.

## Where each item of the decision went

| Decision item | Spec |
|---|---|
| 1 depth, 2 N = 64 | new 3.4 "Depth"; a sentence in section 0's list of the M1 subset |
| 3 the lifter stores | new L13 after L12; one clause in the section 6 table row of the arithmetic instructions |
| 4 (a) V-SYN-4, expression depth | new row V-SYN-4 after V-SYN-3 in section 10, (a) |
| 4 (b) the reader's bound of 256 | a paragraph in section 9 (before the numbered rules, next to "a reader accepts any document"), and V-SYN-4 (b) in the row |
| 4, its violations are files | the sentence after the table names V-SYN-1 and V-SYN-4 |
| 5 the version stays `achates-ir/0.1` | new bullet "The one exception, V-SYN-4" in section 0 |
| the person's confirmation of 5 | one line under item 5 of the decision |

Left alone, as the task says: L3 and 2.5 (M1-T2 changed both on its branch; its round 2 rewrites its L3 sentence). The hunks of this branch and of `M1-T2` in `docs/ir-spec.md` do not touch: `git merge-tree --write-tree --name-only HEAD M1-T2` at `ae947df` reports no conflict in any file. No example was added to section 11.

The Violation cell of the V-SYN-4 row is prose with no backtick and no ` | `: `SpecDoc` (`frontend/ir`) and `Canon.java` (the M1-T1a review fixture) read the last cell of every `| V-` row, and treat each backticked span as a patch.

## What was checked

1. **Nesting of a valid document is 70.** The four shapes that reach depth 64 (`return`, `assign`, `check.divisor`, a right-deep `binop`) were written as documents, validated by `bin/achates validate-ir`, and their container nesting counted (objects and arrays only, the document object is level 1): 70 each, valid. Depth 65 is 71 levels and V-SYN-4. So the reader's 256 refuses no valid document, and it is 3.6 times the maximum.
2. **Documents in the repository.** 72 IR documents on this tree (not counting the five parseable V-SYN-4 test files, which are 65 deep by design): the deepest expression is 14 (`tests/fixtures/review/M1-T1a/expected/Consts.ir.json`). This is what section 0 says. The decision counted 79 to 80 across `main`, `M1-T2` and `M1-T6`.
3. **`frontend/ir` and the review fixtures hold with the new spec.** `./gradlew -q :frontend:ir:test` (39 tests, among them the table check "every rule of the table has a file" with V-SYN-4 now in the table, 44 patches) and `tests/fixtures/review/M1-T1a/run.sh .` (the 10 examples, the 44 patches, the 8 review fixtures, the oracle) pass.
4. **L13 implemented in a scratch copy, and run.** The rule was written in prose, so it was implemented as worded, on the only lifter that exists (branch `M1-T2`, round 1), in a scratch tree outside the repository: `git archive HEAD`, then `git archive M1-T2 frontend/lift` over it, then the patch in `ir-depth-spec/Translator.l13.patch` (about 20 lines of translator: a `depth` on each entry, `deepToTemporary` called on each popped operand of `binary`, `unary`, `convert` and of the `toBool` return, the stores before L4's check). The lifter validates its own output with `frontend/ir`, which has V-SYN-4 and V-DIV-1, so a wrong document is a `LiftFailure`. Results (files in `ir-depth-spec/`):
   - **`L13Test`.** The three examples of L13 come out exactly as the spec prints them: `t1 := d`, `check.divisor(load t1)`, `idiv(load a, load t1)`; `t1 := a`, `check.divisor(d)`, `idiv(load t1, d)`; both operands deep, `t1` the left and `t2` the right, the check on `load t2`; `toBool(load t1)` over a stored entry, and no store at depth 63. The formula ⌊(n − 1)/63⌋ holds for chains of `ineg` of length 1, 2, 62, 63, 64, 65, 126, 127, 128, 189, 190, 191, 500, 1,000, 4,095 and 65,000 (the longest a class file can hold): each document is valid, every statement at most 64 deep, and equal to the JVM on 40 inputs (the 65,000 chain lifts and validates in under a second).
   - **`DeepRandomTest`.** Random valid methods with long runs of unary operations, conversions, "push a value and apply a binary operation" (division and remainder with a constant that is sometimes 0, shifts with any count), `x op x` through `dup`/`dup2`, and stores and reloads in the middle of a chain, with `int`, `long` and `boolean` parameters and returns. Each lifts to a valid document whose statements are at most 64 deep, and the IR interpreter of section 4 (`IrInterp`) agrees with the JVM on the edge inputs. 400 programs (19,993 runs), then 8,000 programs, seeds 100000 to 107999: **405,385 runs, no mismatch**. The 8,000 include 7,058 programs with at least one L13 store, 29,440 stores of an entry of depth 64, 605 divisions whose divisor was stored and then checked, 25,597 stores directly followed by a check, and 860 pairs of consecutive stores. The generator hit the `toBool` store once in 8,000; `L13Test` covers it.
   - **`MutantsTest`: six mutants of L13, all killed.** Store at depth 63; store only above 64; never store; the check before the stores; the right operand not stored; `toBool` over a deep entry not stored. Killed by the formula, the examples and the random programs (which one kills which is printed by the test). The unmutated lifter passes all.
5. **A finding of the mutant run, fixed in the spec.** The "check before the stores" mutant is also killed by the example with a deep *dividend* and a shallow divisor, where the order check-then-store would be sound (the check tests the shallow divisor, and nothing the store reads changes). The first wording said that with the check first the node's `right` would not be the tree the check tested: true only when the divisor is the stored operand. L13 now says it is forced only then, and that with only the dividend stored either order is sound, so the rule fixes one (stores first, always) for the goldens.

## What this does not cover

- The real lifter. Round 2 of M1-T2 implements L13 in `frontend/lift`; the scratch shows that the rule as worded is implementable in a few lines and right on the programs above, not that the real translator is. The scratch lifter is round 1's (before the depth rule), so its other behaviour is what the M1-T2 review judged.
- The emitter: M1-T6's `ScaleTest` and documents change on its own branch (`plan/M1-tasks.md`).
- Nested statements (M2), ECJ and `kotlinc` output (M2). A generator of deeper shapes than chains and pairs (two deep operands whose operands are deep again, for example) would add to the random test; `DeepRandomTest` builds those only by chance.
- `toBool` and boolean parameters together with deep trees are covered by the targeted test and a handful of random programs, not by volume.

## Reproduce

```
S=$(mktemp -d)
git archive <this branch> | tar -x -C $S
git archive M1-T2 frontend/lift | tar -x -C $S
cd $S && patch -p1 < docs/notes/ir-depth-spec/Translator.l13-mutants.patch      # or Translator.l13.patch for the rule alone
cp docs/notes/ir-depth-spec/{L13Test,DeepRandomTest,MutantsTest}.java frontend/lift/src/test/java/achates/lift/
L13_COUNT=8000 L13_FIRST=100000 ./gradlew -q --no-build-cache :frontend:lift:cleanTest :frontend:lift:test --tests 'achates.lift.DeepRandomTest' -i | grep 'L13 random'
./gradlew -q --no-build-cache :frontend:lift:cleanTest :frontend:lift:test --tests 'achates.lift.L13Test' --tests 'achates.lift.MutantsTest' -i | grep -A8 'L13 mutants'
```

`MutantsTest` needs the flags of `Translator.l13-mutants.patch`; `Translator.l13.patch` is the rule alone. The test classes are tagged `fast` or untagged; Gradle's test task does not take the environment variables (`L13_COUNT`, `L13_FIRST`) as inputs, so a repeat with other values needs `--no-build-cache` and `cleanTest`, as above (a first attempt without them returned the cached result of the first run in one second).

## For M1-T2 round 2

- The patch is a starting point, not the answer: the real translator also has `Ir.MAX_EXPR_DEPTH` (`frontend/ir`, 64) and should use it rather than a constant of its own.
- The golden consequence is fixed by L13's policy: temporaries at exactly the depth-64 operands, numbered in creation order with L3's, `line` of the instruction.
- `DeepTest.whenTheIrModuleAcceptsTheDepthTheLifterLiftsIt` is replaced by tests like `L13Test` and `DeepRandomTest`: the invariant "every statement at most 64 deep" is what to assert, with the formula for chains as an exact check of the policy.
- Merge: the spec hunks do not collide (checked, above). The round 2 builder rewrites the L3 sentence after merging main.
