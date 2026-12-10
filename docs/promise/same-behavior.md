# same-behavior

**Version 7** (M12-T7, architect, 2026-11-11): the m12 package (PLAN §11.7; decision "M12-T7"). What changes in this file: section 2 names the abstraction that a method's theorem applies (`soundness.md` section 6), these rows as a Lean definition; 3.1, item 4 (b) and (c), speak of the static fields that a lifted method of the activation reads, the static fields of `unshared(p)`, point 2, where v6 said "a static field" (decision "M12-T1", item 10, option (a)). It is a `DRAFT` until `docs/promise/APPROVED.lock` holds this file's hash, and the promise from then on. Until then v6, which the person approved on 2026-10-29, is the promise. `docs/notes/promise-m12-summary.md` gives each change since v6, old and new, with its reason. Amended at round 2 (decision "M12-T7", round 2): section 2 says that the validation check holds the instances to the library's; section 4 names what the theorem states of the read statics' objects. Amended at round 3 (decision "M12-T7", round 3): section 4 says that it states it of a run that returns.

This file says when an outcome of the JVM and an outcome of the model are the same.
- `soundness.md` uses it for "agree" and for "equal abstracted values".
- Three checks compare by it: the differential run (PLAN §9.2, check 2), the evidence kind `diff+monitor` (`docs/fixture-format.md` 6.2) and the heap-shape monitor (check 3).
- `docs/value-format.md` spells the outcomes and implements these rules. Where the two differ, this file governs and the value format is to be fixed. The same holds for `docs/naming.md` (section 2).

Terms (activation, entry, execution, reference parameter, footprint, path, leaf class, node of a closed hierarchy and its variants) are those of `assumptions.md` section 1.

## 1. Outcomes

**The JVM.** An execution of `m` that satisfies A (`assumptions.md` section 3) ends in one of three ways:
- it *returns*: `m` completes normally, with a value unless it is `void`, and the arguments are left in their state after the call;
- it *throws*: an exception, an object of some class `C`, escapes `m`;
- it *diverges*: it never returns or throws, and takes infinitely many steps on the activation's thread.

A run that stops short of these, because the JVM exits or the thread is never run again, is not an execution (`assumptions.md` section 1, "Execution"). If the JVM throws a `StackOverflowError`, an `OutOfMemoryError` or another `VirtualMachineError`, or `clinit_ok` fails (an initializer fails, say, or a class was erroneous already), the execution does not satisfy A, and there is nothing to compare. If the class of `m` fails to initialize, `m` is never entered: there is no activation (`assumptions.md` section 1).

**The model.** The Lean function is applied to the abstraction of the arguments at entry (section 2). Its value is one of `ok (r, p₁', …)`, `throw e` or `div` (PLAN D2; `docs/naming.md`, "The outcome type").

**Running the model.** The claim is about that value. The compiled executable can also time out or crash. Those are outcomes of a test (`evidence-assumptions.md` section 4), not of the function.

## 2. Values

A JVM value and a model value are equal when the row of the JVM value's declared type says so. `docs/naming.md` says which model value stands for which JVM value; where it and a row differ, the row governs, and `docs/naming.md` is to be fixed.

From M12 the rows are also a Lean definition, the abstraction that a method's theorem applies (`soundness.md` section 6): `Sem.Abs` and its instances (`lean/AchatesExec/Sem/Abs.lean`), a class's and a node's made by the library's declarations in a package's `Types` module (`docs/naming.md`, "The IR semantics"); the validation check refuses a theorem whose instances are any others (`soundness.md` section 6). Where it and a row differ, the row governs, and the definition is a mistake of `AchatesExec` (`soundness.md` 6.1).

