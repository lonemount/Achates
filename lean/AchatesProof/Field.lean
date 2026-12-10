import Std.Tactic.BVDecide
import AchatesExec
import AchatesProof.SealedEquations
import AchatesProof.Runtime
import AchatesProof.Array

/-!
# The M4 runtime against the JVMS: fields

`AchatesExec/Java/Field.lean` holds definitions only (PLAN D7); what they mean is checked here and by
conformance against the JVM (M4-T1f). As in `AchatesProof/Array.lean`, two kinds of check:

* **Values worked out from the JVMS text** (section 1): `getfield` and `putfield` of an object, a `null`
  object (`NullPointerException`, tested first), a new object whose every field is zero, and the
  narrowing of a store into a `boolean`, `byte`, `short` and `char` field (D10). The `#guard`s run
  through the compiled code, which is the one that a model runs (`Java.f.real`).
* **Theorems** (sections 2 to 5): each operation on a `null` object and on an object; the exception is
  `NullPointerException` and nothing else; a read of a narrow field is the boundary conversion
  (`ofByte` …), and a write of one is the other (`toByte` …); a store and a read of the same field give
  the narrowing instruction (`i2b` …); a store leaves every other field alone. A proof that opens an
  operation rewrites with `Java.f_def` (`AchatesProof/SealedEquations.lean`).

The structure `Cell` below stands for a class that the emitter declares; the operations take its
projections and updates as arguments, so the theorems are about every class: they hold for any `C`,
any projection `f` and any update `set`, and the ones that read a field back assume what the emitter's
`fun c => c.w` and `fun c v => { c with w := v }` satisfy (`set` then `f` gives the value; `set` leaves
the other projections alone).
-/

open Java

namespace AchatesProof.Field

def i32 (n : Int) : JInt := BitVec.ofInt 32 n
def i64 (n : Int) : JLong := BitVec.ofInt 64 n

/-- A class with one field of each type of the IR, as the emitter declares one: a structure whose fields
start at their zero (JVMS §6.5 `new`: "the fields … are initialized to their default initial values"). -/
structure Cell where
  z : Bool := false
  b : JByte := 0#8
  s : JShort := 0#16
  c : JChar := 0#16
  i : JInt := 0#32
  l : JLong := 0#64
  a : JArrayRef JInt := none
  deriving DecidableEq

def Cell.setZ (o : Cell) (v : Bool) : Cell := { o with z := v }
def Cell.setB (o : Cell) (v : JByte) : Cell := { o with b := v }
def Cell.setS (o : Cell) (v : JShort) : Cell := { o with s := v }
def Cell.setC (o : Cell) (v : JChar) : Cell := { o with c := v }
def Cell.setI (o : Cell) (v : JInt) : Cell := { o with i := v }
def Cell.setL (o : Cell) (v : JLong) : Cell := { o with l := v }
def Cell.setA (o : Cell) (v : JArrayRef JInt) : Cell := { o with a := v }

/-- `putfield` then `getfield` of the same field on a new object: what a program that stores `v` into
the field of a `new Cell()` and reads it back sees (`none` when either throws). -/
def roundZ (v : JInt) : Option JInt :=
  match (putfieldZ (some {}) Cell.setZ v >>= fun o => getfieldZ (some o) Cell.z) with | .ok r => some r | _ => none
def roundB (v : JInt) : Option JInt :=
  match (putfieldB (some {}) Cell.setB v >>= fun o => getfieldB (some o) Cell.b) with | .ok r => some r | _ => none
def roundS (v : JInt) : Option JInt :=
  match (putfieldS (some {}) Cell.setS v >>= fun o => getfieldS (some o) Cell.s) with | .ok r => some r | _ => none
def roundC (v : JInt) : Option JInt :=
  match (putfieldC (some {}) Cell.setC v >>= fun o => getfieldC (some o) Cell.c) with | .ok r => some r | _ => none

/-! ## 1. Values worked out from the specification -/

