# The program generator: `achates gen` (schema `achates-gen/0.1`)

PLAN §9.3 item 2. M1-T8 builds the Java side for the M1 subset; M2-T5a adds control flow, loops, switches, calls and recursion as the feature set `m2` (section 7); M2-T5b adds Kotlin output (section 8); M3-T8 adds arrays and the narrow types as the feature set `m3` (section 9; the default stays `m2`, which the reviewers' sets rely on); M4-T5b adds `--near-miss` (section 11); M6-T6 adds Kotlin/JVM source forms and Java twins as `m6` (section 14). Code: `generator/` (package `achates.gen`). The input generator of the differential run and of conformance is another piece, in `frontend/verify` (section 6).

## 1. Command

```
achates gen --seed <n> --count <k> [--lang java|kotlin|both] [--features m1|m2|m3|m4|m5|m6] [--near-miss] --out <dir> [--strict]
```

| Option | Meaning |
|---|---|
| `--seed` | Any `long`. The same seed, count, language and feature set give the same bytes. |
| `--count` | 1 to 9999 programs (classes). Program *i* does not depend on *count*: a run of 10 is the first 10 of a run of 50. Each has three methods under `m1`; four entry methods and helpers under `m2`; those and three array methods under `m3`. |
| `--lang` | `java` (the default), `kotlin` or `both`: the same programs written as Java, as Kotlin, or as both (section 8). Anything else fails. |
| `--features` | `m2` (the default): section 7. `m3`: section 9. `m4`: section 10. `m5`: section 12. `m6`: section 14 (the seed set of the differential). `m1`: the straight-line programs of sections 2 to 4, byte for byte as M1-T8 wrote them. Anything else fails. |
| `--near-miss` | Requires `--features m4`; writes one-rule mutations, intended codes and valid counterparts (section 11). |
| `--strict` | Exit 3 if the histogram has a zero bin (never with at least 27 programs under `m1`, 32 under `m2` and `m3`, or the gate count of 50 under `m4` through `m6`); with Kotlin output under `m2` or a later feature set, also if a Kotlin construct has a zero bin (sections 8.3 and 14). |
| `--root` | Repository root for the memo cache when `ACHATES_CACHE` is unset. |

Exit codes: 0 done; 2 the request is refused (message on stderr, nothing written); 3 `--strict` and a zero bin.

**Output directory.** It is created; or it holds the `gen-manifest.json` of an earlier run, and then the files that manifest lists are replaced; otherwise a non-empty directory is refused and nothing in it is touched.

```
<out>/src/gen/G0000.java … G<count-1>.java     one class per program, package gen (--lang java, both)
<out>/src/gen/G0000.kt … G<count-1>.kt         the Kotlin twin of each (--lang kotlin, both), section 8
<out>/histogram.json   <out>/histogram.md       section 4
<out>/histogram-kotlin.json  .md                 section 8.3 (Kotlin output under m2)
<out>/gen-manifest.json                          section 5
```

Compile with `javac -d classes $(find <out>/src -name '*.java')`. A generated method such as `x / 0` makes `javac -Xlint:divzero` warn; compile without that lint (or without `-Werror`). **Compile the Kotlin files one at a time** (section 8.1): two of them in one `kotlinc` call fail with "conflicting overloads".

**Memoized** (PLAN §10.3, D8): the key covers the seed, the count, the language, the feature set, the near-miss flag and the SHA-256 of the generator's own classes (and of `achates.verify.Rng`), so changing the generator never replays an older result. The entry is the set of output files. Store: `MemoCache`, directory `$ACHATES_CACHE` or `<repo>/.achates-cache`.

## 2. What a program is

A class `gen.G<nnnn>` with three `public static` methods `m0`, `m1`, `m2`. Parameters: one to four, of type `int`, `long` or `boolean` (names `a`–`d`). Return type `int`, `long` or `boolean`. Bodies are straight-line: local declarations, assignments, `x += c;`, chained assignments `a = b = e;`, and a final `return`. No branches, loops, calls, fields, arrays or exceptions in the source. Every operation is parenthesised.

Expressions over `int` and `long`: literals, variable reads, `+ - * / %`, `& | ^`, `<< >> >>>` (the count is an `int` literal of any value, an `int` expression or a `long` expression), unary `-`, explicit casts `(int)` and `(long)`, and assignments used as values. Over `boolean`: literals, reads and `& | ^` (no `!`, no comparison, no `?:`: they branch).

Division and remainder take a variable divisor or a literal (one time in five a literal `0`), so some inputs throw `ArithmeticException` and some programs always do. Shifts take any count.

**Rules that keep the bytecode predictable** (the histogram relies on them):

1. **No constant expression of the compiler.** Every operator, negation and cast has a variable read below it, so `javac` never folds. A literal stands alone or beside a variable. A cast of a literal is written as a literal of the target type.
2. **An assignment inside an expression never writes a variable the expression has already read.** `a + (a = 3)` is not generated. (The bytecode would be well defined, but such a program tests the lifter's handling of pending loads, not the operations.)
3. `x += c;` is written only for an `int` variable and `c` in `short` range, so it is `iinc`.

## 3. Focus: no zero bin whatever the draws

Method `m0` and `m1` of program *i* each have a *focus*, one bin of the histogram (section 4): bin number `(seed + 2·i + j) mod 54` for `j` = 0, 1. The generator builds the method at random and then makes it use its bin: it changes the result expression and adds statements (a literal of the right size for `BIPUSH`, `SIPUSH`, `LDC:I`, `LCONST_*`, `LDC:J`; an `iinc` and a read of the variable for `IINC`; a chain for `DUP`/`DUP2`; an operator for the rest; the signature for `param:*` and `return:*`). `m2` is a boolean method (boolean parameters, boolean result) with no focus. After building a method the generator counts its instructions and stops with an error if the focus is missing. So a run of at least 27 programs has no zero bin for any seed.

## 4. Feature histogram

`histogram.json` (`achates-gen-histogram/0.1`) and `histogram.md`: for each of the 54 bins, how many times the programs use it. The bins are exactly the opcodes and descriptors of `plan/coverage.toml` `[M1]` (a test compares the two): the 48 opcodes, `param:I/J/Z` and `return:I/J/Z`. The count is that of the instructions `javac` emits: a test compiles the programs and reads the class files with ASM, and compares per class; a deep test does so for 300 seeds. `zeroBins` lists the bins with count 0.

Counting rules, which are what `javac` does: a literal is `ICONST_*` for −1 to 5, `BIPUSH` for the `byte` range, `SIPUSH` for the `short` range, `LDC:I` otherwise; a `long` literal is `LCONST_0`/`LCONST_1` for 0 and 1, `LDC:J` otherwise. A shift by a `long` count adds `L2I`. An assignment whose value is used adds `DUP` (`DUP2` for `long`) before its store. A `boolean` is an `int` on the stack: `ILOAD`, `ISTORE`, `IAND`, `IOR`, `IXOR`, `IRETURN`.

## 5. `gen-manifest.json`

`schema`, `seed`, `count`, `lang` (`java`, `kotlin` or `both`), `features`, `files` (every output file except the manifest, sorted), `methods` (for each emitted method its id `gen.G0000#m0(IJ)I` and its focus; `bool` for the boolean method, `helper` for a helper of `m2`). A method that is present in only one source language also has `lang` naming that language; an m6 Java-only run omits Kotlin's nullable-return method. Two-space indent, a final newline. It has nothing that depends on the machine or the generator's build, so two runs are byte-identical. The differential reads it to select each compiler's entries of the seed set (section 14).

## 6. The input generator (`frontend/verify`, `achates.verify.InputGenerator`)

Used by `diff` and conformance (M1-T5b, M1-T7b). A row is a `long[]`, one value per parameter (a boolean is 0 or 1). For a parameter list, a `Profile` and a seed:

1. **Curated rows** (every profile, at most `Profile.maxCuratedPerTarget` = 60): the edge diagonals of `docs/conformance-format.md` section 5 over the edge list of each type. `ScalarType.edges()` gives the list, most important first: 0, 1, −1, 2, −2, MIN, MAX, MIN+1, MAX−1, 31, 32, 33, 63, 64, −31 … −64, then the powers of two around the byte, short and word boundaries with their neighbours and negatives, then the other powers of two. A boolean: 0, 1. (D1's operand lists are all in it.)
2. **Exhaustive small domain** (quick and deep): every combination of the small domains when there are at most 512 — `boolean` both values, `int`/`long` every `byte` — so one numeric parameter and one boolean at most.
3. **Random rows** (`randomPerMethod`: 0 in smoke, 100 in quick, 5000 in deep): each coordinate is, with equal probability, a value of its parameter's edge list or a uniform value of the type. Random rows are not counted against the 60.

Rows repeated by one step of another are dropped, first occurrence kept. The random source is SplitMix64 (`achates.verify.Rng`, fixed by its definition, checked against the reference outputs), so the rows are the same on every JDK. The seed of a target is `InputGenerator.seedFor(base, targetId)`; a fixed-seed profile (smoke, quick) uses one `base`, deep varies it.

## 7. The feature set `m2` (M2-T5a)

`achates gen --features m2` (the default) makes programs with conditions, loops, switches, static calls and recursion. The same seed, count and feature set give the same bytes; program *i* does not depend on the count. The classes are `gen.G<nnnn>`; code: `generator/` (`FlowGenerator`, `M2Programs`, `CodeWalk`, `Flow`).

### 7.1 A program

| Method | What it is |
|---|---|
| `m0`, `m1`, `m2` | `public static`, each with a *focus*: bin `(seed + 3·i + j) mod 94` of the 94 bins (section 7.3), so 32 programs leave no zero bin. A focus of M1's bins gives a method in M1's style (constants of any size, `if` and `?:` now and then, calls, **no loop**; nothing calls it). A focus of M2's bins gives a method with a template that makes the construct, loops allowed, **small constants**. |
| `m3` | `public static boolean`, with conditions and loops, no focus. |
| `h0`, `h1`, … | package-private helpers, small constants. No `boolean` parameter (the lifter refuses a call to a callee that has one, ir-spec L19; only `m0`–`m3` have them, and nothing calls those). `h0` always; one more for the focus `POP`/`INVOKESTATIC` (a result that is not a `long`) or `POP2` (a `long`) when `h0` is not of that type; a second one a third of the time. A helper calls only the helpers before it, and its cost is at most 300 units. |
| `r0` | package-private, direct recursion: `(T a, int b)`, the depth counter `b`. When `b` is not in `1..LIMIT` it returns at once, else it calls itself with `b - 1` (once, or twice with `LIMIT` 5; once with `LIMIT` 8). Made for the foci `tricky:recursion-direct` and `-bounded`, and one program in eight otherwise. |
| `pa`, `pb` | mutual recursion with the same depth counter, for `tricky:recursion-mutual` (one program in sixteen otherwise). |

Every static method of the class is a target of `achates diff`, so a helper is called with any `int` as its counter: the guard makes the recursion end for every input.

### 7.2 What is generated, and what keeps it safe to run

- **Conditions** are relations of two `int`s or two `long`s (the right side a variable, a literal or 0), `&&` and `||` of conditions, boolean variables and calls that return `boolean`. They make `if`/`else`, `else if` chains, `?:` (any number of levels, `int` and `long`), loop tests, and booleans as values (`boolean b = x != 0;`).
- **Loops**: `for` counting up, `for` counting down, `for` on a `long` counter, `while`, `do`/`while`, `while (true)` that ends by `break`, with `break`, `continue` (labeled when the target is an outer loop) and `return` inside, loops in loops, a loop that does not run (`for (int k = 5; k < 3; …)`), a counter that starts at an `int` of the method and runs past `MAX_VALUE`.
- **Switches** on an `int`, dense (a run of 3 to 7 labels: `tableswitch`) and sparse (`(x & 7) << 4..6`: `lookupswitch`), with groups of one or two labels, a `default` at the end, in the middle or none, fall-through, `break`, `return` and `continue`.
- **Calls** of the helpers, as expressions and as statements (`POP`, `POP2` drop the result), inside loops, in conditions.
- **Nesting past the IR's bound** (32 levels, decision "M2-plan" item 4): an `else if` chain of 34 to 39 tests whose arms go on, or 34 to 39 nested `if`s with a statement before and after each.

**Every method ends on every input.** A loop counts with a counter that no statement writes (it is *frozen*: read-only to the random statements) up to a constant, and a `continue` cannot skip the step (a `for` has its step in the header; a `while`, a `do` and a `while (true)` step first thing in the body). Recursion carries a depth counter that it decrements and that stops it. A call goes to a method made before the caller, or to a recursive helper.

**The work is bounded.** A statement costs one unit each time it runs, a loop multiplies the cost of its body by its bound (usually 1 to 36, at most 486), a call costs what its callee costs, a recursive helper at most 12 × (calls). A method stops adding statements at 1,500 units (a helper at 300). A unit is a few instructions of the model, about 400 ns each (D2), so a method is some milliseconds at most; D13's 2 s is not near.

**The model can build it (`m2` only; `m3` has no such rule, section 9.4).** Methods that hold a loop or recursion, and every method they call, use constants in 0 to 1000, shift counts in 0 to 69, and `iinc` deltas in 1 to 5 (a `for` that counts down subtracts). D2's `partial_fixpoint` does not build a recursive function that divides, or checks a divisor, by a variable plus a large or negative constant (`docs/notes/emitter-m2.md`, "M2-S3"; STATUS "Findings", M2-T3b). The methods in M1's style hold no loop and nothing calls them, so they keep M1's constants. A unit test checks the rule on the trees.

### 7.3 The bins and the histogram

The bins of `m2` are the 54 of `m1`, the 19 opcodes of `plan/coverage.toml` `[M2]` (`LCMP`, `IFEQ`…`IFLE`, `IF_ICMPEQ`…`IF_ICMPLE`, `GOTO`, `TABLESWITCH`, `LOOKUPSWITCH`, `INVOKESTATIC`, `POP`, `POP2`) and its 21 constructs: 94 in all (a test compares them with the file). Opcode bins are counted from the tree as `javac` writes them (below); construct bins from the tree too: `tricky:ternary@int|long` a `?:` of that type, `short-circuit-and|or` an `&&` or `||`, `labeled-break|continue` a jump with a label, `return-in-nested-loops` a `return` in two loops, `do-while` a `do`, `while-true-break` a `while (true)`, `for-break-continue` a `for` with both jumps to itself, `switch-dense|sparse` by `javac`'s rule for `tableswitch` or `lookupswitch` (`4 + range + 3·3 <= 3 + 2·labels + 3·labels`), `switch-fallthrough` a group that is not the last and completes, `switch-in-loop` a switch in a loop, `recursion-direct` a method that calls itself, `recursion-mutual` a pair that call each other, `nesting-over-bound` statements at level 33 or more. Four are marks the builder puts on a method because no scan can tell them: `loop-zero-iterations`, `recursion-bounded`, `pitfall:bool-from-int`, `pitfall:loop-counter-overflow@int`.

**What `javac` writes for a branch** (`CodeWalk`, from Gen.java and Code.java of JDK 21; `docs/notes/generator-m2.md`): a test is a jump taken when it is false (`if`, loops, `?:`) or true (the end of a `do`); `IF<cond>` for an `int` against the literal 0, `IF_ICMP<cond>` for two ints, `LCMP` then `IF<cond>` for longs, `IFNE`/`IFEQ` for any other boolean; a test used as a value is `<jumps> ICONST_1 GOTO ICONST_0`. **A `goto` is not written** where the code before it cannot be reached (it follows a `goto` or a `return`: the jumps that would land on it go to its target), and a `goto` that is the last instruction when the jumps to the next instruction are resolved is taken out; the end of a block that declared a variable resolves the jumps at once, which makes the code after it reachable. `CodeWalk` follows `Code`'s chains for this, and a unit test compares the count of every method with the class files `javac -g` writes (4 seeds of 50 programs in the fast tier, 300 seeds of 60 in the deep tier).

### 7.4 Tests

`FlowGeneratorTest` (`generator/`): determinism and the prefix property; no zero bin at 50 programs for seven seeds; the bins against `plan/coverage.toml`; the count of each method against `javac -g` (deep: 300 seeds); the constructs in the source; nesting past 32; the constants rule; every method of 30 programs of each of two seeds, on 40 edge and random inputs each, ends in under half a second and throws only `ArithmeticException`; the memo key.

**What was run beyond the tests** (`docs/notes/generator-m2.md`): the programs of seeds 1 to 3 through the M2-T3b reviewer's driver (an independent lifter and structurer, the trusted emitter, `lake`, the JVM): 70 programs, every row equal, `partial_fixpoint` and fuel.

## 8. Kotlin output (`--lang kotlin|both`, M2-T5b)

The Kotlin file of a program is the same program as its Java file: the generator builds one tree (`Ast`) and has two writers, `JavaWriter` and `KotlinWriter`. The class is `gen.G<nnnn>` in both languages (`@file:JvmName("G0000")`, the functions are its static methods, with the same names, parameters and result types), so a method id is the same under `javac`, `ecj` and `kotlinc`. The tree is not changed for Kotlin: the Java output of any seed is byte for byte what M2-T5a made. M6's source-only recipes are the section 14 exception and are marked by the manifest.

### 8.1 What is written, and why a file stands alone

| Java form of the tree | Kotlin |
|---|---|
| `a & b`, `\|`, `^`, `<<`, `>>`, `>>>` | `a and b`, `or`, `xor`, `shl`, `shr`, `ushr`; a `long` shift count is `(n.toInt())` (what `javac` writes too) |
| `(int) e`, `(long) e` | `(e.toInt())`, `(e.toLong())` |
| `c ? a : b` | `(if (c) a else b)` |
| `if (c) { x = e1; } else { x = e2; }`, and the same with `return` | sometimes `x = if (c) e1 else e2`, `return if (c) e1 else e2` |
| `if` / `else if` chain, or `if` / `else` | sometimes `when { c1 -> {…} c2 -> {…} else -> {…} }` |
| `switch (x) { case 1: … }` | `when (x) { 1 -> {…} … else -> {…} }`. A group that falls into the next has the next group's statements after its own (a copy); the `break` that ends a group is dropped; `default` is `else` and comes last; two consecutive labels are sometimes `in 3..4`. A `break` that does not end its group would leave the loop in Kotlin, so such a switch is written `S0@ do { when … } while (false)` and its jumps name their targets (`break@S0`, `continue@W1`; a loop that holds one of these switches gets a label `W<n>` if it has none) |
| `for (int k = 0; k < n; k += 1)` (`n` a constant) | `for (k in 0 until n)`, or `repeat(n) { k -> … }` when `k` starts at 0 and no `break` or `continue` leaves the body (a lambda cannot hold one) |
| `for (int k = n; k > 0; k = k - 1)` | `for (k in n downTo 1)` |
| any other `for` (a stride, an extra test, a `long` counter that starts elsewhere) | the `init`, then `while (cond) { body; update }` with a copy of the update before each `continue` that goes to the loop |
| `while`, `do`/`while`, `while (true)`, labels | the same, with `L0@ while`, `break@L0`, `continue@L0` |
| `a = b = e;` | `b = e` then `a = b` |
| an assignment used as a value, `x + (a = e)` | `x + run { a = e; a }` (`run` is inline: no object, no call, but `kotlinc` writes a `nop` after it, so the lifter needs M2-T2b) |
| a parameter that is assigned | the function takes `a0` and starts with `var a = a0` (a Kotlin parameter is a value) |
| `{ … }` block | its statements (the names of a method are all different) |
| `Integer.MIN_VALUE`, `Long.MIN_VALUE` as literals | `Int.MIN_VALUE`, `Long.MIN_VALUE` |
| `a < (b)` | `!(a >= (b))`: `kotlinc` 2.4.20 reads `<` as the start of type arguments when a `>` and a `(` follow, and fails (`(-c) < (if ((c) > (d)) 1 else 2)`). The test is the same on `int` and `long` |

**`step` is not written.** `kotlinc` 2.4.20 compiles `0..n step 2`, and `0 until n step 2`, with a call into the standard library (`ProgressionUtilKt.getProgressionLastElement`, or `RangesKt.step`, which builds an object), even when both bounds and the stride are constants. The lifter refuses that call (`UNKNOWN_EXTERNAL`; fixture `KtStep` is a REJECT), and every generated method must be modeled, so `tricky:range-step` is the one token of `plan/coverage.toml` `[M2.kotlin]` the generator leaves to the fixtures (`histogram-kotlin.json` lists it under `notGenerated`). A stride other than 1 is a `while`.

**One file, one `kotlinc` call.** All the programs are in package `gen` and each has functions `m0`, `h0`, …; two files in one call give "conflicting overloads" for every pair with the same parameter types. The build of generated programs (`achates.fixture.SourceSet`) compiles each file on its own, with the flags and the class path of the fixture build (docs/fixture-format.md section 5) and the same per-file memo, so a file's class files depend on that file alone. A cold `kotlinc` compile of 50 files takes about 50 s (about a second a file); the memo makes it nothing the next time.

### 8.2 The seed set under three compilers

`achates diff` generates its seed set with `--lang both` and builds it with `javac` and `ecj` (from the `.java` files) and `kotlinc` (from the `.kt` files). **`kotlinc` joins the seed set when the lifter translates `nop` (M2-T2b)**: `DiffUnits.KOTLIN_SEED_SET` is `false` until then, and the seed set is `--lang java` under `javac` and `ecj`; `SeedSetTest` fails when the lifter can and the constant is still `false` (decision "M2-T5b", item 7). A unit is a compiler and a chunk of programs: `gen/javac/s1/c0000`, `gen/ecj/s1/c0000`, `gen/kotlinc/s1/c0000`; the report has a line for each, so it names the three compilers. The classes are `build/gen/s<seed>-n<count>/classes/<compiler>/`, the Lean packages `…/lean/<compiler>/c<nnnn>/`. The deep step "generator at scale" is the same call with 9999 programs, so it uses every compiler.

### 8.3 The Kotlin histogram

`histogram-kotlin.json` (`achates-gen-histogram-kotlin/0.1`) and `.md`, written with Kotlin output of `m2`: how often the programs use each construct of `KotlinWriter.BINS` (tokens of `plan/coverage.toml` `[M2.kotlin]`: `tricky:when-int`, `tricky:when-ranges`, `tricky:range-until`, `tricky:range-downto`, `tricky:repeat`; and two of the generator's own: `tricky:when-no-subject` for `when { … }` in place of an `else if` chain, and `tricky:if-expression` for an `if` expression), `notGenerated` with its reason, and `zeroBins`. A count is of the uses in the source, copies of a fall-through included. The writer makes its choices from a stream of the seed and the class name, so they do not depend on the other programs. A test (`KotlinWriterTest`) requires no zero bin at 32 programs for 45 seeds. The opcode histogram (`histogram.json`) is the Java form's, and is written whatever the language: the Kotlin twin is the same tree, but its opcodes are `kotlinc`'s, which the generator does not count.

### 8.4 Tests

`KotlinWriterTest` (`generator/`): determinism and the prefix property, `both` is the Java run and the Kotlin run, each Java method has its Kotlin function, `step` is never written, each form above on a tree made by hand (the copy of a parameter, the chain, the shift, the minimum literals, the angle bracket, the strided `for`, the fall-through, the switch written as a loop), no zero Kotlin bin. `GeneratedKotlinTest` (`frontend/cli`): programs of both feature sets are generated, compiled with `javac` and `kotlinc`, and every static method of the Java class and of the Kotlin class is called on the same rows (edge values and random ones); the results, or the exception, must be equal. Deep: 8 seeds of 50 programs, 400 rows a method.

## 9. The feature set `m3` (M3-T8)

`achates gen --features m3` makes the programs of `m2` and, after them, three array methods in each class. Decision "M3-T8" (`docs/decisions.md`) records the choices; `docs/notes/generator-m3.md` what was learned. Code: `generator/` (`M3Programs`, `ArrayGenerator`; `Ast` has the new nodes, `CodeWalk` and `Histogram` count them).

### 9.1 A program

| Method | What it is |
|---|---|
| `m0` … `m3`, helpers, `r0`, `pa`, `pb` | as section 7.1, with **constants of any size** (item 9.4) and **no assignment used as a value inside the value of another** (item 9.5). |
| `a0`, `a1`, `a2` | `public static`, each with a *focus*: bin `(seed + 3·i + j) mod 43` of the 43 bins that `m3` adds (section 9.3). The recipe is chosen from the focus; the generator counts the method's instructions and stops with an error if the focus is missing. 15 programs make every bin, and the 94 bins of `m2` need 32. |

Nothing calls an array method, and an array method calls nothing.

### 9.2 What is generated

Arrays of `int`, `long`, `byte`, `short`, `char` and `boolean` as parameters, locals and (for `int[]`) results; `int[][]` as a parameter; `byte`, `short` and `char` as parameters, locals and results. A recipe fixes the shape, the draws fix the rest (the element type where the bin allows several, the operators, the constants, and the form of the loop: `for` up, `for` down, or a declaration and a `while`):

| Recipe | Method |
|---|---|
| `fill` | `void a(E[] a, int x)`: every element replaced by a value made of the counter, `x` and, for the numeric types, the element there (`a[k] = (byte) ((a[k] ^ x) + 7)`; a `boolean[]` gets `(k & x) < 3`). The `return;` is written one time in three. |
| `sum` | `int` or `long` read from every element of `E[] a` and `int x`: an accumulation (`s = s ^ (a[k] + x)`; a `boolean[]` element counts 1 or 0), a search (the first index whose element is `x`, or greater, or at most, else -1: `return` in the loop), or a count (`n += 1` under a test). |
| `narrow` | `T a(T p, int x)` on `byte`, `short` or `char`: `T b = (T) (p + x)`, one or two compound assignments that narrow (`b += 5`, `b ^= x`), sometimes one on the parameter, and `b` or a cast of an expression returned. |
| `alloc` | `int[] a(int n, int x)`: `new int[n & 7]` (with `- 1` to `- 3` for the focus `corner:negative-array-size`, so some inputs throw `NegativeArraySizeException`), filled and returned; or a fresh array of any element type, filled and summed. |
| `copy` | `int[] a(E[] a)`: a fresh `int[]` of the parameter's length with its elements. |
| `rows` | `int a(int[][] m, int i, int j)`: `int[] row = m[i]`, `row[j]` written, `m[i][j] + row.length` returned (a reborrow of a row, and an index that is any `int`). |
| `rowsSum` | `int a(int[][] m, int x)`: every element of the first `x & 3` rows, in two loops. |
| `rowStore` | `void a(int[][] m, int i, int n)`: `m[i] = new int[n & 3]`, a fresh row moved into a slot. |
| `bounds` | `int a(E[] a, int i)` returning `a[i]` or `a[a.length - 1]`, or `void a(E[] a, int i, int x)` storing `a[i]`: an index that is any `int`. |

**Every method ends on every input, and fast.** A loop counts from 0 to the length of an array and nothing writes the counter (the differential's array inputs have at most 17 elements; a fresh array has at most 8, a fresh row at most 3, and `rowsSum` runs at most 3 rows). **Every method is accepted by the checker**: parameters are read and written in place, an array that is returned is fresh, a row that is stored is a fresh array, once, and nothing is a near miss (a near miss is M4's). A test runs the checker on the programs of several seeds under the three compilers (`GeneratedArraysTest`).

**What keeps the bytecode predictable** (the histogram relies on it, as in section 2): a narrowing cast has a variable below it and an operand that is an `int` that is not itself narrow, so `javac` writes the `i2b`, `i2s` or `i2c` and folds nothing (`javac` writes no conversion for `(byte) b` of a `byte`); the constant right side of `+=` and `-=` on a narrow variable is positive (`javac` writes `+= -3` as a subtraction of 3, and the walker counts what the source says).

**Left to the fixtures** (`Histogram.M3_NOT_GENERATED`; a test compares the bins and this list with `plan/coverage.toml` `[M3]`):

| Token | Why |
|---|---|
| `ACONST_NULL`, `IFNULL`, `IFNONNULL`, `pitfall:null` | a null test of a parameter is not the same program in Kotlin (a non-null type has none to test), and the twin of a program must have the method ids of the Java class |
| `MULTIANEWARRAY` | Kotlin has no syntax for it (`Array(n) { IntArray(m) }` is `ANEWARRAY` and a loop, refused with `NULL_ELEMENTS`) |
| `ANEWARRAY` | refused with `NULL_ELEMENTS`, and a generated method must be modeled |
| `DUP_X2`, `DUP2_X2` | `kotlinc` keeps `a[i]++` and `a[i] += v` as values through locals and writes neither |

The `rule:` tokens of `[M3]` are verdicts on fixtures and not forms of a program. A method returns `int[]`, a scalar or nothing: no other array result has a descriptor bin.

### 9.3 The bins

The bins of `m3` are the 94 of `m2` and 43 more (a test compares them with `plan/coverage.toml`): the opcodes `ALOAD`, `ASTORE`, `NEWARRAY`, `ARRAYLENGTH`, `IALOAD`, `IASTORE`, `LALOAD`, `LASTORE`, `BALOAD`, `BASTORE`, `SALOAD`, `SASTORE`, `CALOAD`, `CASTORE`, `AALOAD`, `AASTORE`, `I2B`, `I2S`, `I2C`, `ARETURN`, `RETURN`; the descriptors `param:[I`, `[J`, `[B`, `[S`, `[C`, `[Z`, `[[I`, `B`, `S`, `C` and `return:[I`, `B`, `S`, `C`; and the constructs `tricky:narrow-compound`, `pitfall:signed-bytes`, `pitfall:char-width`, `pitfall:narrow-cast`, `pitfall:boolean-array`, `pitfall:bounds-checks`, `corner:byte-array-load`, `corner:negative-array-size`. A `boolean[]` is read and written with `BALOAD` and `BASTORE`. The opcode counts are those of the instructions `javac` emits (a test compiles the programs and compares method by method, for the whole class, `m2`'s methods included; a deep test does so for 200 seeds). The constructs are read from the tree, except `pitfall:bounds-checks` and `corner:negative-array-size`, which are marks the builder puts on a recipe (an index that is any `int`; a size that can be negative). `return:V` has no bin.

### 9.4 The small-constant rule is gone (decision "M3-T8", item 3)

Section 7.2's last paragraph does not hold in `m3`: the methods that hold a loop or recursion, and the methods they call, use constants and shift counts of any value and `iinc` steps of any size. Termination (the frozen counters and the depth counter) and the cost model (units of work, 1,500 for an entry method and 300 for a helper) do not use a constant of the pool. The seed set builds in the default form of the models, `partial_fixpoint`, because the runtime is sealed (decision "D2 sealed"). `m2` keeps the rule, so that it is what it was; `m3` runs the sealing at the generator's scale.

### 9.5 The Kotlin twin

The tree has the new nodes and `KotlinWriter` writes them; the class is the twin as in section 8.

| Java form of the tree | Kotlin |
|---|---|
| `int[]`, `long[]`, `byte[]`, `short[]`, `char[]`, `boolean[]`, `int[][]` | `IntArray`, `LongArray`, `ByteArray`, `ShortArray`, `CharArray`, `BooleanArray`, `Array<IntArray>` |
| `byte`, `short`, `char`; `void` | `Byte`, `Short`, `Char`; `Unit` |
| `a[i]` (an element of `byte[]`, `short[]`; of `char[]`) as an `int` | `a[i].toInt()`; `a[i].code`. Where a narrow value is wanted (the right side of a store into the same narrow array, a `return` in a method of that type), the element itself. |
| `(byte) e`, `(short) e`, `(char) e` | `(e).toByte()`, `.toShort()`, `.toChar()`; where an `int` is wanted, `.toInt()` or `.code` after it. A narrow local read is `b.toInt()` or `c.code`. |
| `b += e` on a `byte`, `short`, `char` | `b = (b.toInt() + e).toByte()` (`c.code` and `.toChar()` for a `char`) |
| `new int[n]`, `a.length`, `a[i] = v` | `IntArray(n)`, `a.size`, `a[i] = v` |

**What `kotlinc` does that the generator works around** (`docs/notes/generator-m3.md`): a variable written by an inline lambda inside an inline lambda is boxed (`run { a = (run { a = 1; a } + 2); a }`), so `m3` makes no value assignment inside the value of another (`ProgramGenerator.noNestedAssigns`); the `arraylength` of an `Array<IntArray>` has a `checkcast`, so no recipe takes `m.length` of an `int[][]`.

### 9.6 The seed set and the tests

Before M4-T5a, the differential's seed set (`DiffUnits.SEED_SET_FEATURES`) was `m3`: 50 programs of seed 1 under `javac`, `ecj` and `kotlinc`; the units have the shapes of their array methods (the written parameters, from the manifest), so the post-state of every written array is compared (`docs/value-format.md` section 6). Tests: `M3GeneratorTest` (determinism, the prefix, no zero bin for seven seeds at 50 programs, the bins against the coverage file, the count of every method against `javac` for four seeds, the constructs in the source, no cast folded, no constant rule, every method of 30 programs on 40 inputs each, the twin has the shape; deep: 200 seeds against `javac`), `KotlinWriterTest` (each new form on a tree made by hand), `GeneratedArraysTest` in `frontend/cli` (the checker accepts every method: javac and ecj fast, kotlinc deep), `GeneratedKotlinTest` (deep: the Kotlin class computes what the Java class does on arrays in and out, 8 seeds of 50 programs).

### 9.7 How large a method may be (M3-T8b, decision "M3-T8b")

`kotlinc` optimizes a method only while `n² · (maxLocals + maxStack) < 50 · 2²⁰` (`n`: its instructions; `OptimizationMethodVisitor.canBeOptimizedUsingSourceInterpreter`). Over the limit it keeps what its code generator wrote, and every `when`, `if` or loop in statement position yields a `Unit` that nothing pops away: `getstatic kotlin/Unit.INSTANCE` and a `pop` at the join, which the lifter refuses (`UNSUPPORTED_INSN:getstatic`). There is no form of statement that avoids it (an arm that ends in a declaration, an assignment, a `break` or the `while (false)` of a switch all push one), so the generator keeps the method under the limit: `MethodSize` estimates the weight of the tree (javac's instruction count of the tree as `kotlinc` sees it, with the groups of a fall-through written again as `KotlinWriter` writes them, times 1.4; twice the parameters' slots and the most slots live at once, and ten; a stack of 16), and `M2Programs` makes a method again, with the draws that follow, while the estimate is over the limit. The estimate is above what `kotlinc` does for every one of 3,669 methods measured that weighs 10% of the limit or more (by 1.9 to 5 times); the heaviest method of the 360 programs measured after the fix weighs 39% of it.

- **`m3` and its `m4` extension.** `m1` and `m2` are not bounded, so their programs are what they were (the reviewer's set `review/M3-T4a` reads seed 7 of `m2`, and one of its 30 programs is over). A program of `m2` under `kotlinc` at scale can hold such a method (seed 12: 16 programs of 600 are over the estimate).
- **Which programs change:** those with a method over the estimate, about 4 in 100 (141 of the first 600 programs of each of seeds 12 to 17), in the Java and the Kotlin file alike. The others are byte for byte what `m3` wrote before. The seed set (seed 1, 50 programs): `G0001` and `G0043` change.
- **Tests:** `MethodSizeTest` (the bound on a small and a huge method, the weight, the fall-through written again, no method of the first 600 programs of seed 12 over, `m2` not bounded); `GeneratedArraysTest.everyMethodOfTheScanIsAccepted` (deep, `ACHATES_SCAN_SEEDS`, `ACHATES_SCAN_COUNT`, `ACHATES_SCAN_COMPILERS`: generate, build, lift and check, no differential).

## 10. The feature set `m4` (M4-T5a)

`m4` preserves the bounded `m3` tree and adds one object class, `G<nnnn>Obj`, in the same source file as each `G<nnnn>`. The Java and Kotlin writers use the same object recipe and seeded constants. Every four successive programs have one non-final leaf (Kotlin `open class` with `open` methods), one final immutable value class, and two final mutable classes. Nothing extends these classes. The leaf share is at most one quarter rounded up; it adds no methods relative to a final mutable class.

Each object has two scalar fields (`int`, `long`), a no-argument constructor and an instance read method. The value recipe declares both fields final (`@JvmField val` in Kotlin); mutable recipes also update the int field. Static `make` returns a fresh object and static `use` calls `make` and instance methods. Mutable recipes add calls in both directions between instance and static methods: `bump` calls a static function with `byte`, `short`, `char` and `boolean` arguments and a `byte` result; `touch` writes an array in place and calls static `relay`, which returns `void`; instance `copy` calls static `fresh`, returning a fresh int array of length 1 to 8. `use` narrows its int before passing narrow arguments. No borrowed reference is returned or stored. An empty array passed to `touch` or `relay` throws the ordinary bounds exception.

The histogram keeps `m3`'s opcode/descriptor/construct counts for the base tree and adds twelve semantic feature bins for the object recipes: `object:final`, `object:leaf`, `object:value`, `object:fields`, `object:constructor`, `object:instance-method`, `call:instance`, `call:static`, `call:array`, `call:narrow`, `call:void`, `call:object`. These bins count declarations or call sites, rather than extra bytecode instructions; they have no zeros at 50 programs. The manifest lists the additional methods with their real JVM descriptors, constructors included.

Every base method is checked by `MethodSize`; oversized flow methods already regenerate through `m3`'s bound. Each straight-line object method passes the same `MethodSize` calculation with a conservative envelope of 100 instructions, five parameter slots and ten live slots. `GeneratedObjectsTest` compares that envelope against bytecode (including labels, lines and frames) under all three compilers: at most 100 nodes, 20 locals and 16 stack slots. No bound or input count changes.

The generated differential uses `m6` (section 14), which keeps all of `m4`'s object constructors and instance methods, in the same per-program chunks as before. It compares complete written receiver/array post-states and object/array returns using the existing manifest shapes. The outer Java class's incidental implicit constructor has no Kotlin counterpart and is excluded, as before. `achates gen` still defaults to `m2`; its existing bytes and unbounded methods stay the same. The memo key already includes the feature set and all generator code, and extraction/build/differential keys retain the complete classpath and package inputs.

Tests: `M4GeneratorTest` checks determinism, count prefixes, language twins, all feature bins for the existing seven seed cases, the bounded leaf share and the existing seed-12/600-program size regression. `GeneratedObjectsTest` scans four programs (one complete recipe rotation) under javac, ECJ and kotlinc and requires every selected method to be accepted. The acceptance differential runs seed 1 at 50 programs under all three compilers. Scale remains the person's M4-genrun2 step.

## 11. Near misses (M4-T5b)

`achates gen --near-miss --features m4` extends each valid m4 program with one small ownership probe. It writes the valid counterpart under `valid/src/gen/` and the single-rule mutation under `src/gen/`. Compile those trees separately. The same seed and index select the same recipe and constants, independently of count and language. Eleven successive programs cover all recipes for any seed; seeds rotate the recipe order. The recipe checks the same conservative `MethodSize` envelope as the m4 object recipes for its added methods.

The manifest adds a `near_misses` array with `index`, the target method's JVM `id`, `rule`, and intended `code`. Its file list includes both source trees, so replacing a run also removes obsolete counterparts. The ordinary method list and feature histograms describe the valid m4 base; probe expectations are separate and do not count as supported feature coverage.

| Rule (docs/ownership.md sections 3, 6 and 7) | Single change | Intended code |
|---|---|---|
| params-borrowed | Store a borrowed row instead of a fresh row | `ALIAS_STORE` |
| params-borrowed | Return the borrowed array instead of a fresh array | `ALIAS_RETURN` |
| fresh-allocations | Store the already moved fresh row a second time | `ALIAS_STORE` |
| merge-paths | Choose a different parameter path on one branch, then read the joined local | `AMBIGUOUS_PATH` |
| null-elements | Return null instead of a fresh array | `NULL_ELEMENTS` |
| field-nonnull | Store null instead of a fresh array in an owned object's field | `NULLABLE_FIELD` |
| call-sites | Pass the same array twice to a callee that writes through one argument and reads through the other | `ALIAS_ARGS` |
| type-classes:leaf | Add an otherwise unused subclass of the probe parameter's leaf class | `UNSUPPORTED_TYPE` |
| identity | Compare two arrays instead of comparing one with null | `IDENTITY` |
| statics | Add one static scalar write | `MUTABLE_STATIC` |
| monitors | Add a synchronized method modifier (`@Synchronized` in Kotlin) | `MONITOR` |

**The two null recipes in Kotlin (M6-T1c).** Once the lifter sets the nullable flags (`docs/ir-spec.md` 6a, KN1 to KN5), a Kotlin `IntArray?` return or field is flagged, and `docs/ownership.md` 5.0 admits a null there; `fun probe(): IntArray? = null` and a null store into an `IntArray?` field are no longer violations. Kotlin source has no other way to write a null into a slot whose type is not marked nullable, except where the text gives no flag: KN2's placement paragraph says "a type parameter bounded by a nullable type, gets no nullable flag", and KN3 says a false flag where null can arrive "refuses the document's null writer". So the Kotlin forms use `T : IntArray?`, which erases to `[I`, the descriptor of the Java form: `fun <T : IntArray?> probe(): T = null as T` (`aconst_null; areturn`, an unflagged return) against `IntArray(K) as T`, and `fun probe(b: OWNERBox<IntArray?>) { b.r = null }` (`aconst_null; putfield r:[I` on a field `r: T` of `class OWNERBox<T : IntArray?>`, an unflagged field) against `b.r = IntArray(K)`. The Java forms, the descriptors, the ids and the manifest are unchanged. If a later text flags a nullable-bounded type parameter, these two Kotlin forms accept and the near-miss step reports them as the mismatches of this paragraph: that is a text change to follow, not a comparison to loosen.

These are one-rule mutations, rather than a claim to generate every refusal: a synchronized block also has `EXCEPTION_HANDLER`, and a static array write also has `UNSUPPORTED_INSN:getstatic` (ownership section 7). They cannot meet this suite's one-code condition. Nullability, reborrowing and summaries are exercised by the listed rules; the handwritten fixtures retain broader rule coverage.

`achates near-miss --seed 1 --count 11 --out build/near-miss-quick` generates both languages, compiles each tree under javac, ECJ and kotlinc, lifts with closure and checks ownership. All valid counterparts and unchanged selected methods must be accepted. Each mutated target must be rejected with a nonempty reason list whose code set is exactly its intended singleton. The leaf subclass's constructor is not an entry: adding its class record alone must make the probe's leaf type open. No Lean generation, build or execution occurs.

Compiler outputs use the existing source compiler cache. Passing check results are memoized under the complete classpath content, compiler, entries, expected codes, extraction/checker/JDK identity, comparison code and mode. A changed class file, intended verdict or checker cannot reuse a passing comparison. The gate uses seed 1 and eleven programs; deep uses fifty programs with the UTC epoch-seconds seed printed in the result. Near-miss generation does not run a differential or invoke an LLM.

## 12. The feature set `m5` (M5-T4)

`m5` preserves the bounded `m4` tree and object recipes, then adds eleven methods per program. The language twins use the same element type, scalar width, rotation distance and seeded table contents. Earlier feature sets keep their bytes. `--near-miss` still requires `m4`.

Each program has two static final tables (`@JvmField val` in Kotlin): a three-element primitive array and a three-row array with independently allocated rows of lengths one, zero and two. The leaves rotate through `int`, `long`, `byte`, `short`, `char` and `boolean`. The initializer uses constant pushes, allocations and stores, with no calls, and allocates nine elements, below L38.3's 1024-element bound. `tableSum` and `gridSum` read the tables in loops and return a `long`; neither writes, passes or returns a constant array. Narrow values are written at their own widths; characters contribute their unsigned code and booleans contribute zero or one.

The JDK recipes use exactly the 29 descriptors admitted by E3 (`plan/M5-tasks.md`, Task 2; `docs/ir-spec.md`, L39):

- `jdkMath` calls `Math.abs`, `min` and `max`, including a separate `abs(MIN)` call. Scalar widths alternate between int and long.
- `jdkBits` calls `Integer` or `Long`'s leading zeros, trailing zeros and bit count, including leading zeros of literal zero.
- `jdkRotate` combines a variable-distance left rotation with a right rotation by a scheduled distance: 0, 31, 32, 63 or 64. Every distance occurs for both widths in ten successive programs.
- `jdkCopy` fills a primitive array with a typed parameter, then returns `Arrays.copyOf(a, n)`. Its source header selects the exact descriptor and carries `bound: #2 in -3..40` (fixture-format section 9.2); the generated differential resolves that header against each compiler's class and passes the range to the existing input generator and memo key. Inputs retain growing, shrinking, equal, empty and negative lengths without allocating beyond `no_oom`. `jdkCopyNegative` fixes the length at -1. The six whole-array fill and copy descriptors occur; no range-fill descriptor is generated. The other admitted E3 rows have no exposed allocation-size parameter: fills reuse their arrays, arraycopy lengths are fixed, and scalar math/bit/rotation calls allocate no arrays. Table and empty-fill allocations have constant sizes; inherited array/object recipes mask sizes or use the already bounded input array length.
- `jdkFillEmpty` fills a newly allocated zero-length primitive array and returns it.
- `jdkMoveUp` and `jdkMoveDown` copy three elements within the same primitive array in opposite overlap directions. `jdkMoveBad` fixes the source index at -1. Array lengths in differential inputs produce both normal returns and range exceptions for the overlap methods.

The histogram extends `m4` with `constant:[T` and `constant:[[T` bins, a `constant:loop` count, one `jdk:<owner>#<name><descriptor>` bin per admitted descriptor, and bins for the named edge recipes. JDK counts are call sites, not executions; the table bins count field/read recipes. Rotation bins identify the literal right-rotation distance. A 50-program run has no zero feature or Kotlin bin for any seed, including either extreme `long`. The manifest includes every added method's exact descriptor.

The added methods and initializer use the conservative `MethodSize.Parts(160, 6, 12)` envelope. `M5CompiledTest` compiles ten programs with javac, ECJ and kotlinc, compares the declared JDK counts and method descriptors with bytecode, checks the envelope and call-free initializer, and checks actual table sums, overlap effects, empty fills, negative copies, `abs(MIN)`, zero bit inputs and rotation distances. Generation retains its existing content key over all generator code and options.

The differential used `m5` from the M5-T1d and M5-T2c activations until M6-T6-act moved it to `m6` (section 14): 50 programs of seed 1 in chunks of 10 under javac, ECJ and kotlinc, including every constant-table and JDK entry and the inherited object constructors and instance methods. `GeneratedObjectsTest` still requires every declared m4/m5 entry to lift and pass ownership checking under all three compilers. The count, seed, chunking, compilers and budgets stay as they are.

## 13. Replaying one method and reducing a failure

`achates diff --method 'gen.G0042#m0(II)I' --generated 50 --gen-seed 1 --no-fixtures --profile smoke`
selects G0042 before generation and compilation. It writes only that program's Java and Kotlin sources (including its object companion) under `build/gen/s1-n50/only-G0042/`, compiles them under the ordinary three compilers, and compares the selected method. `--generated` remains the size of the original seed set: an index outside it is not generated. An `Obj` method selects its owning program. `--method all` retains the complete seed set and normal chunking. Selected generation has a separate content key including the index, options and generator code; each differential result keeps the existing classpath, model, runtime, input recipe and tool identities.

To shrink a generated source with a failing differential row:

```sh
achates reduce build/gen/s1-n50/only-G0042/src/gen/G0042.java \
  --method 'gen.G0042#m0(II)I' --compiler javac --profile smoke --out build/reduced
# The output carries the method, compiler, profile, input seed and timeout for replay:
achates reduce build/reduced --out build/reduced-again
```

The source must exactly match the generator tree reconstructed from its ancestor `gen-manifest.json`. Original sources require `--method` and `--compiler` (`javac`, `ecj` or `kotlinc`); Java sources take either Java compiler, Kotlin sources take kotlinc. Use the failing run's `--profile`, differential `--seed` and `--timeout-ms` when they differ from smoke, 1 and 10000 ms. The generator's own seed is read from its manifest. Near misses and manually edited sources are refused. Output directories must be new or empty.

Reduction tries deletions of methods and statement blocks, then subexpressions of the same type, then smaller constants, reaching a fixed point in each pass. Each candidate must have fewer UTF-8 source bytes. It is compiled in a fresh class directory and only the selected entry and its closure are lifted. The object, table and M6 surface recipes remain part of the program; their scalar constants also participate in the constants pass. Their source-template bodies have no expression tree and are retained. A candidate is kept only if the same compiler produces a failing row of the original kind: the row verdict and both outcome kinds (`ok`, `throw`, `timeout`, `div`, `fail`, or unreadable). Values and inputs can change. A build error, refused entry or missing model cannot replace a failing row. Existing differential memoization applies to every candidate. Machine failures abort the run.

The output contains the smaller `.java` or `.kt` program, a typed `program.achates` tree, `reduction.json` with settings and both byte counts, the original and retained differential results (`original-row.tsv`, `failing-row.tsv`), and `witness.json` with one matching row's exact input and outcomes, compiler and method. The TSV artifacts use the differential's existing format; split them on LF alone, since fields can hold raw carriage returns. The binary tree reader accepts a fixed catalog of generator record and enum types, without Java object deserialization or class loading by artifact-supplied names. Triage reviews the result and pins the program and witness; reduction does not write regression fixtures. It finds a local reduction, with no claim of global minimality or of shrinking the input values themselves.

## 14. The feature set `m6` (M6-T6)

`m6` preserves the complete bounded `m5` program and adds source recipes for the M6 Kotlin/JVM surface. Each Kotlin program contains nullable array parameters and a nullable return, Elvis, `!!`, safe-call and `let` expressions; `UInt` and `ULong` arithmetic, division, remainder, comparison and conversions; a data class with a default constructor argument, `copy`, `componentN` and the input hook `gen(int)` (docs/fixture-format.md 9.1; the class has no constructor without parameters, so the harness builds its objects with the hook, `x = seed - 3`, `y = 5 * seed`, and the manifest lists no entry for it); a default function argument with an emitted overload; companion `const val` and `val` constants; and a sealed hierarchy inspected by `if (x is P)` and by a subjectless `when`. The nullable-return recipe returns null or `Arrays.copyOf` of its non-null parameter, so its non-null result is fresh and no parameter path escapes. Each hierarchy method takes an `Int`, constructs its node in a local, and then tests the local, so the recipe uses KS7's local form rather than a node at a parameter boundary. The node joins three allocations, so its local has three paths (ownership 4, "Join"): the recipe makes no call on it or on a narrowed copy of it, since a call on a binding with two or more paths is `AMBIGUOUS_PATH` at every activation. A test is no use, so each arm returns a value of `k` that its variant fixes, and a narrowed copy is left unused. `sealedIf` returns `k` for a `Point`, `-k` for a `Pair` and 0 for an `Empty`; `sealedWhen` returns `k` on its guarded `Point` arm (`k >= 0`) and `-k` on its second `Point` arm, `k + k` for a `Pair`, 0 for an `Empty` and `-1` on its `else` arm. A local that holds one allocation could not carry a live test: kotlinc folds a test it can prove, so its class file has no `instanceof` for that local. The hierarchy would then be inspected by no test in kotlinc's output, which loses KS5's `instanceof` forms and `M6GeneratorTest`'s count of them. The cast that kotlinc leaves is L36's "P is C" (the entry keeps the class the analysis gave it), not a narrowing. Every narrowing follows a test of the same variant, in the Kotlin program (`val p: P = x`) and in the Java twin (the pattern binding). The subjectless `when` has a guarded first type test so current kotlinc emits the KS5 `INSTANCEOF` form rather than a type-switch bootstrap.

The Java twin expresses the same raw JVM operations where Java has a corresponding form. It uses nullable parameters and conditionals, the unsigned `Integer` and `Long` helpers, overloads for defaults, a record with `copy` and `componentN` methods, static final constants, and a sealed abstract class with final variants whose methods use pattern `instanceof`. Java has no nullable-result flag under KN1, so it has no `nullableReturn`: returning null would be `NULL_ELEMENTS` and returning the parameter would be `ALIAS_RETURN`. The manifest omits that method from a Java-only run and marks it `"lang": "kotlin"` in a Kotlin or `both` run. The unsigned Kotlin functions have stable `@JvmName` names so the manifest describes the same JVM descriptors in both languages.

Every added construct has a `kotlin:*` bin in `histogram-kotlin.json` only. Its value is the number of uses in the written Kotlin source: for example, each program has two Elvis expressions, two safe calls and four nullable parameters. The Java-form `histogram.json` has no Kotlin bin. A 50-program seed has a positive count in every inherited and M6 bin, and `--strict --lang both` enforces that property. `M6GeneratorTest` checks every declared M6 count against the written Kotlin, compiles a program under javac, ECJ and kotlinc, inspects the emitted data/default/companion/sealed/`INSTANCEOF` shapes, and pins the complete output of `m1` through `m5` for seeds 1 and -7 by content hash (R11).

M6-T6 left the differential's fixed seed selection at `m5`. M6-T6-act moved it to `m6`, after the last activation it uses had landed: M6-T1c, M6-T2c, M6-T2f, M6-T3b and M6-T4c. `DiffUnits.SEED_SET_FEATURES` is `Generator.FEATURES_M6` and `SeedSetTest` pins it. The seed (1), the count (50), the chunk (10), the three compilers and the budgets are as they were. The generator changed in `m6` alone, by the data class's input hook above, which the first differential run of the seed set showed to be missing (without it the five entries of the data class, `dataCopy`, `dataComponents` and `Data#component1`, `component2` and `copy`, end in `error` under every compiler, `NoSuchMethodException: gen.G0000Data.<init>()`); R11 holds, and `M6GeneratorTest` still pins the output of `m1` through `m5` for seeds 1 and -7.

**The entries.** Each compiler's entries are those of `gen-manifest.json` that it reads (`GeneratedEntries`, in the manifest's order): `javac` and `ecj` the entries that have no `lang` and those marked `java`, `kotlinc` those that have none and those marked `kotlin`. So `nullableReturn` is an entry for `kotlinc` alone, and a method that a compiler adds and the manifest does not list (`defaultValue$default`, `copy$default`, the data class's object methods) is no entry. A program's entries belong to all its classes: the file class, `Obj`, the data class and the hierarchy's three variants. A manifest that lists an id twice, outside the seed set's programs or with another language, and a program that it does not list, stop the run. The unit list, the dump of the extraction goldens (`GeneratedDump`) and the replay of one method (section 13) select alike. A replay with no manifest (`DiffUnits.generatedChunks` over a class path) still reads the class files, for programs of `m5` and before.

**The header.** Each source's header carries the length bound of `jdkCopy` (section 12) and states the milestone of its feature set, `// milestone: M6` for `m6`. The bounds are read from every part of the header (`DiffUnits.generatedRanges` passes no milestone limit): a limit of 5, as `m5` allowed, skipped the part and gave `jdkCopy` lengths up to `2147483647`, which end in `out-of-memory` on the JVM side and a model that cannot answer.

**The closure.** The manifest lists the comparison's entries and not their callees: Java's `Data(int)` constructor and its accessors `x()` and `y()`, and Kotlin's `$default` functions, marker constructor and `getX()`. Without them `makeData`, `dataCopy`, `defaultValue(I)I` and `useDefault` lift as `UNKNOWN_EXTERNAL`, 200 of the 2,907 entries of seed 1 under `kotlinc`. The seed set therefore lifts the entries with their closure, as a fixture does (docs/testing.md section 3; `GoldenIr.generated`'s `closure`, a memo key of its own): the callees are in the document and in the Lean package, and the unit judges the entries alone. A marker method that the checker refuses as an entry is a callee reached through the mark (KD3), and the document's manifest lists it REJECTED. In seed 1's 50 programs every entry is ACCEPTED: 2,857 under `javac`, 2,857 under `ecj` and 2,907 under `kotlinc`; the closure adds 150, 150 and 200 methods, of which `kotlinc`'s 150 marker methods are REJECTED.

**The class check.** `GoldenIr.GeneratedClassPaths` takes the names `Obj`, `Data`, `Constants`, `Shape`, `Point`, `Pair` and `Empty` after a program's number (`GeneratedEntries.CLASS_SUFFIXES`, one list for the check and for an id) and their nested classes; any other name still stops the run.

Tests: `GeneratedEntriesTest` (the entries by language, against a run written in that language, the refusals), `GeneratedEntriesCompiledTest` (four programs under the three compilers: every entry is in the class files, lifted and ACCEPTED, and a refused method of the run is a marker method), `GeneratedSelectionTest`, `GeneratedDumpTest` and `SeedSetTest`. The differential of the generated set runs in the gate, on lane T.
