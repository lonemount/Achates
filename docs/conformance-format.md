# Conformance case format

**Version string: `achates-conformance/0.1`.** Written in M1-T5a from PLAN §9.2 and §10.2, `tests/fixtures/CATALOG.md` §6 and `docs/value-format.md`. The reader is `frontend/conformance` (`achates.conformance.CaseReader`); `achates conformance --check-cases [files]` lints case files with it. The harness that runs them is M1-T5b. M3-T7 added the narrow types, the array types and the array operations (sections 2, 3, 6, 10), the key `uniform.<k>` (section 4) and the domain part `edge` (section 6), without a new version string (section 9).

A **case file** describes the inputs of one operation. The test writer writes it (`conformance/cases/<stem>.case`); the harness makes the JVM compute the expected results (PLAN §9.2), so **a case file holds no expected result**, and the reader rejects any line that looks like one (an unknown key, section 4).

## 1. Files

- `conformance/cases/<stem>.case`, one operation per file, UTF-8, `\n` line endings. The stem is the operation's name in the table of section 3. A file in that directory that does not end in `.case` is an error, except `README.md`.
- An unknown stem is an error (`unknown-op`): the operations are the table of section 3, and a later milestone adds its rows to the table and to the reader together (`i2b` `i2s` `i2c` in M3, `lcmp` and the branches in M2, and so on). A case file for an operation the table does not yet have is refused, not skipped.
- An operation with no case file is not a format error: `--check-cases` lists it, and the harness lists it. The coverage rule (`achates coverage`, M1-T10c) fails the gate for the operations `plan/coverage.toml` requires.

## 2. Lines

A file is a list of lines. A blank line, or a line whose first non-blank character is `#`, is ignored. Every other line is `key: <tokens>`, tokens separated by blanks. There are no multi-line values and no trailing comments (a `#` inside a line is a bad token). Each key is given at most once, except `row`, which repeats.

**Tokens spell values as `docs/value-format.md` section 3 does,** read against the type of the axis they belong to:

| Type | Token | Range |
|---|---|---|
| `int` | a JSON integer: `-2147483648`, `0`, `17` | −2^31 … 2^31−1 |
| `long` | a JSON string holding a decimal integer: `"-9223372036854775808"` | −2^63 … 2^63−1 |
| `boolean` | `true` or `false` | |
| `byte` (M3) | a JSON integer | −128 … 127 |
| `short` (M3; also the type of an immediate, section 3) | a JSON integer | −32768 … 32767 |
| `char` (M3) | a JSON integer | 0 … 65535 |
| an array, `int[]`, `byte[]`, `boolean[]`, `long[][]` (M3) | **one token**: the JSON array of `docs/value-format.md` section 4 in its canonical spelling, without a blank: `[1,-2,3]`, `[true,false]`, `["5","-1"]` for a `long[]`, `[[1],[],null]` for an `int[][]`, `[]` for the empty array, and `null` for the null array (and for a null row of a nested array) | each element in the range of its type; the element type is `boolean`, `byte`, `short`, `char`, `int` or `long`, with 1 to 30 dimensions |

No `+`, no exponent, no fraction, no leading zeros. A value outside its type's range is an error (`out-of-range`), never wrapped; so is an element of an array outside the range of its element type. An array that is not the canonical spelling (a leading zero, `null` as an element of an `int[]`, a blank inside it, which makes two tokens) is a `bad-token`. A value listed twice in one list is an error (`duplicate-value`; two arrays are equal when they have the same elements, rows included).

## 3. Operations

The **axes** of an operation are its **operands** and then its **immediates**, in this order. An operand is an input of the operation: what it pops from the stack, or, for `iinc`, the value the local holds before the instruction. An **immediate** is a value encoded in the instruction itself. The harness builds one instruction (one class) per immediate value, so an immediate is never a stack value and is kept apart in every line that lists one.