| JVM type | Equal when |
|---|---|
| `int`, `long` | the same bits (`JInt`, `JLong`) |
| `byte`, `short`, `char` | the same integer in the type's range (`char` is unsigned). At a boundary the value is in the range: a return is narrowed by `ireturn`, and a parameter is covered by `in_range` |
| `byte`, `short`, `int`, `long` that the IR marks `unsigned` (Kotlin `UByte`, `UShort`, `UInt`, `ULong`; M6) | the same bits, at the type's width. The rows above do not apply to them: a `UByte` of 255 is the JVM `byte` −1 |
| `boolean` | 0 is `false` and 1 is `true`. At a boundary a `boolean` is 0 or 1: a return is narrowed by `ireturn`, and a parameter is covered by `in_range` |
| array | the same length, and the elements equal pairwise in index order, each by its element type's row. A nested array is compared element by element at every level; a `boolean[]` element by the `boolean` row |
| object of a final class (M4) | every instance field, inherited ones included, equal by its type's row, at every level |
| object of a leaf class `C` (M4) | the object's class is `C` itself, and every instance field of `C` is equal by its type's row, at every level. An object of a subclass of `C` equals no model value: the model has one structure for `C`, with `C`'s fields. That includes the object that `C`'s constructor builds when a subclass's `super(…)` runs it; and an argument that refers to such an object has no model value to apply the function to. `closed_world` puts outside A every execution in which the activation meets an instance of a class outside the analysed classes that extends `C`, directly or not: an object of such a class, or of an analysed class below one (`assumptions.md`, `closed_world`, case 2). An analysed class whose superclasses up to `C` are all analysed makes `C` no leaf class (`assumptions.md` section 1) |
| object of a node `N` of a closed hierarchy (M6; `assumptions.md` section 1) | the object's class is a variant `V` of `N`; the model value is the value of `N`'s type that stands for an object of `V` (`docs/naming.md`), and the object equals the structure of `V` that the value holds, by the row of an object of a final class. An object of any other class equals no model value: `N` is abstract, and the model has a value for each variant and none for another class. `closed_world` puts outside A every execution in which a class outside the analysed classes, created before or during the activation, extends `N`, directly or not, or is the class that the loader of `m`'s class loads under `N`'s name (`assumptions.md`, `closed_world`, case 3). So on an execution in A, each object in a place of `N`'s type is of a variant |
| `T?` (Kotlin, M6): a parameter, field or return that the IR marks `nullable` | `null` is `none`; a non-null value is `some v`, with `v` equal by `T`'s row |
| exception | the binary name of its class (D11), such as `java.lang.ArithmeticException` or `p.Outer$Inner` |

- **Exact.** Equality is exact: no tolerance, no rounding.
- **Identity.** Identity is never compared: two distinct objects with equal contents are equal. Sharing is the subject of the shape rule (3.1, item 4), not of equality.
- **`null`.** Outside a `T?`, a JVM `null` equals no model value.
  - So a method that returns `null`, or that leaves `null` in a written parameter or anywhere reachable from it or from the result, disagrees with every model outcome.
  - The model's `none` stands for a JVM `null` only where the type is a `T?`; elsewhere no model value stands for one (the model's types can hold `none` in a row, and the model computes with it, a read of it throwing `NullPointerException`: a value the types hold, not a value that equals a JVM `null`), and the checker must refuse a method that can leave one (`docs/ownership.md`; `assumptions.md`, `nonnull(p)`, on what the ownership rules track).
  - For example, `static int[] mk(int n) { int[] r = null; if (n > 0) r = new int[n]; return r; }` returns `null` for `n = 0`, and `static void clear(int[][] a) { a[0] = null; }` leaves a `null` row.
- **Exceptions.** An exception is its class and nothing else: never its message, cause, stack trace or suppressed exceptions (D11).
  - Classes are compared by name, exactly.
  - A subclass or a superclass of `C` is not `C`. That is why an external must throw the pinned JDK's class (`assumptions.md` section 3, standing condition 2).

## 3. When the outcomes agree

### 3.1 A return

