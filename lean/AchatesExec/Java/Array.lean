import AchatesExec.Java.Prim
import AchatesExec.Java.Result
import AchatesExec.Java.Sealed

/-!
# Arrays (PLAN D4, §8; JVMS §6.5; decision "M3-T2")

The runtime's arrays and the operations the IR's array nodes stand for (`docs/ir-spec.md` 3.1, 3.2,
3.3: the place `elem`, `alen`, `newarray`, `multianewarray`, `store`, `check.nonnull`,
`check.index`, `check.newsize`, the condition `nullcmp`). `docs/naming.md`, "Arrays (M3)", lists the
names with their JVMS instruction.

## The types

* `JArray α` is D4's `{ l : List α // l.length ≤ 2147483647 }`: an array object **as a value**. The
  bound is the JVM's (a length is a non-negative `int`), and it is what makes the index test one
  comparison (below). Nothing here has an identity: two references to one array object are two
  copies of the value, which is right for what the ownership checker accepts (the heap a method sees is
  a forest, so no write through one path is read through another; `docs/ir-spec.md` A10).
* `JArrayRef α := Option (JArray α)` is a **reference** of the IR's array type `[<t>`: `none` is
  `null`. A local, a parameter and an element of an array of arrays have this type, so a program
  that never looks at `null` and a program that tests it are both modeled exactly, with no
  assumption: an operation on `none` throws `NullPointerException`, as the JVM does.
* The element types (`docs/ir-spec.md` section 1): `[I` is `JArrayRef JInt`, `[J` is
  `JArrayRef JLong`, `[B` is `JArrayRef JByte`, `[S` is `JArrayRef JShort`, `[C` is
  `JArrayRef JChar`, `[Z` is `JArrayRef Bool`, and `[[I` is `JArrayRef (JArrayRef JInt)`. An element
  is stored **as its own type** (D4: "narrow element types are stored as-is"): a `byte[]` holds
  `BitVec 8`, a `boolean[]` holds `Bool` (D10: a `boolean[]` element is a `Bool`), so a `boolean[]`
  holds 0 or 1 by its type. `JShort` and `JChar` are the same Lean type, `BitVec 16`: `[S` and `[C`
  differ by the operation (`saload` sign-extends, `caload` zero-extends), as in the JVM.
* `JArrayRefN α k` is the reference type of an array of `k` dimensions over `α`
  (`JArrayRefN JInt 2 = JArrayRef (JArrayRef JInt)`, `int[][]`); `multianewarray` needs it.

## The operations

