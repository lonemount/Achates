# The generator's feature set `m3` (M3-T8, 2026-10-05)

What was learned while making `achates gen --features m3` (`docs/generator.md` section 9, decision "M3-T8"), by compiling with the pinned `javac` 21, `ecj` and `kotlinc` 2.4.20. For the next person who changes `ArrayGenerator`, `KotlinWriter` or the seed set.

## What `javac` does that the walker counts

1. **`(byte) b` of a `byte` writes no `i2b`** (`Item.coerce`: the type codes are equal), and `(short) b` of a `byte` does write `i2s`. So a cast in the tree always has an operand that is an `int` and not itself narrow (a `Bin`, a call, an `int` variable): `Ast.Narrow`'s javadoc, and `M3GeneratorTest.aCastIsNeverFoldedAndNeverOfANarrowValue`.
2. **`b += c` on a `byte`, `short` or `char` local with a constant `c`** takes `LocalItem.incr` (`iinc` only for an `int` local): `iload`, the constant, `iadd` (or `isub` for `-=`), `i2b`, `istore`. A negative constant on `+=` is written as `isub` of its absolute value, so the right side of `+=` and `-=` is a positive constant (or a variable) in `ArrayGenerator.narrow`. The generic form (`iload`, right side, operation, narrowing, `istore`) is what `CodeWalk` counts for the other operators.
3. **A `long[]` element mixed with an `int` constant** (`a[k] | 3`) widens the constant: `ldc2_w 3L`, one `LDC:J` more and one `ICONST_3` less than the tree says. The recipes mix a `long` element only with a `long` (a constant, or a conversion of an `int` expression).
4. **A `void` method that can complete ends in an implicit `return`**, which `CodeWalk.method(body, true)` counts the way `Code.isAlive` decides (live, or jumps pending).
5. **A `boolean[]` is `baload` and `bastore`**, the same as `byte[]`. `pitfall:boolean-array` is counted from the tree.

## What `kotlinc` does that the generator works around

