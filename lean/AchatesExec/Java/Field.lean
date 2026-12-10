import AchatesExec.Java.Prim
import AchatesExec.Java.Result
import AchatesExec.Java.Sealed

/-!
# Fields (PLAN §8 "Fields", D10; JVMS §6.5 `getfield`, `putfield`; decision "M4-T1e")

The operations that the IR's `field` place stands for (`docs/ir-spec.md` 3.1: a `load` of a
`field` and a `store` to one). `docs/naming.md`, "Fields (M4)", lists the names with their JVMS
instruction.

## What an object is here, and what is not an operation

An object of an analysed class is a Lean **structure** that the emitter declares, one for each class
(`docs/naming.md`, "Generated code"); a **reference** to it is `Option C`, `none` being `null`, as
`JArrayRef` is for an array. The structure, its fields and the structure's own projections and
updates are generated code, not runtime operations (decision "D2 sealed", "Carried from M3-D2"). What
the runtime holds is what a field access *does* that a projection does not:

* a `null` object throws `NullPointerException` (PLAN §8: "modeled even though the manifest
  assumptions make it unreachable"); the reference is tested before anything is read or written, as
  JVMS §6.5 `getfield` and `putfield` say ("If the value of the objectref is null, … a
  NullPointerException is thrown");
* a field of type `boolean`, `byte`, `short` or `char` is read as an `int` and written from an
  `int`, narrowed as D10 and the IR say (`docs/ir-spec.md` section 1): the low bit for a `boolean`,
  the low 8 or 16 bits otherwise, and a read sign-extends a `byte` and a `short` and zero-extends a
  `char`. They are the same conversions as `Java.toBool`, `Java.toByte` … and `Java.ofBool`,
  `Java.ofByte` … (`Java/Bool.lean`, `Java/Conv.lean`) and as the element of a `boolean[]`, a
  `byte[]` … (`Java/Array.lean`).

An operation is given the **projection** `f : C → α` of the field it reads, or the **update**
`set : C → α → C` of the field it writes. The emitter writes both as terms over the structure:
`fun c => c.w` and `fun c v => { c with w := v }` (`docs/naming.md`, "Generated code"). The runtime
does not know a class, a field's name or an offset, so one definition serves every class, and what it
adds to the trusted base is the null test and the narrowing, which are what conformance and
`AchatesProof/Field.lean` check. A `putfield` returns the **object after the store**, as a store into
an array returns the array: an object is a value here (`docs/ownership.md` section 2), and which
variable the emitter rebinds is its rule.

## Exactness

Each operation is exact by itself, as `idiv` and the array operations are (`docs/naming.md`,
"Division: where the check is"): a `getfield` on `none` throws without a `check.nonnull` before it, and
the IR's `check.nonnull` (`Java.checkNonnull`) before a field access is a separate step that the
emitter still writes, so that a proof sees it. No other exception is possible: a field read and a
field write are total on an object.

Not modeled: the initialization of the object's class (`new` and the first access are what the
assumption `clinit_ok` covers), the access rules (a `private` field read from outside is a verification
error of the class file, never a run), and a store to a `final` field outside a constructor (the lifter
links it only inside one: `docs/ir-spec.md` L32).

What is **not** an operation, and so is no `sealed def`: the plumbing in `namespace JField`
(`loadField`, `storeField`), which the definitions below call and the emitter never writes.
-/

namespace JField

/-- The field of the object, read with the JVM's test: a `null` reference throws
`NullPointerException`, any other gives `f` of the object. -/
def loadField {C α : Type} (o : Option C) (f : C → α) : JResult α :=
  match o with
  | none => .throw JExn.nullPointerException
  | some c => .ok (f c)

/-- The object after the store, with the JVM's test: a `null` reference throws
`NullPointerException`, any other gives `set` of the object and the value. -/
def storeField {C α : Type} (o : Option C) (set : C → α → C) (v : α) : JResult C :=
  match o with
  | none => .throw JExn.nullPointerException
  | some c => .ok (set c v)

end JField

namespace Java

/-! ## Reads (JVMS §6.5 `getfield`)

A read of a `boolean`, `byte`, `short` or `char` field gives an `int`, widened as `baload`, `caload` and
`saload` widen an element: a `byte` and a `short` are sign-extended, a `char` is zero-extended, and a
`boolean` is 1 or 0. A field of any other type (`int`, `long`, an array, a class) is read as it is. -/

/-- `getfield` of a field of type `int`, `long` or a reference (an array, a class): the field's value
as it is. A field of a reference type can hold `null` (`none`: a new object has every such field
`null`, `docs/ir-spec.md` section 1). -/
sealed def getfield {C α : Type} (o : Option C) (f : C → α) : JResult α :=
  JField.loadField o f

/-- `getfield` of a `boolean` field: 1 for `true`, 0 for `false`. -/
sealed def getfieldZ {C : Type} (o : Option C) (f : C → Bool) : JResult JInt := do
  let x ← JField.loadField o f
  pure (if x then 1#32 else 0#32)

/-- `getfield` of a `byte` field: the byte, sign-extended to an `int` (-128 … 127). -/
sealed def getfieldB {C : Type} (o : Option C) (f : C → JByte) : JResult JInt := do
  let x ← JField.loadField o f
  pure (x.signExtend 32)

/-- `getfield` of a `short` field: the short, sign-extended to an `int` (-32768 … 32767). -/
sealed def getfieldS {C : Type} (o : Option C) (f : C → JShort) : JResult JInt := do
  let x ← JField.loadField o f
  pure (x.signExtend 32)

/-- `getfield` of a `char` field: the char, zero-extended to an `int` (0 … 65535). -/
sealed def getfieldC {C : Type} (o : Option C) (f : C → JChar) : JResult JInt := do
  let x ← JField.loadField o f
  pure (x.setWidth 32)

/-! ## Writes (JVMS §6.5 `putfield`)

A write into a `boolean`, `byte`, `short` or `char` field narrows the `int`: the low bit for a
`boolean` (`true` when it is 1, so 2 is stored as `false`), the low 8 bits for a `byte`, the low 16
for a `short` and a `char`. JVMS §6.5 names the narrowing of a `boolean` field only ("the int value
is narrowed by taking the bitwise AND of value and 1"); for the other three the pinned HotSpot keeps the
low bits, as an array store does, which standing condition 1 of `docs/promise/assumptions.md` assumes
and D10's conformance case records. The result is the object after the store. -/

/-- `putfield` of a field of type `int`, `long` or a reference: the value as it is. -/
sealed def putfield {C α : Type} (o : Option C) (set : C → α → C) (v : α) : JResult C :=
  JField.storeField o set v

/-- `putfield` of a `boolean` field: the low bit of the `int` (`true` when it is 1). -/
sealed def putfieldZ {C : Type} (o : Option C) (set : C → Bool → C) (v : JInt) : JResult C :=
  JField.storeField o set ((v &&& 1#32) == 1#32)

/-- `putfield` of a `byte` field: the low 8 bits of the `int`. -/
sealed def putfieldB {C : Type} (o : Option C) (set : C → JByte → C) (v : JInt) : JResult C :=
  JField.storeField o set (v.setWidth 8)

/-- `putfield` of a `short` field: the low 16 bits of the `int`. -/
sealed def putfieldS {C : Type} (o : Option C) (set : C → JShort → C) (v : JInt) : JResult C :=
  JField.storeField o set (v.setWidth 16)

/-- `putfield` of a `char` field: the low 16 bits of the `int`. -/
sealed def putfieldC {C : Type} (o : Option C) (set : C → JChar → C) (v : JInt) : JResult C :=
  JField.storeField o set (v.setWidth 16)

end Java
