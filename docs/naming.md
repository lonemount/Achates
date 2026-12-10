# Naming: the Lean names of Achates

This file lists the Lean names that Achates code and tests refer to. **Runtime** (below) is the trusted library `lean/AchatesExec`: one line for each definition, with the JVMS instruction it implements. It is the reference for the conformance cases (M1-F1), the mutant entries (M1-F4) and the emitter, none of which need to read the library's source. **Generated code** (below the runtime) gives the names of generated functions, the module layout, the shape of a method and the registry protocol that `achates run` uses (M1-T6).

## Runtime

Modules under `lean/AchatesExec/Java/` and `lean/AchatesExec/Bridge/`, all imported by `lean/AchatesExec.lean` (`import AchatesExec` gives all of them). M5's `Jdk` modules below are imported explicitly by the packages that call them. The library depends on Lean core only and holds definitions only (PLAN D7); what the definitions mean is checked in `lean/AchatesProof` and by conformance against the JVM.

| Module | Holds |
|---|---|
| `Java.Exn` | `JExn` and the predefined JDK exception classes (D11) |
| `Java.Result` | `JResult` and its instances (D2) |
| `Java.Prim` | the types `JInt`, `JLong`, `JByte`, `JShort`, `JChar`; the `int` and `long` operations (D1) |
| `Java.Conv` | `i2l`, `l2i`; from M3 `i2b`, `i2s`, `i2c` and the boundary conversions of `byte`, `short` and `char` |
| `Java.Bool` | `JBool`, `ofBool`, `toBool` (D10) |
| `Java.Cmp` | `lcmp` and the six `int` comparisons `icmpeq` to `icmple` (M2) |
| `Java.Array` | `JArray`, `JArrayRef`, `JArrayRefN`; the array operations, the three checks and the null tests (M3) |
| `Java.Field` | the field operations `getfield` and `putfield`, with a variant for each narrow type (M4) |
| `Bridge.Json` | the reader and writer of the value format (`docs/value-format.md`, D9) |
| `Bridge.Serve` | the command line of a generated model executable: the loop around the registry entries |

**Argument order.** The first argument is the JVMS's `value1`, the operand pushed first (deeper in the stack); the second is `value2`. So `Java.isub a b` is `a - b`, and in `Java.ishl a s` the value is `a` and the count `s`. The count of every shift, also of a long shift, is an `int`.

**Qualified names.** Write `Java.iadd`, and in particular `Java.toBool`: the unqualified `toBool` is the core's `ToBool.toBool` and is ambiguous wherever `Java` is opened. Generated code always writes the qualified name.

### Types

