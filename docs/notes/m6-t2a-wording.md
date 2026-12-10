# M6-T2a-wording: the reach's roots, measured

The evidence for decision "M6-T2a-wording" (architect, 2026-10-20, branch `M6-T2a`). `probe.sh` in `m6-t2a-wording/` reproduces
`probe.out` from the repository root after the install. It runs in seconds and writes only under `build/m6-t2a-wording`.

## 1. The pinned jar and the listing

- The jar the install holds is `kotlin-stdlib-2.4.20.jar`, SHA-256 `2226de46…5f`: the `kotlin-sha256` line of M6-T2d's listing.
- M6-T2d's listing at its head `7069ebb6` (`git show 7069ebb6:docs/jdk-model-closure.txt`) has 20 `reach root` lines and one
  `reach counts` line. The roots are the seven K rows, L29's four signatures and nine constructors. The line reads:
  `reach counts roots=20 methods=104 classes=24 initialized=23 image-targets=32 image-overrides=26 constants=17 invokedynamic=0 reflective-loaders=0`.
  Since M6-T2d's round-1 F3, `invokedynamic=` also counts an `ldc` of a dynamic constant.

## 2. KS4's sentence on the jar (`Throwables.java`)

The probe reads every root class entry of the jar in a `URLClassLoader` (parent: the platform loader), without initializing it, and
lists each throwable class with its declared constructors of L35's two descriptors (`()V`, `(Ljava/lang/String;)V`).

- **15 throwable classes, 16 such constructors**, with no load failure.
- **The five that 2.6.1's sentence models** (M6-T4a's r3 note, section 3; `main`'s 2.6.1) declare nine. Each of
  `NoWhenBranchMatchedException`, `KotlinNothingValueException`, `UninitializedPropertyAccessException` and
  `KotlinNullPointerException` has both. `kotlin.io.ReadAfterEOFException` has `(String)V` alone. These are the listing's nine roots.
- **The other ten** declare seven: `NotImplementedError`, `TypeCastException` and `KotlinReflectionNotSupportedError` two each, and
  `kotlin.time.InstantFormatException` one, `(String)V`. The five I/O classes and `IllegalFileNameException` declare none.
- This is the fallback's size (decision item 2): every throwable class's constructors of the two descriptors, seven more roots.

## 3. What the roots do with a reference their caller passes (N9)

`javap -c` of the twenty roots (the K rows take primitives only):

- **L29's four signatures** (`checkNotNull(Object)`, `checkNotNull(Object, String)`, `checkNotNullParameter(Object, String)`,
  `checkNotNullExpressionValue(Object, String)`) each begin `aload_0; ifnonnull`. The `Object` argument has no other use.
- Their `String` argument goes to `throwJavaNpe(String)`, `throwParameterIsNullNPE(String)` or `StringBuilder.append(String)`.
  `String` is a final class of the image.
- **KS4's nine constructors** each run `aload_0`, then `aload_1` for the `String`, then `invokespecial` of the superclass's
  constructor of the same descriptor (`RuntimeException`'s, or `NullPointerException`'s for `KotlinNullPointerException`), then `return`.

So at the pin, the only arguments whose class the program can choose are L29's four `Object` arguments, and each is only tested
for `null`. That is N9's rule (decision item 4); it holds at the pin and moves no byte there.
