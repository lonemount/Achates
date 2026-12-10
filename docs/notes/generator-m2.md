# The generator's feature set `m2` (M2-T5a, 2026-10-02)

What was learned while making `achates gen --features m2` (`docs/generator.md` section 7). For the next person who changes the generator or the histogram.

## What `javac` does with jumps, and what the histogram needs of it

The histogram of `m2` claims "the instructions `javac -g` writes". The count of every opcode other than `GOTO` follows from the shapes (a test is `IF<cond>` or `IF_ICMP<cond>` or `LCMP` + `IF<cond>`; the compare with the literal 0 loses the `ICONST_0`; a test used as a value is `<jump> ICONST_1 GOTO ICONST_0`). The count of `GOTO` does not: a first version that counted one `goto` for each `break`, each `continue`, each loop's back edge, each `then` that is followed by an `else`, and each arm of `?:`, was wrong at once, in the same direction (it counted too many: 19 against 15 in the first method it was tried on). The rules of JDK 21's `Gen` and `Code` that explain the difference (read from the source of `jdk.compiler`, and checked against `javap` and by the test on 4 × 50 programs and, deep, 300 × 60):

1. **`Code.branch(goto_)` does not write a `goto` that nothing falls into.** It takes the jumps that wait for the next instruction (`pendingJumps`) into the chain it returns, and writes the `goto` only if `alive` (the last instruction is not a `goto`, a `return` or a switch). So `if (c) break; break;` is `if<not c> exit; goto exit` (the second `break` is not written: the `if`'s jump goes to its target), and so is the `goto` over an `else` when the `then` ends in a `break` of its own that is the last thing it did.
2. **A `goto` that is the last instruction when the jumps to the next instruction are resolved is removed** (`Code.resolve`: `chain.pc + 3 == target && target == cp && !fixedPc`). This is why an `if` without `else` has no `goto` over the missing else, and why a `break` that is the last statement of the last switch group has none.
3. **`fixedPc`** is set by `curCP()`, `entryPoint()` and after every jump resolved, and cleared when a `goto` is written. The element of a chain with the highest pc is looked at first and the others after it are never removed (`fixedPc` is set by then).
4. **The end of a block that declared a variable calls `curCP()`** (`Code.endScope` computes the length of the variable's range) whatever the flags: it resolves the waiting jumps there and then, so the code after it is `alive` again. That is why the same two statements have a `goto` or none depending on whether the block declared a variable.
5. **Loops and switches**: a loop starts with `entryPoint()`; `while (true)` has no test and so no jump; a loop's back edge is `resolve(branch(goto_), startpc)`, so it is not written after a body whose last instruction was a `goto` and no `continue` waits; `do`'s test is jumped to when true; each switch group starts with `entryPoint()`; a switch with no `default` calls `entryPoint()` at its end.
6. **`tableswitch` or `lookupswitch`**: `4 + (hi - lo + 1) + 3·3 <= 3 + 2·n + 3·n` (and `n > 0`) makes a table. One label is always a lookup.

`CodeWalk` is a model of that: `Sim` has `alive`, `fixedPc`, the waiting jumps and the last `goto`, and the statements call the same operations as `Gen` does. It is 400 lines and could be wrong in a case no program has met. The deep test (300 seeds of 60 programs, 3 min 50 s) is what has been tried; a new shape of statement needs the same test, and a disagreement means `CodeWalk` is wrong, not the class file.

## Shapes the generator avoids so that the jumps are plain

- No statement follows one that cannot complete (javac refuses unreachable code): `Flow.completes` is JLS 14.22 for the node types of `Ast`.
- A loop body and the last group of a switch end with a plain statement (a store, an `iinc`, a declaration), so that no `continue` or `break` is the last instruction before its target (rule 2) and a `goto` that closes a loop is always written (rule 1).
- A `then` that is followed by an `else` in the GOTO template ends with a plain statement for the same reason.
- No constant test (`javac` removes the code of `if (false)`): a test always reads a variable; `Rel(Const, Const)` is never made, and a method with no numeric variable (all parameters boolean) makes its tests of boolean variables.
- A loop that does not run is `for (int k = 5; k < 3; k += 1)`: `k` is a variable, so `javac` does not fold it.
- No declaration directly in a switch group (the scope is the whole switch): a declaration is in a nested block.

## What D2 can build, and what the generator promises it

STATUS "Findings" (M2-T3b) says `partial_fixpoint` fails to build a recursive function that divides or checks by a variable plus a large or negative constant, or that calls a function that does. The generator keeps every method that holds a loop or recursion, and everything such a method calls, to constants in 0 to 1000, shift counts below 70 and positive `iinc` steps (a `for` counting down writes `k = k - s`). Methods in M1's style keep the constants of M1 and are never called, never loop.

Measured with the M2-T3b reviewer's driver (`tests/fixtures/review/M2-T3b/tools/Emit.java`, an independent lifter and structurer, the trusted `LeanEmitter`, `lake`, the JVM; `java Emit java fixpoint <dir> G0000.java …`, scratch script, not kept): seed 1, programs 0 to 49 in packages of 10 and 4 and 6, seeds 2 and 3, programs 0 to 9; 70 programs, 330 methods; every package built with `partial_fixpoint` (23 to 118 definitions each; no "kernel" failure), every row of every method (4,500 to 10,100 rows a package) equals the interpreter of the spec and the JVM. Build times of a package of 10 programs: 11.5 to 20.1 s (fixpoint mode); 4 programs, fuel mode: 8.6 s, fixpoint mode: 6.6 s. So the generated seed set of 50 programs is about 80 s of `lake` in all, before the parallelism of `build-generated.sh` and the memo.

The size of a run: `--seed 1 --count 50`: 280 methods and 305 KB of source (about 5.6 methods and 6 KB a program), a method of M2's bins being the larger kind (the nesting templates are 40 levels deep). It was 150 methods before.

## Cost

A method is cut off at 1,500 units, a helper at 300. The bound is by construction (`FlowGenerator.limit`), not measured per method; the test runs every method of 60 programs on 40 rows and requires each call to take under half a second. Largest measured by the test on the JVM: a few milliseconds. The model's loop is 400 ns an iteration (`docs/notes/emitter-m2.md`), so the model's longest method is some milliseconds too.

## Not done

- Kotlin (`--lang kotlin|both`): done in M2-T5b, `docs/generator.md` section 8 and `docs/notes/generator-kotlin.md`. The AST is Java-shaped; the Kotlin writer rewrites its forms (`switch` to `when`, `?:` to `if`, counted `for` to `until`/`downTo`/`repeat`).
- `--near-miss`: M4.
- `m1` is unchanged, byte for byte (`GeneratorTest`).