The JVM returns `r` and the model gives `ok (r', p₁', …)`. They agree when all four hold:
1. **The result.** `r'` equals `r` (section 2). A `void` method has no result to compare.
2. **Written parameters.** Take each parameter in the manifest's `writes`, in parameter order. `writes` lists reference parameters only (`soundness.md` 3.3). After the call, read the object that the parameter referred to at entry. Its updated value `p'` equals that object, compared element by element and field by field (section 2). So the comparison sees what the method wrote in place.
3. **Unwritten parameters.** After the call, every reference parameter not in `writes` has the value it had at entry. The model returns nothing for it, which says it is unchanged.
4. **Shape.** After the call, footprints are taken from the arguments' references at entry and from the result, and a *read static* is a static field that a lifted method of the activation reads (`assumptions.md`, `unshared(p)`, point 2):
   - (a) the footprints of the arguments and of the result are trees, and pairwise disjoint;
   - (b) no object of the result's footprint was reachable at entry from an argument or from a read static;
   - (c) no object reachable from an argument or from the result became reachable from a read static during the call.

Values alone miss sharing that shows only later:
- Take `static void f(int[][] a, int[][] b) { a[0] = b[0]; }`. After the call, the values of `a` and `b` are right. But a later write through `b[0]` changes `a[0]` on the JVM, and not in the model. Item 4(a) makes this a disagreement.
- Take `static final int[] T = {1, 2, 3}; static int[] table() { return T; }` (M5). The value returned is right. But a caller that writes into it changes `T` on the JVM, so every later read of `T` sees the write, and the model's constant does not change. Item 4(b) makes this a disagreement.

**The footprint is borrowed whole.** The comparison reads each argument after the call through the reference that it held at entry, and nothing else.
- An object that a caller reaches through a reference it kept into an argument's interior is compared only if the argument still reaches it, and then only as part of the argument's value.
- An object that was in an argument's footprint at entry and is not in it after the call (a row replaced by a fresh array) is not compared at all, even if the method wrote it before replacing it.

```java
static void h(int[][] a) { a[0][0] = 9; a[0] = new int[1]; }
// caller: int[] row = a[0]; h(a); return row[0];      // 9 on the JVM
```

After `h`, `a` is `[[0]]` on both sides, and the four items hold, so the return agrees. The caller reads 9 through `row`, and the model does not describe `row`. The promise says nothing about it (`soundness.md` section 2).

### 3.2 A throw

The JVM throws an object of class `C` and the model gives `throw e`. They agree when the class name of `e` is `C`.
- The state after a throw is unspecified (PLAN D2): no argument is compared, and the shape rule does not apply.
- A caller must not rely on an argument after `m` threw.

### 3.3 Divergence

The JVM diverges and the model gives `div`.

### 3.4 Constructors (M4)

For a constructor (`<init>`), the object being built is the result:
- on the JVM, it is the new object after `<init>` returns;
- in the model, it is the object that the constructor's function returns.

They agree as for a return (3.1), with this object as the result: it is compared field by field (section 2), the constructor's other parameters by items 2 and 3, and the shape by item 4. The object being built is never in `writes`. A throw is compared as in 3.2. How the model starts from a default-initialised object is for `docs/naming.md` to say (M4).

### 3.5 Every other pair disagrees

Every pair not covered above disagrees:
- a return against `throw` or `div`;
- a throw against `ok` or `div`;
- a divergence against `ok` or `throw`.

## 4. What is not compared

- The state after a throw (3.2).
- What a caller reaches, after the call, through a reference it kept into an argument's interior (3.1, "The footprint is borrowed whole").
- Effects on anything other than the arguments and the result. The checker refuses a method that has other effects: statics through `MUTABLE_STATIC` and `STATIC_ARRAY_WRITE` (M4), and a call of code without a model through `UNKNOWN_EXTERNAL`. For a method whose theorem `<fn>.tv` is validated (`soundness.md` section 6), the theorem states that the run, when it returns, leaves unchanged each object that a read static reaches and no argument reaches (`Sem.keepsReads`). A static initializer that runs during the call may have such effects; it is covered by `clinit_ok` (`assumptions.md`) for the arguments only.
- Time and memory use.

## 5. How the tests compare

*Moved in v5 (layout only).* This section is `evidence-assumptions.md` section 4, its text unchanged but for its references. A citation of `same-behavior.md` section 5 from before v5 reads there.
