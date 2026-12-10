# What `javac` does with the generator's source (M1-T8)

Found by compiling generated programs and reading the class files with ASM (`GeneratorTest`), on the JDK in `versions.toml`.

- **Constant folding.** `javac` folds every constant expression, including a cast of a literal: `(int) (-110L)` is `bipush -110`, not `ldc2_w; l2i`. `x + 5` with `x` a `long` loads `5L` with `ldc2_w` (the `int` literal is converted at compile time); there is no `i2l` unless the operand is a variable. So the generator never writes an operator or cast whose operands are all literals.
- **`iinc`.** Only for compound assignment `x += c` / `x -= c` on an `int` local (and `x++`), with the constant in `short` range. `x = x + 1` is `iload; iconst_1; iadd; istore`.
- **`dup`/`dup2`.** An assignment used as a value: value, `dup` (`dup2` for `long`), store. As a statement (`a = b = e;`) only the inner one duplicates.
- **Shift by a `long`.** `x << y` with `y` a `long` loads `y` and emits `l2i` before `ishl`/`lshl`. A `long` count literal would be folded, so the generator writes `long` counts only as non-constant expressions.
- **Booleans.** `a & b`, `a | b`, `a ^ b` on `boolean` are `iand`, `ior`, `ixor` without a branch; `!a`, comparisons and `?:` branch, so the generator does not use them (D10: a `Z` parameter enters the body through `Java.ofBool`).
- **`x / 0`** with an `int` or `long` variable on the left compiles to `idiv`/`ldiv` (a `divzero` lint warning only with `-Xlint:divzero`) and always throws.
- **A negative literal** `(-5)` is `bipush -5`; `(-2147483648)` and `(-9223372036854775808L)` are accepted as literals inside the parentheses.
- Every class also has the default constructor (`aload_0; invokespecial Object.<init>; return`); the test skips `<init>` when it counts.
