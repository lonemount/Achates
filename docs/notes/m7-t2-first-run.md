# M7-T2: the first run of `achates eval-corpus`

Builder, 2026-10-24, lane T (cores 0,2,4,6; 4 CPUs, load 1.3 before the runs). Branch `M7-T2` from `6dde5aeae` (`Merge M7-T1`). The command, its tests and the format are `docs/scan.md` section 8.

## The acceptance run

The smallest library of `realworld/libs.toml` is `commons-numbers-fraction` (8 classes, 140 methods with code; the next is `commons-numbers-core`, 186). Its dependency is `commons-numbers-core`.

```
scripts/fetch-corpus-jars.sh commons-numbers-fraction     # both jars into realworld/jars/ (not committed); the script checks each SHA-256 against libs.toml
bin/achates eval-corpus --libs realworld/libs.toml --profile quick --report build/m7-t2-quick.md --only commons-numbers-fraction
```

Exit 0, in the foreground. Cold (an empty memo, `--cache build/m7-t2-cold-cache`): wall 1.3 s, user 2.7 s, system 0.2 s (the Lean runtime was already built; the unit's package took 280 ms); the same command again: wall 0.5 s, every result read from the memo, no package built. Counts: 140 methods, 1 accepted, 139 rejected, 19 near-misses, 0 scan failures; the one accepted method passes the quick differential (1 row; the monitor reports nothing). The scan reports (`docs/runs/M7-scan/commons-numbers-fraction.md|.json`, `intrinsics-commons-numbers-fraction.txt`) are written by this command and are not committed here: M7-T3 commits the files of the operator's two runs.

The accepted share of this library is 0.7 %: 120 of its 140 methods call something the model does not have (`UNKNOWN_EXTERNAL`: `BigInteger`, `StringBuilder`, `Math.*Exact`, and its own `Fraction`/`BigFraction` constructors, which are refused in turn), 100 have a type outside the subset (`UNSUPPORTED_TYPE`), 29 use `double` (`FLOAT`). The library is a poor first target for the differential and a good one for the dependency path: the report holds the 140 methods of `commons-numbers-fraction` only, though `commons-numbers-core` is on the class path (the callee `ArithmeticUtils.gcd(II)I` is analysed there, and refused as `UNKNOWN_EXTERNAL` in its callers).

## What else was run, to see the command on real code

All seven libraries scanned with `--no-diff` in 13.6 s wall (no scan failure in any), and the other six through the quick differential, with these results (quick profile, default seed, a cold memo for each; the packages are small, 1 to 9 units per library):

| Library | Methods | Accepted | Pass | Mismatch | Violation | Timeout | Failure |
|---|---:|---:|---:|---:|---:|---:|---:|
| commons-numbers-core | 186 | 9 | 9 | 0 | 0 | 0 | 0 |
| commons-codec | 1,409 | 121 | 105 | 2 | 0 | 0 | 14 |
| commons-lang3 | 5,046 | 215 | 196 | 1 | 0 | 0 | 18 |
| joda-time | 4,128 | 32 | 26 | 0 | 0 | 0 | 6 |
| lets-plot-commons | 3,438 | 186 | 121 | 0 | 0 | 0 | 65 |
| lets-plot-datamodel | 1,397 | 53 | 49 | 0 | 0 | 0 | 4 |

Wall: 25 s for core and codec together, 27 s for lang3 and joda-time, 9 s for the two lets-plot libraries. These are not the quick run (M7-T3's inputs): a classified record of what they show is M7-T3's, and none of it is classified here. What the builder saw, to help that session:

- **106 of the 107 failures are one cause: the harness cannot build an object input** for a class that has neither a static `gen(int)` hook nor a no-argument constructor (`achates.jvmrun.ObjectInputs.object`: `getDeclaredConstructor()` → `NoSuchMethodException`, reported as `JvmRunException: object input <class>: ...`). They are instance methods of such a class, or methods with a parameter of one (`Rectangle`, `Vector`, `Blake3$ChunkState`, `Crc16`, `BitField` ...): a real library's classes have constructors with parameters. No lift, check, emit or Lean stop is among them. The cure is in `frontend/jvmrun` (an allocation without a constructor, then the fields the class table lists, which the builder sets by reflection already), and it moves the diff memo's tool hash: a full smoke recompute, and the pins in the memory note `gate-tests-pin-api-and-reflection`. Recorded under `STATUS.md`, "Findings". The 107th is a Kotlin lambda class whose constructor fails class initialization (`GeometryKt$splitRings$1#<init>()V`: `ExceptionInInitializerError`).
- **All 3 mismatches are the same shape:** a parameter that is an array size reaches `new T[n]`, the input `Integer.MAX_VALUE` or `2147483646`, and the JVM answers `fail: out-of-memory` where the model answers `crash` or times out (`Blake3.unpackInts`, its accessor `access$000`, and a lambda `StrBuilder.lambda$ensureCapacity$0`). A fixture says `bound(len(...))` in its header for this; a library method has no header. No violation was found.

## The report of the acceptance run

(The report as written, with its headings one level down.)

## achates eval-corpus

Libraries: `realworld/libs.toml`. Profile `quick`, seed 20260930, per-call timeout 2000 ms. The format is `docs/scan.md` section 8. Everything but the times is a function of the class files, the code and the memo; the times are in the last section.

### Summary

| Library | Methods | Accepted | Rejected | Rate | Near-misses | Scan failures | Differential: pass | mismatch | violation | timeout | failure |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| commons-numbers-fraction | 140 | 1 | 139 | 0.7% | 19 | 0 | 1 | 0 | 0 | 0 | 0 |

### commons-numbers-fraction

`realworld/jars/commons-numbers-fraction-1.3.jar` (SHA-256 `4be42795295b617a9ef74690e9ebff72ecdd03329e503496b4752f0179eba7c0`), java, 8 classes. Class path: `realworld/jars/commons-numbers-fraction-1.3.jar` `realworld/jars/commons-numbers-core-1.3.jar`. Scan report: `docs/runs/M7-scan/commons-numbers-fraction.md`.

**Scan.** 140 methods: 1 accepted (0.7%), 139 rejected, 19 near-misses, 0 failures.

#### Packages

| Package | Methods | Accepted | Rejected | Rate | Near-misses | pass | mismatch | violation | timeout | failure |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `org.apache.commons.numbers.fraction` | 140 | 1 | 139 | 0.7% | 19 | 1 | 0 | 0 | 0 | 0 |

#### Reason codes

Methods with the code, and reasons. `UNSUPPORTED_INSN` and `UNKNOWN_EXTERNAL` keep their details (the most frequent 100 here; the JSON and the scan report hold all of them).

| Code | Methods | Reasons |
|---|---:|---:|
| `UNKNOWN_EXTERNAL` | 120 | 441 |
| `UNSUPPORTED_TYPE` | 100 | 211 |
| `FLOAT` | 29 | 292 |
| `UNSUPPORTED_INSN` | 22 | 61 |
| `NULL_ELEMENTS` | 3 | 7 |
| `UNRESOLVED_DISPATCH` | 3 | 4 |

`UNKNOWN_EXTERNAL` by detail:

| Detail | Methods | Reasons |
|---|---:|---:|
| `java.math.BigInteger#valueOf(J)Ljava/math/BigInteger;` | 14 | 19 |
| `org.apache.commons.numbers.fraction.BigFraction#<init>(Ljava/math/BigInteger;Ljava/math/BigInteger;)V` | 14 | 17 |
| `org.apache.commons.numbers.fraction.BigFraction#isZero()Z` | 13 | 17 |
| `java.math.BigInteger#signum()I` | 13 | 16 |
| `java.math.BigInteger#multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;` | 11 | 19 |
| `org.apache.commons.numbers.fraction.FractionException#<init>(Ljava/lang/String;)V` | 9 | 10 |
| `org.apache.commons.numbers.fraction.Fraction#<init>(II)V` | 8 | 11 |
| `java.lang.StringBuilder#<init>()V` | 8 | 10 |
| `java.lang.StringBuilder#append(Ljava/lang/String;)Ljava/lang/StringBuilder;` | 8 | 10 |
| `java.lang.StringBuilder#toString()Ljava/lang/String;` | 8 | 10 |
| `java.math.BigInteger#equals(Ljava/lang/Object;)Z` | 6 | 9 |
| `java.lang.Math#abs(D)D` | 5 | 7 |
| `org.apache.commons.numbers.core.ArithmeticUtils#gcd(II)I` | 5 | 6 |
| `org.apache.commons.numbers.fraction.BigFraction#<init>(Ljava/math/BigInteger;)V` | 5 | 6 |
| `java.lang.Number#<init>()V` | 5 | 5 |
| `java.lang.Math#multiplyExact(II)I` | 4 | 5 |
| `java.math.BigInteger#divide(Ljava/math/BigInteger;)Ljava/math/BigInteger;` | 4 | 5 |
| `java.math.BigInteger#longValue()J` | 4 | 5 |
| `org.apache.commons.numbers.fraction.Fraction#<init>(I)V` | 4 | 5 |
| `java.lang.Double#isFinite(D)Z` | 4 | 4 |
| `java.lang.StringBuilder#append(D)Ljava/lang/StringBuilder;` | 4 | 4 |
| `org.apache.commons.numbers.fraction.Fraction#of(II)Lorg/apache/commons/numbers/fraction/Fraction;` | 4 | 4 |
| `java.math.BigInteger#abs()Ljava/math/BigInteger;` | 3 | 10 |
| `java.lang.Integer#signum(I)I` | 3 | 8 |
| `org.apache.commons.numbers.fraction.FractionException#<init>(Ljava/lang/String;[Ljava/lang/Object;)V` | 3 | 7 |
| `java.lang.StringBuilder#append(I)Ljava/lang/StringBuilder;` | 3 | 6 |
| `java.math.BigDecimal#<init>(Ljava/math/BigInteger;)V` | 3 | 6 |
| `java.lang.Integer#valueOf(I)Ljava/lang/Integer;` | 3 | 5 |
| `org.apache.commons.numbers.fraction.BigFraction#signum()I` | 3 | 5 |
| `java.math.BigInteger#add(Ljava/math/BigInteger;)Ljava/math/BigInteger;` | 3 | 4 |
| `java.lang.Math#toIntExact(J)I` | 3 | 3 |
| `java.math.BigInteger#intValue()I` | 3 | 3 |
| `java.util.function.Supplier#get()Ljava/lang/Object;` | 3 | 3 |
| `org.apache.commons.numbers.fraction.BigFraction#negate()Lorg/apache/commons/numbers/fraction/BigFraction;` | 3 | 3 |
| `org.apache.commons.numbers.fraction.BigFraction#of(Ljava/math/BigInteger;)Lorg/apache/commons/numbers/fraction/BigFraction;` | 3 | 3 |
| `org.apache.commons.numbers.fraction.BigFraction#of(Ljava/math/BigInteger;Ljava/math/BigInteger;)Lorg/apache/commons/numbers/fraction/BigFraction;` | 3 | 3 |
| `org.apache.commons.numbers.fraction.Fraction#negate()Lorg/apache/commons/numbers/fraction/Fraction;` | 3 | 3 |
| `org.apache.commons.numbers.fraction.GeneralizedContinuedFraction#evaluate(DLjava/util/function/Supplier;DI)D` | 3 | 3 |
| `org.apache.commons.numbers.fraction.GeneralizedContinuedFraction#value(DLjava/util/function/Supplier;DI)D` | 3 | 3 |
| `org.apache.commons.numbers.fraction.GeneralizedContinuedFraction$Coefficient#getB()D` | 3 | 3 |
| `java.lang.Double#valueOf(D)Ljava/lang/Double;` | 2 | 6 |
| `java.lang.Long#valueOf(J)Ljava/lang/Long;` | 2 | 6 |
| `java.lang.String#trim()Ljava/lang/String;` | 2 | 6 |
| `java.lang.Math#signum(F)F` | 2 | 5 |
| `java.lang.Math#floor(D)D` | 2 | 4 |
| `java.lang.Math#signum(D)D` | 2 | 3 |
| `java.math.BigInteger#compareTo(Ljava/math/BigInteger;)I` | 2 | 3 |
| `java.math.BigInteger#getLowestSetBit()I` | 2 | 3 |
| `java.math.BigInteger#shiftRight(I)Ljava/math/BigInteger;` | 2 | 3 |
| `java.math.BigInteger#subtract(Ljava/math/BigInteger;)Ljava/math/BigInteger;` | 2 | 3 |
| `org.apache.commons.numbers.fraction.Fraction#signum()I` | 2 | 3 |
| `java.lang.String#indexOf(I)I` | 2 | 2 |
| `java.lang.String#replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;` | 2 | 2 |
| `java.lang.String#substring(I)Ljava/lang/String;` | 2 | 2 |
| `java.lang.String#substring(II)Ljava/lang/String;` | 2 | 2 |
| `java.math.BigInteger#negate()Ljava/math/BigInteger;` | 2 | 2 |
| `org.apache.commons.numbers.fraction.BigFraction#add(Ljava/math/BigInteger;)Lorg/apache/commons/numbers/fraction/BigFraction;` | 2 | 2 |
| `org.apache.commons.numbers.fraction.BigFraction#divide(Ljava/math/BigInteger;)Lorg/apache/commons/numbers/fraction/BigFraction;` | 2 | 2 |
| `org.apache.commons.numbers.fraction.BigFraction#from(DDII)Lorg/apache/commons/numbers/fraction/BigFraction;` | 2 | 2 |
| `org.apache.commons.numbers.fraction.BigFraction#multiply(Ljava/math/BigInteger;)Lorg/apache/commons/numbers/fraction/BigFraction;` | 2 | 2 |
| `org.apache.commons.numbers.fraction.BigFraction#reciprocal()Lorg/apache/commons/numbers/fraction/BigFraction;` | 2 | 2 |
| `org.apache.commons.numbers.fraction.BigFraction#subtract(Ljava/math/BigInteger;)Lorg/apache/commons/numbers/fraction/BigFraction;` | 2 | 2 |
| `org.apache.commons.numbers.fraction.BigFraction#toFloatingPointBits(II)J` | 2 | 2 |
| `org.apache.commons.numbers.fraction.Fraction#<init>(DDII)V` | 2 | 2 |
| `org.apache.commons.numbers.fraction.Fraction#addSub(Lorg/apache/commons/numbers/fraction/Fraction;Z)Lorg/apache/commons/numbers/fraction/Fraction;` | 2 | 2 |
| `org.apache.commons.numbers.fraction.Fraction#doubleValue()D` | 2 | 2 |
| `org.apache.commons.numbers.fraction.Fraction#multiply(II)Lorg/apache/commons/numbers/fraction/Fraction;` | 2 | 2 |
| `org.apache.commons.numbers.fraction.Fraction#reciprocal()Lorg/apache/commons/numbers/fraction/Fraction;` | 2 | 2 |
| `org.apache.commons.numbers.fraction.GeneralizedContinuedFraction#value(Ljava/util/function/Supplier;DI)D` | 2 | 2 |
| `org.apache.commons.numbers.fraction.GeneralizedContinuedFraction$Coefficient#getA()D` | 2 | 2 |
| `java.math.BigInteger#pow(I)Ljava/math/BigInteger;` | 1 | 6 |
| `org.apache.commons.numbers.core.ArithmeticUtils#pow(II)I` | 1 | 6 |
| `java.lang.Integer#parseInt(Ljava/lang/String;)I` | 1 | 3 |
| `java.math.BigInteger#<init>(Ljava/lang/String;)V` | 1 | 3 |
| `java.math.BigInteger#bitLength()I` | 1 | 3 |
| `org.apache.commons.numbers.fraction.GeneralizedContinuedFraction#updateIfCloseToZero(D)D` | 1 | 3 |
| `java.lang.Long#compare(JJ)I` | 1 | 2 |
| `java.lang.StringBuilder#append(Ljava/lang/Object;)Ljava/lang/StringBuilder;` | 1 | 2 |
| `java.math.BigInteger#flipBit(I)Ljava/math/BigInteger;` | 1 | 2 |
| `java.math.BigInteger#hashCode()I` | 1 | 2 |
| `java.math.BigInteger#testBit(I)Z` | 1 | 2 |
| `org.apache.commons.numbers.fraction.BigFraction#roundAndRightShift(Ljava/math/BigInteger;IZ)Ljava/math/BigInteger;` | 1 | 2 |
| `java.lang.Double#doubleToLongBits(D)J` | 1 | 1 |
| `java.lang.Double#longBitsToDouble(J)D` | 1 | 1 |
| `java.lang.Float#intBitsToFloat(I)F` | 1 | 1 |
| `java.lang.Integer#toString(I)Ljava/lang/String;` | 1 | 1 |
| `java.lang.Math#copySign(DD)D` | 1 | 1 |
| `java.lang.String#format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;` | 1 | 1 |
| `java.math.BigDecimal#divide(Ljava/math/BigDecimal;)Ljava/math/BigDecimal;` | 1 | 1 |
| `java.math.BigDecimal#divide(Ljava/math/BigDecimal;ILjava/math/RoundingMode;)Ljava/math/BigDecimal;` | 1 | 1 |
| `java.math.BigDecimal#divide(Ljava/math/BigDecimal;Ljava/math/RoundingMode;)Ljava/math/BigDecimal;` | 1 | 1 |
| `java.math.BigInteger#gcd(Ljava/math/BigInteger;)Ljava/math/BigInteger;` | 1 | 1 |
| `java.math.BigInteger#toString()Ljava/lang/String;` | 1 | 1 |
| `java.util.Objects#requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;` | 1 | 1 |
| `org.apache.commons.numbers.core.ArithmeticUtils#gcd(JJ)J` | 1 | 1 |
| `org.apache.commons.numbers.fraction.BigFraction#add(Lorg/apache/commons/numbers/fraction/BigFraction;)Lorg/apache/commons/numbers/fraction/BigFraction;` | 1 | 1 |
| `org.apache.commons.numbers.fraction.BigFraction#compareTo(Lorg/apache/commons/numbers/fraction/BigFraction;)I` | 1 | 1 |
| `org.apache.commons.numbers.fraction.BigFraction#divide(Lorg/apache/commons/numbers/fraction/BigFraction;)Lorg/apache/commons/numbers/fraction/BigFraction;` | 1 | 1 |
| `org.apache.commons.numbers.fraction.BigFraction#multiply(I)Lorg/apache/commons/numbers/fraction/BigFraction;` | 1 | 1 |
| `org.apache.commons.numbers.fraction.BigFraction#multiply(Lorg/apache/commons/numbers/fraction/BigFraction;)Lorg/apache/commons/numbers/fraction/BigFraction;` | 1 | 1 |

19 more details, each in at most 1 methods, are in the JSON and the scan report.

`UNSUPPORTED_INSN` by detail:

| Detail | Methods | Reasons |
|---|---:|---:|
| `new` | 12 | 19 |
| `ldc` | 11 | 24 |
| `getstatic` | 7 | 12 |
| `putstatic` | 2 | 4 |
| `instanceof` | 2 | 2 |

#### Near-misses

Rejected methods whose reasons are one code and one detail, grouped by it (`docs/scan.md` section 3), largest first.

| Reason | Methods |
|---|---:|
| `UNSUPPORTED_TYPE:Lorg/apache/commons/numbers/fraction/Fraction;` | 7 |
| `UNKNOWN_EXTERNAL:java.lang.Integer#signum(I)I` | 2 |
| `UNKNOWN_EXTERNAL:org.apache.commons.numbers.fraction.Fraction#<init>(II)V` | 2 |
| `UNKNOWN_EXTERNAL:org.apache.commons.numbers.fraction.Fraction#addSub(Lorg/apache/commons/numbers/fraction/Fraction;Z)Lorg/apache/commons/numbers/fraction/Fraction;` | 2 |
| `UNSUPPORTED_TYPE:Ljava/math/BigInteger;` | 2 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/numbers/fraction/BigFraction;` | 2 |
| `UNKNOWN_EXTERNAL:java.lang.Number#<init>()V` | 1 |
| `UNSUPPORTED_TYPE:Lorg/apache/commons/numbers/fraction/ContinuedFraction;` | 1 |

#### Hazard flags

None on an accepted method.

#### Callee-closure sizes

The methods a differential unit holds for each accepted method it could build, itself not counted (1 methods; largest 0, mean 0.0).

| Size | 0 | 1 | 2-4 | 5-9 | 10-19 | 20-49 | 50+ |
|---|---:|---:|---:|---:|---:|---:|---:|
| Methods | 1 | 0 | 0 | 0 | 0 | 0 | 0 |

#### The three counts

- **(a) `typeSwitch` sites:** 0 `invokedynamic` sites with bootstrap `java/lang/runtime/SwitchBootstraps.typeSwitch` in 8 classes. All bootstraps: none.
- **(b) `kotlin/jvm/internal/Intrinsics` call sites:** 0 in all; per descriptor in `docs/runs/M7-scan/intrinsics-commons-numbers-fraction.txt`.
- **(c) Refusals of reducible code:** 0 rejected methods whose one reason is an `UNSUPPORTED_INSN` at an instruction no path reaches (dead code); 0 `UNSUPPORTED_INSN:getstatic` refusals at `kotlin/Unit.INSTANCE` in 0 methods.

#### Differential

1 accepted methods compared (0 accepted static initializers are not: a class runs one, with no input): 1 pass, 0 mismatch, 0 monitor violation, 0 timeout, 0 failure; 1 rows, 0 results memoized. JVM 101 ms, model 2 ms (stored times included).

Every method passed.

### Times

Wall milliseconds of this run (a memoized result costs no differential time here; its stored JVM and model times are in the totals above).

| Library | Scan | Counts | Units (lift, check, emit) | Lean builds | Differential |
|---|---:|---:|---:|---:|---:|
| commons-numbers-fraction | 427 | 5 | 26 | 280 | 428 |
