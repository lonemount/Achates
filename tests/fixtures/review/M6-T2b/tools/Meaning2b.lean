import AchatesExec

/-!
Review M6-T2b: each of the fourteen models meets, on **every** input, its row of `docs/ir-spec.md` section 4, "Unsigned flags and
external calls (M6)", as the table words it: `u_w(x)` is `x.toNat`, `s_w(x)` is `x.toInt`, a result is "the bits of the stated
number at the result width" (`BitVec.ofNat`), a comparison is exactly −1, 0 or 1, a zero divisor throws
`java.lang.ArithmeticException` (D11's `JExn`, class and chain). The statements are about `.real`, the definition that the
compiled code runs (`csimp`) and that each `_def` equation states (D3); the JVM side of the same table is check 2 and 3's.
Each theorem names its row. Lean prints nothing when they all hold; run.sh fails on any message.
-/

namespace Meaning6

theorem integer_divideUnsigned (x y : JInt) :
    Jdk.Integer.divideUnsigned.real x y =
      if y.toNat = 0 then .throw JExn.arithmeticException else .ok (BitVec.ofNat 32 (x.toNat / y.toNat)) := by
  unfold Jdk.Integer.divideUnsigned.real
  by_cases h : y = 0#32
  · simp [h]
  · have : y.toNat ≠ 0 := fun e => h (BitVec.eq_of_toNat_eq (by simpa using e))
    simp [h, this, BitVec.udiv]
    apply BitVec.eq_of_toNat_eq
    simp [BitVec.toNat_ofNat, Nat.mod_eq_of_lt (Nat.lt_of_le_of_lt (Nat.div_le_self _ _) x.isLt)]

theorem integer_remainderUnsigned (x y : JInt) :
    Jdk.Integer.remainderUnsigned.real x y =
      if y.toNat = 0 then .throw JExn.arithmeticException else .ok (BitVec.ofNat 32 (x.toNat % y.toNat)) := by
  unfold Jdk.Integer.remainderUnsigned.real
  by_cases h : y = 0#32
  · simp [h]
  · have : y.toNat ≠ 0 := fun e => h (BitVec.eq_of_toNat_eq (by simpa using e))
    simp [h, this]
    apply BitVec.eq_of_toNat_eq
    simp [BitVec.toNat_umod, BitVec.toNat_ofNat, Nat.mod_eq_of_lt (Nat.lt_of_le_of_lt (Nat.mod_le _ _) x.isLt)]

theorem integer_compareUnsigned (x y : JInt) :
    Jdk.Integer.compareUnsigned.real x y =
      .ok (if x.toNat < y.toNat then -1#32 else if x.toNat = y.toNat then 0#32 else 1#32) := by
  unfold Jdk.Integer.compareUnsigned.real
  by_cases h : x = y
  · simp [h]
  · have : x.toNat ≠ y.toNat := fun e => h (BitVec.eq_of_toNat_eq e)
    simp [h, this, BitVec.ult]

theorem integer_toUnsignedLong (x : JInt) :
    Jdk.Integer.toUnsignedLong.real x = .ok (BitVec.ofNat 64 x.toNat) := by
  unfold Jdk.Integer.toUnsignedLong.real
  congr 1
  apply BitVec.eq_of_toNat_eq
  simp

theorem long_divideUnsigned (x y : JLong) :
    Jdk.Long.divideUnsigned.real x y =
      if y.toNat = 0 then .throw JExn.arithmeticException else .ok (BitVec.ofNat 64 (x.toNat / y.toNat)) := by
  unfold Jdk.Long.divideUnsigned.real
  by_cases h : y = 0#64
  · simp [h]
  · have : y.toNat ≠ 0 := fun e => h (BitVec.eq_of_toNat_eq (by simpa using e))
    simp [h, this, BitVec.udiv]
    apply BitVec.eq_of_toNat_eq
    simp [BitVec.toNat_ofNat, Nat.mod_eq_of_lt (Nat.lt_of_le_of_lt (Nat.div_le_self _ _) x.isLt)]

theorem long_remainderUnsigned (x y : JLong) :
    Jdk.Long.remainderUnsigned.real x y =
      if y.toNat = 0 then .throw JExn.arithmeticException else .ok (BitVec.ofNat 64 (x.toNat % y.toNat)) := by
  unfold Jdk.Long.remainderUnsigned.real
  by_cases h : y = 0#64
  · simp [h]
  · have : y.toNat ≠ 0 := fun e => h (BitVec.eq_of_toNat_eq (by simpa using e))
    simp [h, this]
    apply BitVec.eq_of_toNat_eq
    simp [BitVec.toNat_umod, BitVec.toNat_ofNat, Nat.mod_eq_of_lt (Nat.lt_of_le_of_lt (Nat.mod_le _ _) x.isLt)]

theorem long_compareUnsigned (x y : JLong) :
    Jdk.Long.compareUnsigned.real x y =
      .ok (if x.toNat < y.toNat then -1#32 else if x.toNat = y.toNat then 0#32 else 1#32) := by
  unfold Jdk.Long.compareUnsigned.real
  by_cases h : x = y
  · simp [h]
  · have : x.toNat ≠ y.toNat := fun e => h (BitVec.eq_of_toNat_eq e)
    simp [h, this, BitVec.ult]

theorem kotlin_uintConstructor (x : JInt) : Jdk.Kotlin.uintConstructor.real x = .ok x := rfl
theorem kotlin_ulongConstructor (x : JLong) : Jdk.Kotlin.ulongConstructor.real x = .ok x := rfl
theorem kotlin_ubyteConstructor (x : JByte) : Jdk.Kotlin.ubyteConstructor.real x = .ok x := rfl
theorem kotlin_ushortConstructor (x : JShort) : Jdk.Kotlin.ushortConstructor.real x = .ok x := rfl

theorem kotlin_compare_i (x y : JInt) :
    Jdk.Kotlin.compare_i.real x y =
      .ok (if x.toInt < y.toInt then -1#32 else if x.toInt = y.toInt then 0#32 else 1#32) := by
  unfold Jdk.Kotlin.compare_i.real
  by_cases h : x = y
  · simp [h]
  · have : x.toInt ≠ y.toInt := fun e => h (BitVec.toInt_inj.mp e)
    simp [h, this, BitVec.slt]

theorem kotlin_uintCompare (x y : JInt) :
    Jdk.Kotlin.uintCompare.real x y =
      .ok (if x.toNat < y.toNat then -1#32 else if x.toNat = y.toNat then 0#32 else 1#32) := by
  unfold Jdk.Kotlin.uintCompare.real
  by_cases h : x = y
  · simp [h]
  · have : x.toNat ≠ y.toNat := fun e => h (BitVec.eq_of_toNat_eq e)
    simp [h, this, BitVec.ult]

theorem kotlin_ulongCompare (x y : JLong) :
    Jdk.Kotlin.ulongCompare.real x y =
      .ok (if x.toNat < y.toNat then -1#32 else if x.toNat = y.toNat then 0#32 else 1#32) := by
  unfold Jdk.Kotlin.ulongCompare.real
  by_cases h : x = y
  · simp [h]
  · have : x.toNat ≠ y.toNat := fun e => h (BitVec.eq_of_toNat_eq e)
    simp [h, this, BitVec.ult]

end Meaning6