-- A null objectref (JVMS §6.5 getfield and putfield: "if the value of the objectref is null, the
-- getfield (putfield) instruction throws a NullPointerException"), for every operation.
#guard getfield (none : Option Cell) Cell.i = .throw JExn.nullPointerException
#guard getfield (none : Option Cell) Cell.l = .throw JExn.nullPointerException
#guard getfield (none : Option Cell) Cell.a = .throw JExn.nullPointerException
#guard getfieldZ (none : Option Cell) Cell.z = .throw JExn.nullPointerException
#guard getfieldB (none : Option Cell) Cell.b = .throw JExn.nullPointerException
#guard getfieldS (none : Option Cell) Cell.s = .throw JExn.nullPointerException
#guard getfieldC (none : Option Cell) Cell.c = .throw JExn.nullPointerException
#guard putfield (none : Option Cell) Cell.setI (i32 7) = .throw JExn.nullPointerException
#guard putfield (none : Option Cell) Cell.setL (i64 7) = .throw JExn.nullPointerException
#guard putfield (none : Option Cell) Cell.setA none = .throw JExn.nullPointerException
#guard putfieldZ (none : Option Cell) Cell.setZ (i32 1) = .throw JExn.nullPointerException
#guard putfieldB (none : Option Cell) Cell.setB (i32 1) = .throw JExn.nullPointerException
#guard putfieldS (none : Option Cell) Cell.setS (i32 1) = .throw JExn.nullPointerException
#guard putfieldC (none : Option Cell) Cell.setC (i32 1) = .throw JExn.nullPointerException

-- A new object (JVMS §6.5 new, §2.3 and §2.4: "the default value … is zero", `false` for boolean, null for
-- a reference): every field reads as zero, as an int.
#guard getfield (some ({} : Cell)) Cell.i = .ok 0#32
#guard getfield (some ({} : Cell)) Cell.l = .ok 0#64
#guard getfield (some ({} : Cell)) Cell.a = .ok none
#guard getfieldZ (some ({} : Cell)) Cell.z = .ok 0#32
#guard getfieldB (some ({} : Cell)) Cell.b = .ok 0#32
#guard getfieldS (some ({} : Cell)) Cell.s = .ok 0#32
#guard getfieldC (some ({} : Cell)) Cell.c = .ok 0#32

-- A read widens as the instruction of the type does: a byte and a short sign-extend, a char zero-extends,
-- a boolean is 0 or 1.
#guard getfieldB (some ({ b := 0x7F#8 } : Cell)) Cell.b = .ok (i32 127)
#guard getfieldB (some ({ b := 0x80#8 } : Cell)) Cell.b = .ok (i32 (-128))
#guard getfieldB (some ({ b := 0xFF#8 } : Cell)) Cell.b = .ok (i32 (-1))
#guard getfieldS (some ({ s := 0x7FFF#16 } : Cell)) Cell.s = .ok (i32 32767)
#guard getfieldS (some ({ s := 0x8000#16 } : Cell)) Cell.s = .ok (i32 (-32768))
#guard getfieldS (some ({ s := 0xFFFF#16 } : Cell)) Cell.s = .ok (i32 (-1))
#guard getfieldC (some ({ c := 0xFFFF#16 } : Cell)) Cell.c = .ok (i32 65535)
#guard getfieldC (some ({ c := 0x8000#16 } : Cell)) Cell.c = .ok (i32 32768)
#guard getfieldZ (some ({ z := true } : Cell)) Cell.z = .ok (i32 1)
#guard getfieldZ (some ({ z := false } : Cell)) Cell.z = .ok (i32 0)

-- A store narrows the int (JVMS §6.5 putfield: "if the field is of type boolean, the int value is narrowed
-- by taking the bitwise AND of value and 1"; for byte, short and char the low bits, as `bastore` does), and
-- a store and a read back give the narrowed value, sign- or zero-extended.
#guard roundB (i32 127) = some (i32 127)
#guard roundB (i32 128) = some (i32 (-128))
#guard roundB (i32 255) = some (i32 (-1))
#guard roundB (i32 256) = some (i32 0)
#guard roundB (i32 300) = some (i32 44)
#guard roundB (i32 (-129)) = some (i32 127)
#guard roundB (i32 0x12345681) = some (i32 (-127))
#guard roundS (i32 32767) = some (i32 32767)
#guard roundS (i32 32768) = some (i32 (-32768))
#guard roundS (i32 65535) = some (i32 (-1))
#guard roundS (i32 65536) = some (i32 0)
#guard roundS (i32 65537) = some (i32 1)
#guard roundS (i32 (-32769)) = some (i32 32767)
#guard roundC (i32 (-1)) = some (i32 65535)
#guard roundC (i32 65535) = some (i32 65535)
#guard roundC (i32 65536) = some (i32 0)
#guard roundC (i32 0x12345) = some (i32 0x2345)
#guard roundC (i32 32768) = some (i32 32768)
#guard roundZ (i32 0) = some (i32 0)
#guard roundZ (i32 1) = some (i32 1)
#guard roundZ (i32 2) = some (i32 0)    -- 2 & 1 = 0
#guard roundZ (i32 3) = some (i32 1)    -- 3 & 1 = 1
#guard roundZ (i32 (-1)) = some (i32 1)
#guard roundZ (i32 (-2147483648)) = some (i32 0)
#guard roundZ (i32 2147483647) = some (i32 1)

-- The pinned JVM's answers (Temurin 21.0.12.1; `docs/notes/ir-spec-m4.md` section 2, `Exp2.java`: a `putfield` then a
-- `getfield` of a field of each type, in the interpreter, in C1 and in C2, which agree). Each line is a row of that table.
#guard [0, 1, 2, 3, -1, 127, 128, 255, 256, 300, 32767, 65536, -2147483648].map roundZ =
  [0, 1, 0, 1, 1, 1, 0, 1, 0, 0, 1, 0, 0].map (fun n => some (i32 n))
#guard [128, 255, 256, 300, 32767, -129, 2147483647].map roundB =
  [-128, -1, 0, 44, -1, 127, -1].map (fun n => some (i32 n))
#guard [32768, 65535, 65536, 300, -32769, 2147483647].map roundS =
  [-32768, -1, 0, 300, 32767, -1].map (fun n => some (i32 n))
#guard [-1, 65536, -129, -32769, 2147483647].map roundC =
  [65535, 0, 65407, 32767, 65535].map (fun n => some (i32 n))

-- An int, a long and a reference are stored as they are; a store changes that field only.
#guard (putfield (some ({} : Cell)) Cell.setI (i32 (-5)) >>= fun o => getfield (some o) Cell.i) = .ok (i32 (-5))
#guard (putfield (some ({} : Cell)) Cell.setL (i64 (-9223372036854775808)) >>= fun o => getfield (some o) Cell.l) =
  .ok (i64 (-9223372036854775808))
#guard (putfield (some ({ i := 3#32 } : Cell)) Cell.setL (i64 9) >>= fun o => getfield (some o) Cell.i) = .ok 3#32
#guard (putfieldB (some ({ s := 9#16, c := 7#16 } : Cell)) Cell.setB (i32 1) >>= fun o => getfieldS (some o) Cell.s) =
  .ok (i32 9)
#guard (putfieldC (some ({ b := 0x80#8, z := true } : Cell)) Cell.setC (i32 1) >>= fun o => getfieldB (some o) Cell.b) =
  .ok (i32 (-128))
#guard (putfield (some ({} : Cell)) Cell.setA (some ⟨[1#32, 2#32], by decide⟩) >>= fun o => getfield (some o) Cell.a) =
  .ok (some ⟨[1#32, 2#32], by decide⟩)
-- the store gives the object after it, and leaves the old value alone (an object is a value here).
#guard putfield (some ({ i := 3#32 } : Cell)) Cell.setI (i32 4) = .ok { i := 4#32 }
#guard getfield (some ({ i := 3#32 } : Cell)) Cell.i = .ok 3#32

/-! ## 2. A `null` object

Every operation tests the reference and throws `NullPointerException`, and nothing else. -/

section Null

variable {C : Type}

theorem getfield_none {α : Type} (f : C → α) : getfield none f = .throw JExn.nullPointerException := by
  simp only [getfield_def, JField.loadField]
theorem getfieldZ_none (f : C → Bool) : getfieldZ none f = .throw JExn.nullPointerException := by
  simp only [getfieldZ_def, JField.loadField]; rfl
theorem getfieldB_none (f : C → JByte) : getfieldB none f = .throw JExn.nullPointerException := by
  simp only [getfieldB_def, JField.loadField]; rfl
theorem getfieldS_none (f : C → JShort) : getfieldS none f = .throw JExn.nullPointerException := by
  simp only [getfieldS_def, JField.loadField]; rfl
theorem getfieldC_none (f : C → JChar) : getfieldC none f = .throw JExn.nullPointerException := by
  simp only [getfieldC_def, JField.loadField]; rfl
theorem putfield_none {α : Type} (set : C → α → C) (v : α) : putfield none set v = .throw JExn.nullPointerException := by
  simp only [putfield_def, JField.storeField]
theorem putfieldZ_none (set : C → Bool → C) (v : JInt) : putfieldZ none set v = .throw JExn.nullPointerException := by
  simp only [putfieldZ_def, JField.storeField]
theorem putfieldB_none (set : C → JByte → C) (v : JInt) : putfieldB none set v = .throw JExn.nullPointerException := by
  simp only [putfieldB_def, JField.storeField]
theorem putfieldS_none (set : C → JShort → C) (v : JInt) : putfieldS none set v = .throw JExn.nullPointerException := by
  simp only [putfieldS_def, JField.storeField]
theorem putfieldC_none (set : C → JChar → C) (v : JInt) : putfieldC none set v = .throw JExn.nullPointerException := by
  simp only [putfieldC_def, JField.storeField]

/-- A `getfield` throws exactly when the object is `null`, and then `NullPointerException` is what it
throws; the IR's `check.nonnull` before it (`Java.checkNonnull`) throws in the same case, so the two
agree on where the exception is. -/
theorem getfield_throw_iff {α : Type} (o : Option C) (f : C → α) (e : JExn) :
    getfield o f = .throw e ↔ o = none ∧ e = JExn.nullPointerException := by
  cases o <;> simp [getfield_def, JField.loadField, eq_comm]

theorem putfield_throw_iff {α : Type} (o : Option C) (set : C → α → C) (v : α) (e : JExn) :
    putfield o set v = .throw e ↔ o = none ∧ e = JExn.nullPointerException := by
  cases o <;> simp [putfield_def, JField.storeField, eq_comm]

theorem getfield_throw_iff_checkNonnull {α : Type} (o : Option C) (f : C → α) (e : JExn) :
    getfield o f = .throw e ↔ checkNonnull o = .throw e := by
  cases o <;> simp [getfield_def, checkNonnull_def, JField.loadField]

theorem putfield_throw_iff_checkNonnull {α : Type} (o : Option C) (set : C → α → C) (v : α) (e : JExn) :
    putfield o set v = .throw e ↔ checkNonnull o = .throw e := by
  cases o <;> simp [putfield_def, checkNonnull_def, JField.storeField]

/-- No field operation ends in `div`: a field access is total on an object. -/
theorem getfield_ne_div {α : Type} (o : Option C) (f : C → α) : getfield o f ≠ .div := by
  cases o <;> simp [getfield_def, JField.loadField]

theorem putfield_ne_div {α : Type} (o : Option C) (set : C → α → C) (v : α) : putfield o set v ≠ .div := by
  cases o <;> simp [putfield_def, JField.storeField]

end Null

/-! ## 3. An object

The value of a read is the field of the object, widened as the boundary conversion of its type
widens (`ofBool`, `ofByte`, `ofShort`, `ofChar`: the entry of a parameter of that type); the value of a
write is the object with the field set to the narrowed `int` (`toBool`, `toByte`, `toShort`, `toChar`:
the exit of a result of that type). -/

section Object

variable {C : Type}

theorem getfield_some {α : Type} (c : C) (f : C → α) : getfield (some c) f = .ok (f c) := by
  simp only [getfield_def, JField.loadField]
theorem getfieldZ_some (c : C) (f : C → Bool) : getfieldZ (some c) f = .ok (ofBool (f c)) := by
  simp only [getfieldZ_def, JField.loadField, ofBool_def]; rfl
theorem getfieldB_some (c : C) (f : C → JByte) : getfieldB (some c) f = .ok (ofByte (f c)) := by
  simp only [getfieldB_def, JField.loadField, ofByte_def]; rfl
theorem getfieldS_some (c : C) (f : C → JShort) : getfieldS (some c) f = .ok (ofShort (f c)) := by
  simp only [getfieldS_def, JField.loadField, ofShort_def]; rfl
theorem getfieldC_some (c : C) (f : C → JChar) : getfieldC (some c) f = .ok (ofChar (f c)) := by
  simp only [getfieldC_def, JField.loadField, ofChar_def]; rfl

theorem putfield_some {α : Type} (c : C) (set : C → α → C) (v : α) : putfield (some c) set v = .ok (set c v) := by
  simp only [putfield_def, JField.storeField]
theorem putfieldZ_some (c : C) (set : C → Bool → C) (v : JInt) : putfieldZ (some c) set v = .ok (set c (toBool v)) := by
  simp only [putfieldZ_def, JField.storeField, toBool_def]
theorem putfieldB_some (c : C) (set : C → JByte → C) (v : JInt) : putfieldB (some c) set v = .ok (set c (toByte v)) := by
  simp only [putfieldB_def, JField.storeField, toByte_def]
theorem putfieldS_some (c : C) (set : C → JShort → C) (v : JInt) : putfieldS (some c) set v = .ok (set c (toShort v)) := by
  simp only [putfieldS_def, JField.storeField, toShort_def]
theorem putfieldC_some (c : C) (set : C → JChar → C) (v : JInt) : putfieldC (some c) set v = .ok (set c (toChar v)) := by
  simp only [putfieldC_def, JField.storeField, toChar_def]

/-- A read of a narrow field is in the range of its type: the ranges that `getfield` promises, as
those of `baload`, `saload` and `caload` (`AchatesProof.Array.ofByte_range` …). -/
theorem getfieldB_range (c : C) (f : C → JByte) :
    ∃ v, getfieldB (some c) f = .ok v ∧ -128 ≤ v.toInt ∧ v.toInt ≤ 127 :=
  ⟨_, getfieldB_some c f, AchatesProof.Array.ofByte_range (f c)⟩

theorem getfieldC_range (c : C) (f : C → JChar) :
    ∃ v, getfieldC (some c) f = .ok v ∧ 0 ≤ v.toInt ∧ v.toInt ≤ 65535 :=
  ⟨_, getfieldC_some c f, AchatesProof.Array.ofChar_range (f c)⟩

theorem getfieldZ_range (c : C) (f : C → Bool) :
    ∃ v, getfieldZ (some c) f = .ok v ∧ (v = 0#32 ∨ v = 1#32) := by
  refine ⟨_, getfieldZ_some c f, ?_⟩
  cases f c <;> simp [ofBool_def]

end Object

/-! ## 4. A store and a read of the same field

`set` and `f` are the update and the projection of one field: `f (set c x) = x`. Then a `putfield` of
`v` followed by a `getfield` of that field gives what the narrowing instruction does to `v`: `i2b`,
`i2s` and `i2c` for the three integral types (the value stored is the low 8 or 16 bits, read back
sign- or zero-extended), `v & 1` for a `boolean`, and `v` itself for an `int`, a `long` and a reference.
This is D10's case for a field, in the model; conformance (M4-T1f) checks it against the JVM's
`putfield` and `getfield`. -/

section RoundTrip

variable {C : Type}

theorem putfield_getfield {α : Type} (c : C) (f : C → α) (set : C → α → C) (hs : ∀ c x, f (set c x) = x) (v : α) :
    (putfield (some c) set v >>= fun o => getfield (some o) f) = .ok v := by
  rw [putfield_some]; change getfield (some (set c v)) f = _; rw [getfield_some, hs]

theorem putfieldB_getfieldB (c : C) (f : C → JByte) (set : C → JByte → C) (hs : ∀ c x, f (set c x) = x) (v : JInt) :
    (putfieldB (some c) set v >>= fun o => getfieldB (some o) f) = .ok (i2b v) := by
  rw [putfieldB_some]; change getfieldB (some (set c (toByte v))) f = _
  rw [getfieldB_some, hs, AchatesProof.Array.ofByte_toByte]

theorem putfieldS_getfieldS (c : C) (f : C → JShort) (set : C → JShort → C) (hs : ∀ c x, f (set c x) = x) (v : JInt) :
    (putfieldS (some c) set v >>= fun o => getfieldS (some o) f) = .ok (i2s v) := by
  rw [putfieldS_some]; change getfieldS (some (set c (toShort v))) f = _
  rw [getfieldS_some, hs, AchatesProof.Array.ofShort_toShort]

theorem putfieldC_getfieldC (c : C) (f : C → JChar) (set : C → JChar → C) (hs : ∀ c x, f (set c x) = x) (v : JInt) :
    (putfieldC (some c) set v >>= fun o => getfieldC (some o) f) = .ok (i2c v) := by
  rw [putfieldC_some]; change getfieldC (some (set c (toChar v))) f = _
  rw [getfieldC_some, hs, AchatesProof.Array.ofChar_toChar]

/-- The `boolean` field keeps the low bit (JVMS §6.5 `putfield`): 2 reads back as 0, 3 as 1. -/
theorem putfieldZ_getfieldZ (c : C) (f : C → Bool) (set : C → Bool → C) (hs : ∀ c x, f (set c x) = x) (v : JInt) :
    (putfieldZ (some c) set v >>= fun o => getfieldZ (some o) f) = .ok (v &&& 1#32) := by
  rw [putfieldZ_some]; change getfieldZ (some (set c (Java.toBool v))) f = _
  rw [getfieldZ_some, hs, AchatesProof.Runtime.ofBool_toBool]

/-- A store into one field leaves the other fields as they were: `g` is the projection of another
field of the same object, which `set` does not change. -/
theorem putfield_frame {α β : Type} (c : C) (set : C → α → C) (g : C → β) (hg : ∀ c x, g (set c x) = g c) (v : α) :
    (putfield (some c) set v >>= fun o => getfield (some o) g) = .ok (g c) := by
  rw [putfield_some]; change getfield (some (set c v)) g = _; rw [getfield_some, hg]

theorem putfieldB_frame {β : Type} (c : C) (set : C → JByte → C) (g : C → β) (hg : ∀ c x, g (set c x) = g c) (v : JInt) :
    (putfieldB (some c) set v >>= fun o => getfield (some o) g) = .ok (g c) := by
  rw [putfieldB_some]; change getfield (some (set c (toByte v))) g = _; rw [getfield_some, hg]

theorem putfieldS_frame {β : Type} (c : C) (set : C → JShort → C) (g : C → β) (hg : ∀ c x, g (set c x) = g c) (v : JInt) :
    (putfieldS (some c) set v >>= fun o => getfield (some o) g) = .ok (g c) := by
  rw [putfieldS_some]; change getfield (some (set c (toShort v))) g = _; rw [getfield_some, hg]

theorem putfieldC_frame {β : Type} (c : C) (set : C → JChar → C) (g : C → β) (hg : ∀ c x, g (set c x) = g c) (v : JInt) :
    (putfieldC (some c) set v >>= fun o => getfield (some o) g) = .ok (g c) := by
  rw [putfieldC_some]; change getfield (some (set c (toChar v))) g = _; rw [getfield_some, hg]

theorem putfieldZ_frame {β : Type} (c : C) (set : C → Bool → C) (g : C → β) (hg : ∀ c x, g (set c x) = g c) (v : JInt) :
    (putfieldZ (some c) set v >>= fun o => getfield (some o) g) = .ok (g c) := by
  rw [putfieldZ_some]; change getfield (some (set c (Java.toBool v))) g = _; rw [getfield_some, hg]

end RoundTrip

/-! ## 5. The structure `Cell` satisfies the two laws

The emitter's updates and projections are `fun c v => { c with w := v }` and `fun c => c.w`; for a
structure both laws are `rfl`, which is why the theorems above are about every class. -/

example : ∀ c x, Cell.b (Cell.setB c x) = x := fun _ _ => rfl
example : ∀ c x, Cell.i (Cell.setB c x) = Cell.i c := fun _ _ => rfl
example : ∀ c x, Cell.z (Cell.setC c x) = Cell.z c := fun _ _ => rfl

end AchatesProof.Field