Every operation of the `Java` namespace is a `sealed def` (`Java/Sealed.lean`; decision "D2 sealed"),
and so is each one here. **Each is exact by itself**, as `idiv` is (`docs/naming.md`, "Division:
where the check is"): a load, a store, `arraylength` and `check.index` test the reference first
(`NullPointerException`) and then the index (`ArrayIndexOutOfBoundsException`), in the order of JVMS
§6.5; an allocation tests its counts (`NegativeArraySizeException`). The three checks
`check.nonnull`, `check.index` and `check.newsize` are the steps the emitter writes for those IR
statements, so that a proof sees them; the tests in the operations after them stay.

**The index test is one comparison, `i.toNat < length`.** `JInt.toNat` reads the 32 bits as unsigned, so a
negative index is at least 2^31, and a length is at most 2^31 - 1 (D4's bound): the test fails for
a negative index with no second test. `AchatesProof/Array.lean` proves that it is exactly
`0 ≤ i.toInt ∧ i.toInt < length` (decision "M3-T2", item 2).

An operation that returns an array returns a **`JArray`**, not a `JArrayRef`: a new array and the
result of a store are never `null`. The emitter writes `some` where the value goes into a local.
A store returns the new array object and leaves the old value alone (an array is a value here);
which local the emitter rebinds is its rule (`docs/naming.md`, "Arrays (M3)").

Out-of-memory is not modeled (`no_oom`, PLAN §6.2, assumption A9 of `docs/ir-spec.md`): `new int[n]` for a
count of 2^31 - 1 asks Lean for a list that long, and `new int[100000][100000]` is made by the model, which
shares the rows, where the JVM runs out of memory. `ArrayStoreException` is not modeled either: the lifter refuses an
`aastore` that could throw it (`docs/ir-spec.md` L24).

What is **not** an operation: the types above, and the plumbing in `namespace JArray`
(`nElems`, `filled`, `withElem`, `loadElem`, `storeElem`, `allocDims`), which the definitions below call. The
emitter never writes them: a program's text names `Java.<operation>` only, and
`AchatesProof.Sealed` checks that each of those is sealed.
-/

universe u

/-- A Java array object as a value (D4): its elements, at most 2^31 - 1 of them. -/
abbrev JArray (α : Type u) : Type u := { l : List α // l.length ≤ 2147483647 }

/-- A reference to an array: `none` is `null`. The Lean type of an IR local of array type. -/
abbrev JArrayRef (α : Type u) : Type u := Option (JArray α)

/-- The reference type of an array of `k` dimensions over `α`: `JArrayRefN α 0 = α` and
`JArrayRefN α (k + 1) = JArrayRef (JArrayRefN α k)`. -/
abbrev JArrayRefN (α : Type u) : Nat → Type u
  | 0 => α
  | k + 1 => JArrayRef (JArrayRefN α k)

namespace JArray

variable {α : Type u}

/-- The number of elements. -/
def nElems (a : JArray α) : Nat := a.val.length

/-- `n` copies of `x`. The length is clamped to D4's bound so that no proof is needed here; every
caller passes a count that is at most 2^31 - 1 (it has tested the sign of an `int` first), so the
clamp never changes a result (`AchatesProof.Array.filled_nElems`). -/
def filled (n : Nat) (x : α) : JArray α :=
  ⟨List.replicate (min n 2147483647) x, by simpa using Nat.min_le_right n 2147483647⟩

/-- The array with element `k` replaced by `x`; an index past the end leaves it as it was (every caller
tests the index first). -/
def withElem (a : JArray α) (k : Nat) (x : α) : JArray α :=
  ⟨a.val.set k x, by simpa using a.property⟩

/-- The element at `i`, with the JVM's tests in the JVM's order: a `null` reference throws
`NullPointerException`; an index that is not below the length (a negative `int` included: see the
module documentation) throws `ArrayIndexOutOfBoundsException`; otherwise the element. -/
def loadElem (a : JArrayRef α) (i : JInt) : JResult α :=
  match a with
  | none => .throw JExn.nullPointerException
  | some arr =>
    if h : i.toNat < arr.nElems then .ok (arr.val[i.toNat]'h)
    else .throw JExn.arrayIndexOutOfBoundsException

/-- The array with the element at `i` replaced by `x`, tested as `read` tests. -/
def storeElem (a : JArrayRef α) (i : JInt) (x : α) : JResult (JArray α) :=
  match a with
  | none => .throw JExn.nullPointerException
  | some arr =>
    if i.toNat < arr.nElems then .ok (arr.withElem i.toNat x)
    else .throw JExn.arrayIndexOutOfBoundsException

/-- The array that `multianewarray` makes once every count has passed: `n` elements, each (when
`rest` is not empty) a new array of the next count, and so on down; the last dimension holds `zero`.
The counts are `int`s whose signs the caller has tested. A row is the same Lean value `n` times, which a
value cannot tell from `n` different objects.

**Nothing is built below a count of 0** (JVMS §6.5 `multianewarray`: "If any of the count values is zero,
no subsequent dimensions are allocated"): `new int[0][Integer.MAX_VALUE]` is an empty array at no cost.
The test is on `n` before the row is made, because Lean evaluates an argument before the function that
receives it looks at its other arguments: `filled n.toNat (some (allocDims zero m rest))` would build the
row for a count of 0 and then drop it (`AchatesProof.Array.allocDims_cons` says the two are equal). -/
def allocDims (zero : α) (n : JInt) : (rest : List JInt) → JArray (JArrayRefN α rest.length)
  | [] => filled n.toNat zero
  | m :: rest =>
    if n.toNat = 0 then filled 0 none
    else filled n.toNat (some (allocDims zero m rest))

end JArray

namespace Java

/-! ## Loads (JVMS §6.5 `iaload` … `saload`)

A load of `int`, `long`, `byte`, `char`, `short` or `boolean` gives an `int` or a `long`, widened as
the instruction says: `baload` and `saload` sign-extend, `caload` zero-extends (`setWidth` to a wider
type), and a `boolean[]` element is 0 or 1. -/

/-- `iaload`: the element of an `int[]`. -/
sealed def iaload (a : JArrayRef JInt) (i : JInt) : JResult JInt := JArray.loadElem a i

/-- `laload`: the element of a `long[]`. -/
sealed def laload (a : JArrayRef JLong) (i : JInt) : JResult JLong := JArray.loadElem a i

/-- `baload` on a `byte[]`: the byte, sign-extended to an `int` (-128 … 127). -/
sealed def baload (a : JArrayRef JByte) (i : JInt) : JResult JInt := do
  let x ← JArray.loadElem a i
  pure (x.signExtend 32)

/-- `baload` on a `boolean[]`: 1 for `true`, 0 for `false`. The JVM has one instruction for `byte[]`
and `boolean[]`; the type of the array says which, so the IR does (`docs/ir-spec.md` section 1). -/
sealed def zaload (a : JArrayRef Bool) (i : JInt) : JResult JInt := do
  let x ← JArray.loadElem a i
  pure (if x then 1#32 else 0#32)

/-- `caload`: the `char`, zero-extended to an `int` (0 … 65535). -/
sealed def caload (a : JArrayRef JChar) (i : JInt) : JResult JInt := do
  let x ← JArray.loadElem a i
  pure (x.setWidth 32)

/-- `saload`: the `short`, sign-extended to an `int` (-32768 … 32767). -/
sealed def saload (a : JArrayRef JShort) (i : JInt) : JResult JInt := do
  let x ← JArray.loadElem a i
  pure (x.signExtend 32)

/-- `aaload`: the element of an array of arrays, a reference that can be `null`. It serves every
array whose elements are arrays (`[[I`, `[[[J`, …): the element type is the implicit `α`. -/
sealed def aaload {α : Type} (a : JArrayRef (JArrayRef α)) (i : JInt) : JResult (JArrayRef α) :=
  JArray.loadElem a i

/-! ## Stores (JVMS §6.5 `iastore` … `sastore`)

A store narrows the `int` to the element type: the low 8 bits for a `byte[]`, the low 16 for a
`short[]` and a `char[]`, the low bit for a `boolean[]` (the same narrowing as `Java.toBool`,
D10). The result is the array after the store. -/

/-- `iastore`: write an `int`. -/
sealed def iastore (a : JArrayRef JInt) (i v : JInt) : JResult (JArray JInt) := JArray.storeElem a i v

/-- `lastore`: write a `long`. -/
sealed def lastore (a : JArrayRef JLong) (i : JInt) (v : JLong) : JResult (JArray JLong) :=
  JArray.storeElem a i v

/-- `bastore` on a `byte[]`: the low 8 bits of the `int`. -/
sealed def bastore (a : JArrayRef JByte) (i v : JInt) : JResult (JArray JByte) :=
  JArray.storeElem a i (v.setWidth 8)

/-- `bastore` on a `boolean[]`: the low bit of the `int` (`true` when it is 1), so a value such as 2
is stored as `false`. -/
sealed def zastore (a : JArrayRef Bool) (i v : JInt) : JResult (JArray Bool) :=
  JArray.storeElem a i ((v &&& 1#32) == 1#32)

/-- `castore`: the low 16 bits of the `int`. -/
sealed def castore (a : JArrayRef JChar) (i v : JInt) : JResult (JArray JChar) :=
  JArray.storeElem a i (v.setWidth 16)

/-- `sastore`: the low 16 bits of the `int`. -/
sealed def sastore (a : JArrayRef JShort) (i v : JInt) : JResult (JArray JShort) :=
  JArray.storeElem a i (v.setWidth 16)

/-- `aastore`: write a reference (which can be `null`) into an array of arrays. -/
sealed def aastore {α : Type} (a : JArrayRef (JArrayRef α)) (i : JInt) (v : JArrayRef α) :
    JResult (JArray (JArrayRef α)) :=
  JArray.storeElem a i v

/-! ## `arraylength` (JVMS §6.5) -/

/-- `arraylength`: the length as a non-negative `int`; a `null` reference throws
`NullPointerException`. (The IR's `alen` is this value, after a `check.nonnull`.) -/
sealed def arraylength {α : Type} (a : JArrayRef α) : JResult JInt :=
  match a with
  | none => .throw JExn.nullPointerException
  | some arr => .ok (BitVec.ofNat 32 arr.nElems)

/-! ## Allocation (JVMS §6.5 `newarray`, `multianewarray`)

`newarray<T>` is the instruction with the `atype` of `T` (`Z`, `B`, `C`, `S`, `I`, `J`: the letters of
the IR's types). A negative count throws `NegativeArraySizeException`; otherwise the array has that many
elements, each the zero of the type (`false` for `Z`). `multianewarray<T> n [m, …]` makes the
array of the IR's `multianewarray` node with the counts `n :: rest`, for the leaf type `T`: **every
count is tested before anything is made** (the JVM throws also when an earlier count is 0:
`new int[0][-1]`; `docs/ir-spec.md` L26), then each element is a new array of the next count, and
**nothing is built below a count of 0** (`new int[0][Integer.MAX_VALUE]` is empty at no cost: see
`JArray.allocDims`). With `rest = []` it is `newarray<T> n`. The result has `rest.length + 1` dimensions: it is a `JArray` of
`JArrayRefN T rest.length`. -/

/-- The IR's `check.newsize` step: a negative count throws `NegativeArraySizeException`. -/
sealed def checkNewsize (n : JInt) : JResult Unit :=
  if n.slt 0#32 then .throw JExn.negativeArraySizeException else .ok ()

/-- `newarray` with `atype` `T_BOOLEAN`: a `boolean[]` of `false`. -/
sealed def newarrayZ (n : JInt) : JResult (JArray Bool) :=
  if n.slt 0#32 then .throw JExn.negativeArraySizeException else .ok (JArray.filled n.toNat false)

/-- `newarray` with `atype` `T_BYTE`. -/
sealed def newarrayB (n : JInt) : JResult (JArray JByte) :=
  if n.slt 0#32 then .throw JExn.negativeArraySizeException else .ok (JArray.filled n.toNat 0#8)

/-- `newarray` with `atype` `T_CHAR`. -/
sealed def newarrayC (n : JInt) : JResult (JArray JChar) :=
  if n.slt 0#32 then .throw JExn.negativeArraySizeException else .ok (JArray.filled n.toNat 0#16)

/-- `newarray` with `atype` `T_SHORT`. -/
sealed def newarrayS (n : JInt) : JResult (JArray JShort) :=
  if n.slt 0#32 then .throw JExn.negativeArraySizeException else .ok (JArray.filled n.toNat 0#16)

/-- `newarray` with `atype` `T_INT`. -/
sealed def newarrayI (n : JInt) : JResult (JArray JInt) :=
  if n.slt 0#32 then .throw JExn.negativeArraySizeException else .ok (JArray.filled n.toNat 0#32)

/-- `newarray` with `atype` `T_LONG`. -/
sealed def newarrayJ (n : JInt) : JResult (JArray JLong) :=
  if n.slt 0#32 then .throw JExn.negativeArraySizeException else .ok (JArray.filled n.toNat 0#64)

/-- `multianewarray` over `boolean`: `new boolean[n][m]…`. -/
sealed def multianewarrayZ (n : JInt) (rest : List JInt) : JResult (JArray (JArrayRefN Bool rest.length)) :=
  if n.slt 0#32 || rest.any (fun m => m.slt 0#32) then .throw JExn.negativeArraySizeException
  else .ok (JArray.allocDims false n rest)

/-- `multianewarray` over `byte`. -/
sealed def multianewarrayB (n : JInt) (rest : List JInt) : JResult (JArray (JArrayRefN JByte rest.length)) :=
  if n.slt 0#32 || rest.any (fun m => m.slt 0#32) then .throw JExn.negativeArraySizeException
  else .ok (JArray.allocDims 0#8 n rest)

/-- `multianewarray` over `char`. -/
sealed def multianewarrayC (n : JInt) (rest : List JInt) : JResult (JArray (JArrayRefN JChar rest.length)) :=
  if n.slt 0#32 || rest.any (fun m => m.slt 0#32) then .throw JExn.negativeArraySizeException
  else .ok (JArray.allocDims 0#16 n rest)

/-- `multianewarray` over `short`. -/
sealed def multianewarrayS (n : JInt) (rest : List JInt) : JResult (JArray (JArrayRefN JShort rest.length)) :=
  if n.slt 0#32 || rest.any (fun m => m.slt 0#32) then .throw JExn.negativeArraySizeException
  else .ok (JArray.allocDims 0#16 n rest)

/-- `multianewarray` over `int`. -/
sealed def multianewarrayI (n : JInt) (rest : List JInt) : JResult (JArray (JArrayRefN JInt rest.length)) :=
  if n.slt 0#32 || rest.any (fun m => m.slt 0#32) then .throw JExn.negativeArraySizeException
  else .ok (JArray.allocDims 0#32 n rest)

/-- `multianewarray` over `long`. -/
sealed def multianewarrayJ (n : JInt) (rest : List JInt) : JResult (JArray (JArrayRefN JLong rest.length)) :=
  if n.slt 0#32 || rest.any (fun m => m.slt 0#32) then .throw JExn.negativeArraySizeException
  else .ok (JArray.allocDims 0#64 n rest)

/-! ## The other two checks and the null tests -/

/-- The IR's `check.nonnull` step (`docs/ir-spec.md` 3.3): a `null` reference throws
`NullPointerException`; any other does nothing. Kotlin's `Intrinsics.checkNotNull*` are this step
(L29). -/
sealed def checkNonnull {α : Type} (a : Option α) : JResult Unit :=
  match a with
  | none => .throw JExn.nullPointerException
  | some _ => .ok ()

/-- The IR's `check.index` step: a `null` array throws `NullPointerException` (the JVM tests the
reference first), an index that is not below the length (or is negative) throws
`ArrayIndexOutOfBoundsException`, any other does nothing. -/
sealed def checkIndex {α : Type} (a : JArrayRef α) (i : JInt) : JResult Unit :=
  match a with
  | none => .throw JExn.nullPointerException
  | some arr =>
    if i.toNat < arr.nElems then .ok () else .throw JExn.arrayIndexOutOfBoundsException

/-- The condition `nullcmp isnull` (`ifnull`): `true` when the reference is `null`. A test of a
reference reads no object and cannot throw. -/
sealed def isnull {α : Type} (a : Option α) : Bool := a.isNone

/-- The condition `nullcmp notnull` (`ifnonnull`): `true` when the reference is not `null`. -/
sealed def notnull {α : Type} (a : Option α) : Bool := a.isSome

end Java