| Operation | Operands (in stack order, bottom first) | Immediates | Result | JVMS §6.5 |
|---|---|---|---|---|
| `iadd` `isub` `imul` `idiv` `irem` `iand` `ior` `ixor` | `int int` | | `int` | the instruction of the same name |
| `ineg` | `int` | | `int` | `ineg` |
| `ishl` `ishr` `iushr` | `int int` (value, count) | | `int` | |
| `ladd` `lsub` `lmul` `ldiv` `lrem` `land` `lor` `lxor` | `long long` | | `long` | |
| `lneg` | `long` | | `long` | `lneg` |
| `lshl` `lshr` `lushr` | `long int` (value, count) | | `long` | the count is an `int`, JVMS |
| `i2l` | `int` | | `long` | `i2l` |
| `l2i` | `long` | | `int` | `l2i` |
| `iinc` | `int` (the local's value) | `delta` (`short`) | `int` (the local after) | `iinc`, and `wide iinc` for the 16-bit range |
| `ofBool` | `boolean` | | `int` | D10: `Java.ofBool` |
| `toBool` | `int` | | `boolean` | D10: `Java.toBool` |
| `lcmp` | `long long` | | `int` | `lcmp`: −1, 0 or 1, signed (M2, `Java.lcmp`) |
| `icmpeq` `icmpne` `icmplt` `icmpge` `icmpgt` `icmple` | `int int` | | `boolean` | `if_icmp<cond>` (M2, `Java.icmp<cond>`): `true` when the JVM takes the jump, signed. `ifeq` to `ifle` have no operation: they are these with 0 as the second operand (`docs/naming.md`, "Comparisons"), so a case file of an `icmp<cond>` operation lists 0 in `edge.1` |

**M3** (`docs/naming.md`, "Conversions" and "Arrays (M3)"; one stem for each Lean operation that is a JVM instruction, named as the Lean definition without `Java.`):

| Operation | Operands (bottom first) | Result | JVMS §6.5 |
|---|---|---|---|
| `i2b` `i2s` `i2c` | `int` | `int` | the instruction of the same name: the low 8 or 16 bits, sign-extended (`i2c`: zero-extended) |
| `ofByte` `ofShort` `ofChar` | `byte`, `short`, `char` | `int` | the boundary conversions of D10's kind (`Java.ofByte`, …): the value as an `int` on the stack; the JVM program returns a parameter of the type as an `int` |
| `toByte` `toShort` `toChar` | `int` | `byte`, `short`, `char` | `Java.toByte`, …: `ireturn` from a method of the type narrows to its low bits (as `toBool` does) |
| `iaload` `baload` `caload` `saload` | `int[]` `byte[]` `char[]` `short[]`, then the index `int` | `int` | the instruction: `baload` and `saload` sign-extend, `caload` zero-extends; the reference is tested first (`NullPointerException`), then the index (`ArrayIndexOutOfBoundsException`) |
| `laload` | `long[] int` | `long` | `laload` |
| `zaload` | `boolean[] int` | `int` | `baload` on a `boolean[]` (the JVM has one `baload`; the type of the array says which: `docs/naming.md`) |
| `aaload` | `int[][] int` | `int[]` | `aaload` (the row, which may be `null`) |
| `iastore` `bastore` `castore` `sastore` | array, index, value `int` | the array after the store | the instruction: `bastore`, `castore` and `sastore` keep the low 8 or 16 bits of the value. The result is the array that the program wrote (the post-state of that parameter: `docs/value-format.md` section 6), so a store that throws gives `throw` |
| `lastore` | `long[] int long` | `long[]` | `lastore` |
| `zastore` | `boolean[] int int` | `boolean[]` | `bastore` on a `boolean[]`: the low bit of the value is stored (2 is `false`, 3 is `true`) |
| `aastore` | `int[][] int int[]` | `int[][]` | `aastore` (the row may be `null`; no `ArrayStoreException` can occur with `int[]` rows) |
| `arraylength` | `int[]` | `int` | `arraylength` (one instruction for every array type; the case file uses `int[]`) |
| `isnull` `notnull` | `int[]` | `boolean` | `ifnull`, `ifnonnull`: `true` when the JVM takes the jump (as the `icmp<cond>` operations) |
| `newarrayZ` `newarrayB` `newarrayC` `newarrayS` `newarrayI` `newarrayJ` | `int` | `boolean[]` `byte[]` `char[]` `short[]` `int[]` `long[]` | `newarray` with the `atype` of the letter, the descriptor letter (`Z`, `B`, `C`, `S`, `I`, `J`); a count below 0 throws `NegativeArraySizeException` |
| `multianewarrayZ` `multianewarrayB` `multianewarrayC` `multianewarrayS` `multianewarrayI` `multianewarrayJ` | `int int` | the two-dimensional array (`int[][]` for `I`) | `multianewarray` with two counts; in the model every count is tested before anything is made (a negative count after a zero throws too: JVMS §6.5), and nothing is built below a count of 0 |
| `multianewarrayZ3` `multianewarrayB3` `multianewarrayC3` `multianewarrayS3` `multianewarrayI3` `multianewarrayJ3` | `int int int` | the three-dimensional array | `multianewarray` with three counts |

That is 44 operations for M3 (80 in all). The Lean operations that have no JVM instruction of their own and so no stem are `Java.checkNonnull`, `Java.checkIndex` and `Java.checkNewsize` (the IR's checks, as `checkDivisor` for M1: the instructions above include them, and every differential run tests them through the methods that use them). A load or store of an array with another element type than the stems' (a `long[][]`, an `aastore` of a `long[]` row) is the same Lean definition at another type, and is checked by the differential on methods that use it.

An operation of an array type holds **no more than a few dozen elements and counts** in a case file: a count such as `2147483647` for `newarray` is the JVM's `OutOfMemoryError` (a `fail` outcome, a mismatch to investigate), and the output line of a `multianewarray` holds every element. Keep the counts of the allocation operations small and negative, and give a scalar operand that the random rows would fill with the whole `int` range a `uniform.<k>` range (section 4).

The result is shown for the reader's benefit. It is computed by the JVM, never written in a case file. `idiv` `irem` `ldiv` `lrem` can throw `ArithmeticException`; that outcome is the harness's and is also never written down.

**M4** (`docs/naming.md`, "Fields (M4)"; ten stems under the runtime's names):

| Operation | Operands | Result | JVM program |
|---|---|---|---|
| `getfield` | `boolean int` | `int` | `getfield` of an `int` field |
| `getfieldZ` | `boolean boolean` | `int` | `getfield` of a `boolean` field, giving 0 or 1 |
| `getfieldB` | `boolean byte` | `int` | `getfield` of a `byte` field, sign-extended |
| `getfieldS` | `boolean short` | `int` | `getfield` of a `short` field, sign-extended |
| `getfieldC` | `boolean char` | `int` | `getfield` of a `char` field, zero-extended |
| `putfield` | `boolean int int` | `int` | `putfield` of an `int` field, then read back |
| `putfieldZ` | `boolean boolean int` | `int` | `putfield` of a `boolean` field, then read back: the low bit (D10) |
| `putfieldB` | `boolean byte int` | `int` | `putfield` of a `byte` field, then read back: low 8 bits, sign-extended |
| `putfieldS` | `boolean short int` | `int` | `putfield` of a `short` field, then read back: low 16 bits, sign-extended |
| `putfieldC` | `boolean char int` | `int` | `putfield` of a `char` field, then read back: low 16 bits, zero-extended |

There are no immediates for these operations. Operand 0 is the **presence of the receiver**, `true` for a fresh fixed holder and `false` for `null`; operand 1 initializes its field, and operand 2 of a store is the **unnarrowed stack int** to write. These are setup axes rather than the literal operands popped by the field instruction. A null receiver throws `NullPointerException` on both sides. For a load the holder starts with the boundary value supplied by operand 1. For a store the model applies `Java.putfield<suffix>` to its holder, then `Java.getfield<suffix>` to the returned holder; the JVM executes `putfield; getfield` without a conversion, mask or cast between the input and the store. The `int` result is the field's read-back observation, rather than the entire object that the runtime store returns. Use `false` and `true` in `edge.0`, each boundary type's extremes in `edge.1`, and 2, 3, −1 and values past the narrow width in a store's `edge.2` and corner rows. This is D10's case against the pinned JVM; narrow non-boolean stores rely on standing condition 1 of `docs/promise/assumptions.md`.

The generic `getfield`/`putfield` stems instantiate the operations at an `int` field; other field types and the preservation of other fields are checked by the differential and M4-T1e's review set. `new`, a constructor, `Object.<init>` and exception classes have no runtime operation and no case stem (decision "M4-S2", item 3). Their generated forms are checked by fixtures and differential runs. There are now 90 operations in the table.

Every `zastore` row also executes `bastore` in class files of versions **49 and 50**, as well as version 65. Each call builds its array afresh; all three canonical outcome lines must agree before the JVM side returns its line. A disagreement or a missing legacy class fails the batch, and the harness cannot memoize a pass. No case key selects a class version: D10's legacy check applies in every profile.

The types are `int`, `long`, `boolean`, `byte`, `short`, `char` and the arrays of them (section 2; M3). Any other type name (`float`, a class) is an error (`unknown-type`): the table grows with the milestones. The M4 holders are fixed inside the runner, so cases still use only these value types. An immediate is `short` (its instruction, `iinc`, writes it in the case file as an `int` in a line, section 10).

**M5 JDK models** (`docs/naming.md`, “JDK models”; 34 operations for 29 admitted models). These operations have no immediates. Operands use section 2's existing scalar and array tokens.

| Operation | Operands | Normal result | Real JDK method |
|---|---|---|---|
| `jdk_math_abs_i` | `int` | same scalar type | `Math.abs` |
| `jdk_math_min_i` | `int int` | same scalar type | `Math.min` |
| `jdk_math_max_i` | `int int` | same scalar type | `Math.max` |
| `jdk_math_abs_j` | `long` | same scalar type | `Math.abs` |
| `jdk_math_min_j` | `long long` | same scalar type | `Math.min` |
| `jdk_math_max_j` | `long long` | same scalar type | `Math.max` |
| `jdk_integer_nlz` | `int` | `int` | `Integer.numberOfLeadingZeros` |
| `jdk_integer_ntz` | `int` | `int` | `Integer.numberOfTrailingZeros` |
| `jdk_integer_bitcount` | `int` | `int` | `Integer.bitCount` |
| `jdk_integer_rotl` | `int int` | `int` | `Integer.rotateLeft` |
| `jdk_integer_rotr` | `int int` | `int` | `Integer.rotateRight` |
| `jdk_long_nlz` | `long` | `int` | `Long.numberOfLeadingZeros` |
| `jdk_long_ntz` | `long` | `int` | `Long.numberOfTrailingZeros` |
| `jdk_long_bitcount` | `long` | `int` | `Long.bitCount` |
| `jdk_long_rotl` | `long int` | `long` | `Long.rotateLeft` |
| `jdk_long_rotr` | `long int` | `long` | `Long.rotateRight` |
| `jdk_arraycopy_i` | `int[] int int[] int int boolean` | updated destination `int[]` | `System.arraycopy` |
| `jdk_arrays_fill_i` | `int[] int` | updated array `int[]` | whole-array `Arrays.fill` |
| `jdk_arrays_copyof_i` | `int[] int` | fresh array `int[]` | `Arrays.copyOf` |
| `jdk_arraycopy_j` | `long[] int long[] int int boolean` | updated destination `long[]` | `System.arraycopy` |
| `jdk_arrays_fill_j` | `long[] long` | updated array `long[]` | whole-array `Arrays.fill` |
| `jdk_arrays_copyof_j` | `long[] int` | fresh array `long[]` | `Arrays.copyOf` |
| `jdk_arraycopy_b` | `byte[] int byte[] int int boolean` | updated destination `byte[]` | `System.arraycopy` |
| `jdk_arrays_fill_b` | `byte[] byte` | updated array `byte[]` | whole-array `Arrays.fill` |
| `jdk_arrays_copyof_b` | `byte[] int` | fresh array `byte[]` | `Arrays.copyOf` |
| `jdk_arraycopy_s` | `short[] int short[] int int boolean` | updated destination `short[]` | `System.arraycopy` |
| `jdk_arrays_fill_s` | `short[] short` | updated array `short[]` | whole-array `Arrays.fill` |
| `jdk_arrays_copyof_s` | `short[] int` | fresh array `short[]` | `Arrays.copyOf` |
| `jdk_arraycopy_c` | `char[] int char[] int int boolean` | updated destination `char[]` | `System.arraycopy` |
| `jdk_arrays_fill_c` | `char[] char` | updated array `char[]` | whole-array `Arrays.fill` |
| `jdk_arrays_copyof_c` | `char[] int` | fresh array `char[]` | `Arrays.copyOf` |
| `jdk_arraycopy_z` | `boolean[] int boolean[] int int boolean` | updated destination `boolean[]` | `System.arraycopy` |
| `jdk_arrays_fill_z` | `boolean[] boolean` | updated array `boolean[]` | whole-array `Arrays.fill` |
| `jdk_arrays_copyof_z` | `boolean[] int` | fresh array `boolean[]` | `Arrays.copyOf` |

For `arraycopy`, the first five operands are source, source position, destination, destination position and length. The sixth operand is a **same-array flag**. With `false`, both arrays are decoded into distinct JVM identities, even when their values are equal. With `true`, the destination is the source identity: the destination token is still type-checked, but its value is ignored by both runners. For example, `row: [1,2,3] 0 [] 1 2 true` copies within one array and returns `[1,1,2]`. No identity is inferred from equal values or pool indexes.

Written arrays are encoded as `ok` (as for stores), with an empty `post` list. Exceptional outcomes compare the exact exception class and assert no post-state. The same element type on source and destination excludes type mismatch cases; no range form of fill is admitted. Allocation inputs must stay within `no_oom`: a JVM resource failure is a failure outcome, never a modeled exception or a passing row.

**M6 unsigned models** (`docs/naming.md`, “Unsigned boundaries and external rows (M6)”; fourteen operations). These operations have no immediates. Their operands and results are the descriptor carriers: in particular, the UByte and UShort constructors take and return `byte` and `short`, while unsigned comparisons still return `int`.

| Operation | Operands | Normal result | Real method |
|---|---|---|---|
| `jdk_integer_divide_unsigned` | `int int` | `int` | `Integer.divideUnsigned` |
| `jdk_integer_remainder_unsigned` | `int int` | `int` | `Integer.remainderUnsigned` |
| `jdk_integer_compare_unsigned` | `int int` | `int` | `Integer.compareUnsigned` |
| `jdk_integer_to_unsigned_long` | `int` | `long` | `Integer.toUnsignedLong` |
| `jdk_long_divide_unsigned` | `long long` | `long` | `Long.divideUnsigned` |
| `jdk_long_remainder_unsigned` | `long long` | `long` | `Long.remainderUnsigned` |
| `jdk_long_compare_unsigned` | `long long` | `int` | `Long.compareUnsigned` |
| `kotlin_uint_constructor` | `int` | `int` | `UInt.constructor-impl` |
| `kotlin_ulong_constructor` | `long` | `long` | `ULong.constructor-impl` |
| `kotlin_ubyte_constructor` | `byte` | `byte` | `UByte.constructor-impl` |
| `kotlin_ushort_constructor` | `short` | `short` | `UShort.constructor-impl` |
| `kotlin_intrinsics_compare_i` | `int int` | `int` | `Intrinsics.compare` |
| `kotlin_uint_compare` | `int int` | `int` | `UnsignedKt.uintCompare` |
| `kotlin_ulong_compare` | `long long` | `int` | `UnsignedKt.ulongCompare` |

The four divide and remainder operations throw `ArithmeticException` for a zero divisor. The comparison operations return exactly −1, 0 or 1; the two JDK `compareUnsigned` rows and the two `UnsignedKt` rows use unsigned order, while `Intrinsics.compare(II)I` uses signed order. Each constructor is the pinned library's unboxed identity method: it returns the carrier bits without allocating an object.

## 4. Keys

```
format: achates-conformance/0.1
op: ishl
operands: int int
edge.0: 1 -1 0 ...
edge.1: 0 1 31 32 ...
domain.0: byte
domain.1: shift-counts
row: -2147483648 32
row: 1 -1
```

| Key | Required | Meaning |
|---|---|---|
| `format` | yes, first line | the version string above; a reader that does not know the version fails naming both |
| `op` | yes | the operation; equals the stem (`stem-mismatch` otherwise) |
| `operands` | yes | the operand types, separated by blanks; must equal the table (`type-mismatch` otherwise). Stating them makes a copied file with the wrong operation fail |
| `edge.<k>` | yes, one per operand `k` (from 0) | the curated edge values of operand `k`, in priority order (section 5); for an array operand, the curated arrays, each one token (section 2). At least one value |
| `immediate.<name>` | yes for an operation with an immediate (`immediate.delta` for `iinc`), else an error | the immediate values. One instruction is built per value, so the list is complete, not a sample. At least one value |
| `uniform.<k>` | no; a scalar operand only | `<lo>..<hi>` inside the type: the uniform part of the random draws of operand `k` (section 7) is folded into this range instead of covering the whole type. Its reason is an operand that an operation allocates by (`newarray`, `multianewarray`: a count of 2^30 is an `OutOfMemoryError`, not a conformance row). The edge list and the corner rows are not limited by it. Given for an operand of an array type it is `unknown-key` |
| `domain.<k>` | all operands or none | the exhaustive domain of operand `k` (section 6). Giving it for some operands and not others is an error (`domain-partial`) |
| `row` | at least one (`no-rows`) | one explicit corner row: the operand values, then `\|`, then the immediate values, if the operation has any: `row: 2147483647 \| 1`; an array operand is one token: `row: [1,2,3] 5`. The number and the types of the tokens must match (`row-arity`). An array that only a row names (not in the edge list) is run in the row, and is not one of the values of the diagonals and the random draws |

Keys are lower case. An unknown key is an error (`unknown-key`); a key given twice (except `row`) is `duplicate-key`; a missing required key is `missing-key`, reported at the last line of the file.

`row` exists for the JVMS corner cases that pairs of edge values would only reach by luck: `MIN / -1`, division by zero with a zero dividend, shift counts past the width (`tests/fixtures/CATALOG.md` §6 lists what each operation's file must include). It is the only place a *pair* is named. Two equal rows are an error (`duplicate-row`).

## 5. Edge values and corner rows: the smoke set

Every profile includes the one before it (PLAN §10.2, `Profile` in `frontend/verify`). The **smoke set** of an operation is at most `Profile.maxCuratedPerTarget` (60) rows, built so that the same file gives the same rows on every run:

1. every `row` of the file, in file order (more than 60 corner rows is an error, `too-many-rows`);
2. then rows from the **edge diagonals**, until the set has 60 rows or the diagonals are exhausted.

(An operand of an array type is a list of arrays: the diagonals pair the arrays of its list by position as they pair values.) The axes are the operands and then the immediates, each with a list (`edge.<k>`; for an immediate, its `immediate.<name>` list). Let `n` be the length of the longest list. The diagonal `d` (for `d = 0, 1, …, n−1`) holds the rows `(L0[i mod |L0|], L1[(i+d) mod |L1|], L2[(i+2d) mod |L2|], …)` for `i = 0 … n−1`, in that order. A row that is already in the set (from the corner rows or an earlier diagonal) is skipped. Diagonal 0 therefore pairs the lists index by index, diagonal 1 shifts the second list by one, and so on.

So **the order of an edge list is its priority**: the values that matter most come first, since a long list is cut at 60 rows. Because 60 rows cannot cover the pairs of two 30-value lists, the rest of the pairs are reached by the random draws of `quick` and `deep` (section 7), which take values from the edge lists as well as uniformly; a pair that must be tested in every profile belongs in `row`.

## 6. Exhaustive domains

`domain.<k>` names the values of operand `k` that `quick` and `deep` enumerate in full (PLAN §9.2: every `byte`; every `short` and `char` for unary operations; shift counts 0–63 plus negative and oversized). It is a list of parts separated by commas; a part is one of:

| Part | Values |
|---|---|
| `byte` | −128 … 127 |
| `short` | −32768 … 32767 |
| `char` | 0 … 65535 |
| `bool` | `false`, `true` (the only domain of a `boolean` operand) |
| `shift-counts` | 0 … 63, then 64, 65, 127, 128, 255, 256, then −1, −2, −31, −32, −33, −63, −64, −65, then −2^31, 2^31−1 |
| `edge` (M3) | every value of the operand's `edge.<k>` list, in list order: for an operand of an array type, the **only** domain it can have (every curated array); for a scalar operand, a way to run all its curated values against another operand's range |
| `<lo>..<hi>` | every integer from `lo` to `hi`, inclusive. The endpoints are bare decimal integers for every type (they are bounds, not values) and lie within the operand's type |
| `<n>` | one integer, bare decimal |

The exhaustive rows of an operation are the **cross product** of its operands' domains (first operand varies slowest) and then, for an operation with immediates, each of its immediate values, in list order, the last. Two rules keep it small:

- a part that does not fit the operand's type (`bool` on an `int`, `char` on a `boolean`, `short` or `char` on a `byte`, `shift-counts` on a `byte`, `short` or `char`, anything but `edge` on an array) is an error (`domain-type`); a value twice in one domain is `duplicate-value` (`edge` with a value that another part has too, for example);
- the number of exhaustive rows, immediates included, is at most 2^17 = 131072 (`domain-size`). `byte × byte` is 65536, `short` alone is 65536 (and so `i2b`, `i2s` and `i2c` run every `byte`, `short` and `char` as `-32768..65535`: 98,304 rows), and `short × short` is refused: a binary operation takes `byte` or a smaller domain for at least one operand. A `long` operand takes the same domains, with the values widened. The rows of an array operand are the cross product of **indexes** into its list of arrays, so `domain.0: edge` on an `int[]` and `domain.1: -3..9` on its index make every curated array against every index from −3 to 9.

The enumeration order is part of the format (the harness compares row by row and reports the row number), and is the order above.

## 7. What each profile uses

| Part of the case file | smoke | quick | deep |
|---|---|---|---|
| `row` and the edge diagonals (section 5, at most 60 rows) | yes | yes | yes |
| `domain.<k>` (section 6, in full) | no | yes | yes |
| random rows | none | 200 per operation, fixed seed | 100 000 per operation, varied seeds |

Random rows are not written in a case file. The input generator of M1-T8 (`frontend/verify`) draws each axis from its **edge list** (for an immediate, its list) and from the uniform distribution over the type, in both cases within the type's range, so the case file also shapes the random part. M3 adds two things: a uniform draw of a scalar operand with a `uniform.<k>` range is folded into the range (`InputGenerator.fold`); and an operand of an array type is, with equal probability, one of its edge arrays or a **random array** (`Rows.randomArray`): `null` one time in ten, else of 0 to 6 elements, each an edge value of the element type or a uniform one with equal probability, and for a nested array rows of the same kind (`null` one time in ten, at most 3 long). The random arrays are drawn from the same stream and held once each, so a repeated draw is a repeated row. An operation with scalar operands and no `uniform.<k>` draws exactly as before M3. A random row is never counted against the 60 of the smoke set. The exact mix and the seed schedule are M1-T8's and M1-T5b's and are written in `docs/testing.md`.

Every profile runs each instruction the same way: the JVM executes the instruction itself (a generated class where the language has no construct for it, PLAN §9.2), the Lean side applies `AchatesExec`'s definition, and the harness compares the two outcome lists row by row, where "threw `ArithmeticException`" is an outcome of its own (`docs/value-format.md` sections 1 and 7). A timeout is never a pass (D13).

## 8. Errors

The linter prints one line per problem, `<file>:<line>: <rule>: <message>`, and exits 1 if there is any. Rules: `format-version`, `unknown-op`, `stem-mismatch`, `unknown-type`, `type-mismatch`, `unknown-key`, `duplicate-key`, `missing-key`, `bad-token`, `out-of-range`, `duplicate-value`, `row-arity`, `duplicate-row`, `no-rows`, `too-many-rows`, `domain-partial`, `domain-type`, `domain-size`, `bad-line`, `not-a-case-file`. The reader reports every problem it finds in a file, not only the first; a file with an error yields no case.

## 9. Changes to this format

The version string changes when a reader of the old version would misread, or refuse, a file of the new one. Adding an operation to section 3 does not change it. M3-T7's additions (the types, the key `uniform.<k>`, the domain part `edge`) are of that kind: a file that uses one is refused by a reader that does not have it, with an error that names the type, the key or the part (`unknown-type`, `unknown-key`, `bad-token`), and never misread; every file of the earlier operations is read as it was. The record is in `docs/decisions.md`, decision "M3-T7". Record every change in `docs/decisions.md` with the date and the versions.

## 10. The harness

Arraycopy warmup exercises both identity choices with the same 1,500 setup calls. The compilation-log test also sends a measured same-array row to each specialization and rejects an unstable-if deoptimization in the wrapper's identity branch.

**M5/M6 external-row execution.** The JVM wrapper contains a direct `invokestatic` of the named JDK or pinned Kotlin-standard-library descriptor; a void writer returns its updated array. Every external operation runs the same rows in two fresh JVMs: `-Xint`, then C2 with `-XX:-TieredCompilation -XX:CompileThreshold=1000 -Xbatch`. The compiled wrapper is warmed by 1,500 direct calls on small valid arguments, with a volatile result and `-XX:CompileCommand=dontinline,Conf.run`; these are setup calls, not extra conformance inputs. Each measured row reconstructs its arrays anew. Both outcome lists must agree exactly before ground truth is stored; a disagreement reports its row, input and both answers, and is an error. The existing startup and per-call budgets cover warmup too. No legacy operation's JVM flags change. `JdkCompilationTest` verifies that every wrapper reaches C2 and representative arraycopy, zero-count and bit-count intrinsics are emitted. The evidence JVM class path contains the pinned Kotlin standard-library jar; the harness code identity hashes that jar's entries, so changing it moves both conformance keys before a result can be reused.

The compiled Lean executable marshals each JDK input and calls the public sealed model, using its compiler replacement. No model semantics or exception tests are duplicated in the runner. The JVM time in the report is the sum of both JVM modes. The existing ground-truth and comparison hashes cover these flags, warmup bytecode and operation tables through the whole harness jar, and cover each ordered input, the JDK identity, case/profile/seed and the whole runtime/runner as before. A JVM mode failure, timeout or disagreement stores no new ground truth or comparison. The independent cases are M5-F1a's; `frontend/conformance/src/test/resources/cases/all/jdk_*.case` belongs only to the runner's tests.

**M4 field programs.** `Instruction.field` generates the fixed holder and its constructor with ASM. `run` selects an initialized receiver or `null`, executes `getfield` (or an unnarrowed `putfield` followed by `getfield`), and returns the stack `int`. `Conformance.Wire.fieldLoad` and `fieldStore` apply the corresponding runtime definitions to `FieldBox`, with its projection and update as arguments. Setup does not reimplement narrowing. `InstructionTest` pins the bytecode and the legacy class versions, and a planted no-op store in the version-49 class must fail the JVM batch even when the version-65 class answers correctly. The smoke harness includes all ten operations and checks that a second run reads the memoized results. M4-F7 owns the independent case files under `conformance/cases/`.

`achates conformance --ops all|<op>[,<op>...] [--profile smoke|quick|deep] [--jdk <home>] [--seed <n>] [--cases <dir>] [--root <dir>] [--timeout-ms <n>] [--jobs <n>] [--show <n>]` (M1-T5b; `frontend/conformance`, `lean/Conformance/Main.lean`). `--ops all` also round-trips the value vectors (`tests/values/achates-value-0.1.ndjson`) through the Lean bridge; `--vectors` runs only that. The default profile is `quick`. The exit code is 0 when every operation that has a case file passes, 1 when one does not, 2 for a wrong command line.

**Two sides, one row list.** For each operation with a case file the harness builds its rows (`Rows`: sections 5 to 7), writes each row as an input line of `docs/value-format.md` (the operands, then the immediate as an `int`), and gets one outcome line per row from each side:

- **JVM** (`JvmBatch`, in a JVM of the chosen `--jdk`, default the one that runs `achates`): `Instruction` writes the program, and the JVM runs `run` on each row. A language operation is the Java operator compiled by `javac` (`a / b` is `idiv`); `ofBool`, `toBool`, `iinc`, and in M2 `lcmp` and `icmp<cond>` are classes generated with ASM, because Java has no construct for them (or, for a condition, no way to choose the jump: `javac` compiles `a < b` to the opposite jump, so the class holds `if_icmp<cond>` itself, with `iconst_0` and `iconst_1` returns) (`toBool` returns an `int` from a `boolean` method, JVMS §6.5 `ireturn`; `iinc` is one class per immediate value, since the delta is part of the instruction). **M3:** `i2b`, `i2s` and `i2c` are the Java casts (`javac` compiles `(byte) a` to the instruction and a return). The boundary conversions and every array operation are generated: the operands are loaded, the instruction is executed and its result is returned; a store returns the array it wrote. Java would narrow the value before a store (`a[i] = (byte) v`), which would hide the truncation that is the instruction's own, and has no way to `bastore` an `int` into a `boolean[]`. The JVM side builds every array argument afresh from the line for each call (`JavaValues`), runs the program and writes the result array, a `null` or the exception class (`NullPointerException`, `ArrayIndexOutOfBoundsException`, `NegativeArraySizeException`) as an outcome line. No rule is written again in Java: a test (`InstructionTest`) checks that each program holds its instruction and only it.
- **Model** (`lean/Conformance/Main.lean`, built natively by `lake build conformance`): `conformance run <op> <descriptors>` reads input lines from stdin and writes one flushed outcome line each, applying the `AchatesExec` definition that `docs/naming.md` gives for the operation. The descriptors (`II` for `iadd`) are the harness's idea of the operation's parameters; the runner refuses the call (exit 2) when its own table differs. `iinc` is `Java.iadd x delta`. **M3:** the operations of section 3's M3 table are in a table of their own in the runner (`Conformance.Wire`), with descriptors that include `B`, `S`, `C` and arrays (`[II` for `iaload`, `[[II[I` for `aastore`): until the Lean bridge reads those types (M3-T16b) the runner reads their lines with the bridge's strict JSON reader and its integer rules, checks every range, and writes the canonical lines of `docs/value-format.md` sections 3 and 4 itself. A line that is not a line of the format is an error (exit 1), never an outcome.

**Comparison** (`Verdict`): row by row, under the table of `docs/value-format.md` section 8. "Threw" is an outcome of its own (a returned `0` never equals a thrown exception); only `ok` with `ok` and `throw` with `throw` can be equal; a `timeout`, `div` or `fail` on either side is a mismatch to investigate (`both-diverge`, `both-timeout` and `unreadable` are named in the report), never a pass. The report gives the row number, the input line and both outcome lines; a checksum is never printed instead of rows.

**Rows of an array operand.** A row is a `long[]`; for an operand of an array type its entry is an index into the **pool** of that operand: the edge arrays in list order, then the arrays that only a corner row names, then the random arrays of the run (`Rows.RowSet.pools`; each array once). The input line is built from the array that the index names. The result type of an operation is the value type of the line (`ok` holds the array), and `Verdict` compares it element by element, rows included (`docs/value-format.md` section 8).

**Random rows.** The operands come from `InputGenerator.randomRows` (each coordinate, with equal probability, from the operand's `edge.<k>` list or uniform over its type), an immediate uniformly from its list; section 7 says what M3 adds (`uniform.<k>`, random arrays). A draw that repeats a row is not counted: the harness draws on until the profile's number of new rows is reached, up to three times as many draws, so an operation with a tiny domain (`ofBool`) has fewer. `quick` draws 200 rows from one seed (`--seed`, default 20260930, with the operation's name mixed in); `deep` draws 100 000 in chunks of 1 000, chunk *k* from seed + *k*.

**Timeouts (D13).** Each side runs in a process of its own, per operation. The wait for each outcome line is `--timeout-ms` (default 2000), and the wait for the first line of a process also has 10 s for it to start. A process that does not answer in time is killed; its row gets `{"timeout":true}`, and the rest of the rows run in a new process. A process that dies on a row gives that row `{"fail":"crash"}` and the same restart. After 3 such rows the rest of the batch gets the last failure's line, so a batch always ends with one line per row. A run with a timeout or a crash is a failure, and its comparison is never memoized.

**Memoization (D8).** Two entries under `<cache>/conformance/` (`$ACHATES_CACHE`, else `.achates-cache/` at the root):

| Entry | Key covers |
|---|---|
| the JVM's outcome lines, with the wall time of the run | the JDK (its `release` file), the operation, the ordered rows, the code of the harness, the value codec and ASM |
| the comparison result | the case file, the ordered rows, the profile (every count), the seed, the JDK, the Lean version (`lean-toolchain` and `lake --version`), the Lean sources (`lakefile.toml`, `lean-toolchain`, `lake-manifest.json`, `AchatesExec.lean`, `AchatesExec/**`, `Conformance/**`), the code of the harness |

A change to `AchatesExec` therefore runs the model side again and reuses the JVM's outcomes (PLAN §10.3 item 2). A memoized result keeps the wall times of the first run: `jvm ms` and `model ms` in the report (the model's time includes starting the runner; M7 reads the numbers, `docs/reviews/M0-T4.md` question 5). The report marks a memoized line. `lake build conformance` runs only when something has to be computed.

**Tests.** `HarnessTest` runs the real runner on the smoke rows of `src/test/resources/cases/all/` (one file per operation, the harness's own cases until `conformance/cases/` has the test writer's) and uses a stand-in script as runner to show what a wrong, a slow, a dead and a refusing model give. The deep test `PlantedBugTest` copies `lean/`, changes the count mask of `Java.ishl` from 31 to 63, and expects mismatches.