1. **`Array<IntArray>.size` has a `checkcast [Ljava/lang/Object;`** before the `arraylength`. The lifter refuses `checkcast` (`UNSUPPORTED_INSN:checkcast`; the same as the four Kotlin methods of `FixtureTreeTest`'s old `OPEN_FINDINGS`). `m[i]` itself (`aaload`) has none. The `rowsSum` recipe bounds its outer loop by `x & 3`.
2. **A variable written inside two nested inline lambdas is boxed.** `run { a = (run { a = 1; a } + 2); a }` is `new Ref$IntRef`, `Integer.valueOf`: `UNSUPPORTED_INSN:new`. One level of `run` is fine (`h2` of the probe). The cause is an assignment used as a value inside the value of another assignment, which `ProgramGenerator.assign` could make. In `m3` it does not (`noNestedAssigns`); in `m1` and `m2` it still can (seed 4 of `m3` before the fix: program 31, `h1`). Probes: scratch files compiled with `java -cp 'frontend/cli/build/install/achates/lib/*' org.jetbrains.kotlin.cli.jvm.K2JVMCompiler -no-stdlib -cp <kotlin-stdlib.jar> -d out file.kt`, then `javap -c -p`.
3. **`return b` in a method that returns `Byte`** needs the `Byte`, not `b.toInt()`: `KotlinWriter.typed`.
4. **`Intrinsics.checkNotNullParameter`** on every array parameter: the checker's no-op (docs/ownership.md section 6, `nonnull-params`), nothing to do.

## `getstatic kotlin/Unit.INSTANCE` at 600 programs: a method too large for `kotlinc` to optimize (fixed by M3-T8b)

A sweep of the checker over `m3` (javac 400 programs for each of seeds 11 to 12, kotlinc 120 for each of 11 and 12) found one rejection: `gen.G0055#m0(JJI)I` of **seed 12, `--lang kotlin`, 56 programs or more**, `UNSUPPORTED_INSN:getstatic`. The M3-T8b builder found the cause by shrinking the file (every deletion that took the method under a size made it go away; padding a small method with `c += i; a = a + c.toLong()` pairs made it appear at 1,500 instructions) and then reading the compiler (`org/jetbrains/kotlin/codegen/optimization/OptimizationMethodVisitor$Companion`, `javap` on the jar):

- `canBeOptimizedUsingSourceInterpreter` is `n * n * (maxLocals + maxStack) / 2^20 < 50` (`n`: the instructions of the method). `G0055.m0` had 1,645 instructions, 20 locals and 9 stack: 1.5 times the limit. The method before it in size, of 600 programs, 0.22.
- Over the limit the optimizer does not run, and a `when`, `if` or loop in statement position keeps the `Unit` it yields: at the end of every arm (a declaration `var v2: Long = …`, an assignment, a `break`), after the `while (false)` of a switch written as a loop. 8 sites in the padded small method, 32 in the whole one. There is no source form to avoid: it is a property of the method's size. (This is also why the reduction found no shape: "more code after the loop" was the size.)
- **The same cause is the "Unit" of the entry under `STATUS.md` "Routed by decision M2-S3": deeply nested code in `m2` where the lifter refused `getstatic` and `Integer.valueOf`.** Not proved; it is the same pair of symptoms.

The fix is a bound on the estimated weight of a method of `m3` (`MethodSize`, `docs/generator.md` section 9.7, decision "M3-T8b"). What was measured to make the estimate:

1. **`kotlinc`'s instruction count is `javac`'s count of the tree with the fall-through written again, times 0.79 to 1.28** (for methods of 300 instructions or more, 384 methods of seeds 12, 21, 22, 23). Against the tree as it stands it is up to 3.4 times: `KotlinWriter` writes the statements of a group again in every group that falls into it (`KotlinWriter.effective`, shared with `MethodSize.kotlinView`), so a chain of `n` groups is `n (n + 1) / 2` bodies. `CodeWalk` counts the instructions of `javac` exactly (its count equals the class file's for all 3,669 methods).
2. **`maxLocals`** is twice the parameters' slots (the writer copies each into a `var`) and the most slots live at once, within -8 and +8 over 986 methods of 100 instructions or more; Kotlin gives a block's slots again, as `javac` does.
3. **`maxStack`** is 16 at most over 3,669 methods; 6 to 8 for most of those of 450 instructions or more.
4. How the programs were measured: `SourceSet.compile` (the library of the tool, one `kotlinc` per file, 0.5 s a program on four cores) and ASM over the class files: real instructions, `maxLocals`, `maxStack`, `kotlin/Unit` field instructions.

## Open: `m2` is not bounded

`m1` and `m2` keep what they wrote, so that the reviewer's set `review/M3-T4a` (seed 7 of `m2`, 30 programs, one of them over the estimate) reads what it read. Under `kotlinc` at scale an `m2` program can have the same method (seed 12: 16 of 600 are over the estimate). Nothing runs `m2` under `kotlinc` at scale: the seed set and the generator step are `m3`.

## Time

`achates diff --method all --no-fixtures --profile quick --generated 50` (the seed set alone, cold cache, 4 cores): 2 min 46 s to 6 min 14 s, the second after the first run had built the packages (the difference is `lake` and `kotlinc`). The programs are about 9 methods each now (the seed set was 280 methods in 5 packages at M2: it is 1,308 methods in 15 units).

## Run beyond the tests

- Seeds 1 to 3, 25 programs under `javac` and `ecj`: every method accepted (`GeneratedArraysTest`, fast).
- `kotlinc`: seeds 1 to 4, 50 programs: every method accepted after the `noNestedAssigns` fix (`GeneratedArraysTest`, deep, 1 min 40 s).
- A sweep outside the tests: `javac` 400 programs of each of seeds 11 and 12 and `kotlinc` 120 of each: one rejection, the one above.
- The Kotlin twin on arrays (`GeneratedKotlinTest`, deep): seed 1, 8 programs, 100 rows a method, results and post-state arrays equal.
- M3-T8b, the scan (`GeneratedArraysTest.everyMethodOfTheScanIsAccepted`, generate, build, lift and check, no differential): seeds 12, 13, 14, 15, 16 and 17, the first 600 programs of each (3,600), under `javac`, `ecj` and `kotlinc`: 94,020 methods checked (15,732; 15,636; 15,690; 15,627; 15,630; 15,705), **0 rejected**; a run of one seed is about 5.5 minutes at 4 cores (`ACHATES_SCAN_SEEDS=12 ACHATES_SCAN_COUNT=600 ./gradlew :frontend:cli:deepTest --rerun --tests '*GeneratedArraysTest.everyMethodOfTheScanIsAccepted'`; `--rerun`, as gradle does not see the environment). Before the fix seed 12 alone had the rejection (`G0055`).