| Name | Definition | JVM type |
|---|---|---|
| `JInt` | `abbrev JInt := BitVec 32` | `int` (two's complement; the value is the bit pattern) |
| `JLong` | `abbrev JLong := BitVec 64` | `long` |
| `JByte` | `abbrev JByte := BitVec 8` | `byte`: the type of a parameter, a result and an element of a `byte[]`. Inside a body a `byte` is a `JInt` (`Java.ofByte`, `Java.toByte`, `Java.i2b`; "Arrays (M3)") |
| `JShort` | `abbrev JShort := BitVec 16` | `short`. The same Lean type as `JChar`: the operation says which it is (`saload` sign-extends, `caload` zero-extends) |
| `JChar` | `abbrev JChar := BitVec 16` | `char`, unsigned |
| `JBool` | `abbrev JBool := Bool` | `boolean` at a descriptor boundary only (D10) |

`abbrev` keeps the core's `BitVec` instances, lemmas and `bv_decide` available on these types. Print a value with `BitVec.toInt` (the signed reading); `toNat` is the unsigned one, and `#eval` shows `0x…#32`.

### Exceptions (`Java.Exn`, decision D11)

`structure JExn where cls : String; supers : List String`, with `Repr` and `DecidableEq`. `cls` is the JVM binary name with dots. `supers` lists every superclass, nearest first, ending in `java.lang.Object`. Nothing else is part of an exception: no message, no cause (`docs/value-format.md` section 7). The value format and the bridge print `cls`.

`JExn.sub (cls : String) (parent : JExn) : JExn` builds a class from its direct superclass (`⟨cls, parent.cls :: parent.supers⟩`). The twelve predefined classes are constants of type `JExn`, named by the class's simple name with the first letter in lower case:

| Constant | `cls` |
|---|---|
| `JExn.throwable` | `java.lang.Throwable` (its only superclass is `Object`) |
| `JExn.exception` | `java.lang.Exception` |
| `JExn.runtimeException` | `java.lang.RuntimeException` |
| `JExn.nullPointerException` | `java.lang.NullPointerException` |
| `JExn.arithmeticException` | `java.lang.ArithmeticException`: thrown by `idiv`, `irem`, `ldiv`, `lrem` with a zero divisor (JVMS §6.5) |
| `JExn.indexOutOfBoundsException` | `java.lang.IndexOutOfBoundsException` |
| `JExn.arrayIndexOutOfBoundsException` | `java.lang.ArrayIndexOutOfBoundsException` (subclass of `IndexOutOfBoundsException`) |
| `JExn.negativeArraySizeException` | `java.lang.NegativeArraySizeException` |
| `JExn.arrayStoreException` | `java.lang.ArrayStoreException` |
| `JExn.illegalArgumentException` | `java.lang.IllegalArgumentException` |
| `JExn.illegalStateException` | `java.lang.IllegalStateException` |
| `JExn.unsupportedOperationException` | `java.lang.UnsupportedOperationException` |

The chain of each subclass of `RuntimeException` ends with `RuntimeException`, `Exception`, `Throwable`, `Object`; that of `Exception` is `Throwable`, `Object`; that of `Throwable` is `Object`. The chains are those of the JDK's `Class.getSuperclass()` (`docs/notes/runtime-check.md`; `AchatesProof/Runtime.lean`, section 0, pins all twelve). M1 throws only `ArithmeticException`; the others are for M3 (arrays, null) and M4.

**Constructors, application classes and `Error` (M4, decision "M4-T1e").**
- **No constructor of an exception is an operation.** `new E()` and `new E(String)` of a predefined class are the constant of the class (`JExn.illegalArgumentException`), and the message is dropped before the runtime: the lifter writes no node for the constructor and none for its argument, and the statement `throw` names a class and nothing else (`docs/ir-spec.md` L35). So no Lean term holds a message, and `Object.<init>` is no step.
- **A `throw` is `.throw e`,** the result `JResult.throw e` where `e : JExn` is the value of the class: a constant of the table above for a predefined class, and for an analysed throwable class `JExn.sub "<name>" <value of its direct superclass>`, written from the `super` members of the document's class records down to a predefined constant (so `p.A$MyExn extends RuntimeException` is `JExn.sub "p.A$MyExn" JExn.runtimeException` and a class under it is `JExn.sub "p.B" (JExn.sub "p.A$MyExn" JExn.runtimeException)`). `JExn.sub`, like the twelve constants, is a value in the namespace `JExn` and no operation: it is not a `sealed def`, and nothing in `Java` is written for an exception. `cls` is the binary name that the record has, `.` between the parts of the package and `$` in nested names, which is what `Bridge.isClassName` accepts and the value format prints (`docs/value-format.md` section 7).
- **No model throws an `Error`.** An analysed class with `java.lang.Error` among its superclasses reaches no predefined class, so the lifter does not model it (`docs/ir-spec.md` 2.6), and no constant above has `Error` in its chain. `AchatesProof/Exn.lean` proves it for the twelve (`noError_predefined`) and for every class built from them (`noError_sub`: `sub c p` has none exactly when `c` is not `java.lang.Error` and `p` has none), and that a chain built by `sub` ends in `java.lang.Object` (`sub_ends_in_object`).
- **The conformance of the chains** is `AchatesProof/Runtime.lean` section 0 (the literal chains, from `Class.getSuperclass()` of the pinned JDK, by the program of `docs/notes/runtime-check.md`). A conformance case would need a class name as an operand, which the case format lacks (`docs/conformance-format.md` section 2); the harness compares the class of every exception that the operations throw (`throw` outcomes are compared by `cls`).

### The outcome type (`Java.Result`, decision D2)

`inductive JResult (α : Type u) | ok (a : α) | throw (e : JExn) | div`, with `Repr` and `DecidableEq`.

- `ok a` is a normal return, `throw e` an exception, `div` a computation that never ends. An outcome kind is never a value of the result type.
- `JResult.instMonad`, `JResult.instLawfulMonad`: `pure = ok`; `bind (ok a) f = f a`; `bind (throw e) f = throw e`; `bind div f = div`. Generated code uses `let` for a total step and `←` only for a step that can throw (PLAN §6.3).
- `JResult.instPartialOrder`, `JResult.instCCPO`, `JResult.instMonoBind`: the flat order with `div` at the bottom, which `partial_fixpoint` needs for loops and recursion (D2).
- **Rule for generated code:** every `partial_fixpoint` definition declares a result type that is `JResult _` up to reducible unfolding (an `abbrev` is fine). A `def` synonym for `JResult _`, a product of results or a plain scalar makes `partial_fixpoint` take a bottom other than `div` without any error or warning. `lean/AchatesProof/FixpointCheck.lean` provides `#assert_jresult_fixpoint f g ...`, `#assert_all_jresult_fixpoints` (every definition of the current module) and `#assert_all_jresult_fixpoints_in M N ...` (every definition of the *imported* modules `M`, `N`, ...), which fail on such a definition. A generated module imports only modules of the `AchatesExec` library and its own package (D7), so the build of generated code (M2-T3c) runs a file of its own that imports the package and `AchatesProof.FixpointCheck` and names **every module of the package** (`#assert_all_jresult_fixpoints_in Types Consts Funs Bridge Main`); see "The check on a generated package" below. The check also fails on a definition that mentions `Lean.Order.fix` and is not what `partial_fixpoint` makes (its value is not `Lean.Order.fix` at the root, nor a projection of a `mutual` block's packed definition), and the scans fail on a `partial def` or an `opaque` constant. A function of a `mutual` block whose block is in a module that is not named is checked through its block.

### `int` operations (`Java.Prim`)

| Lean name | Type | JVMS instruction | Rule |
|---|---|---|---|
| `Java.iadd` | `JInt → JInt → JInt` | `iadd` | the 32 low-order bits of the sum; wraps |
| `Java.isub` | `JInt → JInt → JInt` | `isub` | the 32 low-order bits of the difference |
| `Java.imul` | `JInt → JInt → JInt` | `imul` | the 32 low-order bits of the product |
| `Java.ineg` | `JInt → JInt` | `ineg` | two's-complement negation; `-MIN = MIN` |
| `Java.idiv` | `JInt → JInt → JResult JInt` | `idiv` | a zero divisor throws `arithmeticException`; else the quotient rounded toward zero; `MIN / -1 = MIN`, no exception |
| `Java.irem` | `JInt → JInt → JResult JInt` | `irem` | a zero divisor throws `arithmeticException`; else `a - (a / b) * b`, the sign of the dividend; `MIN % -1 = 0` |
| `Java.iand` | `JInt → JInt → JInt` | `iand` | bitwise and |
| `Java.ior` | `JInt → JInt → JInt` | `ior` | bitwise or |
| `Java.ixor` | `JInt → JInt → JInt` | `ixor` | bitwise exclusive or |
| `Java.ishl` | `JInt → JInt → JInt` | `ishl` | shift left by the low 5 bits of the count |
| `Java.ishr` | `JInt → JInt → JInt` | `ishr` | arithmetic (sign-filling) shift right by the low 5 bits of the count |
| `Java.iushr` | `JInt → JInt → JInt` | `iushr` | logical (zero-filling) shift right by the low 5 bits of the count |

### `long` operations (`Java.Prim`)

| Lean name | Type | JVMS instruction | Rule |
|---|---|---|---|
| `Java.ladd` | `JLong → JLong → JLong` | `ladd` | the 64 low-order bits of the sum |
| `Java.lsub` | `JLong → JLong → JLong` | `lsub` | the 64 low-order bits of the difference |
| `Java.lmul` | `JLong → JLong → JLong` | `lmul` | the 64 low-order bits of the product |
| `Java.lneg` | `JLong → JLong` | `lneg` | two's-complement negation |
| `Java.ldiv` | `JLong → JLong → JResult JLong` | `ldiv` | as `idiv`, on longs |
| `Java.lrem` | `JLong → JLong → JResult JLong` | `lrem` | as `irem`, on longs |
| `Java.land` | `JLong → JLong → JLong` | `land` | bitwise and |
| `Java.lor` | `JLong → JLong → JLong` | `lor` | bitwise or |
| `Java.lxor` | `JLong → JLong → JLong` | `lxor` | bitwise exclusive or |
| `Java.lshl` | `JLong → JInt → JLong` | `lshl` | shift left by the low 6 bits of the **int** count |
| `Java.lshr` | `JLong → JInt → JLong` | `lshr` | arithmetic shift right by the low 6 bits of the int count |
| `Java.lushr` | `JLong → JInt → JLong` | `lushr` | logical shift right by the low 6 bits of the int count |

### The divisor check (`Java.Prim`)

| Lean name | Type | IR node | Rule |
|---|---|---|---|
| `Java.checkDivisor` | `{w : Nat} → BitVec w → JResult Unit` | `check.divisor` (`docs/ir-spec.md` 3.3) | a divisor that is 0 *at its own width* throws `arithmeticException`; any other does nothing. `JInt` and `JLong` both fit: a `long` of 2^32 is not zero, and its low 32 bits are. It is not a JVM instruction (the JVM tests inside `idiv`); the conformance of the four division operations is that of `idiv`, `irem`, `ldiv`, `lrem`, which keep their own zero test |

### Conversions (`Java.Conv`)

| Lean name | Type | JVMS instruction | Rule |
|---|---|---|---|
| `Java.i2l` | `JInt → JLong` | `i2l` | sign extension; the value is preserved |
| `Java.l2i` | `JLong → JInt` | `l2i` | the low-order 32 bits |
| `Java.i2b` | `JInt → JInt` | `i2b` | the low 8 bits, sign-extended: -128 … 127 (M3) |
| `Java.i2s` | `JInt → JInt` | `i2s` | the low 16 bits, sign-extended: -32768 … 32767 (M3) |
| `Java.i2c` | `JInt → JInt` | `i2c` | the low 16 bits, zero-extended: 0 … 65535 (M3) |

**At the boundary of a narrow type** (`docs/ir-spec.md` 3.2.1, as `ofBool` and `toBool` are for `boolean`): a `byte`, `short` or `char` parameter is copied into an `int` on entry, and what `ireturn` returns is narrowed on the way out. They are not instructions, so they have no JVMS name; each is one line over `BitVec`.

| Lean name | Type | Rule |
|---|---|---|
| `Java.ofByte` | `JByte → JInt` | sign extension; the value is preserved |
| `Java.ofShort` | `JShort → JInt` | sign extension |
| `Java.ofChar` | `JChar → JInt` | zero extension |
| `Java.toByte` | `JInt → JByte` | the low 8 bits (JVMS §6.5 `ireturn` in a method that returns `byte`) |
| `Java.toShort` | `JInt → JShort` | the low 16 bits |
| `Java.toChar` | `JInt → JChar` | the low 16 bits |

`AchatesProof.Array` proves that they agree with the instructions: `ofByte (toByte a) = i2b a` (and the two siblings), `toByte (ofByte b) = b`, `toByte (i2b a) = toByte a`.

### The boolean boundary (`Java.Bool`, decision D10)

| Lean name | Type | Rule |
|---|---|---|
| `Java.ofBool` | `Bool → JInt` | a `Z` parameter entering a method body: `true` is 1, `false` is 0 |
| `Java.toBool` | `JInt → Bool` | an int leaving a method body as a `Z` return: the low bit, `(a &&& 1) == 1`. This is the narrowing of JVMS §6.5 `ireturn` ("the bitwise AND of value and 1"). 2 is `false`, 3 is `true`, `-1` is `true`, `MIN` is `false`: it is not "non-zero is true" |

### Comparisons (`Java.Cmp`, PLAN §8, decision "M2-T3a")

| Lean name | Type | JVMS instruction | Rule |
|---|---|---|---|
| `Java.lcmp` | `JLong → JLong → JInt` | `lcmp` | `1` when `a > b`, `0` when `a = b`, `-1` when `a < b`, as signed integers; the whole 64 bits are compared |
| `Java.icmpeq` | `JInt → JInt → Bool` | `if_icmpeq` | `true` when `a = b` |
| `Java.icmpne` | `JInt → JInt → Bool` | `if_icmpne` | `true` when `a ≠ b` |
| `Java.icmplt` | `JInt → JInt → Bool` | `if_icmplt` | `true` when `a < b`, signed |
| `Java.icmpge` | `JInt → JInt → Bool` | `if_icmpge` | `true` when `a ≥ b`, signed |
| `Java.icmpgt` | `JInt → JInt → Bool` | `if_icmpgt` | `true` when `a > b`, signed |
| `Java.icmple` | `JInt → JInt → Bool` | `if_icmple` | `true` when `a ≤ b`, signed |

- **The name is the IR's.** The `op` of the condition `cmp` (`docs/ir-spec.md` 3.2.2) is `icmpeq`, `icmpne`, `icmplt`, `icmpge`, `icmpgt` or `icmple`, and the emitter writes `if Java.<op> l r then …`. The Lean name is the mnemonic of `if_icmp<cond>` without the `if_`. A comparison is `Bool`-valued, not a `Prop`: `JInt` is a `BitVec`, whose `<` is unsigned, and a `Prop` would invite it (D1 rule 3).
- **Signed.** `icmplt (-1) 1` is `true`; `lcmp` of `4294967296` and `0` is `1` (a comparison of the low 32 bits only would say equal). The first argument is the JVMS's `value1`, so `Java.icmpgt a b` is `a > b`.
- **`ifeq` to `ifle` have no definition.** JVMS §6.5: the value "is popped from the operand stack and compared against zero. All comparisons are signed". The lifter writes `cmp(op, a, const I 0)` (`docs/ir-spec.md` L16), so each is the same definition with `0#32` as the second argument: `ifge` on `a` is `Java.icmpge a 0#32`. Conformance for them is that of the six definitions with a zero second operand.
- **A comparison of two `long`s** is a condition on `lcmp` and 0, as the JVM does it: `Java.icmplt (Java.lcmp a b) 0#32` is `a < b` on the signed values. `AchatesProof.Compare` proves the six forms (`icmplt_lcmp`, `icmple_lcmp`, `icmpgt_lcmp`, `icmpge_lcmp`, `icmpeq_lcmp`, `icmpne_lcmp`).
- **Negation and mirror.** `icmpne` and `icmpeq`, `icmpge` and `icmplt`, `icmple` and `icmpgt` are each other's negation (`docs/ir-spec.md` 3.2.2, the structurer's swap of the arms of an `if`): `AchatesProof.Compare` has `icmpne_not`, `icmpeq_not`, `icmpge_not`, `icmplt_not`, `icmple_not`, `icmpgt_not`, and `icmpgt_swap`, `icmpge_swap` (the definitions swap the operands), and `icmp_trichotomy`.
- **No comparison throws,** so none returns `JResult`, and none is a runtime operation beyond these seven names (the branch itself is an `if` of the generated code).
- **For the conformance harness** (M2-T3c): a comparison's result is a `boolean` (`Z`): `true` when the JVM takes the jump of the instruction, as `javac` compiles `if (a < b)`. `lcmp` returns an `int`. Both are checked against the JDK on the grid of `AchatesProof/JdkGridCmp.lean` (13 instructions, 8,040 rows; `docs/notes/comparisons.md`).

### Arrays (M3) (`Java.Array`, PLAN D4 and §8, decision "M3-T2")

**Types.** `lean/AchatesExec/Java/Array.lean`. These are types and a constant-free type function, not operations.

| Name | Definition | Meaning |
|---|---|---|
| `JArray α` | `abbrev JArray (α : Type u) := { l : List α // l.length ≤ 2147483647 }` | D4: an array object **as a value**: its elements, at most 2^31 - 1 of them. It has no identity: the heap of an accepted method is a forest (`docs/ir-spec.md` A10), so a copy is never told from the original |
| `JArrayRef α` | `abbrev JArrayRef (α : Type u) := Option (JArray α)` | a **reference** of the IR's array type `[<t>`: `none` is `null`. The Lean type of an IR local or parameter of array type, of an element of an array of arrays, and of what `aaload` gives |
| `JArrayRefN α k` | `abbrev` by recursion on `k`: `JArrayRefN α 0 = α`, `JArrayRefN α (k + 1) = JArrayRef (JArrayRefN α k)` | the reference type of an array of `k` dimensions over `α`: `JArrayRefN JInt 2` is `JArrayRef (JArrayRef JInt)`, an `int[][]`. The result type of `multianewarray` |

**The Lean type of each IR array type** (`docs/ir-spec.md` section 1). An element is stored as its own type (D4: "narrow element types are stored as-is"), and a `boolean[]` holds `Bool` (D10).

| IR type | Lean type | element read as | element written from |
|---|---|---|---|
| `[I` | `JArrayRef JInt` | the `JInt` | the `JInt` |
| `[J` | `JArrayRef JLong` | the `JLong` | the `JLong` |
| `[B` | `JArrayRef JByte` | the byte, sign-extended to a `JInt` | the low 8 bits of the `JInt` |
| `[S` | `JArrayRef JShort` | the short, sign-extended | the low 16 bits |
| `[C` | `JArrayRef JChar` | the char, zero-extended | the low 16 bits |
| `[Z` | `JArrayRef Bool` | 1 for `true`, 0 for `false` | the low bit (`& 1`; `true` when it is 1) |
| `[[I`, `[[[J`, … | `JArrayRef (JArrayRef JInt)`, … | the row, a `JArrayRef` (it can be `null`) | the row |

`JShort` and `JChar` are the same Lean type (`BitVec 16`), so `[S` and `[C` differ by the operation, as they do in the JVM. A `[[I` has rows of type `JArrayRef JInt`: a `null` row is representable and a read of it gives `none`, so a program that never makes one and a program that tests for one are both modeled exactly (the checker's `NULL_ELEMENTS` is about what the ownership rules can track, `docs/ownership.md`, and not about what the model can say).

**Operations.** Every line is a `sealed def` directly in the namespace `Java` (see "Sealed definitions"), so the emitter writes `_root_.Java.<name>`. An operation on a reference tests it first (`NullPointerException`) and then its index (`ArrayIndexOutOfBoundsException`), as JVMS §6.5 orders them. In the types, `a` is the array reference (`JArrayRef …`), `i` an index and `v` a value, all `JInt` unless the line says otherwise.

| Lean name | Type | JVMS instruction | Rule |
|---|---|---|---|
| `Java.iaload`, `Java.laload` | `JArrayRef JInt → JInt → JResult JInt`, `JArrayRef JLong → JInt → JResult JLong` | `iaload`, `laload` | the element |
| `Java.baload` | `JArrayRef JByte → JInt → JResult JInt` | `baload` on a `byte[]` | the byte, sign-extended |
| `Java.zaload` | `JArrayRef Bool → JInt → JResult JInt` | `baload` on a `boolean[]` | 1 or 0. The JVM has one instruction for `byte[]` and `boolean[]`; the type of the array says which, so the IR does (`docs/ir-spec.md` L23) and the Lean name does: `z` is the descriptor letter |
| `Java.caload` | `JArrayRef JChar → JInt → JResult JInt` | `caload` | the char, zero-extended |
| `Java.saload` | `JArrayRef JShort → JInt → JResult JInt` | `saload` | the short, sign-extended |
| `Java.aaload` | `{α : Type} → JArrayRef (JArrayRef α) → JInt → JResult (JArrayRef α)` | `aaload` | the row (any dimension: `α` is the type below) |
| `Java.iastore`, `Java.lastore` | `JArrayRef JInt → JInt → JInt → JResult (JArray JInt)`, `JArrayRef JLong → JInt → JLong → JResult (JArray JLong)` | `iastore`, `lastore` | the array after the store |
| `Java.bastore` | `JArrayRef JByte → JInt → JInt → JResult (JArray JByte)` | `bastore` on a `byte[]` | the low 8 bits are stored |
| `Java.zastore` | `JArrayRef Bool → JInt → JInt → JResult (JArray Bool)` | `bastore` on a `boolean[]` | the value `& 1` is stored: 2 is stored as `false`, 3 as `true` (JVMS §6.5 `bastore`) |
| `Java.castore`, `Java.sastore` | `JArrayRef JChar → JInt → JInt → JResult (JArray JChar)`, `JArrayRef JShort → …` | `castore`, `sastore` | the low 16 bits |
| `Java.aastore` | `{α : Type} → JArrayRef (JArrayRef α) → JInt → JArrayRef α → JResult (JArray (JArrayRef α))` | `aastore` | the row, which can be `none`. No `ArrayStoreException`: the lifter refuses an `aastore` that could throw it (`docs/ir-spec.md` L24) |
| `Java.arraylength` | `{α : Type} → JArrayRef α → JResult JInt` | `arraylength` | the length, a non-negative `int`; `null` throws `NullPointerException`. The IR's `alen` after its `check.nonnull` |
| `Java.newarrayZ`, `newarrayB`, `newarrayC`, `newarrayS`, `newarrayI`, `newarrayJ` | `JInt → JResult (JArray T)` with `T` = `Bool`, `JByte`, `JChar`, `JShort`, `JInt`, `JLong` | `newarray` with `atype` `T_BOOLEAN`, `T_BYTE`, `T_CHAR`, `T_SHORT`, `T_INT`, `T_LONG` | a count below 0 throws `NegativeArraySizeException`; else an array of that many zeros (`false` for `Z`). The letter is the descriptor letter of the leaf |
| `Java.multianewarrayZ`, …`B`, `C`, `S`, `I`, `J` | `JInt → (rest : List JInt) → JResult (JArray (JArrayRefN T rest.length))` | `multianewarray` over the leaf `T` | `multianewarrayI n [m, k]` is `new int[n][m][k]`: **every count is tested before anything is made** (`new int[0][-1]` throws on the pinned JVM), then each element is a new array of the next count, **and nothing is built below a count of 0** (`new int[0][Integer.MAX_VALUE]` is an empty array at no cost, on the JVM and in the model: `JArray.allocDims` tests the count before it makes the row). `multianewarrayI n []` is `newarrayI n`. The counts are `n :: rest`, so a call has two or more counts for a `multianewarray` node |
| `Java.checkNonnull` | `{α : Type} → Option α → JResult Unit` | (the IR's `check.nonnull`) | a `null` throws `NullPointerException`; any other reference does nothing. Kotlin's `Intrinsics.checkNotNull*` are this step (`docs/ir-spec.md` L29) |
| `Java.checkIndex` | `{α : Type} → JArrayRef α → JInt → JResult Unit` | (the IR's `check.index`) | `null` throws `NullPointerException`; an index that is negative or not below the length throws `ArrayIndexOutOfBoundsException`; any other does nothing |
| `Java.checkNewsize` | `JInt → JResult Unit` | (the IR's `check.newsize`) | a count below 0 throws `NegativeArraySizeException` |
| `Java.isnull`, `Java.notnull` | `{α : Type} → Option α → Bool` | `ifnull`, `ifnonnull` | the conditions `nullcmp isnull` and `nullcmp notnull`: `true` when the reference is `null`, or is not. They read no object and cannot throw |

**What is not an operation** (the emitter never writes it as `Java.<name>`, and `AchatesProof.Sealed` does not scan it): the types above; `none` (the constant `null` of an array type) and `some`; the plumbing in `namespace JArray` that the operations call (`JArray.nElems`, `filled`, `withElem`, `loadElem`, `storeElem`, `allocDims`; the names are distinctive on purpose, see below); and the exception constants `JExn.nullPointerException`, `arrayIndexOutOfBoundsException`, `negativeArraySizeException` (values, like every `JExn.*`). The proofs open the plumbing, which is an ordinary `def`, with `simp [JArray.loadElem]`; they open an operation with `Java.f_def`. **Why the plumbing has long names:** `achates affected` reads a name as standing for every runtime definition whose name ends in it, and counts an added definition as a change, so a new `JArray.length`, `JArray.set` or `JArray.read` is a change to every method and operation whose text mentions `length`, `set` or `read` (`Conformance/Main.lean` does): with those names a branch that only adds arrays made the selection of `make t0` and of `AFFECTED=1 make deep` the whole of M2 (36 operations, 4,701 methods). With `nElems`, `filled`, `withElem`, `loadElem`, `storeElem`, `allocDims` no operation is selected, and no method but the 93 that every runtime change selects (`docs/notes/arrays-m3.md`, section 3). A later addition to the runtime keeps this in mind.

- **Each operation is exact by itself**, as `idiv` is ("Division: where the check is"). The three checks are the steps that the emitter writes for the IR's `check.nonnull`, `check.index` and `check.newsize`, one step each and in statement order, so that a proof sees them; the tests inside the loads, the stores, `arraylength` and the allocations stay, so a load without a check throws exactly when the check would. `AchatesProof.Array` states it: `iaload_throw_iff` (and one for each of the 14 loads and stores): `iaload a i = .throw e ↔ checkIndex a i = .throw e`; `newarrayI_throw_iff`; `checkIndex_ok_iff`; `checkNonnull_iff`.
- **The index test is one comparison, `i.toNat < length`** (decision "M3-T2", item 2). `JInt.toNat` reads the 32 bits as unsigned, so a negative index is at least 2^31, and D4's bound keeps every length below it: no operation has a second test for the sign. `AchatesProof.Array.index_lt_iff` proves that the comparison is exactly `0 ≤ i ∧ i < length` on the signed reading, for every length. The same test is in `checkIndex`.
- **An operation that makes an array returns a `JArray`, not a `JArrayRef`**: a new array and the result of a store are never `null`. The emitter writes `some` where the value goes into a local. A store returns the new array and leaves the old value alone (an array is a value here); which local the emitter rebinds, and how a written parameter comes back out, is the emitter's rule (M3-T4b, "Generated code").
- **The order of the checks** is the JVM's (`docs/ir-spec.md` section 5, rule 8): `check.nonnull`, `check.index`, then the read or the write; `check.newsize` for every count, in order, then the allocation. The operations test in the same order, so a `null` array with a negative index throws `NullPointerException` (the pinned JVM does: `docs/notes/arrays-m3.md`).
- **Not modeled**: `OutOfMemoryError` (the assumption `no_oom`: `new int[100000][100000]` is 40 GB for the JVM, which refuses, and the model makes it, because every row is the same Lean value) and `ArrayStoreException` (above).
- **The instances.** `DecidableEq (JArray (JArrayRef (JArrayRef JInt)))` and deeper need `set_option synthInstance.maxSize 1024` in the file that asks for them (the default size limit of 128 is passed by three levels of `Option` and `Subtype`); `DecidableEq` for one and two levels does not. And the result type of `multianewarray…` is `JArray (JArrayRefN T rest.length)`, which Lean unfolds when it unifies (`Java.aaload (some t) 0#32` after `let t ← Java.multianewarrayI n [m]` elaborates) but which instance search does not see through: a statement about a result at that type states it with `show JResult (JArray (JArrayRef JInt)) from …` (`AchatesProof/Array.lean` does).
- **What `AchatesProof.Array` proves.** The index test; for every load and store the in-range value, the exception that `checkIndex` throws, the round trip (`bastore_baload`: a byte stored and loaded is `i2b` of the `int`; `castore_caload`, `sastore_saload`, `zastore_zaload`: `v &&& 1`), the frame of a store (the length and every other index stay), the ranges of a narrow load (`baload_range` …); `arraylength`; each `newarray<T>` and `multianewarray<T>` (`…_spec`: a negative count anywhere throws, otherwise the zero-filled array, with the outer length and the rows); the narrowing conversions (ranges, idempotence, `i2b_of_range`), the boundary conversions against them, and the null tests; and `#guard`s of the values that JVMS §6.5 gives. `AchatesProof/JvmArrays.lean` holds the 72 answers of the pinned JVM to a class of hand-made bytecode (`docs/notes/arrays-m3/`), each as a `#guard` on the same computation in the runtime. Conformance against the JVM (M3-T7) is what the trust rests on (`docs/notes/arrays-m3.md` has the spot checks of this task).

### Fields (M4) (`Java.Field`, PLAN §8 "Fields" and D10, decision "M4-T1e")

`lean/AchatesExec/Java/Field.lean`. The operations that the IR's place `field` stands for (`docs/ir-spec.md` 3.1: a `load` of a `field` and a `store` to one).

**What an object is here.** An object of an analysed class is a Lean **structure** that the generated package declares, one for each class ("Generated code"). A **reference** to it is `Option C` (`none` is `null`), as `JArrayRef` is for an array. A new object is the structure with every field at its zero (0, `false`, `none`): JVMS §6.5 `new`. Each operation takes the **projection** `f : C → α` of the field it reads, or the **update** `set : C → α → C` of the field it writes, as terms over the structure: `fun c => c.w` and `fun c v => { c with w := v }`. The runtime knows no class, field name or offset, so one definition serves every class. What it holds is what a field access does that a projection does not: the null test, and the narrowing of a field of a narrow type (D10).

| Lean name | Type | JVMS instruction | Rule |
|---|---|---|---|
| `Java.getfield` | `{C α : Type} → Option C → (C → α) → JResult α` | `getfield`, a field of type `int`, `long`, an array or a class | `null` throws `NullPointerException`; else `f` of the object, as it is (a field of an array or class type can hold `none`) |
| `Java.getfieldZ` | `{C : Type} → Option C → (C → Bool) → JResult JInt` | `getfield` of a `boolean` field | 1 for `true`, 0 for `false` |
| `Java.getfieldB` | `{C : Type} → Option C → (C → JByte) → JResult JInt` | `getfield` of a `byte` field | the byte, sign-extended: -128 … 127 |
| `Java.getfieldS` | `{C : Type} → Option C → (C → JShort) → JResult JInt` | `getfield` of a `short` field | the short, sign-extended |
| `Java.getfieldC` | `{C : Type} → Option C → (C → JChar) → JResult JInt` | `getfield` of a `char` field | the char, zero-extended: 0 … 65535 |
| `Java.putfield` | `{C α : Type} → Option C → (C → α → C) → α → JResult C` | `putfield`, a field of type `int`, `long`, an array or a class | `null` throws `NullPointerException`; else the object after the store: `set` of the object and the value, as it is |
| `Java.putfieldZ` | `{C : Type} → Option C → (C → Bool → C) → JInt → JResult C` | `putfield` of a `boolean` field | the low bit of the `int` is stored (`true` when it is 1): 2 is stored as `false`, 3 as `true`, -1 as `true` (JVMS §6.5 `putfield`) |
| `Java.putfieldB` | `{C : Type} → Option C → (C → JByte → C) → JInt → JResult C` | `putfield` of a `byte` field | the low 8 bits of the `int` |
| `Java.putfieldS` | `{C : Type} → Option C → (C → JShort → C) → JInt → JResult C` | `putfield` of a `short` field | the low 16 bits of the `int` |
| `Java.putfieldC` | `{C : Type} → Option C → (C → JChar → C) → JInt → JResult C` | `putfield` of a `char` field | the low 16 bits of the `int` |

Every line is a `sealed def` directly in the namespace `Java` (see "Sealed definitions"), so the emitter writes `_root_.Java.<name>`. The 10 operations are the 10 names in the table.

**Which operation for which field.** By the IR type of the field (`docs/ir-spec.md` 2.6): `I` and `J` are `getfield` and `putfield` over a field of `JInt` and `JLong`; `Z`, `B`, `S`, `C` are the variant of that letter over a field of `Bool`, `JByte`, `JShort`, `JChar` (the types of "Types"); `[<t>` is `getfield` and `putfield` over a field of `JArrayRef T'` (the table of "Arrays (M3)"); a class type is `getfield` and `putfield` over a field of the type that M4-T4a gives it. A narrow field is stored as its own type, as the element of a `byte[]` is (D4): the structure holds a `BitVec 8` or a `Bool`, and the operation widens it on a read and narrows on a write, so a value read is always the `int` the JVM's `getfield` pushes and a value written is always narrowed as the JVM's `putfield` stores it.

- **Each operation is exact by itself,** as the array operations are ("Arrays (M3)"). The reference is tested first, so `putfield` on `null` throws whatever the value is, and `getfield` on `null` throws without a `check.nonnull` before it. The IR's `check.nonnull` before a field access is a step of its own, `Java.checkNonnull`, that the emitter still writes: a proof sees it, and the operation after it cannot throw. `AchatesProof.Field` states it: `getfield_throw_iff_checkNonnull` (and `putfield_…`): a `getfield` throws exactly when `checkNonnull` of the same reference does. Each operation is `.throw NullPointerException` on `none` and `.ok …` on `some c` (`getfield_none`, `getfield_some`, and the same for the nine others), so the exception is `NullPointerException` and nothing else (`getfield_throw_iff`), and none ends in `div`.
- **A write returns the object after it.** The old object is left alone (an object is a value, `docs/ownership.md` section 2), as a store into an array returns the new array. The emitter writes `some` where the object goes into a root or a local, and the root or local it rebinds is its rule (M4-T4a).
- **The narrowing is the boundary conversion of the type.** `Java.getfieldB (some c) f` is `.ok (Java.ofByte (f c))`, `Java.putfieldB (some c) set v` is `.ok (set c (Java.toByte v))`, and the same for `Z` (`ofBool`, `toBool`), `S` and `C`; `AchatesProof.Field` proves each (`getfieldB_some` …, `putfieldB_some` …). So a store and a read of the same field give the narrowing instruction of the type (`putfieldB_getfieldB`: `i2b`, with `i2s` and `i2c`; `putfieldZ_getfieldZ`: `v & 1`), and a store leaves every other field alone (`putfield_frame` …), under the two laws that `fun c v => { c with w := v }` and `fun c => c.w` satisfy by `rfl`.
- **D10 for a field.** JVMS §6.5 names the narrowing of `putfield` for a `boolean` field only ("the int value is narrowed by taking the bitwise AND of value and 1"). For `byte`, `short` and `char` it names none, and the pinned HotSpot keeps the low bits there, as an array store does: standing condition 1 of `docs/promise/assumptions.md` assumes that, and `docs/notes/ir-spec-m4.md` section 2 has the probe. The conformance case of M4-T1f records it for all four types.
- **Not modeled:** the initialization of the object's class (the assumption `clinit_ok`), the access rules (a `private` field read from outside is a verification error of the class file, never a run), and a store to a `final` field outside a constructor (the lifter links it only inside one, `docs/ir-spec.md` L32).

**What is not an operation** (the emitter never writes it as `Java.<name>`, and `AchatesProof.Sealed` does not scan it): the structure of a class, its fields, the projections and updates above, `some` and `none`, and the plumbing in `namespace JField` that the operations call (`JField.loadField`, `storeField`; the names are long on purpose, as `JArray`'s are, see "Arrays (M3)"). A **constructor** of an analysed class is a function of the generated package, never an operation ("Carried from M3-D2": a class's own methods are not runtime operations), and **`new`** is no operation either: it is the structure at its zeros, which the emitter writes (M4-T4a). **`Object.<init>` is no step:** the lifter writes nothing for it (D11, `docs/ir-spec.md` L33). The default values are therefore the emitter's to write, and the differential tests them on every method that reads a field that it did not write; `AchatesProof.Field` pins the reads of a new object on a structure with a field of each type.

**For the conformance harness (M4-T1f).** The case format has no object type (`docs/conformance-format.md` section 2), so a case for a field operation is a **store and read-back round trip** on a class with one field of the type, which is also what D10's conformance case asks: the Lean side applies `putfield<L>` and then `getfield<L>` to a structure with that one field, the JVM side runs `putfield` and `getfield` on a generated class of the same shape, and the values compared are the `int` operand and the `int` read back. For the `null` object, the stem would be an operation on the null reference. The stems and their rows are `docs/conformance-format.md` section 3's to give; the Lean names are the ten above. `Java.getfield` and `Java.putfield` over `int`, `long` and a reference are the same definition at three types, as `aaload` is at every dimension, and are checked by the differential on the methods that use them.

### JDK models (M5; M5-T2a)

`docs/ir-spec.md` 7.2 gives E1–E3 and the 29 admitted JVM rows; 5.2 of
`docs/ownership.md` gives their summaries and write-backs. The modules are
`lean/AchatesExec/Jdk/{System,Math,Integer,Long,Arrays}.lean`, one per
class (PLAN §5). Each public model name below is a `sealed def` in its
`Jdk.<Class>` namespace. Its `.real`, `.holder : Java.Sealed @…real` and
`@[csimp]` `.csimp` theorem have exactly the form of "Sealed definitions";
its `_def` equation is in `AchatesProof`, not the executable library.
`AchatesProof.Sealed` extends its companion, assumption and compiler-table
checks to these namespaces and includes a kernel probe for a JDK model.
Conformance runs compiled models, so it tests the `.real` definition
selected by the proved compiler substitution. None of these models is
`partial_fixpoint` or returns `div`: their termination arguments are 7.2's.

Every type below returns `JResult`, even a scalar row that always succeeds.
Arguments follow JVM parameter order. `A_T` abbreviates `JArrayRef E_T`,
where `E_I = JInt`, `E_J = JLong`, `E_B = JByte`, `E_S = JShort`,
`E_C = JChar`, `E_Z = Bool`. Lowercase suffixes spell the descriptor letter.
The model names are fixed, independent of overloads in a user's document.

| JVM row (`java.lang` unless `Arrays`) | Lean model | Type | Conformance op |
|---|---|---|---|
| `System.arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V` | `Jdk.System.arraycopy` | `{α : Type} → JArrayRef α → JInt → JArrayRef α → JInt → JInt → JResult (JArrayRef α)` | `jdk_arraycopy_i`, `jdk_arraycopy_j`, `jdk_arraycopy_b`, `jdk_arraycopy_s`, `jdk_arraycopy_c`, `jdk_arraycopy_z` |
| `Math.abs(I)I` | `Jdk.Math.abs_i` | `JInt → JResult JInt` | `jdk_math_abs_i` |
| `Math.abs(J)J` | `Jdk.Math.abs_j` | `JLong → JResult JLong` | `jdk_math_abs_j` |
| `Math.min(II)I` | `Jdk.Math.min_i` | `JInt → JInt → JResult JInt` | `jdk_math_min_i` |
| `Math.min(JJ)J` | `Jdk.Math.min_j` | `JLong → JLong → JResult JLong` | `jdk_math_min_j` |
| `Math.max(II)I` | `Jdk.Math.max_i` | `JInt → JInt → JResult JInt` | `jdk_math_max_i` |
| `Math.max(JJ)J` | `Jdk.Math.max_j` | `JLong → JLong → JResult JLong` | `jdk_math_max_j` |
| `Integer.numberOfLeadingZeros(I)I` | `Jdk.Integer.numberOfLeadingZeros` | `JInt → JResult JInt` | `jdk_integer_nlz` |
| `Integer.numberOfTrailingZeros(I)I` | `Jdk.Integer.numberOfTrailingZeros` | `JInt → JResult JInt` | `jdk_integer_ntz` |
| `Integer.bitCount(I)I` | `Jdk.Integer.bitCount` | `JInt → JResult JInt` | `jdk_integer_bitcount` |
| `Integer.rotateLeft(II)I` | `Jdk.Integer.rotateLeft` | `JInt → JInt → JResult JInt` | `jdk_integer_rotl` |
| `Integer.rotateRight(II)I` | `Jdk.Integer.rotateRight` | `JInt → JInt → JResult JInt` | `jdk_integer_rotr` |
| `Long.numberOfLeadingZeros(J)I` | `Jdk.Long.numberOfLeadingZeros` | `JLong → JResult JInt` | `jdk_long_nlz` |
| `Long.numberOfTrailingZeros(J)I` | `Jdk.Long.numberOfTrailingZeros` | `JLong → JResult JInt` | `jdk_long_ntz` |
| `Long.bitCount(J)I` | `Jdk.Long.bitCount` | `JLong → JResult JInt` | `jdk_long_bitcount` |
| `Long.rotateLeft(JI)J` | `Jdk.Long.rotateLeft` | `JLong → JInt → JResult JLong` | `jdk_long_rotl` |
| `Long.rotateRight(JI)J` | `Jdk.Long.rotateRight` | `JLong → JInt → JResult JLong` | `jdk_long_rotr` |
| `java.util.Arrays.fill([II)V` | `Jdk.Arrays.fill_i` | `A_I → JInt → JResult A_I` | `jdk_arrays_fill_i` |
| `java.util.Arrays.fill([JJ)V` | `Jdk.Arrays.fill_j` | `A_J → JLong → JResult A_J` | `jdk_arrays_fill_j` |
| `java.util.Arrays.fill([BB)V` | `Jdk.Arrays.fill_b` | `A_B → JByte → JResult A_B` | `jdk_arrays_fill_b` |
| `java.util.Arrays.fill([SS)V` | `Jdk.Arrays.fill_s` | `A_S → JShort → JResult A_S` | `jdk_arrays_fill_s` |
| `java.util.Arrays.fill([CC)V` | `Jdk.Arrays.fill_c` | `A_C → JChar → JResult A_C` | `jdk_arrays_fill_c` |
| `java.util.Arrays.fill([ZZ)V` | `Jdk.Arrays.fill_z` | `A_Z → Bool → JResult A_Z` | `jdk_arrays_fill_z` |
| `java.util.Arrays.copyOf([II)[I` | `Jdk.Arrays.copyOf_i` | `A_I → JInt → JResult A_I` | `jdk_arrays_copyof_i` |
| `java.util.Arrays.copyOf([JI)[J` | `Jdk.Arrays.copyOf_j` | `A_J → JInt → JResult A_J` | `jdk_arrays_copyof_j` |
| `java.util.Arrays.copyOf([BI)[B` | `Jdk.Arrays.copyOf_b` | `A_B → JInt → JResult A_B` | `jdk_arrays_copyof_b` |
| `java.util.Arrays.copyOf([SI)[S` | `Jdk.Arrays.copyOf_s` | `A_S → JInt → JResult A_S` | `jdk_arrays_copyof_s` |
| `java.util.Arrays.copyOf([CI)[C` | `Jdk.Arrays.copyOf_c` | `A_C → JInt → JResult A_C` | `jdk_arrays_copyof_c` |
| `java.util.Arrays.copyOf([ZI)[Z` | `Jdk.Arrays.copyOf_z` | `A_Z → JInt → JResult A_Z` | `jdk_arrays_copyof_z` |

`System.arraycopy` is one polymorphic model for one JVM row, specialized
only to E2's six primitive types in generated code. Conformance uses six
monomorphic operations for that model; the table has 29 public models and
34 operations. Their case filenames are `<op>.case`. Arraycopy operands
are source array, source position, destination array, destination position,
length; `fill` operands are array, value; `copyOf` operands are array,
new length. M5-T3 defines their array value syntax in the conformance
format, with same-array cases represented explicitly so the JVM receives
one identity. Normal outputs compare the returned fresh array or updated
destination/filled array; exceptional outputs compare the exact class.
No conformance case asserts an exception's post-state, which v0.1 leaves
unspecified. Every model exception nevertheless precedes any write here.

**Behaviour on the pinned JDK.** These rules are for total models over the
represented inputs, under the existing words, and not API exception
superclasses substituted for the pinned JVM's classes.

- `abs` uses signed values and wrapping negation: `abs(MIN) = MIN` at both
  widths. `min`/`max` compare signed values and return the selected operand.
- Zero counts at zero are 32 for `Integer` and 64 for `Long`. `bitCount`
  counts the ones in the fixed-width representation; negative operands
  are not absolute values. The count results are `JInt`. Rotations use
  the distance's low 5 or 6 bits, including negative distances, and
  preserve every bit. All sixteen scalar models return `ok`.
- `arraycopy` tests source and destination nulls before ranges. Otherwise
  require `length ≥ 0`, each position ≥ 0 and ≤ its array length, and
  `length ≤ arrayLength - position` for both arrays, using mathematical
  integers after signed decoding. Failure is
  `JExn.arrayIndexOutOfBoundsException`, a negative length, huge position
  or overflowing 32-bit position-plus-length included. Zero length still
  validates both positions. Success copies a saved source slice into the
  destination and returns that updated reference only. Equal paths and
  overlap use `docs/ownership.md` 5.2. The generic model does no run-time
  type test: its same `α` and E2 are the primitive type check; unequal
  primitive JVM types throw `ArrayStoreException` and gain no link.
- Whole-array `fill` tests null, then replaces every element with its
  boundary-typed value and returns the updated reference. It succeeds for
  an empty array. No range form has a model. The emitter converts the IR's
  in-range `I` narrow argument with `Java.toByte`, `toShort`, `toChar` or
  `toBool` before calling the corresponding model; this preserves its
  value rather than granting permission for an out-of-range call.
- `copyOf` tests null before negative requested length, which gives
  `JExn.negativeArraySizeException`. Success allocates a fresh array of
  exactly that length, copies the first `min(oldLength, newLength)` cells
  and pads with the element's zero (`false` for `Z`). Equal length and
  zero still allocate a fresh footprint. A requested size over the VM's
  limit may give `OutOfMemoryError` at every heap size: `no_oom` excludes
  that execution; it is no modeled exception or passing JVM conformance row.

`NullPointerException` uses `JExn.nullPointerException`. No model throws
an `Error`. The image listing and native/implicit exception reasons are
7.2's; M5-T3 runs the JVM side interpreted and compiled with intrinsics.

**Calls and imports.** Generated calls use fully qualified names
`_root_.Jdk.<Class>.<model>`. A void model that writes returns just the
updated array reference, with no artificial `Unit` component; the emitter
writes it back once at the destination path. `copyOf`'s reference is its
return value, with no source write-back. Reuse the existing call/root forms
of "Objects, calls and exceptions (M4)"; equal-path `arraycopy` reads the
source value before rebinding the destination root.

A package with no JDK call retains its five module texts and lakefile
bytes. A `Funs` with a JDK call additionally imports only the
`AchatesExec.Jdk.<Class>` modules its emitted calls need, in class-name
order. These modules reuse the existing types, result and exception values;
they add no change to `Java.Exn`, `Java.Result`, `Java.Prim` or the bridge.
Build them with the runtime in M5-T2b; no proof import enters generated
code. The additional imports leave room for M5's planned import-closure
reducer, without changing today's whole-runtime keys.

### The external template (M5)

The emitter owns `JdkExternal_Template.lean` (IR 7.2), handed to
`achates lean` with the generated modules. For a new file, emit a header
and entries as Lean line comments only. Select entries by IR 7.2's rule:
apply `R` (replace each U+0000–U+001F or U+007F–U+009F control character
with U+FFFD) to every `UNKNOWN_EXTERNAL` detail in refused IR records or
rejected entries of the checker's answer, then exclude every key obtained
by applying `R` to a lifted or refused id in `methods`. No class path,
provenance or package-name test is needed. Each selected key is the
reason-detail spelling, including its descriptor; it need not be an
exact JVM id after replacement. Equal keys get one entry with their
combined sites; any match to a recorded key suppresses the entry even
when an absent callee shares that key. This applies to raw checker
details too (IR 7.2), without changing the input records or manifest.

Within an entry, deduplicate sites by the original caller id, `at` and
`line`, then sort by caller id, `at`, `line` (absent positions sort before
present ones; positions sort numerically). Entries sort by key; keys and
original caller ids sort by ascending UTF-8 bytes before escaping.
Print one `-- site: caller=… at=… line=…` line per tuple, with decimal
positions and `-` for an absent position. For metadata, double each
backslash and print every scalar outside U+0020–U+007E as `\u{HEX}`, with
uppercase hexadecimal digits and no leading zeros. Leave other printable
ASCII unchanged. Thus CR/LF never end a comment early, literal escape
text stays distinct from escaped scalars, and a block-comment terminator
in a line comment stays inert. For example:

```lean
-- Achates external template; entries are comments for user models.
-- callee detail: java.lang.Integer#sum(II)I
-- reason: UNKNOWN_EXTERNAL
-- site: caller=p.C#f(II)I at=2 line=-
-- model: user supplies receiver, types, reads and writes
```

The four entry lines shown above are the form, with one or more site
lines. The header is the first line shown. A replaced name prints, for
example, `-- callee detail: review.Gone#m\u{FFFD}(I)I`; a caller whose
original name has U+0085 prints `caller=review.C#f\u{85}(I)I`. The callee
line preserves the selected key, with visible escapes; it never recovers
the original characters from U+FFFD.

Print no inferred Lean signature or type. JVMS §4.3.3's descriptor omits
the receiver and cannot decide whether a callee is static. Even when all
descriptor types have model representations, the user must determine the
receiver and effects before supplying a model. A constructor entry uses
the same form: its callee detail retains `<init>` and its descriptor's
`V`; the model line still asks the user for the receiver representation,
types, reads and writes. No `Unit` return or receiver write-back is
inferred from `V`. Unsupported descriptor types also require a user
representation; never invent a Lean type or active declaration.

A target failing E2 gets an entry even if another call of the same row
links successfully, provided its key is absent from IR 7.2's `D`. An
unknown callee outside the run set gets an entry under that same condition;
a recorded callee's key gets none, even if refused or unlinked. A package
with no selected keys needs no template file. Preserve any existing file
at the template output path byte for byte, including a template generated
by an earlier run; this is what "user copy" means. Regeneration requires
the user to remove or relocate that file first. The module forbidden-word
scan covers
`Types`, `Consts`, `Funs`, `Bridge`, `Main` exactly as before. For a newly
emitted template, separately check that every nonblank line is a `--`
comment; do not scan callee comments as executable modules. An existing
user copy may hold the user's declarations and is not checked as
Achates-generated code. Both forms stay outside the lakefile's roots and
all generated imports, and no accepted function calls an entry in them.

### Unsigned boundaries and external rows (M6)

KU4 (`docs/ir-spec.md` 2.3, 4; `docs/ownership.md` 3) changes no runtime representation. The Lean type for an unsigned `B`, `S`, `I` or `J` parameter, return or instance field is respectively `JByte`, `JShort`, `JInt` or `JLong`: the same `BitVec 8`, `16`, `32` or `64` as its signed carrier. No new type alias is needed. If a later presentation names one, it must be an `abbrev` of that type, never a distinct `def` or structure. Inside the method the ordinary access types and operations still apply, so a narrow boundary value sign-extends to `JInt` and narrows on return/store as before. The field's unsigned flag is read from its own class record, and a call result's from its target's return flag; none changes the operation.

The value codec keeps `docs/value-format.md`'s descriptor spellings and reads/prints the same bits; the flag grants no new accepted decimal spelling or range. `BitVec.toNat` is the mathematical unsigned reading used to specify the rows and choose edge bit patterns; it is not an instruction to switch a signed JVM carrier's JSON to a positive unsigned number. This is `same-behavior.md` 2's existing unsigned comparison, with no promise change. Unsigned typealiases and extension receiver slots use the metadata text's exact matching; an unmatched bridge, companion field or synthetic member keeps its descriptor type.

The M6 extension below is separate from the M5 table, which remains the 29 models and 34 operations that its reviewer reads. The J modules are `AchatesExec/Jdk/Integer.lean` and `Long.lean`. K's module is `AchatesExec/Jdk/Kotlin.lean`, namespace `Jdk.Kotlin`; its names identify exact rows, not the compiler's name hashes. Every model is a `sealed def`, with `.real`, `.holder`, the proved `@[csimp]` substitution and its equation in `AchatesProof` as above. The `AchatesProof.Sealed` scan covers these names too. Each returns `JResult`, including identities and comparisons, and takes parameters in JVM order; none has a heap write-back or returns `div` inside A. Section 4 of the IR spec gives each row's JVM result and its finite-path argument.

| JVM row | Lean model | Type | Conformance op |
|---|---|---|---|
| `java.lang.Integer.divideUnsigned(II)I` | `Jdk.Integer.divideUnsigned` | `JInt → JInt → JResult JInt` | `jdk_integer_divide_unsigned` |
| `java.lang.Integer.remainderUnsigned(II)I` | `Jdk.Integer.remainderUnsigned` | `JInt → JInt → JResult JInt` | `jdk_integer_remainder_unsigned` |
| `java.lang.Integer.compareUnsigned(II)I` | `Jdk.Integer.compareUnsigned` | `JInt → JInt → JResult JInt` | `jdk_integer_compare_unsigned` |
| `java.lang.Integer.toUnsignedLong(I)J` | `Jdk.Integer.toUnsignedLong` | `JInt → JResult JLong` | `jdk_integer_to_unsigned_long` |
| `java.lang.Long.divideUnsigned(JJ)J` | `Jdk.Long.divideUnsigned` | `JLong → JLong → JResult JLong` | `jdk_long_divide_unsigned` |
| `java.lang.Long.remainderUnsigned(JJ)J` | `Jdk.Long.remainderUnsigned` | `JLong → JLong → JResult JLong` | `jdk_long_remainder_unsigned` |
| `java.lang.Long.compareUnsigned(JJ)I` | `Jdk.Long.compareUnsigned` | `JLong → JLong → JResult JInt` | `jdk_long_compare_unsigned` |
| `kotlin.UInt.constructor-impl(I)I` | `Jdk.Kotlin.uintConstructor` | `JInt → JResult JInt` | `kotlin_uint_constructor` |
| `kotlin.ULong.constructor-impl(J)J` | `Jdk.Kotlin.ulongConstructor` | `JLong → JResult JLong` | `kotlin_ulong_constructor` |
| `kotlin.UByte.constructor-impl(B)B` | `Jdk.Kotlin.ubyteConstructor` | `JByte → JResult JByte` | `kotlin_ubyte_constructor` |
| `kotlin.UShort.constructor-impl(S)S` | `Jdk.Kotlin.ushortConstructor` | `JShort → JResult JShort` | `kotlin_ushort_constructor` |
| `kotlin.jvm.internal.Intrinsics.compare(II)I` | `Jdk.Kotlin.compare_i` | `JInt → JInt → JResult JInt` | `kotlin_intrinsics_compare_i` |
| `kotlin.UnsignedKt.uintCompare(II)I` | `Jdk.Kotlin.uintCompare` | `JInt → JInt → JResult JInt` | `kotlin_uint_compare` |
| `kotlin.UnsignedKt.ulongCompare(JJ)I` | `Jdk.Kotlin.ulongCompare` | `JLong → JLong → JResult JInt` | `kotlin_ulong_compare` |

Conformance passes ordinary descriptor carriers: for example the UByte high-bit patterns use −128 and −1 as byte inputs. Zero-divisor cases for all four divide/remainder rows throw `java.lang.ArithmeticException`; callers bind the fallible call once with `←`, without an extra divisor guard. Exact comparison results are the pinned methods' −1, 0 or 1, as section 4 states; the Intrinsics row itself is signed. Each row's conformance operation is distinct even when its result agrees with another row, so tests name the JVM code they compare. The J operations become available with their models/runner. K's names are fixed for cases to be written now; no accepted package imports or calls those models before approved v4 and K activation. There is no K operation for `Intrinsics.compare(JJ)I` or another closure edge.

An unsigned parameter commonly mangles a JVM method name (`addI-feOb9K0`, `arrSize--ajY-9A`), whereas an unsigned return alone need not (`retOnly`). Such ids pass IR 2.2 and `--entry`; the existing name rules quote the Lean component in guillemets (`«addI-feOb9K0»`) and retain overload suffixes. Fixture `-*` selectors already cover the hash. No hash inference, name-pattern row link or new naming exception is added. Packages with no M6 construct retain their earlier modules, imports and bytes.

### Sealed definitions (`Java.Sealed`, decision "D2 sealed", spike M3-D2spike)

Every operation above is declared with `sealed def` (`lean/AchatesExec/Java/Sealed.lean`), so that Lean's kernel cannot unfold an application of it. Inside a `partial_fixpoint` definition the kernel reduces the first argument of a `bind`; an operation that it can open (`Java.checkDivisor (Java.iadd p 1000000#32)`) is reduced down to `Nat.add (toNat p) 1000000`, one unit at a time (`docs/notes/emitter-m2.md`, item 3). The decision is "D2 sealed" (item 2: every operation of the runtime is a `sealed def`), the spike behind it is M3-D2spike, and `docs/notes/d2-spike.md` has the measurements. `sealed def f binders : ty := body` declares:

| Name | What it is |
|---|---|
| `Java.f` | the name that generated text writes (`_root_.Java.iadd`); the type and the arguments are those of `body`. It is `(Java.f.holder).val`, so the kernel's reduction of `Java.f x` stops at the holder |
| `Java.f.real` | the definition, an ordinary `def` with `binders` and `body`. **The compiled code of a model runs this**: `Java.f.csimp` makes the compiler replace `Java.f` by it, so the text of the definition is what conformance tests (`achates conformance`) and what a model executes |
| `Java.f.holder` | an `opaque` constant of type `Java.Sealed @Java.f.real`: a value and the proof that it is `Java.f.real`. The kernel never unfolds an opaque constant |
| `Java.f_def` | the theorem `Java.f x = body`, for proofs: `rw [Java.iadd_def]`, `simp only [Java.iadd_def]` (also before `bv_decide`). It is **not in `AchatesExec`** (D7: definitions only): `seal_equations` (`AchatesProof/SealedEquations.lean`) declares one for every holder, and a proof module imports `AchatesProof.SealedEquations` |
| `Java.f.csimp` | the `@[csimp]` theorem `@Java.f = @Java.f.real`: the one theorem of the library, which has to be in it (the compiler reads it where a model is compiled) |

- **What a proof can no longer do.** `decide`, `rfl`, `unfold Java.f` and `simp [Java.f]` do not see through `Java.f` (the kernel and `unfold` stop at the holder); `bv_decide` treats `Java.f a b` as an unknown value. Every proof that opens a primitive says so with `Java.f_def`.
- **What it adds to the trusted base.** Nothing: the holder is an `opaque` declaration with a value (it is not an assumption), the equation and the `csimp` theorem are theorems of the kernel, and `AchatesProof/Sealed.lean` checks on the built library that every definition directly in the namespace `Java` has the four companions, that the equation (`Java.f_def`, from `seal_equations`) and the `csimp` theorem depend on no global assumption that `Java.f.real` does not, that the compiler's replacement table holds `Java.f` and `Java.f.real`, and that the kernel does not reduce `Java.iadd 1#32 2#32` to `3#32` while it does reduce `Java.iadd.real 1#32 2#32` (five probes: the fifth is `Java.iaload` on a three-element array, an operation that tests its index). From M3-T2 it also scans every `opaque` constant of the library (a constant of a module of `AchatesExec`, in any namespace): each must be a holder `Java.f.holder : Java.Sealed @Java.f.real` with the value `⟨@Java.f.real, _⟩`, and an `opaque Java.f : T` with no value, which the first checks do not start from, fails there. The count of operations is pinned (87 at M4-T1e: 36 of M1 and M2, the 41 of "Arrays (M3)" and "Conversions", and the 10 of "Fields (M4)"); the fifth probe of the kernel check is joined by a sixth, `Java.getfield` with a lambda as its argument (an operation that takes a function: the projection of a field).
- **M5's models.** The same scan and equation generation cover each `Jdk.<Class>` namespace. The count is now 116: the 87 Java operations plus 29 admitted JDK models. A seventh kernel probe uses overlapping `Jdk.System.arraycopy`; it stops at the public holder while its real definition computes the updated array. Every JDK model has its compiler replacement and equation checked by the same rules, and every opaque constant of `AchatesExec` is still scanned.
- **Names.** A definition directly under `Java` must be sealed (the check fails the build on a plain `def`), so a runtime operation of M3 and after, whatever it computes, is written with `sealed def`; M3's array operations are ("Arrays (M3)"), and so are M4's field operations ("Fields (M4)"). The plumbing that an operation calls (`JArray.loadElem`) is not an operation and is an ordinary `def` outside `Java`. The names `Java.f.real`, `.holder`, `.csimp`, `Java.f_def` and `Java.Sealed` join `Java.f` as names that a class of the program could meet; a clash is an error of Lean ("already declared") and so a failure of the build of generated code, as for `Java.f` (see "What the emitter cannot see").

### The value format's reader and writer (`Bridge.Json`, decision D9)

The Lean side of `docs/value-format.md` (`achates-value/0.1`): what generated `Main` modules and the conformance runner use to read an input line and write an outcome line. It imports `Init`, the arrays of `Java.Array` (for the typed layer) and `Std.Data.HashSet` (the test that a member name occurs once in an object), and nothing of the `Lean` package. Since M3-T16b it reads and writes `B`, `S`, `C`, arrays of every primitive type, `void` outcomes and `post` (decision "M3-T16b"). Every name is in the namespace `Bridge`, except the JSON reader, which is in `Bridge.Json`. A line is given **without its `\n`**; a function that writes returns the line without one.

**Types and values.**

| Name | Meaning |
|---|---|
| `Bridge.Ty` | `bool`, `byte`, `short`, `char`, `int`, `long` (the descriptors `Z`, `B`, `S`, `C`, `I`, `J`) and `arr (elem : Ty)` (`arr (arr int)` is `[[I`; `Ty.maxDims` = 30 dimensions, so that a line stays inside the 32 levels of nesting). `Ty.spelling : Ty → String` is the whole descriptor; `Ty.descriptor : Ty → Char` is its first character (`[` for any array), kept because `lean/Conformance/Main.lean` builds the descriptor of an operation from it: use `spelling`. `Ty.ofDescriptor : Char → Except ValueError Ty` reads one letter. `Ty.ofDescriptors : String → Except ValueError (List Ty)` reads a string of descriptors, arrays included (`"IJ[I[[B"`); `Ty.ofSpelling` reads exactly one type; `Ty.ofReturn` reads a return part (`V` is `none`, `void`). Any other descriptor (`F`, `D`, `L...;`, `V` as a parameter, more than 30 dimensions, a `[` with nothing after it) is `unsupported-type` |
| `Bridge.Val` | `bool (b : Bool)`, `byte (v : JByte)`, `short (v : JShort)`, `char (v : JChar)`, `int (v : JInt)`, `long (v : JLong)`, `arr (elem : Ty) (items : List Val)` and `null (elem : Ty)` (the null array of type `arr elem`); `Val.ty`. A value carries its element type, so that `Val.arr .int []` and `Val.arr .long []` are two values (the line `[]` is one text). `DecidableEq` and `Repr` are written by hand (the derived ones do not apply to a type that contains itself in a `List`, and a derived `Repr` would be an `opaque` constant) |
| `Bridge.FailCode` | `stackOverflow`, `outOfMemory`, `crash`, `badClassName`: the closed set of `fail` codes; `FailCode.id` is the spelling, `FailCode.ofId` reads it |
| `Bridge.Outcome` | `ok (value : Option Val) (post : List Val)` (value `none` for a `void` method; `post` holds the updated arrays of the written parameters, in parameter order, `[]` when none is written), `throw (cls : String)`, `timeout`, `div`, `fail (code : FailCode)`. An outcome kind is never a value of the result type |
| `Bridge.ErrorId`, `Bridge.ValueError` | the thirteen errors of section 9 of the format (`syntaxError`, `duplicateMember`, `version`, `unknownMember`, `missingMember`, `arity`, `typeMismatch`, `numberFormat`, `range`, `badClassName`, `badOutcome`, `badFailCode`, `unsupportedType`); `ErrorId.id` is the spelling of the vectors, `ErrorId.ofId?` reads it; `ValueError` is an id and a detail, `ValueError.message` is `id: detail` |

**Dynamic functions**, for callers that know the types only at run time (the vector check, the conformance runner):

| Name | Type | Rule |
|---|---|---|
| `Bridge.decodeInput` | `List Ty → String → Except ValueError (List Val)` | an input line against the parameter types |
| `Bridge.decodeOutcome` | `Option Ty → List Ty → String → Except ValueError Outcome` | an output line; the return type (`none`: `void`; for an array type `ok:null` is the null array) and the types of the written parameters (`[]` when none) |
| `Bridge.encodeInput` | `List Val → String` | the canonical input line |
| `Bridge.encodeOutcome` | `Outcome → String` | the canonical output line. A `throw` whose class name is not an ASCII binary name (`Bridge.isClassName`) is written as `{"fail":"bad-class-name"}`: the writer never prints a line the reader rejects |
| `Bridge.Json.parse` | `String → Except ValueError Json.Node` | the strict JSON reader the two decoders use |

Reading is strict: a value outside its type is `range` (`Bridge.intOfInteger`, `longOfInteger`, `byteOfInteger`, `shortOfInteger` and `charOfInteger` test the range before the `BitVec` is made; `AchatesProof/Bridge.lean` and `BridgeM3.lean` prove `v.toInt = i` (`v.toNat = i` for a `char`) for every value that is read), `null` is an element of no array of primitives (`type-mismatch`) and a row of an array of arrays, and a line that is not exactly a line of the format is one of the errors, never a value. A value that was read has the type it was read against, all the way down (`readVal_hasTy`). JSON member parsing and duplicate detection take time proportional to the member count; typed object decoding additionally looks up each declared field. The order in which errors are found, and every spelling the reader accepts or refuses, are in the module documentation of `Bridge/Json.lean` and in the vector file.

**Typed functions, by Lean type** (M1 and M2), for generated code that knows the types statically. The classes are chosen by the Lean type of the parameters, so they read `Bool`, `JInt` and `JLong` only: `JShort` and `JChar` are one Lean type (`BitVec 16`) and a class could not tell a `short` from a `char`, so there is no instance for any narrow type, on purpose (`tests/fixtures/review/M1-T4b/Props.lean` pins it). The emitter moves to the next table at M3-T4b; this one stays for the packages built before.

| Name | Meaning |
|---|---|
| `Bridge.Codec α` | a Lean type that crosses as one value: `Bool` (`Z`), `JInt` (`I`), `JLong` (`J`); `ty`, `toVal`, `ofVal` |
| `Bridge.Params ps` | the parameters of a method as a right-nested product ending in `Unit`: `JInt × JLong × Bool × Unit` for `(IJZ)`; instances for `Unit` and `α × ps` |
| `Bridge.Ret β` | a return type: any `Codec` type, or `Unit` for `void` |
| `Bridge.decodeArgs ps line` | `Except ValueError ps`: an input line as the parameters of one method |
| `Bridge.encodeResult r` | `String`: the output line of a `JResult β`: `ok` with the value, `throw` with `e.cls`, `div` |
| `Bridge.respond f line` | `Except ValueError String`: `decodeArgs`, then `f`, then `encodeResult`. The error is an input line that is not a line of the format for this method: there is no outcome to write for it, so the caller reports it and does not guess one |

`Z` parameters and returns are `Bool` here. The body sees them as `JInt` through `Java.ofBool` and `Java.toBool` (D10): the conversion is the emitter's, not the bridge's.

**Typed functions, by format type** (M3-T16b), which the emitter's entries use for every method that has a `B`, `S`, `C` or array parameter or result, or writes a parameter. The format types are **terms**, a `List Ty` the emitter writes in the entry, and the Lean types of the arguments and of the result are computed from them:

| Name | Meaning |
|---|---|
| `Bridge.Ty.toType t` | the Lean type of a format type, an `abbrev`: `Bool`, `JByte`, `JShort`, `JChar`, `JInt`, `JLong`, and `JArrayRef (Ty.toType elem)` for `arr elem` (`[[I` is `JArrayRef (JArrayRef JInt)`, what `Java.aaload` and `Java.multianewarrayI` give). `JShort` and `JChar` are one Lean type: the `Ty` is the only place that says which range is read, written once in the entry |
| `Bridge.Args ps` | the parameters as a right-nested product ending in `Unit`, as `Params` has them: `JInt × JArrayRef JShort × Unit` for `[.int, .arr .short]` |
| `Bridge.Comps cs` | the **components of a result** as one type: none is `Unit`, one is itself, more are `a × b × c` with no `Unit` at the end. The components of a method are its return value (unless it is `void`) and then the updated array of each written parameter in parameter order (PLAN §6.3: `JResult (ret × p₁' × …)`): `JResult JInt` for `int f(int)` as before, `JResult Unit` for a `void` method that writes nothing, `JResult (JArrayRef JInt)` for a `void` method that writes one `int[]`, `JResult (JInt × JArrayRef JInt)` for an `int` method that writes one |
| `Bridge.respondOn ps ret ws f line` | `Except ValueError String`: `ps` the parameter types, `ret : Option Ty` the return type (`none`: `void`), `ws` the types of the written parameters, `f : Args ps → JResult (Comps (ret.toList ++ ws))`. It reads the line against `ps` (`decodeInput`), converts the values (`Args.ofVals`), calls `f` and writes the outcome (`Outcome.ofCall`): the return value goes to `ok`, the updated arrays to `post`, an exception to `throw`, `div` to `div`. As for `respond`, the error is an input line that is not a line of the format |
| `Ty.toVal`, `Ty.ofVal`, `Args.ofVals`, `Comps.toVals`, `Comps.split`, `Outcome.ofCall` | the conversions between Lean values and `Val`; `Ty.ofVal_toVal` (a Lean value written and read back is itself) and `readVal_hasTy` (a value that was read has its type) are in `AchatesProof/BridgeM3.lean`. `Args.ofVals` is `none` only for an array of more than 2^31 − 1 elements (D4's bound), which a line cannot hold |

The entry of a method over `(I[S)V` that writes its `short[]`, as the emitter writes it (M3-T4b decides the exact text):

```lean
def p.A.f.«#call» : _root_.Bridge.Entry :=
  fun «#l» => _root_.Bridge.respondOn [.int, .arr .short] none [.arr .short]
    (fun («#a» : _root_.Bridge.Args [.int, .arr .short]) => _root_.p.A.f «#a».1 «#a».2.1) «#l»
```

**Typed functions, by object format** (M4-T4b). A schema cannot compute the Lean type of a generated structure: `Ty.toType (.obj ..)` is `Empty`. Generated objects use `Fmt.obj`; `Ty.fmt` is used for the primitive and array types whose Lean types the runtime knows. The class schemas and field codecs come from the checker's type classes, with no class-record `kind` test in the emitter or bridge.

| Name | Type | Meaning |
|---|---|---|
| `Bridge.Ty.obj` | `String → List (String × Ty) → Ty` | the format type of an object: the class's binary name with dots, and its fields in declaration order with their types. `Ty.spelling` is `L` and the name with `/` and `;` |
| `Bridge.Val.obj`, `Bridge.Val.nullObj` | `List (String × Val) → Val`, `String → List (String × Ty) → Val` | an object, by field name; the null object of a type |
| `Bridge.Fmt` | a structure: `T : Type`, `ty : Ty`, `toVal : T → Val`, `ofVal : Val → Option T` | a Lean type, its format type and the conversions |
| `Bridge.Ty.fmt` | `Ty → Fmt` | the format of a type that has a Lean type in the runtime (`T` is `Ty.toType`, `toVal` and `ofVal` are `Ty.toVal` and `Ty.ofVal`) |
| `Bridge.FieldFmt S` | a structure: `name : String`, `fmt : Fmt`, `get : S → fmt.T`, `set : S → fmt.T → S` | one field of a structure `S` |
| `Bridge.Fmt.obj` | `{S : Type} → String → S → List (FieldFmt S) → Fmt` | the format of a class: `T` is `Option S` and `ty` is the `Ty.obj` of the fields' formats; `toVal none` is the null object and `toVal (some c)` the object of the fields by `get`; `ofVal` gives `some none` for the null object and, for an object, the zero object with every field set from the member of its name (`some (some c)`), and `none` for another value |
| `Bridge.ArgsF`, `Bridge.CompsF` | `List Fmt → Type` | `Args` and `Comps` over formats: the right-nested product of the `T`s, and the components of a result |
| `Bridge.respondF` | `(ps : List Fmt) → (ret : Option Fmt) → (ws : List Fmt) → (ArgsF ps → JResult (CompsF (ret.toList ++ ws))) → String → Except ValueError String` | `respondOn` over formats |

`decodeInput` and `decodeOutcome` also read explicit `Ty.obj` schemas; the descriptor-only readers have no class table and continue to refuse `L`. `respondF` checks that its schemas have ASCII class/field names, unique fields and codable field types before reading the line. Object values are canonicalized to declaration order. It checks result depth against the JSON reader's fixed bound before writing. `AchatesProof/BridgeM3.lean` extends type preservation to every field, and `AchatesProof/BridgeM4.lean` proves object reconstruction for field codecs that round trip and projection/update fields that cover the structure. `BridgeM4Vectors.lean` checks all 66 M4 value vectors against explicit schemas resolved by the note's generator.

**The loop of a generated executable** (`Bridge.Serve`, M1-T6):

| Name | Meaning |
|---|---|
| `Bridge.Entry` | `String → Except ValueError String`: one registry entry, an input line (without its `\n`) to the output line of the call |
| `Bridge.chomp` | removes the one `\n` that `getLine` keeps, and nothing else |
| `Bridge.serveLines entry` | `IO UInt32`: for each line of stdin, `entry`, then the output line on stdout, flushed; at the end of the input 0; at an input line that is not a line of the format, `input line <n>: <error id>: <detail>` on stderr and 1 |
| `Bridge.serve registry args` | `IO UInt32`: `--list`, or one method id from the registry and the lines on stdin (the registry protocol, below) |

### Operations without a definition of their own

- **`iinc`.** JVMS §6.5: "the value `const` is first sign-extended to an int, and then the local variable at `index` is incremented by that amount". It is `Java.iadd x c`, where `c` is the immediate as a `JInt` (both the byte immediate of `iinc` and the short immediate of `wide iinc` fit). The lifter writes an `iinc` as an assignment of an `iadd` with a constant, so the emitted code uses `Java.iadd`. Conformance for `iinc` is `Java.iadd` with the delta as the second operand.
- **Objects (M4).** `new`, `Object.<init>`, a constructor, and the throw of an exception are not operations either: a new object is a structure at its zeros, `Object.<init>` is no step, a constructor is a function of the package, and `throw` is `JResult.throw` of a `JExn` value ("Exceptions", "Fields (M4)"). The field accesses are operations ("Fields (M4)").
- **Constants, loads, stores, `dup`-family, `return`.** They are not runtime operations: the lifter turns them into IR expressions and assignments, and the emitter writes literals and `let`. That includes `aconst_null` (the constant `none`) and `aload` and `astore` (locals); the array instructions are operations ("Arrays (M3)").

### Division: where the check is

`check.divisor` of the IR (PLAN §6.1) is the step `Java.checkDivisor d`. A division inside an expression is the step `let q ← Java.idiv a b`, placed just before the statement that holds the expression. Both keep their zero test, so each is exact by itself: the division after a passed check cannot throw (V-DIV-1 puts the check earlier, on the same value), and a division without one throws exactly when the check would. `AchatesProof.Runtime` states it (`idiv_zero`: `Java.idiv a 0 = .throw JExn.arithmeticException` for every `a`, a zero dividend included; `idiv_ne_zero`; `checkDivisor_zero`, `checkDivisor_ne_zero`; and `idiv_eq_check`: `idiv a b` is `checkDivisor b` followed by the quotient), so a proof sees the check. Each check and each division is its own step and steps run in order, so `a / b + c / d` tests `b` before `d`. The shape is under "Generated code" below.

### Not defined yet

Statics and constants (M5-T1a/T1d), implementation of the JDK models specified above (M5-T2b/T2c), and in the bridge: objects (`unsupported-type` until M4-T15a and M4-T4b; `B`, `S`, `C`, arrays and `post` of written parameters are read since M3-T16b). The fields and exceptions of objects are above ("Fields (M4)", "Exceptions"); the structures of a class and a constructor's `C.new` are generated code (M4-T4a).

### The check on a generated package (`AchatesProof.FixpointCheck`, decision "M2-T3a")

`lake build` accepts a loop whose result type hides `JResult` from instance search, with no warning, and gives it the fallback bottom (D2). So the build of generated code runs a check on every package that has `partial_fixpoint` definitions. The check is a Lean file of its own, not part of `Funs` (D7: a generated module imports `AchatesExec` only):

```lean
import Main
import AchatesProof.FixpointCheck

#assert_all_jresult_fixpoints_in Types Consts Funs Bridge Main
```

**Name every module of the package.** A module that is not named is not read. `Funs` imports `Types` and `Consts`, but a method of `Funs` that calls a loop of `Consts` is a plain definition, and a scan of `Funs` alone has nothing to say about the loop (`docs/notes/fixpoint-check.md` has a package where `_in Funs` exits 0 and `_in Types Consts Funs Bridge Main` exits 1). The emitter writes loops in `Funs` only; the five names are the five files of the package, so a hand-edited package is covered wherever the edit is. Importing `Main` imports the others; the import line is not what scans them, the names are.

The file runs as `lake env lean Check.lean` in the package (after `lake build`, and with `AchatesProof` built in `lean/`), or as a `lean_lib` of the package. `scripts/build-generated.sh` runs it on every package as `.lake/FixpointCheck.lean` (M2-T3c; the file is not part of the package, so no key or golden sees it) and requires `F` to equal the number of lines of the five files that start with `partial_fixpoint`. It exits 0 and prints one line, `jresult fixpoints checked: <D> in Types, Consts, Funs, Bridge, Main; partial_fixpoint functions: <F>`, or exits 1 with one message for each definition at fault. What it rejects: a loop whose `CCPO` instance is not `JResult`'s (the fallback bottom, a shadowing instance, `Option (JResult _)`), a definition that mentions `Lean.Order.fix` without being what `partial_fixpoint` makes, and a `partial def` or `opaque` constant. `D` is the number of definitions it ran the check on: those whose value mentions `Lean.Order.fix` (a loop, a recursive method, the packed definition of a `mutual` block), and each function of a `mutual` block whose packed definition is in a module that was not named, which is checked through its block (a function of a block is `fun .. => <first>.mutual ..`, with no `Lean.Order.fix` of its own).

`F` is the number of `partial_fixpoint` functions, and a counted function is always a checked one. A `partial_fixpoint` line of the text gives **at most** one: on a function of a `mutual` block that is not in the recursive cycle (`u1 i := u2 i` with `u2` recursive) Lean drops the keyword, makes a plain `def`, and prints the warning "unused `partial_fixpoint`, function is not recursive". So `F` is below `grep -c '^partial_fixpoint'` only in a build that printed that warning, which the "no warning" rule of the build already rejects; a build that printed none has `F` equal to the count, and a caller that expects loops compares them (the emitter writes the keyword at the start of a line, and only on functions of a cycle) and fails the build when they differ, or when the scan found none where the text has some. `docs/notes/fixpoint-check.md` has the recipe as it was run on a scratch package, with the planted failures.

## Generated code

What `achates lean` writes (PLAN §6.3; the emitter is `frontend/emit`, `achates.emit.LeanEmitter`). The emitter reads a **valid** document (it runs the validator of `docs/ir-spec.md` section 10 first, and refuses an invalid one) and writes the same bytes for the same document.

**Every global is written from the root.** `def p.A.f` is `namespace p.A … end p.A` for Lean, and inside it a name is looked up in the open namespaces, innermost first, and at the root only when none of them has it (`Lean.ResolveName.resolveUsingNamespace`). So `Java.idiv` in `def a.Java.z` is `a.Java.idiv` when a class `a.Java` has a method `idiv` (its type, `JInt → JInt → JResult JInt`, is exactly what a division step wants), and `p.A.add` in the entry `def p.A.add.«#call»` is `p.p.A.add` when that exists: the package builds with no warning and the model calls another method. The emitter therefore writes `_root_.` in front of every global name in the text: the runtime (`_root_.Java.idiv`, `_root_.Java.checkDivisor`, `_root_.Bridge.respond`, `_root_.Bridge.serve`, `_root_.Bridge.Entry`), the types (`_root_.JInt`, `_root_.JLong`, `_root_.Bool`, `_root_.JResult`, `_root_.Unit`, `_root_.List`, `_root_.String`, `_root_.IO`, `_root_.UInt32`) and the package's own functions and `registry` (`_root_.p.A.add`). The one unqualified global in a file is the name that a `def` declares. A test checks the text of a document with such classes for any global written without the prefix, and the reviewer's fixtures `bridge-capture` and `java-capture` build and run them.

### The package

One Lake package. The modules at its root are listed below, each a file; in this order they import one another:

| Module | Holds | Imports |
|---|---|---|
| `Types` | empty up to M3; from M4 the structure and the zero object of each class that the checker takes as a type ("Objects, calls and exceptions (M4)") | `AchatesExec` |
| `Consts` | empty in M1 (static constants, M5) | `AchatesExec` |
| `Funs` | one function for each callable method in S* (`docs/ownership.md` 8), including marker methods with rejected entries ("Default-argument markers (M6)" and "Arrays, narrow types and the checker (M3)"), and one for each loop, outlined block and (in a cycle) join point of it ("Control flow (M2)"); in fuel mode also `«#fuel»` | `AchatesExec`, `Types`, `Consts`; from M5-T2c also the `AchatesExec.Jdk.<Class>` modules its calls need |
| `Ir` | the validated IR term, SHA-256 of the bytes of the IR file `achates lean` read, accepted methods’ written positions and manifest words, and the written positions and words of the marker methods in S* | `AchatesExec.Sem` |
| `Tv` | coverage records; the covered methods’ translation-validation theorems from M12-T5; one certificate command per eligible marker method from M12-T5d | `AchatesProof`, `Ir`, `Funs` |
| `Bridge` | one registry entry for each accepted manifest entry; from M4 also the codec of each structure of `Types` ("The bridge for objects (M4)") | `AchatesExec`, `Funs` |
| `Main` | the model registry, `--sem print/run`, and `main` | `AchatesExec`, `Bridge`, `Ir` |

Default emission writes all seven modules. The compatibility entry
`LeanEmitter.emitWithSemProducts` writes the same package. `Ir` defines
`Ir.doc : Sem.Ir.Doc`, `Ir.sha256 : String`, and
`Ir.entries : List (String × List Nat × List Sem.Word)`. Entries follow accepted
manifest order; positions count ordinary IR parameters, including a constructor's
receiver and excluding marker declarations. When S* holds a method with a `kind: "marker"` declaration ("Default-argument markers (M6)"), `Ir` also defines `Ir.helpers`, of the type of `Ir.entries`, after it: one row for each such method, in the order of the document, with its written positions counted as in `Ir.entries` and its words, both from the checker's callable information (`docs/ownership.md` 9); the words are the list `docs/promise/assumptions.md` section 4 gives a method of that signature and activation. Otherwise `Ir` has no `Ir.helpers`. No manifest entry, registry entry, `Tv` record or theorem comes from a row, and `Main --sem` does not read it. At stage 0, `Tv` contains coverage
records only, one per accepted method, with sorted construct kinds and
`tv-covered: no`. The covered set is
`frontend/emit/src/main/resources/achates/emit/tv-covered.txt`, initially empty.
Every accepted method has the construct kind `document.size` and coverage
`tv-covered: no` if the document would otherwise have more than 512
theorems, holds more than 16,384 method records or constant records,
or has more than 2,048 distinct class-side names. The class count includes
record names and the names used by class preparation, including lookup
targets with no class record. The ordinary model and manifest still use
the full document.
The data constants `Ir.doc`, `Ir.sha256`, `Ir.entries`, `Ir.helpers` and their descendant
namespaces are reserved against program declarations. The CLI roots include
`Ir` and `Tv`; the executable imports `Ir` through `Main` and never imports `Tv`.

An executable module imports modules of the `AchatesExec` library and the modules of its own package, nothing else (D7): no `Lean`, no `AchatesProof`. It holds no theorem, no `decide` or `simp` obligation, and none of the words `sorry`, `axiom`, `implemented_by`, `unsafe` in any capitalization, as a substring, in code, comments or strings (a name that holds one is changed, see "Names"; the emitter checks the final text). The separate `Tv` product may import `AchatesProof`; the executable modules do not import `Tv`. M5's optional `JdkExternal_Template.lean` is outside the seven generated modules and outside the build/import roots; "The external template (M5)" fixes its separate comment check and preservation of a user copy.

`Funs` starts with two options: `set_option linter.unusedVariables false` (a method may ignore a parameter or a local, and the model has them all) and `set_option maxRecDepth 16384`. The second is for long bodies: a method is one `do` block that nests a bind for each step, and Lean's default option (512) stops a body at about 500 statements or about 170 division steps (D2, D3; `docs/notes/emitter.md`, "Limits"). An expression needs no option. An expression in the IR is at most 64 deep (decision "IR expression depth" in `docs/decisions.md`; `docs/ir-spec.md` section 3.4 and rule V-SYN-4 from M1-T1d on), a longer formula is many statements, and Lean elaborates such an expression at its default option, with a margin of about four (`docs/notes/ir-depth-lean.md`), so a proof or a specification that restates the expression of a model needs no option either. The largest method that has been built is in `docs/notes/emitter.md`; a method beyond the limit is an elaboration error in the build of generated code, never a wrong model.

`--split-files` is not written: the emitter refuses it (it comes with M7, decision "M2-plan" item 13; the message still says M2 until `frontend/cli`'s test of it is changed). `achates lean` (M1-T6b, `LeanPackage` in `frontend/cli`) writes the package around the emitter's files; this is its `lakefile.toml`, with `<leanDir>` the absolute path of `lean/`:

```toml
name = "gen"
defaultTargets = ["main"]
leanOptions = { autoImplicit = false, compiler.reuse = false }
moreLeancArgs = ["-fno-inline-functions"]

[[require]]
name = "Achates"
path = "<leanDir>"

[[lean_lib]]
name = "Gen"
roots = ["Types", "Consts", "Funs", "Ir", "Tv", "Bridge"]

[[lean_exe]]
name = "main"
root = "Main"
```

with `lean-toolchain` copied from `lean/`. The two settings after `autoImplicit` are the build's, not the model's (decision "M4-decide", item 1; `docs/notes/lean-size-probe.md`): the C holds no reset or reuse code, and the C compiler does not inline. They cut a unit's `lake build` by about a fifth, change no module, and are part of the key of every differential result (`LeanPackage.BUILD_SETTINGS`); `lean/lakefile.toml`, which builds `AchatesExec`, has neither. The build must print no warning: the tests of the emitter and the gate's "build of generated code" (`scripts/build-generated.sh`) require that. The two package files hold a path of the machine, so they are not goldens; the seven modules are (`tests/fixtures/expected/lean/<compiler>/<fixture>/`).

### Extracted constants (`Consts`, M5-T1a)

The generated-module obligation rule above has this M5 exception: **only `Consts`** carries the literal-list length proof `by decide` described below; `Funs`, `Bridge` and `Main` carry no `decide` obligation. No generated executable module holds a theorem or `simp` obligation. `Consts` is empty before M5; from M5 it holds the extracted scalars and array nodes of ir-spec.md 2.7.

`Consts.lean` is written solely from the IR's `constants` record (ir-spec.md 2.7), with no reflection or bytecode read in the emitter and no file read at Lean build or program startup. Records are in their canonical key order. A package with no constant retains **exactly** its existing `Consts.lean`, including imports and whitespace; no new option, comment or placeholder is added to it.

**Names.** Use the namespace `«#constants»`, reserved by its `#`, which no IR class name can hold. For a key `(D, n, desc)`, the declaration's component is `f_<hex(D)>_<hex(n)>_<hex(desc)>`, where each `hex` is the concatenation of **lower-case two-digit hex bytes of the string's UTF-8**. The binary class name retains dots as bytes; do not split it into Lean namespaces or apply the method-name transformations. An array node appends `_a<id>`, canonical decimal without leading zeros. The field declaration has no suffix. Separators cannot occur inside hex, so the encoding is injective, and the generated namespace cannot collide with a class or method. These ASCII components hold no reserved token, forbidden word or guillemet. This separate encoding carries **every** name that D5 permits, including a supplementary letter (`NamePair`), emoji or combining marks which the ordinary method-name whitelist would not print. It adds no widening to that whitelist. D5 refuses unpaired surrogates, controls and the other names the IR cannot write.

Every reference to a constant or array node starts `_root_.«#constants».`; types and constructors retain the existing `_root_.` rule. The field name `p.T#N:J` is encoded from the three strings, not from a combined id. It cannot collide with a method `p.T.N` or with another descriptor's field.

**Scalar.** One ordinary `def` at the descriptor's **boundary type** (`Bool`, `JByte`, `JShort`, `JChar`, `JInt`, `JLong`). `Z` is `_root_.Bool.false` or `_root_.Bool.true`; vectors use the canonical value at width 8, 16, 16, 32 or 64. Positive values are `v#w`, negatives `(-v#w)` as in method literals. These are plain definitions, not sealed operations: literals have no looping computation for the kernel to unfold. A read at the JVM access width uses `Java.ofBool`, `Java.ofByte`, `Java.ofShort` or `Java.ofChar` as the field-read table does, and `I`/`J` as is. The global names are always rooted.

**Array.** Define each node **once**, in its recorded postorder, with type `JArray α` and value `⟨[<elements>], by decide⟩`. For a primitive component, elements are the descriptor's scalar literals. For an array component, α is its `JArrayRef` type (nested as in "Arrays (M3)"), and each element is `_root_.Option.some <the earlier child node>`. A reference is never `none`. The field definition has its descriptor's `JArrayRef` type and value `_root_.Option.some <the root node>`. No node is inlined into its parents, even an empty one; so source size and work follow the flat record, not a recursively expanded value. Extraction refuses a repeated identity, so the record is a forest, but emitting each node once also keeps the bounded source property explicit.

The proof is **only** that this literal list's length is at most 2147483647 (D4), checked by the kernel through `decide`; it is not `native_decide`. It belongs to `Consts`, never to a function's `partial_fixpoint` body. `Consts` with constants sets `maxRecDepth 16384`, as `Funs` already does; it does not raise heartbeats or any verification budget. The N = **1024** extraction bound, its large-literal and empty-row elaboration measurements, and the memory cost are `docs/notes/m5-t1a-text.md`. No generated theorem, external proof import or sealed holder is needed: a constant is a finite value, not a runtime operation.

**Reads and ownership.** `assign t (load static F)` uses the field declaration as a scalar or binds the reference path `(S(F))` to the rooted constant. A row read uses the usual `Java.aaload` and bounds checks; the reference remains a descendant of S(F), never a fresh root. No function parameter or write-back component is added for a static. The emitter has no supported store, move or return of a constant reference: it follows ownership.md 6's refusal. A fresh array of copied scalar elements follows the existing allocation and return rules. No initialization code or call is emitted for `getstatic`; L38's linking and the manifest's `clinit_ok` and `extracted_constants` carry it.

### Names

The function of a method is its class name and its method name, as components of one Lean name: `p.A#add(II)I` is `p.A.add`; `p.Outer$In#f(I)I` is `p.«Outer$In».f`. The components of the class are split at the dots, and the method name is the last component. The name of a constructor, `<init>`, is written `new` (M4): `p.A#<init>(II)V` is `p.A.new`, and with the suffix of "Overloads" `p.A.new_II_V`. A Java method cannot be called `new`; one that is, in Kotlin or in a class file, is counted with the constructors by the rule of "Overloads". Rules, in this order, for each component:

1. **The four words.** If it holds `sorry`, `axiom`, `implemented_by` or `unsafe`, in any capitalization, a `_` goes after the second character of each occurrence: `getUnsafe` is `getUn_safe`, `Sorry` is `So_rry`. (Only in Lean names. In a string or a comment the first character is written `\x75`: the registry holds the exact id, `"p.A#\x75nsafe(I)I"`.)
2. **Quoting.** A component that is `[A-Za-z][A-Za-z0-9_]*` and is not a token of Lean is written as it is. Any other (a `$`, a digit first, a `_` first, a word of Lean such as `end`, `fun`, `def`, `this`, `Type`) is written between guillemets, `«end»`, `«Outer$In»`, which is an identifier whatever it holds. The tokens of Lean are in `frontend/emit/src/main/resources/achates/emit/lean-reserved.txt`; a test compares the file with the token table of the installed Lean, so a Lean that adds a word fails the test until the file has it.
3. **What is written at all.** In a name, ASCII 0x21–0x7E, and other letters and digits of Unicode, except the few that a case-insensitive `grep` may take for an ASCII letter (U+0130, U+0131, U+017F, U+212A). Any other character in a name (a bidi control, a combining mark, an emoji, a guillemet) is an `EmitException` that names the id: the emitter never guesses a spelling. In the comments that list methods refused by the lifter or rejected by the checker, and in the binary-name comment lines of the structures and the bridge's formats, ASCII 0x20–0x7E and the letters and digits of Unicode other than those four are written as they are. Every other character in such a comment, the four letters included, is written as `\u{<hex>}`, where `<hex>` is its code point in lowercase hexadecimal with no leading zeros (`\u{fffd}` for U+FFFD). Rule 1's escaping of the four words is applied after this spelling. The comment's spelling need not be injective: a backslash is written as it is, and no tool reads the comment back. The four letters are not written anywhere, in names or in comments, and the final text is scanned for them.
4. **Names that Lean's machinery reads.** A component `_hyg` or `_root_` (in a class name, a method name, or as a parameter or local) gets a `_` appended: `_hyg_`, `_root__`. Lean takes a name whose last component is `_hyg` for one with macro scopes (a panic, `unreachable @ extractMainModule`, or `Unknown identifier ✝`, however it is quoted), and `_root_` for the root namespace (`def «_root_».C.f` declares `C.f`, a class `_root_.C` would be a second `C`, and a local `«_root_»` hides `_root_.Java.idiv` as a field access). A name that would then equal another (`_hyg` next to `_hyg_`) is caught by the tests below, like `unsafe` and `un_safe`.
4a. **Names of constructors** (decision "M3-T4b-names"). A parameter or local whose name is the name of a constructor of a Lean type that the emitter gives to a parameter or a local gets `j_` before and `_` after: `none` is `j_none_`, `some` is `j_some_`, `true` is `j_true_`, `nil` is `j_nil_`. Lean's linter `constructorNameAsVariable` warns about a binder named like a nullary constructor of its type (`Local variable 'none' resembles constructor 'Option.none'`: the type of an array parameter or local is `JArrayRef α`, which is `Option (JArray α)`; `true` and `false` are the constructors of `Bool`), and the build of generated code allows no warning (below). The rule takes every constructor of those types, with a field or without, and not only what the linter warns about today: the types are `Bool`, `BitVec n` (`JByte`, `JShort`, `JChar`, `JInt`, `JLong`) and `JArrayRef α`, which is `Option` of a `Subtype` of a `List`, so the names are `cons`, `false`, `mk`, `nil`, `none`, `ofFin`, `some`, `true`, in `frontend/emit/src/main/resources/achates/emit/lean-constructors.txt`. A test derives the file from the installed Lean for the type of every parameter and local the IR allows (`Z`, `B`, `S`, `C`, `I`, `J` and arrays of them, to three dimensions; `V` is a result only), as the file of rule 2 is derived from the token table, so a Lean that changes a type, or a new type of a local, fails the test until the file has its constructors. The spelling depends on the name alone, not on the type of the variable (`none` of type `I` is `j_none_` too). A name that only looks like one (`None`, `none_`, `j_none`, `unit`) is written as it is. The rule is for parameters and locals: a class or method called `none` is `p.A.none`, which the linter does not read. The new spelling is bound like any other (below, "Variables"): if another variable of the method has it, a `_` is appended until it is free (`none` next to a variable that is literally `j_none_` gives `j_none_` and `j_none__`, in either order).
5. **A method whose name starts with `_` is refused** (`EmitException`, the id named). Lean and its compiler name the auxiliary definitions of a function `f` `f._cstage1`, `f._cstage2`, `f._spec_<n>`, `f._closed_<n>`, `f._lambda_<n>`, `f._boxed`, `f._rarg`, `f._redArg`, `f._elam_<n>`, `f._jp_<n>`, `f._unsafe_rec`, and a class `f` with a method `_cstage1` or `_spec_1` makes Lean panic in the build (`duplicate normalized declaration name`, with exit code 0); the emitter cannot see the names of the library, but every one of these starts with `_`. A class or a package may start with `_`; a parameter or local may.

**Overloads.** If the document holds more than one method with the same class and name (lifted or not; a constructor counts under the name `new`), each of the lifted ones gets the suffix `_<parameters>_<return>` from its descriptor: `<parameters>` is the descriptors of its parameters, one after the other, and `<return>` the descriptor of its return, each as the class file writes it (`Z`, `B`, `S`, `C`, `I`, `J`, `V`, `[I`, `Lp/A;`). So `r.O#f(I)I` is `r.O.f_I_I`, `r.O#f(IJ)J` is `r.O.f_IJ_J`, and `r.O#f([IJ)V` is `r.O.«f_[IJ_V»`. The receiver is not a parameter of a descriptor, so it is not in the suffix: a constructor `p.A#<init>()V` that has an overload has an empty run of descriptors, and is `p.A.new__V` (the other, `p.A#<init>(I)V`, is `p.A.new_I_V`). A component that the suffix makes something other than `[A-Za-z][A-Za-z0-9_]*` (a `[`, a `/`, a `;` or a `$`) is written between guillemets by rule 2; rule 1 applies to the whole component, a class name in the suffix included (`Lp/Unsafe;` gives `Lp/Un_safe;`). The suffix cannot be read two ways: the parameters are a run of complete descriptors, each of which ends where its own grammar says (a class name ends at its `;`), and the `_` after them is the first character that no descriptor can start with. So a name depends on the document, and the same method in a document without its overload has the plain name. If two methods of a document would get the same Lean name (one that is literally `f_I_I`, or `unsafe` and `un_safe`, or `_hyg` and `_hyg_`, or a constructor and a method `new` with one descriptor), the emitter refuses the document and names both ids. (`LeanNames` in `frontend/emit` and `FunctionNames` in `frontend/own` write the suffix, and `OwnNamesAgreeTest` keeps them equal: M4-T4b.)

**Functions under functions.** If the Lean name of one function is a proper prefix of another's (a class `n.f` with a method `eq_1`, next to a class `n` with a method `f`), the emitter refuses the document and names both ids. Lean keeps the names under a function `f` for what it derives from it: `f.eq_1`, `f.eq_def`, `f.eq_unfold`, `f.induct`, `f.fun_cases`, `f.congr_simp`, `f.hcongr_<n>`, ... are reserved (`n.f.eq_1 is a reserved name`), and the compiler's `f._cstage1`, `f._closed_1`, ... are its own. A package `n` with a class `f` and a class `n` in the default package is legal in a class file and rare; the refusal costs nothing else and does not need the list of reserved suffixes, which is Lean's and changes with it. The emitter's own `registry` and `main` (below) count as functions of the package: a function whose name starts with the component `registry` or `main` (a class `registry` with a method `eq_1`, a class `main` with any method, a package `main`) is refused too, because Lean cannot declare `registry` in `Main` when `registry.eq_1` exists (`failed to declare registry because registry.eq_1 has already been declared`). A class `Main`, `Registry`, `registry2` or `p.main` is not under them and is emitted.

**Variables.** The parameters and locals keep their names from the IR (`docs/ir-spec.md` 2.5), with the rules 1, 2, 4 and 4a above and two more:
- a name that is a global the generated text uses (`Java`, `JResult`, `JExn`, `JInt`, `JLong`, `JByte`, `JShort`, `JChar`, `JBool`, `Bool`, `Unit`, `Bridge`) gets a `_` appended (`Java_`). The text writes every global from the root (above), so the local could not hide it; the rename is kept so that no reader of a model takes the local for the global;
- if the spelling is taken by another variable of the method, a `_` is appended until it is free.

The temporary of a division is `q<n>` for `idiv` and `ldiv` and `r<n>` for `irem` and `lrem`, with the smallest `n ≥ 1` that gives a spelling no variable of the method has. M3 adds three: `len<n>` for the length of an array (`alen`), `row<n>` for a row read along a path, and `arr<n>` for an array object that an allocation or a store makes. M4 adds four ("Objects, calls and exceptions (M4)"): `fld<n>` for the reference that a field step of a path reads, `obj<n>` for an object that a `putfield` makes, `wb<n>` for the tree that a callee hands back for a parameter it writes, and `res<n>` for a result that is held until the write-backs of its call are done. M6 adds `maybe<n>` for the conditional reference at an `M(p)` boundary use (E2, `docs/ownership.md` section 9), by the same rule for the smallest free number. The variables of the roots (below, "Arrays, narrow types and the checker (M3)") are `«#P<k>»` for the parameter in position `k` and `«#A<n>»` for the allocation with number `n`: a name with a `#` is no name of the program (the rule under "Names that cannot clash" covers it).

**Functions of a method (M2).** The function of a loop is `Class.method.loop<id>` (PLAN §6.3) with the `id` of the loop in the IR; the function of an outlined block is `Class.method.outline<id>`, and the function that a join point of a function in a cycle is made into (see "Control flow") is `Class.method.join<n>`, numbered from 1 in each method (by the queue of "Continuations and join points"). Each is a name under the function of its method, which M1's rule for functions under functions already allows only there: a method that is called `loop0` in a class `p.A.add`, or that lies under that name, is a name under the function `p.A.add` and is refused by that rule (decision "M2-T3b"). So the names of the generated functions cannot meet another function's, and no table is needed for them.

**Names that cannot clash.** The entry of a method in `Bridge` is its function name with the component `«#call»`: `p.A.add.«#call»`. The binders of the entry are `«#a»` (the arguments) and `«#l»` (the line). Every component of a name from the IR is free of `#` (`docs/ir-spec.md` 2.2), so none of these can equal or hide a name of the program.

The other top-level names of a package are `registry` and `main` (in `Main`; no function of the document can be under either, see "Functions under functions"). A class named like a definition of the runtime (a class `Bridge` in the default package with a method `respond`) makes Lean report `already declared`: the build of generated code fails, nothing is silently replaced.

**What the emitter cannot see.** The emitter sees the names of its own document, not those of the runtime or of Lean's library. A function whose name lies under such a name (a class `Nat.add` with a method `eq_1`; a class `Java.idiv` with a method `_cstage1`, refused by rule 5 before it gets here) can meet a name that exists. What was probed gave `is a reserved name` and `already declared` (errors), and for `_cstage1` and `_spec_1` a `PANIC` line printed with exit code 0, after which the executable still answered correctly. **The build of generated code is the backstop, and any output of it is a failure**: a warning, an error or a `PANIC` line. `achates lean` (M1-T6b) and the tests treat it so.

### The shape of a method

```lean
def p.A.two (a : _root_.JInt) (b : _root_.JInt) (c : _root_.JInt) (d : _root_.JInt) : _root_.JResult _root_.JInt := do
  _root_.Java.checkDivisor b  -- line 4
  _root_.Java.checkDivisor d  -- line 4
  let q1 ← _root_.Java.idiv a b  -- line 4
  let q2 ← _root_.Java.idiv c d  -- line 4
  .ok (_root_.Java.iadd q1 q2)  -- line 4
```

(The prefix `_root_.` is in front of every global, so the rest of this section writes the operations as `Java.idiv` and the types as `JInt`, as the tables of the runtime do; the text has the prefix.)

- **Signature.** The ordinary parameters in descriptor order (omit a `kind: "marker"` declaration, "Default-argument markers (M6)"), `(name : Type)`, with `I` as `JInt`, `J` as `JLong`, `Z` as `Bool` (D10) and, from M3, `B` as `JByte`, `S` as `JShort`, `C` as `JChar` and an array as `JArrayRef T` (the table under "Arrays, narrow types and the checker (M3)"). The result is `JResult T` with `T` the return type the same way: never a synonym (D2, `Fallback.lean`). From M3 `T` is the product of PLAN §6.3 when the method writes a parameter: the result, then the final array of each written parameter in parameter order, right-nested (`JInt × JArrayRef JInt × JArrayRef JInt`), with no component for a `void` result and none for a parameter that is not written; one component is not a tuple, and none is `Unit`. From M4 a class type `L<c>;` is `Option` of the structure of `c`, the receiver of an instance method is the first parameter, `«this»`, and a written parameter's component is its tree as a reference of that type ("Objects, calls and exceptions (M4)"). A method without parameters is a constant: `def r.K.k : JResult JInt := do …`.
- **Statements**, in array order, each as the steps below and never reordered, merged or dropped (`docs/ir-spec.md` section 5):

  | IR statement | Lean |
  |---|---|
  | `assign x e` | the steps of the divisions in `e`, then `let x := e'` (a new binding of the same name; a parameter that is assigned is shadowed) |
  | `check.divisor d` | the steps of the divisions in `d`, then `Java.checkDivisor d'` |
  | `return e` | the steps of the divisions in `e`, then `.ok e'` |

  `let` is for a step that cannot throw, `←` only for a division, never `← pure` or `← .ok` (PLAN §6.3).
- **Divisions.** A division inside an expression is bound before the statement that holds it: `let q ← Java.idiv l r`, and `q` replaces it in the text of the expression. The operands are rendered first, left then right, so an inner division is bound before the outer one, and the steps come in the order in which the JVM evaluates them. If an expression holds the same division twice, each is its own step (a tree is not shared). A division step cannot throw, for the reason under "Division" above.
- **Expressions** are `Java.<op> x y` with the mnemonic of the IR (`iadd`, `lshl`, `i2l`, `ofBool`, `toBool`), qualified, with the arguments in the order of the IR. A constant is `5#32` or `5#64`; a negative one is `(-5#32)`, the negation of the vector of its magnitude, which is right at both ends of the range (`-2147483648#32` is `MIN`).
- **Booleans.** `let p_1 := Java.ofBool p` is the IR's copy of a `Z` parameter; a `Z` return is `.ok (Java.toBool e)`.
- A trailing `-- line N` is the source line of the statement, when the IR has one.

### Control flow (M2)

The IR of M2 has `if`, `switch`, `block`, `loop`, `break`, `continue`, `return` at any depth, `outlined`, and calls (`docs/ir-spec.md` 3.3, 3.5). Lean has no jump and no mutable variable, so the emitter writes each function as a *tail form* and the loops, the outlined blocks and some join points as functions of their own. What the model means is section 4 of the spec; this section is how it is written, and `docs/notes/emitter-m2.md` says why, from what Lean does.

**Tail form.** The body of a function is a run of steps (`let x := e`, `let x ← call`, `Java.checkDivisor d`) that ends in a term that is the result of the function: `.ok v`, a call, `if c then A else B` with each arm ending the same way, or a jump to a join point. Nothing follows an `if` or a call that ends the function, so every jump of the IR is a call in tail position: a `continue` of a loop is the call of its function, and a loop of 10,000,000 iterations runs in 256 KB of stack. `A` and `B` are the code that the IR runs, and the code after the `if` is *inside* the arm that reaches it, once (below). A variable is a Lean variable bound by `let`; an assignment is a new binding of the same name, which the code after it sees.

**Statements.**

| IR | Lean |
|---|---|
| `assign`, `check.divisor`, `return` | as in "The shape of a method"; a `return` at the end of a function is `.ok e'`, and where the function is a loop's it is an exit (below) |
| `throw` (M4) | `.throw e`, with `e` the value of the class ("Objects, calls and exceptions (M4)"). It ends its array and is no exit: inside a loop's or an outlined block's function it is `.throw e` as well, and the caller does nothing for it |
| `call` (a statement) | `let _ ← _root_.<callee> a1 a2`; a callee that writes a parameter, a constructor and a result that is an array or an object are "Calls (M4)" |
| `assign x (call ...)` | `let x ← _root_.<callee> a1 a2`; when the callee returns a `boolean` (type `Z`), `let bN ← ...` and then `let x := Java.ofBool bN` (the IR reads the result as the int 0 or 1, spec 3.3), and the same for `B`, `S` and `C` with `Java.ofByte`, `Java.ofShort` and `Java.ofChar` (M4; "Calls (M4)" has the other cases) |
| `if c A B` | `if Java.<op> l r then <A> else <B>` (an `else if` when the text of `B` starts with an `if`: "The else arm", below); the steps of the divisions in `c` come before it |
| `switch s K D` | a chain of tests on the selector, one for each case in the order of the IR and the default last: `if Java.icmpeq x k1 \|\| Java.icmpeq x k2 then <body> else if ... else <D>`. A selector that is not a variable or a constant is held in `selN` first, so that it is computed once. It is not a `match` (docs/notes/emitter-m2.md, 2). A `switch` with no case is its default written in place: the steps of the divisions in its selector come first, and there is no `selN` and no test |
| `block`, `break`, end of an array | the code after the statement is a *continuation*; a jump to it is the end of an array that reaches it and a `break` of the block (below) |
| `loop`, `outlined` | the call of the function of the region, then the code that continues with the way it was left (below) |

A call names the callee from the root (`_root_.p.A.f`), unless the callee is in the same block of definitions as the caller (below). Its arguments are the expressions of the IR (M4: a narrow argument is converted and a reference argument is a tree read at its path, "Calls (M4)"); a division in one is a step before the call, in the order of the JVM; a call is never inside an expression (the IR has none there).

**The else arm.** `else if` is written when the text of the else arm begins with an `if`, whatever the `if` belongs to: the arm's own `if`; the first test of a `switch` on a variable or a constant; or, when the arm is empty and the code that goes on from it is a continuation written there (below), the first `if` of that continuation. An arm whose text begins with anything else (a step, the definition of a join point, a jump) is written as `else`, with the arm indented under it.

**Continuations and join points.** The code that follows a compound statement in its array is the *continuation* of the statement, and it is jumped to at each *place* where control goes on to it. A continuation with one place is written there, so that the code after an `if` is inside the one arm that reaches it, once. One with two places or more (an `if` whose arms both end normally, a `block` that two `break`s leave) would be written twice, so it is shared: a *join point*.

- **The places of a statement** are counted in the text of the function that holds it. An `if` has the places of its two arms, and a `switch` those of its cases and of its default. A `block` has the places of its body and one for each `break` of the block that the function's own text holds (a `break` that sits in a loop or an outlined block is an exit of that region's function, below, and counts through it: the call of the region takes the exit at one place). A `loop` or an outlined block has one place when it can leave by its normal exit and none when it cannot. The places of an array are none when it ends in a `break`, `continue`, `return` or `throw`; one when it is empty or ends in a step (`assign`, `check.divisor`, a call); and, when it ends in a compound statement, the places of that statement. So an `if` whose then-arm ends in an `if` with two arms that complete has two places there, not one.
- **A statement that ends its array has no continuation of its own.** What follows it is what its array goes on to: the continuation of the statement that holds the array, the repeat of the loop, or an exit of the function. Each place of the statement is that jump, written there (`jp1 x`, `loop0 a b`, `.ok (a, 1)`). So a jump is never shared, no join point is made whose code is a jump, and a continuation that several `if`s lead to, one inside another, is one join point whose places are all of theirs.

In a function that is not in a cycle (below) a join point is a local function written before the statement, `let jp1 : <T1> → <T2> → JResult R := fun (x : <T1>) (y : <T2>) => do ...`, and a jump is `jp1 x y`. Its definition comes after the steps of the statement (the divisions of an `if`'s condition, those of a `switch`'s selector, and its `selN`; a `block` has none) and before the `if`. It takes the variables that the statement may assign and that are live after it (`()` and a `Unit` parameter when there are none); the others are the ones the lambda captures. *Live* is meant as usual, over the whole method: a variable is live at a point when some path from it reads the variable before it assigns it; a `break` goes on where the block or loop it leaves does, a `continue` at the top of its loop, and a `return` reads its value. The join point is named `jp1`, `jp2`, ... in the function, in the order of the definitions in its text and skipping a name a variable has; a join function (below) starts again at `jp1` for the local join points that its own text keeps.

In a function that is in a cycle every join point written directly in it is made into a function, `Class.method.join<n>`, and a jump is its call. (The reason is Lean's proof of `partial_fixpoint`, which copies a local function that holds a recursive call at every jump to it: twelve joins in a row took 8 s, twenty would take hours. Where there is no proof the local function stays.) The function takes the variables that are live after the statement and that the function whose text it was cut from (the method, loop or outlined block) has a value for there: its own parameters, and the variables it assigns, those assigned inside the loops and outlined blocks it calls included; they are in the order of the method (parameters, then locals). It can take a variable that its code never reads. A parameter that the loop does not write but that the code after the loop reads is live after the join point, though the exits of the loop hand back only what it writes, and it is passed along. A variable that is live and is no parameter of the function (the loop does not mention it) is not taken: `AlgoGcdIter.gcdBinary.join1 a b`, not `shift`. A join function is a function *of the block* of the function it is made from only when its code leads back into the block: it repeats the loop, or calls a function that does. One whose code does not (`RecursionFibBounded.fib.join1`, which is `.ok s0`) is an ordinary `def` before the block, like any function that is not in a cycle, and is called from the root: `_root_.….fib.join1 s0`.

**Which join points are made into functions, and their numbers.** A function is *in a cycle* when its strongly connected component ("Recursion and the order of definitions") has a cycle: the function names itself, or its component has two functions or more. Every join point written directly in the text of a function in a cycle is made into a function. A join function *leads into a cycle* when its code, the local join points inside it included, names a function that is in a cycle (it calls a loop, an outlined block or a method that is in a cycle, or repeats its own loop), or jumps to a join function that leads into a cycle and was numbered before it. The join points inside the code of a join function that leads into a cycle are made into functions in turn; those inside one that does not stay local (`jp1`, ... in its text, as in a function that is not in a cycle). The join functions are numbered from 1 in each method, by a queue. It starts with the functions of the method that are in a cycle, in the order of the list below (its own, then its loops by id, then its outlines by id). The function at the head of the queue gives the next numbers to the join points written directly in its text, in the order in which that text defines them from top to bottom, written with the join points as local functions (a continuation that has one place is part of the text where it stands, so its join points are met there; those inside the code of another join point are not met in this walk). A join function that leads into a cycle goes to the end of the queue as it is numbered, and numbers its own join points when it reaches the head. So the join points inside the code of a join point are numbered after those of the functions that were waiting before.

**Loops and outlined blocks.** A `loop` is the function `Class.method.loop<id>`, an outlined block the function `Class.method.outline<id>`. Both are called where the statement is, with the variables they read (`liveIn ∩ mentioned`, `docs/notes/emitter-m2.md`: the variables live where the region starts and mentioned inside it), in the order of the method: parameters, then locals. A function that has none takes `(_ : Unit)`: a function without a parameter is a constant of the compiled program, which Lean evaluates when the program starts, so a loop that does not end would stop the program before it read a line (the same holds for a *method* with no parameter that has a loop, a call or an outlined block; a method that has none of those stays a constant, as in M1).

The function returns, as `JResult (...)`, written literally, a tuple whose order is PLAN §6.3's: **the variables that it writes and that the code it returns to reads** (in the order of the method), **the value of a `return` inside it** (when it has one), and **the exit tag** (when it has more than one exit); one component is not a tuple, and none is `Unit`: the function's type is `JResult Unit`, each exit is `.ok ()` and the caller binds `let _ ← ...` (a region with one exit that is not a `return` and no variable to hand back). The *exits* of a region, in this order, are: its normal exit (a loop's own `break`; the end of an outlined block that can complete); then each `break` or `continue` of a label outside it, in the order of their first occurrence in its text; then the `return`. The tag of an exit is its number from 0, a `Nat`. A region that has no exit at all (a loop with an empty body, or one that every path leaves by a `throw`) is given the return as its one exit, so that the code after it has a type; it is never run. At each exit the components are the variables live there: a component that the code reached through that exit does not read is a dummy (`0#32`, `0#64`, `false`; for a variable of an array type, or from M4 of a class type, `(_root_.Option.none : T)` with its Lean type written), which nothing reads. The caller binds the tuple (`let (a, ret1, tag1) ← ...`, the binders named like temporaries) and goes on with the exit that was taken: a chain of tests on the tag, `if tag1 = 0 then ... else if tag1 = 1 then ... else ...` with the last exit as the final `else`, each arm being the jump of the IR (to the code after the statement, a `break`, a `continue`, a `return`) in the caller's context. (From M3 the roots of "Arrays, narrow types and the checker (M3)" are variables of the method like the locals, and every `return` reads the roots of the written parameters; a method of type `V` has no component for a value.)

**The numbers of the temporaries.** The temporaries `qN` and `rN` (divisions), `lenN`, `rowN` and `arrN` (M3), `selN`, `retN`, `tagN` and `bN` (the `Z` result of a call) are numbered in the method, each name with a counter of its own that starts at 1 and skips a spelling that a variable has, over all the functions of the method (its own, its loops, outlines and joins) together. The order is that of the IR's text: statement by statement; the operands of an expression from left to right, then its division; an `if` its condition, then its then-arm and its else-arm, and only then what follows the statement. Two things differ from the text of the IR. The body of a loop or an outlined block is numbered where the statement stands, before the `retN` and `tagN` of its call (`Tags.exits.outline0` has `tag1`, the method `tag2`). A `switch` numbers the divisions of its selector, then its default, then `selN`, then its cases in order. The numbers need not grow down the file: a continuation written inside an arm was numbered after both arms, and a function written earlier in the file may hold the higher numbers.

**Names that Lean reads in its own way.** Inside the definition of a function that is in a cycle, the functions of its block are named without `_root_` (a definition names itself and the others of its block as it makes them, and `_root_` names only what is already declared). So a variable that is spelled like the first component of such a name (a parameter `p` of `p.A.f`) would be read first, as in M1's rules for locals: the methods that have a function in a cycle are written again with those components reserved, and the variable takes the next free spelling (`p_`). Spellings are compared as they are written: the first component of a class `end.K` is `«end»`, which is what a variable `end` is written as, so that variable becomes `end_`. The caller outside the cycle writes the name from the root. A variable called `fuel` is renamed in fuel mode, where `fuel` is a name of the emitter.

**Recursion and the order of definitions.** Each function names the functions it calls (a loop names itself for its repeat). The groups of functions that call each other, a loop and itself, a method and itself or a method that calls it, are the strongly connected components of that graph; a component of one function that does not name itself is an ordinary `def`. Every other component is a *block*: one `def ... partial_fixpoint` for a function that names itself, and a `mutual ... end` with `partial_fixpoint` on each function for two or more (D2: the `JResult` type, written literally, is what gives `div` as the bottom; the check of `AchatesProof.FixpointCheck` runs on the package, and `F` is the number of `partial_fixpoint` lines of `Funs`). The blocks come in dependency order, callees first, found by a depth-first search that starts from the functions in the order of the document (for each method its own function, then its loops by id, its outlines by id, its joins by number) and visits the functions that a function names in the order of their first mention in its text, written with the join points as local functions of it. That is the order of this walk: the lines of a block from top to bottom; a call, or a jump to a join function, names its function at its line (a join function is met where it is jumped to; it has no definition in the text of the function that holds the jump); the arms of an `if` chain from the last to the first (the final `else` first, the first `then` last), each arm walked the same way; and the body of a local join point (`let jpN ... => do`) not where it is defined but after everything that follows its definition in the same block, the last defined first. A component is written when the search leaves it, so the same document gives the same text (`CallChain`: `step, e5 ... e1, weigh, argOrder`; `Outlines.bothArms`: `outline1` before `outline0`). A function comes after every function it calls unless they are in one block (so a method comes after the loops, outlines and joins it calls, and after the methods it calls), and the functions of a block are in the order of that list.

**Bound of a mutual command (`FIXPOINT_BLOCK`, C2-T1w).** The checker judges blocks of two or more functions before emission. For n functions and R occurrences of their names in the block's bodies, J = nR. N counts each body step and its expression tokens, as well as each binding pattern and the signature's parameter names and types and result type. Q sums each function's squared step count, and P sums each function's non-pure steps times its nodes (a pure step is a `let ... := ...` binding whose text contains no `←`). A sums a_f × max(a_f, w_f), where a_f is the number of parameters as written and w_f is the number of result components (one for a non-product, including Unit). The exact integer rule is J / J_MAX + N / N_MAX + Q / Q_MAX + P / P_MAX + A / A_MAX ≤ 1, with J_MAX = 16,384, N_MAX = 16,384, Q_MAX = 8,388,608, P_MAX = 1,048,576 and A_MAX = 131,072. Above it, every contributing method is `REJECTED` with `FIXPOINT_BLOCK`, and S* removes its callers. Singleton definitions keep their existing limits. The emitter counts the actual mutual command independently and checks the block totals and each function's steps, non-pure steps, nodes, references, parameters and result width against the checker's counts. A larger emitter count names the first function in an internal error and returns no package.

**Why these constants.** J measures the joint cost of recursive references, N the text's nodes and depth, Q the growth of long pure-step functions, P the extra cost of binds among the nodes of their function, and A the growth with parameters and result width. Each constant is a power of two whose costliest measured kind at its end builds within 100,000 heartbeats, half Lean's default 200,000, counting elaboration and every compiler branch of the package build. The next power exceeds that target or fails to build. The measurements include the five ends and family shapes along the five-measure face, including wide loops and joins and edges between A and the other measures. Every family shape builds within 100,000 heartbeats. A shape outside that family is held by the bound only as far as its cost grows with what the five measures count, at the rates of the measured kinds (decision "C2-T1za"). The recorded census of goldens, generator inputs, deep review inputs and seven libraries has a maximum score of 0.601 by the counts of its text. See `docs/notes/c2-t1z.md`, `docs/notes/c2-t1za.md` and `docs/notes/c2-t1w.md` for the measurements, and `docs/ownership.md` section 7 for the counts and refusal.

**Fuel (the fallback of D2).** The form of a loop and of a recursive method is `partial_fixpoint` (above), and it is what `achates lean` writes. Fuel is D2's named fallback, an option of the emitter that `achates lean` does not offer (decision "D2 sealed", items 3 and 5). `LeanEmitter.Options(false, Recursion.FUEL)` writes the same functions without `partial_fixpoint`: a function in a cycle takes `(fuel : Nat)` first, matches on it (`| 0 => JResult.div`, `| fuel + 1 => do ...`), and passes `fuel` (what is left) to each call inside its block and the constant `«#fuel» : Nat := 1099511627776` (2^40) to each call from outside, from `Bridge` included. Join points stay local. A run that needs more than 2^40 steps in one function gives `div`: more than any run reaches (D13's 2 s is five million iterations at the 370 ns a step of D2), and the model never claims a result that the JVM does not give. Fuel was the form that always built, until the runtime was sealed: `docs/notes/emitter-m2.md` has the programs that `partial_fixpoint` did not build over the plain runtime, and with the sealed operations of "Sealed definitions" it builds them (`docs/notes/d2-spike.md`). Taking fuel is therefore an event of its own, not a setting: a valid program that the kernel does not build with the sealed runtime, for a reason that sealing does not remove, and that builds with fuel, which is a finding and a new decision, because PLAN §13's claim would then need the fuel bound that its text does not have (decision "D2 sealed", items 3 and 5).

### Arrays, narrow types and the checker (M3)

The IR of M3 adds the types `B`, `S`, `C`, arrays and `V`; the place `elem`; the expressions `alen`, `newarray`, `multianewarray` and `const null`; the statements `store`, `check.nonnull`, `check.index`, `check.newsize` and `return` without a value; and the condition `nullcmp` (`docs/ir-spec.md` section 3). This section is how the emitter writes them. What they mean is section 4 of the spec; the model that the function computes is the value model of `docs/ownership.md` section 2, and the emitter takes what that model needs and the IR does not hold from the checker's resolution (section 9 of that file). The text was checked by `ArraysRunTest` and `ArraysTest` (`frontend/emit`), and by the differential of the gate over every fixture of M3 (docs/notes/emitter-m3.md).

**Which methods.** The emitter runs the checker (`frontend/own`) on the document it is given, as `achates check` does, and writes a function for each callable method in S* (`docs/ownership.md` 8). For an accepted entry its name is the manifest's `lean` (a difference is an internal error: the two implementations of "Names" must agree, and a test compares them). A method outside S*, including every method the lifter refused, has no function or registry entry. A marker method in S* has a function and a rejected manifest entry, but no registry entry (below). `Funs.lean` lists each method without a function as a comment with its reasons, the lifter's first:

```lean
-- No model, refused by the lifter (docs/ir-spec.md section 7):
--   review.Refuse#bad(I)D: FLOAT;
-- No model, rejected by the checker (docs/ownership.md section 7):
--   p.A#alias([[II[I)V: ALIAS_STORE line 7;
```

The checker also decides which methods a caller can name: a method with a callee outside S* is rejected (`UNKNOWN_EXTERNAL`), so every `call` in a function names a function of the package. A document the checker gives no manifest (a name that "Names" refuses, a limit of its analysis) is refused whole by the emitter, with the checker's message. `achates lean` reads the manifest file for its digest and its `lean` names; the emitter does not read the file, it reads the checker's answer for the same document, so a manifest edited by hand changes nothing in the Lean that is written.

**Types.** The Lean type of a parameter, a local, a result and a root:

| IR | Lean | Notes |
|---|---|---|
| `Z` | `Bool` | at the boundary only (D10) |
| `B`, `S`, `C` | `JByte`, `JShort`, `JChar` | at the boundary only: a body holds the `int` of `Java.ofByte`, `Java.ofShort`, `Java.ofChar`, and a result is `Java.toByte`, `Java.toShort`, `Java.toChar` of an `int`; `short` and `char` are one Lean type, so the format type tells them apart (the bridge below) |
| `I`, `J` | `JInt`, `JLong` | |
| `V` | | no component: a `void` method gives its written arrays, or `Unit` when it writes none |
| `[T` | `JArrayRef T'` | `JArrayRef α` is `Option (JArray α)`: `none` is `null`. `T'` is `JInt`, `JLong`, `JByte`, `JShort`, `JChar`, `Bool` (for `[Z`) or, for a row, `JArrayRef …`; `[[I` is `JArrayRef (JArrayRef JInt)` |
| `L<c>;` (M4) | `Option S` | `S` is the structure of the class `c` (`p.A.«#T»`, "Objects, calls and exceptions (M4)"): `none` is `null` |

`some` and `none` are written `_root_.Option.some` and `_root_.Option.none`, like every global, so a local of the program called `some` or `none` hides nothing. Lean's linter does not like the binder all the same, so such a local is `j_some_` or `j_none_` (rule 4a).

**Roots and snapshots.** The function has no heap (D4): an array is a value, and a store gives the new value; from M4 an object is a value too, a structure, and a `putfield` gives the new object. The checker's resolution says, for each statement that uses a reference local, which *root* the local's array or object belongs to and along which *path* (`docs/ownership.md` sections 2 and 4). A root is the array or the object of a reference parameter as it was at entry, `P(k)` (`this` is parameter 0), or the array or the object that an allocation made, `A(n)`. The checker numbers the allocation statements of a method from 0 in the order of the text (`newarray`, `multianewarray`, and from M4 `new` and a call with an array or an object as its result: `docs/ownership.md` section 9), every one of them, whether or not a path or a move reaches its root; the emitter takes `n` from the resolution, so a root that nothing reaches has no variable and its number goes to no other root (`«#A1»` after an unreached `A(0)`). The emitter keeps a root as a variable of the function, `«#P<k>»` or `«#A<n>»`, for each root that a statement reads or writes the contents of, and for each written parameter (even if no statement writes it: it is handed back unchanged); "Objects, calls and exceptions (M4)" lists the statements of M4 that reach a root. `let «#P0» := a` at the start of the method is the root of the parameter `a`: after it the local `a` and the root are two variables, so that `a = b` (which the IR allows) hides nothing. A root is a variable like the others for "Control flow (M2)": a loop or an outlined block takes it when it is live and mentions it, and hands it back when it writes it, in the order of the method (parameters, locals, then the roots, parameters' first).

**Allocation-root placeholders (M6, E3).** When the checker's resolution has an `M(p)` at any use in the method or its outlines, the method starts every kept allocation root with `let «#A<n>» := (_root_.Option.none : T)`, where `T` is the root's Lean reference type. These lines follow the parameter-root bindings, in allocation-number order, before the body, with no source-line comment. For an `int[]` root the line is `let «#A0» := (_root_.Option.none : _root_.JArrayRef _root_.JInt)`. The allocation later binds the root to its value as below. The placeholder supplies the root on a path that did not allocate; no statement reads its contents there (`docs/ownership.md` 9, E3).

A *reference local* is a variable too, and holds the reference as it was assigned: a snapshot. `assign x (load y)` copies it, `assign x (const null)` makes it `none`, an allocation `some` of the new array, and the read of a row the row of the root at that point. A write through another name does not change the snapshot, so the snapshot is read only for what no write changes, the identity of the object: whether it is `none`, and its length. That is `check.nonnull`, `check.index`, `alen`, `nullcmp` and the copy. The contents are read and written through the root, along the path of the statement's resolution:

- **A path is read where it is used.** A path `(R, s₁, …, sₙ)` is the root's variable `V₀` and, for each step `sₖ`, one read of the reference `V_{k-1}`, bound to the temporary `Vₖ`: for an index step `[e]`, `let rowK ← Java.aaload V_{k-1} e'` (the step's expression is rendered where the path is used, with the locals as they are then: `docs/ownership.md` section 4 guarantees that they are as they were when the path was made); for a field step `.f` (M4), `let fldK ← Java.getfield V_{k-1} (fun c => c.«#f»)`, written `getfield` whatever the field's type is, since a step ends at an array or an object, a reference. A path with no step is the root's variable itself. `Vₙ` is the reference at the path, and it is what `⟦x⟧` stands for below, for a local `x` that is bound to the path.
- **A maybe-null path at a boundary (M6, E2).** For a local `x` bound to `M(p)` at a permitted boundary (`docs/ownership.md` 5.0 and 9), read its snapshot to decide presence and read the current path only in the present arm. With lines `S₁`, …, `Sₘ` that read the path and final reference `Vₙ` from the path rule above, write `let maybeK ← if _root_.Java.isnull x then .ok _root_.Option.none else (do S₁; …; Sₘ; .ok Vₙ)`, and use `maybeK` in place of `⟦x⟧`. With no path step the present arm is `(do .ok V₀)`, so a return from the fresh root `A(0)` is `let maybe1 ← if _root_.Java.isnull r then .ok _root_.Option.none else (do .ok «#A0»)` followed by `.ok maybe1`. The path reads stay inside the `do`; an absent snapshot reads no root.
- **A write goes to the root.** A write acts on the tree at a path `p = (R, s₁, …, sₙ)` and goes up. `p` is read down to `Vₙ`; the operation is applied to `Vₙ`: for `store elem(a, i) := v`, `let arrK ← Java.iastore Vₙ i' v'`, which gives the new array object; for `store field(b, C, f) := v` (M4), `let objK ← Java.putfield Vₙ (fun c v => { c with «#f» := v }) v'`, which gives the new object. Then, for each step from the last, the reference above gets the new tree: `let arrK ← Java.aastore V_{k-1} eₖ' (some <new tree>)` for an index step, `let objK ← Java.putfield V_{k-1} (fun c v => { c with «#f» := v }) (some <new tree>)` for a field step (M4). The root's variable is bound to `some` of the last result: `let «#P0» := _root_.Option.some arr3`. The rest of the tree is the old value.
- **A move copies the tree.** `store elem(a, i) := load t` (and, from M4, `store field(b, C, f) := load t`) where the resolution says the store moves the root `A(n)` is the operation `Java.aastore Vₙ i' «#A<n>»` (`Java.putfield Vₙ (fun c v => { c with «#f» := v }) «#A<n>»`) on the tree at the path of `a` (of `b`) and the way back up: the tree of `A(n)` becomes the element or the field, and from then on the resolution gives every binding that was rooted at `A(n)` the slot's path. A *copy* (M4: the slot has the type of a value class, and the resolution says copy) is the same line with `⟦t⟧`, the reference at the path of `t`, in place of `«#A<n>»`, and nothing is rebound. A copy reads two paths, and it reads them in this order: the path of the slot's base (`a` or `b`) first, down to the reference that the operation is applied to, then the path of `t`, each with its own lines `fldK` and `rowK` from the root down, and then the operation: a path with no step has no line, and a move has only the first, `«#A<n>»` being a variable. For `x.b = t` with `x` at `(P0, .c)` and `t` at `(P1, .a)`: `let fld1 ← Java.getfield «#P0» (fun c => c.«#c»)`, `let fld2 ← Java.getfield «#P1» (fun c => c.«#a»)`, `let obj1 ← Java.putfield fld1 (fun c v => { c with «#b» := v }) fld2`, and then the lines of the way up.
- **An allocation makes a root.** `assign x (new C)` (M4) is `let «#A<n>» := some z` and `let x := some z`, with `z` the zero object of `C`; the first line is written when a path, a move or a call reaches the root ("Which roots the function keeps"), as it is for `newarray`, and a `new` that nothing reaches (it has no constructor call and no use: the IR allows it, `javac` does not write it) is the second line alone. `assign x (newarray T n)` is `let arrK ← Java.newarray<L> n'`, `let «#A<n>» := some arrK` when a path or a move reaches the root, and `let x := some arrK`. `multianewarray` is `let arrK : JArray (…) ← Java.multianewarray<L> n₁' [n₂', …]`, with the type of the array object written (its result type is `JArray (JArrayRefN T rest.length)`, which Lean unfolds when it unifies and instance search does not see through).
- **A fresh array that is returned is returned from its root:** `return load t` with `t` bound to a path is the array at that path (the snapshot would be the array as it was allocated, before the writes). From M4 an object is returned the same way, and the object of a value class is returned as a copy of the tree at its path: `return load x` is `.ok ⟦x⟧` (with the tuple of "The result" when parameters are written).
- **An unreachable statement.** A statement in the unreachable state (`docs/ownership.md` section 9: after a certain throw, in a dead arm) has no entry in the resolution and runs in no execution. It is written over the local's own value, typed and never run, and it reads and writes no root (`⟦x⟧` is then `x`). (`int[] t = null; return t[0];`: `check.nonnull t` throws on every path, and `let x ← Java.iaload t 0#32` after it is that dead text.) A call in that state is written with the arguments as the locals' own values and with `_` for every component of its result ("Calls (M4)").

**Statements.** Each statement of the IR is its steps, in the order of the array, never reordered, merged or dropped (`docs/ir-spec.md` section 5). The path and length steps (`rowK`, `lenK`) and the operations after a check cannot throw, for the reason under "Division": each operation tests what it needs, and the check before it ran.

| IR | Lean |
|---|---|
| `check.nonnull x` | `Java.checkNonnull x` |
| `check.index a i` | `Java.checkIndex a i'` |
| `check.newsize n` | `Java.checkNewsize n'` |
| `assign t (load elem(a, i))`, a scalar | `let t ← Java.iaload A i'`: `iaload`, `laload`, `baload`, `zaload`, `caload` or `saload` by the type of `a`; `A` is the array at the path of `a` |
| the same, a row | `let t ← Java.aaload A i'` |
| `store elem(a, i) := v` | the operation (`iastore`, `lastore`, `bastore`, `zastore`, `castore`, `sastore`, `aastore`) and the way back up |
| `assign x (newarray T n)` | as above; `Java.newarrayZ`, `newarrayB`, `newarrayC`, `newarrayS`, `newarrayI` or `newarrayJ` by the leaf of `T` |
| `assign x (multianewarray T [n₁, …, nₖ])` | `Java.multianewarray<L> n₁' [n₂', …, nₖ']` |
| `assign x (const null)` | `let x := (_root_.Option.none : _root_.JArrayRef T')`: the type is written, because `Java.isnull` has nothing to infer it from |
| `alen(x)` in an expression | `let lenK ← Java.arraylength x` before the statement, and `lenK` in its place |
| `if (nullcmp isnull e)` / `notnull` | `if Java.isnull e' then …` / `Java.notnull e'` |
| `return` without a value | `.ok ()` or, when parameters are written, the tuple of them |
| `return v` | `.ok v'`, or the tuple of `v'` and the written parameters; a `toByte`, `toShort`, `toChar` or `toBool` of the IR is the function of that name |
| conversions `i2b`, `i2s`, `i2c`, `ofByte`, … | `Java.i2b e'`, … ("Conversions") |

**The result.** The result of a method is `JResult (ret × p₁' × …)`: the result (none for `void`), then the root of each parameter in the manifest's `writes`, in parameter order (PLAN §6.3). Every `return` reads those roots, so they are live to every return, and a loop or an outlined block that contains a `return` hands them back with the value in the exit that stands for the return (the exits and the tags of "Control flow (M2)" are unchanged; a `void` method's return exit has no component for a value, and the region's type is `Unit` when it has nothing else to give). A parameter that the method does not write is not handed back; if it is listed in `writes` and no execution writes it, the root is the argument and the model gives it back unchanged, which is the same value.

### Default-argument markers (M6)

M6-T3a specifies KD3 of the approved redesign (decision "M6-T3a, the redesign"; reviewer step 0, round 2); M6-T3b implements it. A parameter marked `kind: "marker"` in IR 2.3 has no Lean parameter, `Unit` argument, root, local or return component. The function's ordinary parameters remain in descriptor order, with the receiver first for a constructor. The method id and overload suffix still use the **full JVM descriptor**, including the marker; dropping an argument does not rename a method or collapse two overloads. Apply the ordinary name and collision checks to its function too. Its loop, outline and cycle functions likewise carry only live ordinary state, never a marker.

The emitter obtains the marker callee's name, summary, result kind, writes and resolution from the checker's callable information (`docs/ownership.md` 9), not from its rejected manifest entry, which has none of those members. It emits that function exactly when the callee is in S*. The helper is a normal function of `Funs`, with the ordinary constructor result and write-back rules, and no `No model` comment. The callable closure can include cycles with marked and ordinary methods; the existing cycle emission uses that same set, not accepted-entry statuses. There is no registry adapter or entry for a marked method, and no codec or harness input for its marker. Its `REJECTED` manifest entry is still reported as such by `achates check`.

A call uses the IR's `args`, which already omit the marker, and supplies no extra argument to the function. On the JVM that call supplies the last `null` by the effect-free push of L40; the callee's outcome is independent of that last argument. The emitted signature and call therefore describe the same computation on the ordinary arguments (IR section 4), even though the promise cannot make an entry claim for the marker's value. For the `m6-default` example of IR 10e the functions are `p.A.«d$default» (x : JInt) : JResult JInt` and `p.A.use (x : JInt) : JResult JInt`; `use` calls `_root_.p.A.«d$default» x`. Only `use` has a registry entry.

**Translation validation (M12-T5d).** A marker method has no record and no theorem in `Tv` and no row of `Ir.entries`. When it is in S*, it has its row of `Ir.helpers` ("The package"), which its callers' proofs read at a call of it. Its construct kinds and its callees count toward its callers' coverage (design m12-t1 section 9): in the `m6-default` example, `use` has a theorem when `use` and `«d$default»` are both eligible, and `«d$default»` has none. When such a method is eligible, `Tv` also holds one line `achates_tv_helper _root_.Ir.doc "<method id>" _root_.<function>`, with the method's id as a Lean string literal and its function's name ("Names"). The line comes after the lines and theorems of the method's callees, and before the theorem of every method that calls it, except a caller in its own recursive component. It declares no name and states nothing. It proves once, under its own heartbeat budget, the universal simulation under the method's `Ir.helpers` row that a caller's proof reads at a call of the method. No record, definition or theorem comes from it.

### Objects, calls and exceptions (M4)

The IR of M4 adds the class types `L<c>;`, the place `field`, the expression `new`, constructors, calls of instance methods, calls whose descriptors carry arrays, objects, narrow values and `void`, and the statement `throw` (`docs/ir-spec.md` 2.6, 3 and L30 to L35). This section is how the emitter writes them, and the sections above are changed where they say so. What the constructs mean is section 4 of the spec and the value model of `docs/ownership.md` section 2: an object is a structure value, the tree of a reference parameter is a root, and a call hands over copies of trees and writes back (section 5.1 of that file). The emitter takes from the checker what that model needs and the IR does not hold: the resolution of section 9 of that file, the callable information of each callee (`writes`, `returns`; for an accepted entry these equal its manifest members), and the *type class* of each class (its section 3). The names of the runtime are those of "Fields (M4)" and "Exceptions" (M4-T1e). `docs/notes/naming-objects-m4.md` has the Lean that this text was checked with: the examples `m4-objects`, `m4-dispatch`, `m4-throw` and `m4-args` of `docs/ir-spec.md` section 11, written by hand from the text, built and run.

**No `kind` test** (decision "M4-leaf"). Nothing below reads the `kind` of a class record to decide how a class is written: the checker's type class does. A class that the checker takes as a type is a structure, whatever its kind, so a class of kind `class` that no analysed class extends (a leaf class, from M4-T16c on) is written exactly as a final class with the same fields is, and this text does not change when that rule lands.

**The structures (`Types`).** One structure for each class record of the document that the checker makes a *value class* or an *owned class* (`docs/ownership.md` section 3), and none for any other class: an open class and a throwable class have none. The structures come in the order of a depth-first search that starts at the records in the order of the document (ascending `name`) and visits the classes of a record's fields in field order; a class is written when the search leaves it, so a structure comes after the structures of its fields' types. The search starts at *every* record of the document, those that get no structure included (an open class, a throwable class), and goes through such a record to the classes of its fields and writes nothing for it, so that a structure whose only way in is a record without one is placed where that record stands: with `s.A` (open) first, holding a field of `s.D`, and then `s.B` holding a field of `s.C`, the order is `s.D`, `s.C`, `s.B`. Each record is visited once (the field types of the value and owned classes cannot form a cycle, section 3 of that file, but those of an open class can, as a list node does), and a field whose class has no record in the document is not visited. Only a field of class type `L<c>;` is followed; a field of array type (whose descriptor starts with `[`) is not followed, even when its element type is a class. Each class is a comment line with its binary name, the structure, a blank line, and the zero object; a blank line separates two classes, and the file ends with one `\n`:

```lean
-- p.A
structure p.A.«#T» where
  «#x» : _root_.JInt
  «#w» : _root_.JArrayRef _root_.JInt
  «#f» : _root_.Bool
  «#b» : _root_.JByte

def p.A.«#zero» : _root_.p.A.«#T» :=
  { «#x» := 0#32, «#w» := _root_.Option.none, «#f» := _root_.Bool.false, «#b» := 0#8 }
```

`Types.lean` starts as in M1: the import, a blank line and the line `-- Generated by …`. A document with no such class has, as before, the one further line "Types is empty …" and nothing else (so no golden of M1 to M3 changes); a document with a class has a blank line and the classes after the header, and not that line. The comment line is written as the comment of a refused method is (rule 1 and rule 3 of "Names" apply to a comment). A class with no field has `where` and no field line, and the instance `{}` as its zero object.

- **The fields** are the record's `fields`, in order. A field of the class's superclass is not here: the checker's classes have `java.lang.Object` or `java.lang.Record` as their superclass (`docs/ownership.md` section 3).
- **The Lean type of a field** is the type of a field of the IR, stored as its own type: a `boolean` is a `Bool`, a `byte`, a `short` and a `char` are the `BitVec`s of the runtime, as the element of a `byte[]` is (D4). The operations of "Fields (M4)" widen a narrow field on a read and narrow on a write, so no body sees a narrow value in a field.

  | Field type | Lean type | Zero |
  |---|---|---|
  | `Z` | `_root_.Bool` | `_root_.Bool.false` |
  | `B` | `_root_.JByte` | `0#8` |
  | `S` | `_root_.JShort` | `0#16` |
  | `C` | `_root_.JChar` | `0#16` |
  | `I` | `_root_.JInt` | `0#32` |
  | `J` | `_root_.JLong` | `0#64` |
  | `[T` | `_root_.JArrayRef T'` | `_root_.Option.none` |
  | `L<d>;` | `_root_.Option S` with `S` the structure of `d`, `_root_.p.B.«#T»` | `_root_.Option.none` |

- **The zero object** `C.«#zero»` is what a `new` makes (JVMS §6.5 `new`: every field zero). The `none` in a field of an array or class type is the *placeholder* of `docs/ownership.md` sections 2 and 9: the object that a `new` makes holds `null` there until its constructor assigns the field, and no accepted method observes it (definite assignment, section 4 of that file), so the model needs no other value.
- **Names.** The structure of a class is its Lean name (the components of the class, by the rules of "Names") followed by the component `«#T»`: `p.A.«#T»`, `p.«Outer$In».«#T»`. The zero object is `C.«#zero»` and the codec of "The bridge for objects (M4)" `C.«#fmt»`. A field `f` is written `«#<n>»`, with `<n>` the name `f` after rule 1 and in the characters that rule 3 allows; rules 2, 4 and 4a are not needed, because a name with a `#` is quoted and is no name of Lean's or of the program's. Two fields of one class that get one spelling (`unsafe` and `un_safe`) make the emitter refuse the document, naming the class, as two methods do. A class named `p.A` has the methods `p.A.f` and the structure `p.A.«#T»` in one namespace, and they cannot meet: no component of a name from the IR holds a `#` (`docs/ir-spec.md` 2.2), and what Lean declares under a structure (`mk`, `rec`, `casesOn`, `noConfusion`, `noConfusionType`, `recOn`, `ctorIdx`, the equations and the sizes) is under `«#T»`, where only a field could meet it and a field has a `#` too. That is why a record's accessor `x()`, a method called `mk` or `rec`, and a field called `mk` need no renaming (`docs/notes/naming-objects-m4.md`, section 2).

**Which roots the function keeps.** As in "Roots and snapshots", a root is a variable `«#P<k>»` or `«#A<n>»` when a statement reaches contents through a path that the resolution roots at it, and for each written parameter. In M4 the statements that reach contents are: a heap read or a store of an element or a field, at the root of the path of its array or object local; a `store` that moves or copies a tree, at the root of the stored local's path too; a `call`, at the root of the path of each of its reference arguments (the receiver included); and a `return` of a reference local, at the root of its path. So the root of a `new` that the resolution reaches is always kept (its constructor's call is where its tree changes), the root `«#P0»` of a constructor is always kept (it is the result), and a root that none of these reaches is no variable: a `new` that no call follows and no statement uses writes no `let «#A<n>»` line (the `new` row of the table below). `let «#P<k>» := <the parameter>`, for each kept root of a parameter in order of `k`, comes first in the body, as in M3: `let «#P0» := «this»`.

**`⟦x⟧`** stands, for a reference local `x` that a statement uses, for the reference at the path that the resolution gives `x` at that statement, read as "A path is read where it is used" says (the lines `fldK` and `rowK` come just before the line of the statement); and for `x` itself when the resolution gives it no usable path (its binding is `null`, or the statement is unreachable). A path with no step is the root's variable.

**Statements.** Every line written for a statement carries the statement's `-- line N`, as before. The statements of M3 that take a local of an object type are written as they are for an array local: `check.nonnull x` is `Java.checkNonnull x`, `nullcmp` is `Java.isnull` and `Java.notnull`, `assign x (load y)` is `let x := y`, a `Null` argument is `x` itself. The new ones:

| IR | Lean |
|---|---|
| `assign x (load field(b, C, f))`, `f` of type `I`, `J`, an array type or a class type | `let x ← Java.getfield ⟦b⟧ (fun c => c.«#f»)`: `x` is the field as it is, a reference for an array or a class type (the snapshot) |
| the same, `f` of type `Z`, `B`, `S` or `C` | `let x ← Java.getfieldZ ⟦b⟧ (fun c => c.«#f»)`, `Java.getfieldB`, `Java.getfieldS`, `Java.getfieldC`: an `int` (0 or 1; sign-extended; sign-extended; zero-extended) |
| `store field(b, C, f) := v`, `f` of type `I` or `J` | `Java.putfield` on the tree at the path of `b`, and the way up ("A write goes to the root"): `let objK ← Java.putfield V (fun c v => { c with «#f» := v }) v'` |
| the same, `f` of type `Z`, `B`, `S` or `C` | `Java.putfieldZ`, `Java.putfieldB`, `Java.putfieldS`, `Java.putfieldC` with the `int` `v'`: the runtime narrows it |
| `store field(b, C, f) := load t`, `f` of an array or class type | the move or the copy ("A move copies the tree"): `let objK ← Java.putfield V (fun c v => { c with «#f» := v }) «#A<n>»`, or `⟦t⟧` for a copy, and the way up |
| `assign x (new C)` | `let «#A<n>» := _root_.Option.some z`, when a path, a move or a call reaches the root (as for `newarray`: "Which roots the function keeps"), then `let x := _root_.Option.some z`, with `z` the zero object of `C`, `_root_.p.A.«#zero»` |
| `assign x (const null)`, a class type | `let x := (_root_.Option.none : _root_.Option S)`, the type written as for an array |
| `return load x`, a reference | `.ok ⟦x⟧`, or the tuple of it and the written parameters; an object of a value class is returned as the tree at its path, which is a copy |
| `throw C` | `.throw e` ("Exceptions") |

The lambdas `fun c => c.«#f»` and `fun c v => { c with «#f» := v }` are the projection and the update that "Fields (M4)" asks for. Their binders are `c` and `v`; nothing else occurs in them, so no variable of the program can be captured. A field of a class record is named by the place `field(b, C, f)` with `C` the class that declares it, and the structure that the lambda is over is that of `C`.

**Calls.** A call node names its `target`, whatever its `dispatch` is, `exact` or `cha` (the lifter chose the method, `docs/ir-spec.md` L34, and the model of the callee is the one that the call runs), and the callee's Lean name is its name in the checker's callable information (equal to the `lean` of an accepted manifest entry), written from the root or, inside the block of its own cycle, without `_root_` ("Names that Lean reads in its own way"). A call is written only where the callee has a function, which the checker's rule on callees gives. An instance method is a function with the receiver first; a constructor is called like any method. A class's own methods are functions of the generated package, never runtime operations (`plan/M4.md`, "Carried from M3-D2"): the call is `_root_.p.A.get`, no function of `Java` is written for it, and none is a `sealed def`.

- **The arguments**, in the order of the callee's ordinary parameters, receiver first; no marker argument. A scalar for a parameter of type `I` or `J` is the expression `e'`. A scalar for a parameter of type `Z`, `B`, `S` or `C` is `Java.toBool e'`, `Java.toByte e'`, `Java.toShort e'` or `Java.toChar e'`: the callee's model takes a value of its type, and the lifter writes the call only where the IR shows `e` to be in its range (`docs/ir-spec.md` 3.2.3), so the conversion keeps the value. A reference (`load x`) is `⟦x⟧`, a copy of the tree at its path (an array and an object are values). The lines that read the paths of the arguments come after the steps of the divisions and before the call, argument by argument.
- **The components of the callee's result** are what its callable information and function return: its value, unless it is `void` or a constructor, then the tree of each parameter in its callable `writes`, in parameter order, each as the reference of its type (`JArrayRef T'`, `Option S`). A constructor returns the tree of its receiver first, then the tree of each parameter in its callable `writes`, in parameter order ("A constructor"). Every component is written back to its corresponding argument; the receiver occurs only once because it is absent from the constructor's `writes` (`docs/ownership.md` section 8). The call binds them as follows.
  1. *Nothing to bind:* a callee that has no component, and a result that the statement drops while the callee writes nothing, is `let _ ← callee args`.
  2. *The callee writes nothing, and the statement uses the result:* the lines of "Control flow (M2)", `let x ← callee args`; for a result of type `Z`, `B`, `S` or `C`, `let bN ← callee args` and `let x := Java.ofBool bN` (`Java.ofByte`, `Java.ofShort`, `Java.ofChar`); for a result that is an array or an object, `let x ← callee args` (`x` holds its snapshot) and, when the resolution gives the call statement a kept root `A(n)`, `let «#A<n>» := x`.
  3. *The callee writes parameters, or is a constructor:* the components are bound together, `let (res1, wb1, wb2) ← callee args`, with `res<n>` for the value (`_` when the statement drops it or the callee has none) and `wb<n>` for each tree; one component alone is `let wb1 ← callee args`. Then a *write-back* for each tree, in the order of the callee's parameters: the tree at the path of the argument becomes `wb<n>`. For the bare root `R` that is `let R := wb<n>`; for a path with steps it is the replacement of "A write goes to the root": the path is read down to its last parent, the last step is `Java.aastore` or `Java.putfield` of `wb<n>` into the parent, and the way up follows. The lines of the statement's use of the result come last: `let x := res<n>` (`Java.ofBool res<n>` and so on for a narrow result) and, for a kept root, `let «#A<n>» := res<n>`.
- **A maybe-null argument's write-back (M6, E2).** For a call argument `x` bound to `M(p)`, with root variable `R`, let `S₁`, …, `Sₘ` be the ordinary write-back lines above, including the final rebinding of `R`. Write `let R ← if _root_.Java.isnull x then .ok R else (do S₁; …; Sₘ; .ok R)`. The absent arm keeps the current root; only the present arm reads the path and writes the tree back (`docs/ownership.md` 9, E2). For a bare root the line is `let «#P0» ← if _root_.Java.isnull a then .ok «#P0» else (do let «#P0» := wb1; .ok «#P0»)`. For one field step `.f` it is `let «#P0» ← if _root_.Java.isnull a then .ok «#P0» else (do let obj1 ← _root_.Java.putfield «#P0» (fun c v => { c with «#f» := v }) wb1; let «#P0» := _root_.Option.some obj1; .ok «#P0»)`. The whole conditional has the call's source-line comment, when present; the lines inside its `do` have none.
- **A write-back reads its path again.** The path of each write-back is read at that point and not taken from the reads that made the arguments, because an earlier write-back of the same call has changed the root's variable: with `f(m[0], m[1])` writing both, the second write-back goes into the root that the first one made. The locals that a path's index expressions read are as they were at the call, since the result is assigned after the write-backs (`docs/ownership.md` section 9: `x = fill9(t)` writes back at `m[x & 1]` with the `x` of the call).
- **An unreachable call** (no entry in the resolution) is written as above with `⟦x⟧` the local itself, `_` in place of each `wb<n>`, and no write-back.
- **A constructor.** `p.A#<init>(II)V` is the function `p.A.new` (`p.A.new_II_V` when the class has other constructors): the receiver `«this» : _root_.Option S` first, then the declared parameters; its result starts with the tree of the receiver at the return, which is the object that it built (`docs/promise/same-behavior.md` 3.4), followed by the roots of its written declared parameters, in parameter order (PLAN §6.3). When it writes no declared parameter its result is `_root_.JResult (_root_.Option S)`; otherwise the components form the right-nested product of "The result". Its root `«#P0»` is the receiver and it is never in `writes`. The function starts from the object that its receiver holds: the zero object, when a `new` made it, or the object so far, when another constructor of the class calls it with `this(…)`. So the caller makes the zero object, and the call replaces it:

  ```lean
    let «#A0» := _root_.Option.some _root_.p.A.«#zero»  -- line 32
    let t1 := _root_.Option.some _root_.p.A.«#zero»  -- line 32
    …
    let wb1 ← _root_.p.A.new_II_V «#A0» s2 2#32  -- line 32
    let «#A0» := wb1  -- line 32
  ```

  `this(…)` is the same call with the receiver `⟦this⟧`, the root `«#P0»`: `let wb1 ← _root_.p.A.new_II_V «#P0» x 4#32` and `let «#P0» := wb1`. No line is written for `Object.<init>`, `Record.<init>` or the constructor of an exception class (`docs/ir-spec.md` L33, L35). Constructors of one class are overloads of one name, `new`, by the rule of "Overloads".

**The result of a method.** "The result" above holds with these readings. `this` is parameter 0, a reference parameter like another: when its tree is written, the component is `«#P0»` and has the type `Option S`, in the position of `this` among the written parameters (`JResult (ret × this' × p₁' × …)`, PLAN §6.3). A parameter of a value class is never in `writes`. A constructor returns `«#P0»` followed by the roots of its written declared parameters; every `return` reads all these roots, so loops, outlined blocks and join functions carry them too. With no written declared parameter every `return` is `.ok «#P0»`; with a written parameter at position 1 it is `.ok («#P0», «#P1»)`. A function that writes `this` and returns an `int` has the type `JResult (JInt × Option S)`.

**Exceptions.** `throw C` is the last statement of its array and gives `.throw e`, `e : JExn` being the value of `C` (decision "M4-T1e"): for a predefined class the constant of "Exceptions" (`_root_.JExn.illegalArgumentException`); for another modeled class `_root_.JExn.sub "<name>" <e of its superclass>`, the superclass taken from the `super` member of the class's record and so down the records to a predefined class, which ends the term. `<name>` is the class's binary name as a string literal (the four words of rule 1 are written as the ids of the registry write them: their first character as `\x..`). `p.A$MyExn` over `RuntimeException` is `_root_.JExn.sub "p.A$MyExn" _root_.JExn.runtimeException`, and a class `p.B` over it `_root_.JExn.sub "p.B" (_root_.JExn.sub "p.A$MyExn" _root_.JExn.runtimeException)`. No definition is made for a class: the term is closed, written where the `throw` is. As `.ok e'` does, `.throw e` writes `e` in parentheses when it is an application and alone when it is a constant: `.throw (_root_.JExn.sub "p.A$MyExn" _root_.JExn.runtimeException)`, `.throw _root_.JExn.illegalStateException`. The message of the exception, and its constructor, are no step (`docs/ir-spec.md` L35). A `throw` ends its array, so it has no place in "Continuations and join points" and adds no exit to a loop or an outlined block.

**Temporaries.** The temporaries of M4 are numbered as those of M3 are ("The numbers of the temporaries"), in the order in which the text of each statement writes them: first the path lines of the statement (`fld` and `row`, from the root down), then its operation (`obj`, `arr`), then the lines of the way up in the order they are written. A statement that reads two paths, a copy into a slot, writes the lines of the slot's path first and those of `t`'s after them, both before the operation ("A move copies the tree"). For a call, the steps of the divisions, then the path lines of the arguments one after the other, then the call line (`res`, `wb` in the order of the components), then the write-backs in the order of the callee's parameters, each with its own path lines and way up. An index expression's divisions are in place before the statement as before.

**For the control flow.** A root is a variable of "Control flow (M2)": a loop, an outlined block or a join function takes it when it is live and mentioned, and hands it back when it writes it. A statement *mentions* the roots whose variables occur in the text written for it, and *writes* those that the text binds again with `let «#R» := …`. A field read mentions the root of its path, a field store mentions and writes it, a call mentions the roots of its reference arguments and writes the roots of its write-backs (and `«#A<n>»` of its result, when kept), a `new` writes `«#A<n>»` when the root is kept (and mentions nothing otherwise), a `return` of a reference mentions its root, every `return` mentions the roots of the written parameters (and a constructor's `«#P0»`), and a `throw` mentions nothing. So a loop or an outlined block whose only exit is a `return`, in a method that writes a parameter, hands that root back with the value, the root first as a variable of the method and the value after it: for `until`, which returns an `int` and writes `this`, `let («#P0», ret1) ← _root_.t.Counter.«until».loop0 «this» k «#P0»` and then `.ok (ret1, «#P0»)`. A join function takes a root that is live after its statement as it takes a variable: the `rec.join1` of a method that writes `this` takes `«#P0»`, and is an ordinary `def` called from the root when its code does not lead into a cycle.

**The bridge for objects (M4).** `docs/value-format.md` section 5 (M4-T15a) gives the format of an object: a JSON object with one member for each field of the class, by the field's name, `null` for a null object, no class in the value, the whole object in `post`, and, for a constructor, the built object as the `ok` value with no receiver among the inputs. A structure crosses the bridge through a *format* (`Bridge.Fmt`): a Lean type with the format type that stands for it and the two conversions. The library holds the format of every type of M3 and the machinery below; the generated `Bridge.lean` holds the format of each structure and the entries. A method that has a class type among its parameters, its result or its written parameters, and every constructor, has an entry by `Bridge.respondF`; every other method keeps its entry of M1 to M3, so no golden of those changes.

*The format of a class* is written in `Bridge.lean` after the header, before the first entry, in the order of `Types`, each after a comment line with the binary name (written as the comment of "The structures" is) and a blank line before it:

```lean
-- p.A
def p.A.«#fmt» : _root_.Bridge.Fmt :=
  _root_.Bridge.Fmt.obj "p.A" _root_.p.A.«#zero»
    [ ⟨"x", (_root_.Bridge.Ty.fmt _root_.Bridge.Ty.int), fun c => c.«#x», fun c v => { c with «#x» := v }⟩
    , ⟨"w", (_root_.Bridge.Ty.fmt (_root_.Bridge.Ty.arr _root_.Bridge.Ty.int)), fun c => c.«#w», fun c v => { c with «#w» := v }⟩
    , ⟨"f", (_root_.Bridge.Ty.fmt _root_.Bridge.Ty.bool), fun c => c.«#f», fun c v => { c with «#f» := v }⟩
    , ⟨"b", (_root_.Bridge.Ty.fmt _root_.Bridge.Ty.byte), fun c => c.«#b», fun c v => { c with «#b» := v }⟩
    ]
```

The class's binary name and each field's name are string literals, the names as the class declares them, with the first character of each of the four words written `\x..` as in the registry. One line for each field, in the order of the record: the field's format (`(_root_.Bridge.Ty.fmt T)` for the format type `T` of a field of a type of M3, `_root_.Bridge.Ty.bool`, `byte`, `short`, `char`, `int`, `long` and `(_root_.Bridge.Ty.arr T)`; `_root_.p.B.«#fmt»` for a field of the class `p.B`), its projection, and its update. A class with no field has `[]` on the line of the call. The list's first line starts with `[ ` and the others with `, `; the closing `]` is on a line of its own.

*The entry of a method*, written as the entry of M3 is, with the formats in place of the format types: the list of the formats of the parameters (the receiver first, a constructor's declared parameters only), the return format (`_root_.Option.none` for `void`, `(_root_.Option.some F)` otherwise, `F` the format of the result, a constructor's the format of its class), the list of the formats of the written parameters, and the function. An element of a list that is an application is in parentheses, as in M3.

```lean
def p.A.set.«#call» : _root_.Bridge.Entry :=
  fun «#l» => _root_.Bridge.respondF [_root_.p.A.«#fmt», (_root_.Bridge.Ty.fmt _root_.Bridge.Ty.int)] _root_.Option.none [_root_.p.A.«#fmt»] (fun («#a» : _root_.Bridge.ArgsF [_root_.p.A.«#fmt», (_root_.Bridge.Ty.fmt _root_.Bridge.Ty.int)]) => _root_.p.A.set «#a».1 «#a».2.1) «#l»

def p.A.new_II_V.«#call» : _root_.Bridge.Entry :=
  fun «#l» => _root_.Bridge.respondF [(_root_.Bridge.Ty.fmt _root_.Bridge.Ty.int), (_root_.Bridge.Ty.fmt _root_.Bridge.Ty.int)] (_root_.Option.some _root_.p.A.«#fmt») [] (fun («#a» : _root_.Bridge.ArgsF [(_root_.Bridge.Ty.fmt _root_.Bridge.Ty.int), (_root_.Bridge.Ty.fmt _root_.Bridge.Ty.int)]) => _root_.p.A.new_II_V (_root_.Option.some _root_.p.A.«#zero») «#a».1 «#a».2.1) «#l»
```

`set` writes `this`, and has no value, so its result is the one component of the written list, `Option S`. An entry whose function takes no argument from the line (a method with no parameter, a constructor with no declared parameter: the receiver that the entry supplies is not read from it) binds the product to `_` and not to `«#a»`, as M3's entry does with `(_ : _root_.Unit)`, since the build allows no warning: `fun (_ : _root_.Bridge.ArgsF []) => _root_.w.E.new (_root_.Option.some _root_.w.E.«#zero»)`. The constructor is entered with the zero object as its receiver and gives the built object as its value, with each written declared parameter in `post` in parameter order: its input holds no receiver (`docs/value-format.md` section 5), and the harness's JVM side makes the zero object too. The registry and `main` do not change.

The runtime formats and conversions are listed under "The value format's reader and writer" above. The generated text uses that API directly.

The reader and the writer of an object are those of `docs/value-format.md` section 5: the members by field name, in any order when read and in declaration order when written; `unknown-member`, `missing-member` and the errors of the field's own type; `null` where an object or an array is read. So `Fmt.obj`'s `ofVal` is given a value that has exactly the members of the class, each of the type of its field. M4-T4b states the round trip (`ofVal (toVal c) = some c`) in `AchatesProof`, as `AchatesProof/BridgeM3.lean` does for the types of M3.

### Closed class trees (M6, KS2 and KS3)

This is the representation of [ir-spec.md 2.6.1](ir-spec.md#261-closed-class-trees-m6-ks1) and ownership section 3.1, after the hierarchy consumer implements it. Those texts alone determine the hierarchy and whether its types are open. This section reads their checked class records, never attributes or compiler names. It chooses **one case per final variant**, flattening intermediate nodes; a case holds the same structure the earlier object emitter gives that variant. No sum case is an instance of an abstract node on the JVM.

**Names and order (`Types`).** A variant C keeps `C.«#T»` and its ordinary `C.«#zero»`, fields and formats. A node N gets `inductive N.«#T»`, with constructors `«#v0»`, `«#v1»`, … . Their order is a depth-first traversal from N through `permitted` in each record's list order, taking a final variant when reached and descending through a node. This traversal order, not alphabetical record order, numbers the variants. The tree is finite and no variant occurs twice (the checked rule in ir-spec 2.6.1/10f). Each case has one argument, the variant's structure. Distinct empty structures in distinct cases remain distinct values. An intermediate node gets its own inductive over the variants below it, rather than a case holding the parent's representation.

The existing Types dependency search gains these case payload types: when it visits a node, after its field-type visits it visits each of its variants in that order, and writes its inductive after their structures. It starts at every record in document order as before and visits each once, including open records through which types are reached. A node that the checker makes open has no inductive, and its other closed variants still have their structures. The field-type cycles that could require a mutual inductive remain open (ownership 3.1). On a document without marked records this search and every emitted byte stay as before.

Every node has the binary-name comment, its inductive, then a blank line. No node has a zero object: a node is abstract and cannot be allocated. From the approved promise v4 boundary extension it has the node format below. Its reference type is `_root_.Option N.«#T»`, with `_root_.Option.none` for null. Variant parameters, fields, results, constructors and bridge formats keep M4's final-class forms. The protected `#` components cannot meet program names, and all existing name spelling, uniqueness and prefix checks apply. Add the generated constructor names to the binder avoidance rule: a binder resembling `#v<n>` is renamed by the same rule before emission (a legal IR name has no `#` already).

For the example `m6-tree`, Types includes these declarations (shown without headers, comments or the ordinary variant zero objects):

```lean
structure r.A.«#T» where
structure r.B.«#T» where

inductive r.M.«#T» where
  | «#v0» (value : _root_.r.A.«#T»)

inductive r.S.«#T» where
  | «#v0» (value : _root_.r.A.«#T»)
  | «#v1» (value : _root_.r.B.«#T»)
```

**Inline spelling.** The injections, tests and projections below are expressions on one physical line, including every arm of a nested match. Their form is `((match e with | …) : T)`: one pair around the outer match, then the type ascription and its enclosing pair. A nested match is `(match value with | …)`. The type is part of the expression, not an annotation on the `let` binder. The displayed spaces and parentheses are the emitted spelling, with the enclosing block's indentation before the line. Arms follow the source node's constructor order above; a rewrapped payload uses the destination node's constructor number for that same variant. The match binders are literally `value` and `payload` where shown, or `_` for an unused value.

**Injection.** An ordinary flow from C into an ancestor node D is a total representation conversion, determined from the IR types alone. It maps none to none. A variant value becomes D's constructor for that variant. A node value is matched on its cases, each rewrapped as D's constructor for the **same** variant. No tag is guessed from equal field values. The emitter writes this as an inline, explicitly typed match at the flow; no runtime operation or conformance operation is added. For the example's variant A into S, then node M into S, the assignment lines are:

```lean
let s := ((match a with | _root_.Option.none => _root_.Option.none | _root_.Option.some value => _root_.Option.some (_root_.r.S.«#T».«#v0» value)) : _root_.Option _root_.r.S.«#T»)
let s := ((match m with | _root_.Option.none => _root_.Option.none | _root_.Option.some value => (match value with | _root_.r.M.«#T».«#v0» payload => _root_.Option.some (_root_.r.S.«#T».«#v0» payload))) : _root_.Option _root_.r.S.«#T»)
```

**The test.** `test(P, e)` evaluates e once. Match its Option, none giving `0#32`. For a variant operand, some gives `1#32` exactly when that variant is P or below P. For a node operand, match the inductive constructor, giving `1#32` exactly for variants that are P or below P and `0#32` otherwise. There is no structural equality call, identity operation, field read, heap check or `JResult` bind. The result is a `JInt`, as the JVM's `instanceof` result is, so existing `Java.icmp…` conditions and `ofBool`/`toBool` boundaries apply. If a variable is unnecessary in a case pattern it is `_`, avoiding an unused-variable warning. For variant A tested as A, then node S tested as A, the assignment lines are:

```lean
let t := ((match a with | _root_.Option.none => 0#32 | _root_.Option.some _ => 1#32) : _root_.JInt)
let t := ((match s with | _root_.Option.none => 0#32 | _root_.Option.some value => (match value with | _root_.r.S.«#T».«#v0» _ => 1#32 | _root_.r.S.«#T».«#v1» _ => 0#32)) : _root_.JInt)
```

As an argument, a test expression takes one **further** pair of parentheses around the complete typed expression. Thus the same two tests as the left operand of IR `icmpeq` against zero give these condition heads:

```lean
if _root_.Java.icmpeq (((match a with | _root_.Option.none => 0#32 | _root_.Option.some _ => 1#32) : _root_.JInt)) 0#32 then
if _root_.Java.icmpeq (((match s with | _root_.Option.none => 0#32 | _root_.Option.some value => (match value with | _root_.r.S.«#T».«#v0» _ => 1#32 | _root_.r.S.«#T».«#v1» _ => 0#32)) : _root_.JInt)) 0#32 then
```

As the sole result component, each is the argument of `.ok` with that same further pair:

```lean
.ok (((match a with | _root_.Option.none => 0#32 | _root_.Option.some _ => 1#32) : _root_.JInt))
.ok (((match s with | _root_.Option.none => 0#32 | _root_.Option.some value => (match value with | _root_.r.S.«#T».«#v0» _ => 1#32 | _root_.r.S.«#T».«#v1» _ => 0#32)) : _root_.JInt))
```

The existing `if` statement around a condition remains an `if`, keeping the chain's order and default arm. Thus an inline `when` uses matches for the tag tests, with the existing structured control flow. The text requires no whole-chain rewrite or new `match` statement in the IR.

**Projection.** Write a downward conversion **only** at `assign` with `narrow: true`, after the validator has proved ir-spec 6.1's must-analysis. Match the source Option: none gives none; a case at or below the destination gives its payload (a variant destination) or rewraps it in the destination's constructor (a node destination); every other case gives none. That final none is the chosen total fallback and is never used on an execution in A, since a proved test is true only on a non-null value of an allowed variant. For the example's S-to-A narrowing, then S-to-M narrowing, the assignment lines are:

```lean
let x := ((match s with | _root_.Option.none => _root_.Option.none | _root_.Option.some value => (match value with | _root_.r.S.«#T».«#v0» payload => _root_.Option.some payload | _root_.r.S.«#T».«#v1» _ => _root_.Option.none)) : _root_.Option _root_.r.A.«#T»)
let m := ((match s with | _root_.Option.none => _root_.Option.none | _root_.Option.some value => (match value with | _root_.r.S.«#T».«#v0» payload => _root_.Option.some (_root_.r.M.«#T».«#v0» payload) | _root_.r.S.«#T».«#v1» _ => _root_.Option.none)) : _root_.Option _root_.r.M.«#T»)
```

When the IR statement has source line N, append exactly two spaces and `-- line N` to the end of its line: after the typed expression's last `)` on an assignment, after `then` on a condition head, and after the argument's last `)` on `.ok`. No comment goes inside either match or before its type. With no source line, append no comment; entry injections therefore have none.

An ordinary unequal-class flow never silently selects that projection. Injection and projection preserve the checker's root/path and variant identity. A write through a narrowed owned reference uses the existing field/path write-back with a further reconstruction of that root's same variant case, and a variant passed to a call is written back into that case when the callee returns. The case is neither moved to another variant nor copied as a second owned root; borrowed/fresh/value restrictions remain ownership's. As with other write-backs, capture the callee's result until all writes are done, and a throw exposes no specified post-state.

**Delegations and throws.** The omitted node delegation of ir-spec 6.1 has no emitted function or call at that site; its evaluated argument statements stay in order. A variant constructor starts from its ordinary zero object and builds its own fields. A `throw` of a library exception E of ir-spec 2.6.1 uses `_root_.JExn.sub` along the exact recorded superclass chain until a predefined `JExn` constant, as the earlier application-exception rule does. It preserves E's binary name: for `kotlin.NoWhenBranchMatchedException` the value is `_root_.JExn.sub "kotlin.NoWhenBranchMatchedException" _root_.JExn.runtimeException`. The other four classes have their own names and chains, never an alias for RuntimeException or a new exception-typed boundary format. `new E` and its modeled constructor are L35's exception entries, not structures.

**Node boundaries (promise v4).** A node's parameter, result, field and written-parameter types use the same `Option N.«#T»` as its locals. Each non-null bridge value carries the binary class name of the actual variant and that variant's ordinary object value; two variants with equal fields remain distinct. The wire representation is one JSON member whose name is that class and whose value is its non-null object: `{"p.A":{"x":7}}`; a null node is `null`. This class member is outside the variant's own fields, so a field with the same spelling does not collide. Intermediate node values use the same final variant's binary name, never the node's name. Unknown classes, a class outside that node's variants, null payloads, extra class members and missing class members are errors. Variant-typed boundaries retain the earlier untagged object format.

A node's format is written in `Bridge` in the existing Types dependency order. Its form is `Bridge.Fmt.node N [cases]`, with `N` the binary-name string. Each case is `⟨V, V.«#fmt», pack, unpack⟩`, in the inductive constructor order. `pack` maps a present variant structure to its node constructor and refuses an absent payload; `unpack` takes that constructor to the present payload and gives none for every other constructor. These maps use the exact generated constructor, never equality of fields. `Fmt.node` has type `Option N.«#T»`; its null schema and the list of exact variant formats are checked before reading a line. Node format definitions have the same binary-name comment and blank-line convention as object formats, and one case per line, with the closing bracket on its own line.

For a node `p.S` with variants `p.B`, then `p.A`, the definition is exactly (apart from the usual string-literal escaping):

```lean
-- p.S
def p.S.«#fmt» : _root_.Bridge.Fmt :=
  _root_.Bridge.Fmt.node "p.S"
    [ ⟨"p.B", _root_.p.B.«#fmt», (fun v => match v with | _root_.Option.none => _root_.Option.none | _root_.Option.some value => _root_.Option.some (_root_.p.S.«#T».«#v0» value)), (fun v => match v with | _root_.p.S.«#T».«#v0» value => _root_.Option.some (_root_.Option.some value) | _root_.p.S.«#T».«#v1» _ => _root_.Option.none)⟩
    , ⟨"p.A", _root_.p.A.«#fmt», (fun v => match v with | _root_.Option.none => _root_.Option.none | _root_.Option.some value => _root_.Option.some (_root_.p.S.«#T».«#v1» value)), (fun v => match v with | _root_.p.S.«#T».«#v0» _ => _root_.Option.none | _root_.p.S.«#T».«#v1» value => _root_.Option.some (_root_.Option.some value))⟩
    ]
```

**Paths through boundary nodes.** A path read or write follows the actual constructor at every node root or node-typed field. Within that case it follows only that variant's fields, in the declared types. The narrowed view at the end uses the checked projection above; an update reconstructs the same constructor at every ancestor with the changed child. Different variants' equally named fields are never read as one structure's field. A variant that cannot carry the checked path is unreachable for that view; it supplies the existing absent projection on a read and keeps its original value on reconstruction. No live narrowed owned view falls back to an independent snapshot. The ordinary concrete-path spelling is unchanged when no node lies on the path.

The sum-path expression uses one local typed helper for each pair (current type, remaining path), shared across arms that reach the same pair **within that expression**. A node at the root or at the empty suffix still selects this spelling. A read reserves its result temporary first and writes `let viewK ← (helpers; h root)`; a reconstruction writes `let root ← (helpers; h root)`, with no further temporary for that result. Here `h` is the root helper. Each helper declaration has the form `let h : (T) → _root_.JResult (U) := fun x => e; `, where T is the current reference's Lean type, and U is the final view's reference type on a read or the current reference's type on reconstruction. These reference types contain spaces and each takes the displayed pair of parentheses. All helpers and the final application occupy **one physical line**, with exactly `; ` after each helper body, including the last. One pair encloses the whole expression. The root is an application argument: a root name has no extra parentheses; an expression containing a space takes one pair. Helper declarations are printed after their dependencies, once each, in the order the following traversal finishes them; numbering follows the traversal's entry order instead.

**Numbers and binders.** Use the existing scope's next free `view` number, skipping every spelling already reserved in that scope. On first reaching a (type, suffix) pair, reserve its helper name, then its argument name, before visiting its body. A repeated pair uses the existing helper and reserves nothing. For a compatible nonempty node suffix, reserve the optional reference's payload binder, then, in constructor order, each variant's payload binder, visit its helper at the **same** suffix, and, on reconstruction only, reserve that arm's result binder after the visit. A field or array step reserves its loaded-child binder, visits the child's helper with the first step removed, and, on reconstruction only, reserves the updated-child binder and then the store-result binder. Thus a dependency with a higher number is printed before its caller with a lower number. A read's incompatible helper prints its argument as `_`, but still reserves its number. Every other helper prints its reserved argument name, even an empty-suffix reconstruction that does not use it. Node payload binders also retain their names when their variant cannot carry the path. The literal conversion binders `value` and `payload`, and field lambdas' `c` and `v`, take no `view` numbers. Each new read or reconstruction makes its own helper table and continues the enclosing scope's numbers. This shares the field-type DAG instead of expanding a copy of its whole suffix under every constructor.

**Empty suffix and incompatible suffix.** Decide compatibility before choosing a body. An empty suffix is compatible when the current type equals the final view type, or both are classes in the same closed tree with at least one common final variant. A nonempty suffix is compatible when some variant of a node can carry it, or the current concrete type has the first field or array element and its declared child type can carry the remaining suffix. An incompatible read is `.ok _root_.Option.none`; an incompatible reconstruction is `.ok x`, retaining its current argument. It does not descend, match or allocate more binders. At a compatible empty suffix, the body is `.ok` applied to the conversion of the current argument into the final view on a read, and of the **replacement** from the final view into the current type on reconstruction. Use the injection or checked projection's exact inline spelling above, with one further pair around an application argument (any expression containing a space). Equal types leave the value unchanged. The replacement is already an optional reference: wrap a newly stored structure/array as `_root_.Option.some obj1` or `_root_.Option.some arr1`, but use a call's optional written result `wb1` directly. There is no match of the old argument at an empty suffix, even when its type is a node; a final absent reference stays absent.

For the earlier example's node S, equal-type read and reconstruction lines, starting with free `view1` and replacing from `wb1 : Option S.«#T»`, are:

```lean
let view1 ← (let view2 : (_root_.Option _root_.r.S.«#T») → _root_.JResult (_root_.Option _root_.r.S.«#T») := fun view3 => .ok view3; view2 «#P0»)
let «#P0» ← (let view4 : (_root_.Option _root_.r.S.«#T») → _root_.JResult (_root_.Option _root_.r.S.«#T») := fun view5 => .ok wb1; view4 «#P0»)
```

For a checked S-to-A view at the empty suffix, followed by reconstruction from `wb1 : Option A.«#T»`, the corresponding lines are:

```lean
let view1 ← (let view2 : (_root_.Option _root_.r.S.«#T») → _root_.JResult (_root_.Option _root_.r.A.«#T») := fun view3 => .ok (((match view3 with | _root_.Option.none => _root_.Option.none | _root_.Option.some value => (match value with | _root_.r.S.«#T».«#v0» payload => _root_.Option.some payload | _root_.r.S.«#T».«#v1» _ => _root_.Option.none)) : _root_.Option _root_.r.A.«#T»)); view2 «#P0»)
let «#P0» ← (let view4 : (_root_.Option _root_.r.S.«#T») → _root_.JResult (_root_.Option _root_.r.S.«#T») := fun view5 => .ok (((match wb1 with | _root_.Option.none => _root_.Option.none | _root_.Option.some value => _root_.Option.some (_root_.r.S.«#T».«#v0» value)) : _root_.Option _root_.r.S.«#T»)); view4 «#P0»)
```

**Nonempty node suffix.** A compatible node helper's body is `(match x with | _root_.Option.none => .throw _root_.JExn.nullPointerException | _root_.Option.some o => (match o with | …))`, with both matches parenthesized as shown. Each constructor arm is printed, in the node's constructor order, with its reserved payload binder p. On a read its body is `h (_root_.Option.some p)`, where h is that variant's helper at the same suffix. On reconstruction it is `(do let v ← h (_root_.Option.some p); .ok conversion)`, where conversion injects v back into that node's constructor with the further application parentheses above. Even an incompatible variant calls its helper, whose body supplies the absent read or unchanged reconstruction. A missing intermediate reference therefore throws NPE at a compatible node; the incompatible helper's fallback and the empty suffix are decided first.

For a separate path example, take r.S with variants r.A then r.B, r.A with `w : int[][]`, and r.B without `w`. Reading the view `int[][]` at `.w`, starting with free `view1`, writes:

```lean
let view1 ← (let view9 : (_root_.JArrayRef (_root_.JArrayRef _root_.JInt)) → _root_.JResult (_root_.JArrayRef (_root_.JArrayRef _root_.JInt)) := fun view10 => .ok view10; let view6 : (_root_.Option _root_.r.A.«#T») → _root_.JResult (_root_.JArrayRef (_root_.JArrayRef _root_.JInt)) := fun view7 => (do let view8 ← _root_.Java.getfield view7 (fun c => c.«#w»); view9 view8); let view12 : (_root_.Option _root_.r.B.«#T») → _root_.JResult (_root_.JArrayRef (_root_.JArrayRef _root_.JInt)) := fun _ => .ok _root_.Option.none; let view2 : (_root_.Option _root_.r.S.«#T») → _root_.JResult (_root_.JArrayRef (_root_.JArrayRef _root_.JInt)) := fun view3 => (match view3 with | _root_.Option.none => .throw _root_.JExn.nullPointerException | _root_.Option.some view4 => (match view4 with | _root_.r.S.«#T».«#v0» view5 => view6 (_root_.Option.some view5) | _root_.r.S.«#T».«#v1» view11 => view12 (_root_.Option.some view11))); view2 «#P0»)
```

`view13` was reserved for the incompatible helper's `_`. Reconstructing that same path next from `wb1 : JArrayRef (JArrayRef JInt)` writes:

```lean
let «#P0» ← (let view21 : (_root_.JArrayRef (_root_.JArrayRef _root_.JInt)) → _root_.JResult (_root_.JArrayRef (_root_.JArrayRef _root_.JInt)) := fun view22 => .ok wb1; let view18 : (_root_.Option _root_.r.A.«#T») → _root_.JResult (_root_.Option _root_.r.A.«#T») := fun view19 => (do let view20 ← _root_.Java.getfield view19 (fun c => c.«#w»); let view23 ← view21 view20; let view24 ← _root_.Java.putfield view19 (fun c v => { c with «#w» := v }) view23; .ok (_root_.Option.some view24)); let view27 : (_root_.Option _root_.r.B.«#T») → _root_.JResult (_root_.Option _root_.r.B.«#T») := fun view28 => .ok view28; let view14 : (_root_.Option _root_.r.S.«#T») → _root_.JResult (_root_.Option _root_.r.S.«#T») := fun view15 => (match view15 with | _root_.Option.none => .throw _root_.JExn.nullPointerException | _root_.Option.some view16 => (match view16 with | _root_.r.S.«#T».«#v0» view17 => (do let view25 ← view18 (_root_.Option.some view17); .ok (((match view25 with | _root_.Option.none => _root_.Option.none | _root_.Option.some value => _root_.Option.some (_root_.r.S.«#T».«#v0» value)) : _root_.Option _root_.r.S.«#T»))) | _root_.r.S.«#T».«#v1» view26 => (do let view29 ← view27 (_root_.Option.some view26); .ok (((match view29 with | _root_.Option.none => _root_.Option.none | _root_.Option.some value => _root_.Option.some (_root_.r.S.«#T».«#v1» value)) : _root_.Option _root_.r.S.«#T»))))); view14 «#P0»)
```

**Field and array steps.** At a compatible concrete field step the read body is `(do let child ← _root_.Java.getfield x (fun c => c.«#f»); h child)`. The reconstruction body is `(do let child ← _root_.Java.getfield x (fun c => c.«#f»); let updated ← h child; let made ← _root_.Java.putfield x (fun c v => { c with «#f» := v }) updated; .ok (_root_.Option.some made))`. The helper's current type chooses the field's declared type. The `.w` lines above give both forms, including the getter on reconstruction even though the empty-suffix helper does not use its argument.

At a compatible array step replace that getter by `_root_.Java.aaload x index` and that setter by `_root_.Java.aastore x index updated`. The index is that step's captured index expression, in the existing argument spelling (an application takes parentheses). Evaluate index-expression steps in path order before reserving the read's result or starting the reconstruction's helpers; both use the resulting index texts. For `.w[i]` in the path example, the following are the **array helper declarations within** the read and reconstruction expressions, respectively, each considered from free `view1`. They are printed on the enclosing expression's physical line, followed by `; ` and its next helper or final application:

```lean
let view9 : (_root_.JArrayRef (_root_.JArrayRef _root_.JInt)) → _root_.JResult (_root_.JArrayRef _root_.JInt) := fun view10 => (do let view11 ← _root_.Java.aaload view10 i; view12 view11)
let view8 : (_root_.JArrayRef (_root_.JArrayRef _root_.JInt)) → _root_.JResult (_root_.JArrayRef (_root_.JArrayRef _root_.JInt)) := fun view9 => (do let view10 ← _root_.Java.aaload view9 i; let view13 ← view11 view10; let view14 ← _root_.Java.aastore view9 i view13; .ok (_root_.Option.some view14))
```

In the read, the child helper is `view12` with argument `view13`; in reconstruction it is `view11` with argument `view12`. The load/store operations supply their usual null and bounds checks. These are reference-array steps along the path; the final primitive-array operation retains its existing spelling outside the helpers.

**Boundary injection arguments.** Ordinary class arguments, returns and field stores inject at their declared boundary. The injection's complete typed expression takes **one further pair** when used as `.ok`'s sole result argument, a call argument, or a field store's value. With `a : Option A.«#T»` going into S of the earlier example, the emitted forms are:

```lean
.ok (((match a with | _root_.Option.none => _root_.Option.none | _root_.Option.some value => _root_.Option.some (_root_.r.S.«#T».«#v0» value)) : _root_.Option _root_.r.S.«#T»))
let t ← _root_.r.C.id (((match a with | _root_.Option.none => _root_.Option.none | _root_.Option.some value => _root_.Option.some (_root_.r.S.«#T».«#v0» value)) : _root_.Option _root_.r.S.«#T»))
let obj1 ← _root_.Java.putfield «#P0» (fun c v => { c with «#s» := v }) (((match a with | _root_.Option.none => _root_.Option.none | _root_.Option.some value => _root_.Option.some (_root_.r.S.«#T».«#v0» value)) : _root_.Option _root_.r.S.«#T»))
```

Here the call's parameter and result are S, and the field `s` is S. A node-to-ancestor injection takes the same further pair around its complete typed match. In a multi-component method result, the existing result tuple supplies the component separators: the injection is the tuple component's typed expression, with no further pair around that component. For example a result injected into S followed by one written root is `.ok (((match a with | _root_.Option.none => _root_.Option.none | _root_.Option.some value => _root_.Option.some (_root_.r.S.«#T».«#v0» value)) : _root_.Option _root_.r.S.«#T»), «#P0»)`. Equal declared and source types need no conversion; a null constant crossing unequal class types is `(_root_.Option.none : T)` and takes the further argument pair too, for example `.ok ((_root_.Option.none : _root_.Option _root_.r.S.«#T»))`.

**After a call.** A call's written result is projected from its declared parameter type back to its caller local's checked view before reconstructing that view's path. For each written argument in callee parameter order, reconstruct from that projected written result using the root after all earlier write-backs. There is no separate full read of the argument's path after the call. For a path containing a node, evaluate its index-expression steps in path order, then emit the reconstruction with a fresh helper table, starting at the scope's next free `view` number. The reconstruction keeps the getters within its helpers as specified above. Any existing maybe-null snapshot guard encloses the reconstruction as it encloses other write-backs. For example, a call writing an A view of an S root, whose argument read has used `view1` through `view3`, writes these lines next (the argument and parameter are both A, so `wb1` needs no projection):

```lean
let wb1 ← _root_.r.A.set view1 n
let «#P0» ← (let view4 : (_root_.Option _root_.r.S.«#T») → _root_.JResult (_root_.Option _root_.r.S.«#T») := fun view5 => .ok (((match wb1 with | _root_.Option.none => _root_.Option.none | _root_.Option.some value => _root_.Option.some (_root_.r.S.«#T».«#v0» value)) : _root_.Option _root_.r.S.«#T»)); view4 «#P0»)
```

For a nonempty path, let r.HS have `s : S`, and pass the local read from `h.s` to `setS(S)`, which writes its argument and returns an int. With free `view1` at the argument's path read, that read reserves `view1` through `view6`. The call and reconstruction are:

```lean
let (res1, wb1) ← _root_.r.Use.setS view1
let «#P0» ← (let view10 : (_root_.Option _root_.r.S.«#T») → _root_.JResult (_root_.Option _root_.r.S.«#T») := fun view11 => .ok wb1; let view7 : (_root_.Option _root_.r.HS.«#T») → _root_.JResult (_root_.Option _root_.r.HS.«#T») := fun view8 => (do let view9 ← _root_.Java.getfield view8 (fun c => c.«#s»); let view12 ← view10 view9; let view13 ← _root_.Java.putfield view8 (fun c v => { c with «#s» := v }) view12; .ok (_root_.Option.some view13)); view7 «#P0»)
```

For a node-free path, M4's write-back reads only down to the last parent, even when the caller local is a class of a closed tree. The projected written result used as the last `putfield` or `aastore` value is its complete typed expression above, **without a further pair** of argument parentheses. If the local's view differs from the path's declared final type, convert the replacement back to that type; this conversion takes the further argument pair, as in the earlier concrete reconstruction. There is no read of the old final child for either conversion. An empty path simply rebinds its root to the converted replacement.

For a separate example, let r.S have variants r.A then r.B, r.A have `x : int`, r.HA have `a : A`, and r.HH have `h : HA`. Let `incA(A)` write its argument and return an int, and `setS(S)` write its argument and return an int. A local `a : A` read from `h.a` is passed to `incA` in `viaField`, or to `setS` in `viaVariantField`. Starting with free `fld1`, the call and write-back lines of `viaField` are:

```lean
let (res1, wb1) ← _root_.r.Use.incA fld1
let obj1 ← _root_.Java.putfield «#P0» (fun c v => { c with «#a» := v }) wb1
let «#P0» := _root_.Option.some obj1
```

For `viaVariantField`, whose parameter's written S is projected back to the local's A, they are:

```lean
let (res1, wb1) ← _root_.r.Use.setS (((match fld1 with | _root_.Option.none => _root_.Option.none | _root_.Option.some value => _root_.Option.some (_root_.r.S.«#T».«#v0» value)) : _root_.Option _root_.r.S.«#T»))
let obj1 ← _root_.Java.putfield «#P0» (fun c v => { c with «#a» := v }) ((match wb1 with | _root_.Option.none => _root_.Option.none | _root_.Option.some value => (match value with | _root_.r.S.«#T».«#v0» payload => _root_.Option.some payload | _root_.r.S.«#T».«#v1» _ => _root_.Option.none)) : _root_.Option _root_.r.A.«#T»)
let «#P0» := _root_.Option.some obj1
```

For `viaDeep`, the caller first reads local `h` from `g.h`, then local `a` from `h.a`; reading the latter uses `fld1` for its parent. Its call argument's path read uses `fld2` for `g.h` and `fld3` for its `.a`. The call and write-back then read just the last parent and reconstruct both ancestors:

```lean
let (res1, wb1) ← _root_.r.Use.setS (((match fld3 with | _root_.Option.none => _root_.Option.none | _root_.Option.some value => _root_.Option.some (_root_.r.S.«#T».«#v0» value)) : _root_.Option _root_.r.S.«#T»))
let fld4 ← _root_.Java.getfield «#P0» (fun c => c.«#h»)
let obj1 ← _root_.Java.putfield fld4 (fun c v => { c with «#a» := v }) ((match wb1 with | _root_.Option.none => _root_.Option.none | _root_.Option.some value => (match value with | _root_.r.S.«#T».«#v0» payload => _root_.Option.some payload | _root_.r.S.«#T».«#v1» _ => _root_.Option.none)) : _root_.Option _root_.r.A.«#T»)
let obj2 ← _root_.Java.putfield «#P0» (fun c v => { c with «#h» := v }) (_root_.Option.some obj1)
let «#P0» := _root_.Option.some obj2
```

**Source lines.** Every outer line generated for an IR statement with source line N ends with exactly two spaces and `-- line N`. For a sum-path read or reconstruction the comment follows the final `)` of the whole expression, for example `let view1 ← (let view2 : (_root_.Option _root_.r.S.«#T») → _root_.JResult (_root_.Option _root_.r.S.«#T») := fun view3 => .ok view3; view2 «#P0»)  -- line 35`. No helper, arm or inline `do` receives an internal comment. The call and each reconstruction line get the call statement's line comment. For an injection used as `.ok`'s argument, a call argument or a field store's value, the comment follows the outer statement's last argument or result tuple, after its closing parentheses, for example `.ok (((match a with | _root_.Option.none => _root_.Option.none | _root_.Option.some value => _root_.Option.some (_root_.r.S.«#T».«#v0» value)) : _root_.Option _root_.r.S.«#T»))  -- line 36`. With no source line there is no comment. Indentation remains the enclosing block's indentation; concrete paths without nodes retain the earlier descent and reconstruction text.


### The entry and the registry

```lean
def p.A.add.«#call» : _root_.Bridge.Entry :=
  fun «#l» => _root_.Bridge.respond (fun («#a» : _root_.JInt × _root_.JInt × _root_.Unit) => _root_.p.A.add «#a».1 «#a».2.1) «#l»
```

The product is the parameter types right-nested and ended by `Unit` (`Bridge.Params`), projected as `.1`, `.2.1`, `.2.2.1`. `Main` is

```lean
def registry : _root_.List (_root_.String × _root_.Bridge.Entry) :=
  [ ("p.A#add(II)I", _root_.p.A.add.«#call»)
  , ("p.A#two(IIII)I", _root_.p.A.two.«#call»)
  ]

def main (args : _root_.List _root_.String) : _root_.IO _root_.UInt32 :=
  _root_.Bridge.serve _root_.registry args
```

with the accepted methods in the order of the document (ascending id). A method outside S* has no function and no entry; a marked method in S* has a function but no registry entry; `Funs.lean` lists methods without functions as comments with their reasons ("Arrays, narrow types and the checker (M3)"), and `Emitted.notEmitted()` returns the methods without functions (not the marker helpers in S*).

A method whose parameters and result are among `Z`, `I`, `J` and `V` and that writes no parameter has the entry above (`Bridge.respond`, the layer chosen by the Lean type). Any other method has `Bridge.respondOn`, the layer chosen by the **format types** (`Bridge.Ty`, `docs/value-format.md`), which tells a `short` from a `char` and reads arrays: the types of the parameters, the type of the result (`some` of it, or `none` for `void`) and the types of the written parameters, in parameter order, which are the `post` of the line (`docs/value-format.md` section 6):

```lean
def p.A.put.«#call» : _root_.Bridge.Entry :=
  fun «#l» => _root_.Bridge.respondOn [(_root_.Bridge.Ty.arr (_root_.Bridge.Ty.arr _root_.Bridge.Ty.int)), _root_.Bridge.Ty.int] _root_.Option.none
    [(_root_.Bridge.Ty.arr (_root_.Bridge.Ty.arr _root_.Bridge.Ty.int))] (fun («#a» : _root_.Bridge.Args [...]) => _root_.p.A.put «#a».1 «#a».2.1) «#l»
```

(the `[...]` is the same list of parameter types). The result of the function is `Comps (ret.toList ++ ws)` as Lean unfolds it: the same right-nested product that "The shape of a method" gives. A method that has a class type among its parameters, its result or its written parameters, and every constructor, has `Bridge.respondF` (M4), the layer chosen by **formats**, which are terms of the generated package: "The bridge for objects (M4)".

### The registry protocol (`achates run`)

The executable is `main` of the package above, built by `lake build`. It is a process for one method at a time:

| Command | Does | Exit |
|---|---|---|
| `<exe> --list` | writes the ids of the registry, one on each line, in registry order | 0 |
| `<exe> <method id>` | reads input lines from stdin (`docs/value-format.md` 1.1). For each one it writes the output line of the call to stdout and flushes before it reads the next. At the end of the input it stops | 0 |
| `<exe> <method id>`, a line that is not an input line of this method (syntax, arity, range, …) | writes `input line <n>: <error id>: <detail>` to stderr and stops. The lines before it have been written. The format has no outcome for it | 1 |
| an id that is not in the registry, or other arguments | a message on stderr | 2 |

The line is handed to the method without its `\n`; the last line may lack one; a blank line is a line (a syntax error) and is not the end of the input, which is what a read of the empty string means. Output lines are canonical, one for each input line, and only `ok`, `throw` and `div` come from the model (`timeout` and `crash` are the runner's). `achates run` kills a process that does not answer within the per-call timeout (D13), writes `timeout` for that call, and starts the process again on the lines after it; a process that exits 1 or dies gets `crash` for the line it was on.

### What the emitter does not do

- It does not write the lakefile or the toolchain file (`achates lean` does, M1-T6b). From M5-T2c it also supplies `JdkExternal_Template.lean` as "The external template (M5)" specifies.
- It does not choose methods by its own rule: it emits exactly the callable methods in S* as the checker judges them for this document, with registry entries for the accepted ones ("Arrays, narrow types and the checker (M3)"). It does not read the bytes of a manifest file: `achates lean` checks that a manifest names the document and its `lean` names, and the emitter reads the answer of the checker for the same document.
- It writes no proof, no `Consts` content, and in `Types` only the structure and the zero object of a class that the checker takes as a type ("Objects, calls and exceptions (M4)"): none for an open class or a throwable class, and no function for the constructor of an exception class. It writes `partial_fixpoint` on a function that is in a cycle of calls and nowhere else ("Recursion and the order of definitions"); the fuel option writes none ("Fuel (the fallback of D2)").

## The IR semantics

`AchatesExec.Sem` exports the executable reading of the IR and the translation
validation statement. The IR text governs the meaning. Generated `Ir.lean`
declares `Ir.doc : Sem.Ir.Doc`, `Ir.sha256 : String` (the SHA-256 of the bytes of
the IR file `achates lean` read, the digest the manifest's `ir_sha256` names;
for every file `achates extract` writes, the document's canonical bytes), and
`Ir.entries : List (String × List Nat × List Sem.Word)`
(method id, written parameter positions, manifest words), and `Ir.helpers` when "The package" says so. `Sem.Ir.canonical`
prints the canonical projection without `compiler`, `line`, or `at`; it writes
the constant schema. Compare that output with the IR file's projection, and the
digest with the full IR file and manifest, separately.

In `Ir.lean`, `Ir.doc`'s lists of methods, classes and constants, and every list of named parts, hold at most the writer's bound of 256 entries (a name, or a node of a record): a longer one is cut in order into named parts within the bound, joined by `_root_.List.flatten` over a list of their names that is cut the same way, level by level (decision "C2-T1r"); a list within the bound is one literal, as before.

`Main --sem print` prints that projection. `Main --sem run --list` lists the
same accepted method ids as the model registry; `Main --sem run <id>` serves
value-format lines through `Sem.entry Ir.doc id writes`. Constructor inputs
omit the receiver, which the semantics allocates freshly with zero fields.
Written positions retain the IR receiver position. Ordinary `<id>` and `--list`
use the model registry ("The registry protocol").

A method's theorem is its function name with the component `tv`, for example
`p.A.f.tv : Sem.tv Ir.doc "p.A#f(I)I" p.A.f [] [...]`. `Tv.lean` holds the theorems;
the existing rule against functions under functions reserves this suffix.

A method one of whose functions is in a block above the validation's bound has the construct kind `call.component`, which the covered set does not hold (decision "C2-T1v"). A block is above the validation's bound when its five measures exceed `TvEmitter`'s J_TV, N_TV, Q_TV, P_TV and A_TV by the form of the bound of "Recursion and the order of definitions", when one of its functions has more parameters, or more components of its result, than `TvEmitter`'s WIDTH_TV, or when one of its methods has more parameters than `TvEmitter`'s CALL_WIDTH_TV or its methods more parameters in all than `TvEmitter`'s CALL_PARAMS_TV (decision "C2-T1ze").

`Sem.expectedWords doc id` computes the complete ordered manifest word list
from the IR signature, syntactic activation and transitive class-name closure
(`docs/promise/assumptions.md` section 4; `docs/ownership.md` section 8).
`Sem.sigOkMethod` requires exact equality with that list.
`Sem.shapeOk` admits an exact-class structure only for a plain class or a variant
(`Sem.plainClass`, `Sem.variantClass`; `docs/ownership.md` sections 3 and 3.1),
the classes that `docs/promise/same-behavior.md` section 2 has a row for.

`Sem.tv` first checks `Sem.sigOk` against `Sem.sigOfFn`, then quantifies over
entries satisfying `Sem.A`, `Sem.ctorEntry`, `Sem.Heap.typed`, and
`Sem.argsTyped`. Arguments have exactly the ordinary parameter count and
each passes the same descriptor check as `Run.bindParams`. The additional
entry facts exclude abstract dynamic tags only in IR-marked complete closed
trees and require null immediate reference placeholders on a constructor's
receiver (L33's class-wide early-store refusal); arbitrary typed scalar
fields and unmarked abstract views remain admitted. Heap typing checks exact
declared storage where a complete layout is available; incomplete layouts
retain stored reference provenance without inventing missing declarations.
The theorem requires `Sem.keepsReads`, a result `r` with
`Sem.Fn.apply fn doc id e = some r`, and `Sem.Agree` for every such result.
Words, written positions, flags, and class metadata are data; lifting and
ownership correctness are never hypotheses. The entry facts' JVM adequacy
arguments are in `docs/notes/m12-t7a.md`.

Structures and their abstraction instances share one declaration:

```lean
achates_class "p.Box" p.Box.«#T»
  ("count" : JInt)
  ("items" : JArrayRef JInt, true, false)
achates_node "p.Root" p.Root.«#T»
  ("p.Left" p.Left.«#T») ("p.Right" p.Right.«#T»)
```

A field binder is its original IR name and Lean type, optionally followed by
its `nullable` and `unsigned` Boolean flags (both default to false). The class
macro declares the structure fields through `Sem.leanField` (`#` followed by the
field spelling under naming rules 1 and 3). It derives the abstraction and its
metadata from those same binders. The node macro declares `«#v0»`, `«#v1»`, …
in binder order, and verifies each binder's class name against its payload's
abstraction metadata. The variant list must equal the depth-first traversal of
`permitted`, including intermediate nodes. The emitter continues to write zero
objects and codecs as described above; it writes no independent `Sem.Abs`
instance. `Sem.sigOk` checks every reached class's field names, order, types and
flags against the records. The existing aliases `JShort` and `JChar` both mean
`BitVec 16`; descriptor comparisons identify these two carriers, including in
arrays, while the IR record selects the boundary's short or char value kind.

The definitions available to runtime mutation entries are:

| Kind | Definitions |
|---|---|
| IR constants and operations | `Sem.evalConst`, `Sem.evalUnop`, `Sem.evalBinop`, `Sem.evalConv`, `Sem.evalCmp`, `Sem.evalC`, `Sem.evalE` |
| Places and stores | `Sem.readPlace`, `Sem.objectField`, `Sem.Arr.load`, `Sem.Arr.store`, `Sem.fieldRead`, `Sem.fieldWrite`, `Sem.storePlace` |
| Allocation | `Sem.Heap.alloc`, `Sem.allocObject`, `Sem.primitiveArray`, `Sem.allocDims`, `Sem.allocArray` |
| Sequence, completion, calls, checks | `Sem.runStmts`, `Sem.runStmt`, `Sem.runLoop`, `Sem.runMethod`, `Sem.callEntry`, `Sem.bindParams`, `Sem.finishCall`, `Sem.selectCase`, `Sem.run` |
| JDK rows | `Sem.runJdk`, `Sem.arraycopy`, `Sem.jdkCopyOf`, `Sem.jdkFill`, `Sem.jdkArraycopy`, `Sem.arrayArg` (the row table and these helpers are in `Sem/Jdk.lean`) |
| Reference and scalar boundaries | `Sem.abstract`, `Sem.Abs.abs`, `Sem.Abs.ctorAbs`, `Sem.absField`, `Sem.objectFields`, `Sem.carrierMatches`, `Sem.Fn.apply`, `Sem.AbsRes.agrees` |
| Class sets, reachability, ownership shape | `Sem.plainClass`, `Sem.variantClass`, `Sem.variants`, `Sem.classTypeAt`, `Sem.valueClass`, `Sem.Edge`, `Sem.Reach`, `Sem.reach`, `Sem.fp`, `Sem.Tree` |
| Each word's reading | `Sem.read` (one arm per `Sem.Word`), `Sem.nonnullReach`, `Sem.constantsAgree`, `Sem.constantArrayAgrees`, `Sem.A` |
| Activation and read statics | `Sem.placeRefs`, `Sem.exprRefs`, `Sem.exprRefsList`, `Sem.condRefs`, `Sem.stmtRefs`, `Sem.stmtRefsList`, `Sem.caseRefsList`, `Sem.activation`, `Sem.reads`, `Sem.slotReach` |
| Outcome relation and statement | `Sem.sigOk`, `Sem.shapeOk`, `Sem.wordOk`, `Sem.expectedWords`, `Sem.Heap.fieldsTyped`, `Sem.Heap.typed`, `Sem.Heap.closedTags`, `Sem.ctorFields`, `Sem.argsTyped`, `Sem.ctorEntry`, `Sem.keepsReads`, `Sem.components`, `Sem.shape`, `Sem.Agree`, `Sem.tv` |
| Value-format execution | `Sem.bridgeTy`, `Sem.ofVal`, `Sem.ofFields`, `Sem.ofNode`, `Sem.toVal`, `Sem.toFields`, `Sem.toNode`, `Sem.Arr.ofValues`, `Sem.constantValue`, `Sem.constantSlots`, `Sem.forestEntry`, `Sem.encodeRun`, `Sem.entry` |

`Sem.eval` and `Sem.exec` alias the pure expression and statement-array entries.
The four recursive interpreter definitions form one mutual `partial_fixpoint`
block over `JResult`; there is no execution fuel. A failed raw IR operation is
`Out.stuck`, an explicit check throws, and divergence is `JResult.div`.
`Sem.read` has the nine constructors `nonnull`, `unshared`, `disjoint`, `inRange`,
`clinitOk`, `extractedConstants`, `closedWorld`, `noStackOverflow`, `noOom`.
`clinitOk`, `closedWorld`, `noStackOverflow` and `noOom` have the True readings that
the design's single-threaded, initializer-free semantics supplies; the other
readings are entry predicates. `extractedConstants` compares values, allowing
shared extracted arrays. `nonnull` reaches elements and fields, with a nullable
exception only for flagged fields.

`Sem.run doc id args heap statics` runs directly on arbitrary heap identities.
`Sem.entry doc id writes : Bridge.Entry` reads value-format lines, allocates a
forest and the extracted statics, runs the method, and encodes the result and
written parameters. `Sem.toVal` prints shared subtrees at each path; the theorem's
shape clauses check ownership separately. Value-format lines cannot supply
shared or cyclic heaps, so the differential route alone cannot test those
failure sides. `stuck` is encoded as `fail: crash` in the closed value protocol;
`Sem.stuckDetail` names the diagnostic detail, without adding a protocol member.

### Kernel replay in the validation check (M12-T9)

The check decodes each built package module (including a suite model) from
checked `.olean` bytes, rebuilds its constants with the toolchain's constructors,
and replays them onto `AchatesProof` before checking statements. Items 3 to 6
read the replay's constants and the decoder's module membership. Package
extension entries and compiled code are never imported.

A package-wide replay refusal is one tab-separated line:
`refused<TAB><package><TAB>kernel<TAB><detail>`. Its detail is a declaration and
kernel message, a module and decoder reason, or a module, import and reason.
The stage controller forwards only `refused<TAB>` lines from a failed stage,
then writes its own `stage<k>.run` refusal. Every diagnostic detail passes
through `shown`: control characters below U+0020, U+007F to U+009F, U+2028 and
U+2029 become `?`, and the text is cut at 300 characters. A manifest method id
with those characters refuses at `input.schema` unless its row's status is
`REJECTED`; the check reads a `REJECTED` row's id only to refuse a duplicate,
and a refusal's method field shows each of those characters as `?`. Accepted
ids retain their original spelling and full length. Exception recognition uses
a mark made by `refuse`, not a prefix supplied by an exception.

The suite entry is `[--replay-dir DIR] --replay-modules M1 [M2 …]`, with dotted
module names. It decodes checkout modules and compares every decoded field
(including cached data and `constNames`) before replaying onto toolchain-only
imports. Its success line is:

```text
replay: ok: <n> declarations of <k> modules replayed from the toolchain, <u> unsafe or partial not added, <d> duplicate theorems checked and dropped
```

The self-tests' `--replay-dir` adds `, with --replay-dir` to that line. Production
script callers must reject that suffix and must not memoize a run with a
directory. A failure is `replay: refused kernel: <detail>`, exit 1. Duplicate
copies must have the toolchain's identical theorem statement, parameters and
`all`; every dropped proof is checked separately under a fresh name. Definitions
with duplicate names refuse. A post-check requires every safe, nonpartial
constant of the replay input to occur in the result with its original kind.
