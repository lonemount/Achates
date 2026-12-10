import Std.Tactic.BVDecide
import AchatesExec
import AchatesProof.SealedEquations

/-!
# The M3 runtime against the JVMS: arrays and narrow types

`AchatesExec/Java/Array.lean` and the narrowing part of `AchatesExec/Java/Conv.lean` hold definitions
only (PLAN D7); what they mean is checked here and by conformance against the JVM (M3-T7). As in
`AchatesProof/Runtime.lean`, two kinds of check:

* **Values worked out from the JVMS text** (section 1), each `#guard` one line of what JVMS §6.5 says
  of the instruction, on the values where an implementation goes wrong: the bytes 127 and -128, the
  char 65535, the short -32768, the index -1 and `length`, a count of -1 and 0, a `boolean[]` written with 2.
  The `#guard`s run through the compiled code, which is the one that a model runs (`Java.f.real`).
* **Theorems** (sections 2 to 7) that state what the JVMS says in its own words, proved from the
  definitions' equations: every proof that opens an operation rewrites with `Java.f_def`
  (`AchatesProof/SealedEquations.lean`), because the kernel cannot unfold a sealed operation.

**The index test** (decision "M3-T2", item 2; carried from M1-plan, D3 "What follows"). The runtime tests
an index with the single comparison `i.toNat < length`. Section 2 proves that this is exactly the JVMS's
"the index is not less than zero and less than the length": `index_lt_iff`. With D4's bound a negative
index needs no test of its own, so no operation has one, and no mutant "drops the negative test".
The spike's lemma (`Java.laload_neg_redundant`, `lean/Spikes/D3.lean`) is `getElem?_of_toInt_neg` below.
-/

open Java

namespace AchatesProof.Array

universe u

/-- A `JArray` literal for the worked values: the bound is decided where the term is written. -/
def mk {α : Type u} (l : List α) (h : l.length ≤ 2147483647 := by decide) : JArray α := ⟨l, h⟩

def i32 (n : Int) : JInt := BitVec.ofInt 32 n
def i64 (n : Int) : JLong := BitVec.ofInt 64 n

/-! ## 1. Values worked out from the specification

Results are compared as a Java program would print them. -/

-- Loads (JVMS §6.5 baload, caload, saload: "the byte (char, short) is sign-extended (zero-extended,
-- sign-extended) to an int").
#guard baload (some (mk [127#8, 0x80#8, 0xFF#8, 0#8])) (i32 0) = .ok (i32 127)
#guard baload (some (mk [127#8, 0x80#8, 0xFF#8, 0#8])) (i32 1) = .ok (i32 (-128))
#guard baload (some (mk [127#8, 0x80#8, 0xFF#8, 0#8])) (i32 2) = .ok (i32 (-1))
#guard caload (some (mk [0xFFFF#16, 0#16, 0x8000#16])) (i32 0) = .ok (i32 65535)
#guard caload (some (mk [0xFFFF#16, 0#16, 0x8000#16])) (i32 2) = .ok (i32 32768)
#guard saload (some (mk [0xFFFF#16, 0#16, 0x8000#16, 0x7FFF#16])) (i32 0) = .ok (i32 (-1))
#guard saload (some (mk [0xFFFF#16, 0#16, 0x8000#16, 0x7FFF#16])) (i32 2) = .ok (i32 (-32768))
#guard saload (some (mk [0xFFFF#16, 0#16, 0x8000#16, 0x7FFF#16])) (i32 3) = .ok (i32 32767)
#guard iaload (some (mk [i32 (-2147483648), i32 2147483647])) (i32 0) = .ok (i32 (-2147483648))
#guard laload (some (mk [i64 (-9223372036854775808)])) (i32 0) = .ok (i64 (-9223372036854775808))
#guard zaload (some (mk [true, false, true])) (i32 0) = .ok (i32 1)
#guard zaload (some (mk [true, false, true])) (i32 1) = .ok (i32 0)

-- Stores (JVMS §6.5 bastore: "if the components are of type byte, the int value is truncated to a byte;
-- if boolean, narrowed by the bitwise AND of value and 1"; castore, sastore: truncated to a char / short).
#guard bastore (some (mk [0#8, 0#8])) (i32 1) (i32 255) = .ok (mk [0#8, 0xFF#8])
#guard bastore (some (mk [0#8, 0#8])) (i32 0) (i32 256) = .ok (mk [0#8, 0#8])
#guard bastore (some (mk [0#8, 0#8])) (i32 0) (i32 (-129)) = .ok (mk [127#8, 0#8])
#guard bastore (some (mk [0#8, 0#8])) (i32 0) (i32 0x12345681) = .ok (mk [0x81#8, 0#8])
#guard castore (some (mk [0#16])) (i32 0) (i32 (-1)) = .ok (mk [0xFFFF#16])
#guard castore (some (mk [0#16])) (i32 0) (i32 0x12345) = .ok (mk [0x2345#16])
#guard sastore (some (mk [0#16])) (i32 0) (i32 32768) = .ok (mk [0x8000#16])
#guard sastore (some (mk [0#16])) (i32 0) (i32 65537) = .ok (mk [1#16])
#guard zastore (some (mk [false, false, true, true])) (i32 0) (i32 1) = .ok (mk [true, false, true, true])
#guard zastore (some (mk [false, false, true, true])) (i32 2) (i32 2) = .ok (mk [false, false, false, true])   -- 2 & 1 = 0
#guard zastore (some (mk [false, false, true, true])) (i32 3) (i32 3) = .ok (mk [false, false, true, true])    -- 3 & 1 = 1
#guard zastore (some (mk [false, false, true, true])) (i32 0) (i32 (-1)) = .ok (mk [true, false, true, true])  -- -1 & 1 = 1
#guard zastore (some (mk [false, false, true, true])) (i32 0) (i32 (-2147483648)) = .ok (mk [false, false, true, true])
#guard iastore (some (mk [1#32, 2#32])) (i32 1) (i32 (-7)) = .ok (mk [1#32, i32 (-7)])
#guard lastore (some (mk [1#64])) (i32 0) (i64 (-5)) = .ok (mk [i64 (-5)])

-- Bounds (JVMS §6.5 iaload: "If arrayref is null, a NullPointerException is thrown. Otherwise, if index is
-- not within the bounds of the array referenced by arrayref, an ArrayIndexOutOfBoundsException is thrown").
-- The reference is tested first, also when the index is out of range.
#guard iaload none (i32 0) = .throw JExn.nullPointerException
#guard iaload none (i32 (-1)) = .throw JExn.nullPointerException
#guard iaload (some (mk [1#32, 2#32])) (i32 (-1)) = .throw JExn.arrayIndexOutOfBoundsException
#guard iaload (some (mk [1#32, 2#32])) (i32 2) = .throw JExn.arrayIndexOutOfBoundsException
#guard iaload (some (mk [1#32, 2#32])) (i32 2147483647) = .throw JExn.arrayIndexOutOfBoundsException
#guard iaload (some (mk [1#32, 2#32])) (i32 (-2147483648)) = .throw JExn.arrayIndexOutOfBoundsException
#guard iaload (some (mk ([] : List JInt))) (i32 0) = .throw JExn.arrayIndexOutOfBoundsException
#guard iaload (some (mk [1#32, 2#32])) (i32 1) = .ok 2#32
#guard iastore none (i32 0) (i32 1) = .throw JExn.nullPointerException
#guard iastore (some (mk [1#32, 2#32])) (i32 2) (i32 1) = .throw JExn.arrayIndexOutOfBoundsException
#guard iastore (some (mk [1#32, 2#32])) (i32 (-1)) (i32 1) = .throw JExn.arrayIndexOutOfBoundsException
#guard baload none (i32 0) = .throw JExn.nullPointerException
#guard zastore none (i32 0) (i32 1) = .throw JExn.nullPointerException
#guard checkNonnull (none : Option JInt) = .throw JExn.nullPointerException
#guard checkNonnull (some 1#32) = .ok ()
#guard checkIndex (none : JArrayRef JInt) (i32 0) = .throw JExn.nullPointerException
#guard checkIndex (some (mk [1#32, 2#32])) (i32 1) = .ok ()
#guard checkIndex (some (mk [1#32, 2#32])) (i32 2) = .throw JExn.arrayIndexOutOfBoundsException
#guard checkIndex (some (mk [1#32, 2#32])) (i32 (-1)) = .throw JExn.arrayIndexOutOfBoundsException
#guard isnull (none : Option JInt) = true
#guard isnull (some 1#32) = false
#guard notnull (none : Option JInt) = false
#guard notnull (some 1#32) = true

-- arraylength (JVMS §6.5: "If arrayref is null, a NullPointerException is thrown").
#guard arraylength (none : JArrayRef JInt) = .throw JExn.nullPointerException
#guard arraylength (some (mk ([] : List JInt))) = .ok (i32 0)
#guard arraylength (some (mk [1#32, 2#32, 3#32])) = .ok (i32 3)

-- newarray: "If count is less than zero, a NegativeArraySizeException is thrown"; "the components
-- are initialized to the default initial value" (0, false).
#guard newarrayI (i32 (-1)) = .throw JExn.negativeArraySizeException
#guard newarrayI (i32 (-2147483648)) = .throw JExn.negativeArraySizeException
#guard newarrayI (i32 0) = .ok (mk ([] : List JInt))
#guard newarrayI (i32 3) = .ok (mk [0#32, 0#32, 0#32])
#guard newarrayJ (i32 2) = .ok (mk [0#64, 0#64])
#guard newarrayB (i32 2) = .ok (mk [0#8, 0#8])
#guard newarrayC (i32 2) = .ok (mk [0#16, 0#16])
#guard newarrayS (i32 2) = .ok (mk [0#16, 0#16])
#guard newarrayZ (i32 2) = .ok (mk [false, false])
#guard newarrayZ (i32 (-1)) = .throw JExn.negativeArraySizeException
#guard newarrayB (i32 (-1)) = .throw JExn.negativeArraySizeException

-- multianewarray: every count is tested before anything is made (`new int[0][-1]` throws on the
-- pinned JVM); each element is a new array of the next count; "if any count is zero, no subsequent
-- dimensions are allocated" (JVMS §6.5).
#guard (show JResult (JArray (JArrayRef JInt)) from multianewarrayI (i32 2) [i32 3]) = .ok (mk [some (mk [0#32, 0#32, 0#32]), some (mk [0#32, 0#32, 0#32])])
#guard (show JResult (JArray (JArrayRef JInt)) from multianewarrayI (i32 0) [i32 3]) = .ok (mk ([] : List (JArrayRef JInt)))
#guard (show JResult (JArray (JArrayRef JInt)) from multianewarrayI (i32 2) [i32 0]) = .ok (mk [some (mk ([] : List JInt)), some (mk ([] : List JInt))])
#guard (show JResult (JArray (JArrayRef JInt)) from multianewarrayI (i32 0) [i32 (-1)]) = .throw JExn.negativeArraySizeException
#guard (show JResult (JArray (JArrayRef JInt)) from multianewarrayI (i32 (-1)) [i32 0]) = .throw JExn.negativeArraySizeException
#guard (show JResult (JArray (JArrayRef JInt)) from multianewarrayI (i32 2) [i32 (-1)]) = .throw JExn.negativeArraySizeException
set_option synthInstance.maxSize 1024 in
#guard (show JResult (JArray (JArrayRef (JArrayRef JInt))) from multianewarrayI (i32 2) [i32 3, i32 (-1)]) = .throw JExn.negativeArraySizeException
set_option synthInstance.maxSize 1024 in
#guard (show JResult (JArray (JArrayRef (JArrayRef JInt))) from multianewarrayI (i32 0) [i32 1, i32 (-1)]) = .throw JExn.negativeArraySizeException
#guard (show JResult (JArray (JArrayRef Bool)) from multianewarrayZ (i32 1) [i32 2]) = .ok (mk [some (mk [false, false])])
#guard (show JResult (JArray (JArrayRef JLong)) from multianewarrayJ (i32 1) [i32 1]) = .ok (mk [some (mk [0#64])])
#guard (show JResult (JArray (JArrayRef JByte)) from multianewarrayB (i32 1) [i32 1]) = .ok (mk [some (mk [0#8])])
#guard (show JResult (JArray (JArrayRef JChar)) from multianewarrayC (i32 1) [i32 1]) = .ok (mk [some (mk [0#16])])
#guard (show JResult (JArray (JArrayRef JShort)) from multianewarrayS (i32 1) [i32 1]) = .ok (mk [some (mk [0#16])])
-- with one count it is `newarray`
#guard (show JResult (JArray JInt) from multianewarrayI (i32 3) []) = newarrayI (i32 3)
#guard (show JResult (JArray JInt) from multianewarrayI (i32 (-3)) []) = newarrayI (i32 (-3))
-- three dimensions: `new int[2][1][2]`
set_option synthInstance.maxSize 1024 in
#guard (show JResult (JArray (JArrayRef (JArrayRef JInt))) from multianewarrayI (i32 2) [i32 1, i32 2]) =
  .ok (mk [some (mk [some (mk [0#32, 0#32])]), some (mk [some (mk [0#32, 0#32])])])
-- nothing is built below a count of 0: `new int[0][Integer.MAX_VALUE]` is an empty array at no cost on the
-- JVM (pinned: `zeroOuter 0 2147483647 => 0`), and the compiled model answers at once too, where a model
-- that made the row first would need about 50 GB (review M3-T2, round 1; `allocDims_zero_count`)
#guard (show JResult (JArray (JArrayRef JInt)) from multianewarrayI (i32 0) [i32 2147483647]) = .ok (mk ([] : List (JArrayRef JInt)))
set_option synthInstance.maxSize 1024 in
#guard (show JResult (JArray (JArrayRef (JArrayRef JLong))) from multianewarrayJ (i32 3) [i32 0, i32 2147483647]) =
  .ok (mk [some (mk ([] : List (JArrayRef JLong))), some (mk ([] : List (JArrayRef JLong))), some (mk ([] : List (JArrayRef JLong)))])
set_option synthInstance.maxSize 1024 in
#guard (show JResult (JArray (JArrayRef (JArrayRef JLong))) from multianewarrayJ (i32 0) [i32 2147483647, i32 2147483647]) =
  .ok (mk ([] : List (JArrayRef (JArrayRef JLong))))
-- a count of 0 does not hide a negative count below it (`new int[0][2147483647][-1]`)
set_option synthInstance.maxSize 1024 in
#guard (show JResult (JArray (JArrayRef (JArrayRef JInt))) from multianewarrayI (i32 0) [i32 2147483647, i32 (-1)]) = .throw JExn.negativeArraySizeException

-- Arrays of arrays (JVMS §6.5 aaload, aastore): the element is a reference; a row can be replaced by
-- a row of another length (`m[0] = new int[1]`), and a null row is read as `null`.
#guard aaload (some (mk [some (mk [1#32]), none])) (i32 0) = .ok (some (mk [1#32]))
#guard aaload (some (mk [some (mk [1#32]), none])) (i32 1) = .ok none
#guard aaload (some (mk [some (mk [1#32]), none])) (i32 2) = .throw JExn.arrayIndexOutOfBoundsException
#guard aaload (none : JArrayRef (JArrayRef JInt)) (i32 0) = .throw JExn.nullPointerException
#guard aastore (some (mk [some (mk [1#32, 2#32]), some (mk [3#32])])) (i32 0) (some (mk [9#32])) =
  .ok (mk [some (mk [9#32]), some (mk [3#32])])
#guard aastore (some (mk [some (mk [1#32])])) (i32 0) none = .ok (mk [(none : JArrayRef JInt)])
#guard aastore (some (mk [some (mk [1#32])])) (i32 1) none = .throw JExn.arrayIndexOutOfBoundsException

-- Narrowing conversions (JVMS §6.5: i2b "truncated to a byte, then sign-extended"; i2s likewise;
-- i2c "truncated to char, then zero-extended").
#guard i2b (i32 127) = i32 127
#guard i2b (i32 128) = i32 (-128)
#guard i2b (i32 255) = i32 (-1)
#guard i2b (i32 256) = i32 0
#guard i2b (i32 (-129)) = i32 127
#guard i2b (i32 2147483647) = i32 (-1)
#guard i2b (i32 (-2147483648)) = i32 0
#guard i2s (i32 32767) = i32 32767
#guard i2s (i32 32768) = i32 (-32768)
#guard i2s (i32 65535) = i32 (-1)
#guard i2s (i32 65536) = i32 0
#guard i2s (i32 (-32769)) = i32 32767
#guard i2s (i32 2147483647) = i32 (-1)
#guard i2c (i32 65535) = i32 65535
#guard i2c (i32 65536) = i32 0
#guard i2c (i32 (-1)) = i32 65535
#guard i2c (i32 (-32768)) = i32 32768
#guard i2c (i32 (-2147483648)) = i32 0

-- The conversions at the boundary of a narrow type (`docs/ir-spec.md` 3.2.1): the value of the type is
-- preserved on entry, and `ireturn` narrows on the way out.
#guard ofByte 0x80#8 = i32 (-128)
#guard ofByte 0x7F#8 = i32 127
#guard ofShort 0x8000#16 = i32 (-32768)
#guard ofChar 0x8000#16 = i32 32768
#guard ofChar 0xFFFF#16 = i32 65535
#guard toByte (i32 (-129)) = 0x7F#8
#guard toByte (i32 255) = 0xFF#8
#guard toShort (i32 65537) = 1#16
#guard toShort (i32 32768) = 0x8000#16
#guard toChar (i32 (-1)) = 0xFFFF#16
#guard toChar (i32 65536) = 0#16

/-! ## 2. The index test

The test in every operation is `i.toNat < n`. For an array of at most `2^31 - 1` elements that is the
JVMS's range, with no separate test of the sign. -/

/-- A negative `int` read as unsigned is at least `2^31`. -/
theorem toNat_ge_of_toInt_neg (i : JInt) (h : i.toInt < 0) : 2147483648 ≤ i.toNat := by
  rw [BitVec.toInt_eq_toNat_cond] at h
  have := i.isLt
  split at h <;> omega

/-- The index test is exactly `0 ≤ i < n` on the signed reading, for every length the JVM allows
(D4's bound). This is the lemma that makes the single comparison enough. -/
theorem index_lt_iff (i : JInt) (n : Nat) (hn : n ≤ 2147483647) :
    i.toNat < n ↔ 0 ≤ i.toInt ∧ i.toInt < (n : Int) := by
  rw [BitVec.toInt_eq_toNat_cond]
  have := i.isLt
  split <;> omega

/-- The spike's lemma (`Java.laload_neg_redundant`, `lean/Spikes/D3.lean`), for any element type: a
negative index finds no element of a list shorter than `2^31`. -/
theorem getElem?_of_toInt_neg {α : Type u} (a : List α) (i : JInt) (hlen : a.length < 2 ^ 31)
    (h : i.toInt < 0) : a[i.toNat]? = none := by
  apply List.getElem?_eq_none
  have := toNat_ge_of_toInt_neg i h
  omega

/-- The length of an array object is below `2^31`, so a negative index is never below it. -/
theorem length_lt {α : Type u} (a : JArray α) : a.nElems < 2 ^ 31 := by
  have := a.property
  show a.val.length < 2 ^ 31
  omega

/-- The same, with the signed reading of the index: for an array object, `i.toNat < length` is
`0 ≤ i < length`. -/
theorem index_lt_iff_length {α : Type u} (i : JInt) (a : JArray α) :
    i.toNat < a.nElems ↔ 0 ≤ i.toInt ∧ i.toInt < (a.nElems : Int) :=
  index_lt_iff i a.nElems (by have := a.property; exact this)

/-! ## 3. Loads and stores: the plumbing

`JArray.loadElem` and `JArray.storeElem` are what every load and store calls (`AchatesExec/Java/Array.lean`). -/

section Plumbing

variable {α : Type}

theorem loadElem_none (i : JInt) : JArray.loadElem (none : JArrayRef α) i = .throw JExn.nullPointerException := rfl

theorem loadElem_ok (arr : JArray α) (i : JInt) (h : i.toNat < arr.nElems) :
    JArray.loadElem (some arr) i = .ok (arr.val[i.toNat]'h) := by
  simp [JArray.loadElem, h]

theorem loadElem_oob (arr : JArray α) (i : JInt) (h : ¬ i.toNat < arr.nElems) :
    JArray.loadElem (some arr) i = .throw JExn.arrayIndexOutOfBoundsException := by
  simp [JArray.loadElem, h]

theorem storeElem_none (i : JInt) (x : α) :
    JArray.storeElem (none : JArrayRef α) i x = .throw JExn.nullPointerException := rfl

theorem storeElem_ok (arr : JArray α) (i : JInt) (x : α) (h : i.toNat < arr.nElems) :
    JArray.storeElem (some arr) i x = .ok (arr.withElem i.toNat x) := by
  simp [JArray.storeElem, h]

theorem storeElem_oob (arr : JArray α) (i : JInt) (x : α) (h : ¬ i.toNat < arr.nElems) :
    JArray.storeElem (some arr) i x = .throw JExn.arrayIndexOutOfBoundsException := by
  simp [JArray.storeElem, h]

/-- JVMS §6.5 `iaload` and the others, in the signed words of the JVMS: an index that is not less than
zero and less than the length reads the element. -/
theorem loadElem_ok_signed (arr : JArray α) (i : JInt) (h0 : 0 ≤ i.toInt) (h1 : i.toInt < (arr.nElems : Int)) :
    ∃ x, JArray.loadElem (some arr) i = .ok x :=
  ⟨_, loadElem_ok arr i ((index_lt_iff_length i arr).2 ⟨h0, h1⟩)⟩

/-- "Otherwise, if index is not within the bounds of the array": a negative index, or one that is
not less than the length, throws `ArrayIndexOutOfBoundsException`. -/
theorem loadElem_oob_signed (arr : JArray α) (i : JInt) (h : i.toInt < 0 ∨ (arr.nElems : Int) ≤ i.toInt) :
    JArray.loadElem (some arr) i = .throw JExn.arrayIndexOutOfBoundsException :=
  loadElem_oob arr i (fun hlt => by have := (index_lt_iff_length i arr).1 hlt; omega)

theorem storeElem_oob_signed (arr : JArray α) (i : JInt) (x : α) (h : i.toInt < 0 ∨ (arr.nElems : Int) ≤ i.toInt) :
    JArray.storeElem (some arr) i x = .throw JExn.arrayIndexOutOfBoundsException :=
  storeElem_oob arr i x (fun hlt => by have := (index_lt_iff_length i arr).1 hlt; omega)

/-- `read` throws exactly the exception that `check.index` throws (`checkIndex`): a `null` reference
first, then the bounds. The same for a store. So a load after a passed check cannot throw, and a load
without one throws exactly when the check would (as `idiv_eq_check` says of the division). -/
theorem loadElem_throw_iff_check (a : JArrayRef α) (i : JInt) (e : JExn) :
    JArray.loadElem a i = .throw e ↔ checkIndex a i = .throw e := by
  cases a with
  | none => simp [JArray.loadElem, checkIndex_def]
  | some arr => by_cases h : i.toNat < arr.nElems <;> simp [JArray.loadElem, checkIndex_def, h]

theorem storeElem_throw_iff_check (a : JArrayRef α) (i : JInt) (x : α) (e : JExn) :
    JArray.storeElem a i x = .throw e ↔ checkIndex a i = .throw e := by
  cases a with
  | none => simp [JArray.storeElem, checkIndex_def]
  | some arr => by_cases h : i.toNat < arr.nElems <;> simp [JArray.storeElem, checkIndex_def, h]

/-- `check.index` passes exactly for a non-null array and an index in range. -/
theorem checkIndex_ok_iff (a : JArrayRef α) (i : JInt) :
    checkIndex a i = .ok () ↔ ∃ arr, a = some arr ∧ 0 ≤ i.toInt ∧ i.toInt < (arr.nElems : Int) := by
  cases a with
  | none => simp [checkIndex_def]
  | some arr =>
    by_cases h : i.toNat < arr.nElems
    · simp [checkIndex_def, h, (index_lt_iff_length i arr).1 h]
    · have h' : ¬ (0 ≤ i.toInt ∧ i.toInt < (arr.nElems : Int)) := fun hh => h ((index_lt_iff_length i arr).2 hh)
      simp [checkIndex_def, h, h']

/-- A load does not diverge, and a store does not: the outcome is a value or one of the two exceptions. -/
theorem loadElem_ne_div (a : JArrayRef α) (i : JInt) : JArray.loadElem a i ≠ .div := by
  cases a with
  | none => simp [JArray.loadElem]
  | some arr => by_cases h : i.toNat < arr.nElems <;> simp [JArray.loadElem, h]

/-- What a store changes: the length stays, the element at `i` is the new value, the others are
as they were. -/
theorem storeElem_spec (arr arr' : JArray α) (i : JInt) (x : α) (h : JArray.storeElem (some arr) i x = .ok arr') :
    arr'.nElems = arr.nElems ∧ i.toNat < arr.nElems ∧ arr'.val[i.toNat]? = some x ∧
      ∀ j, j ≠ i.toNat → arr'.val[j]? = arr.val[j]? := by
  by_cases hi : i.toNat < arr.nElems
  · rw [storeElem_ok arr i x hi] at h
    cases h
    refine ⟨?_, hi, ?_, ?_⟩
    · simp [JArray.withElem, JArray.nElems]
    · exact List.getElem?_set_self hi
    · intro j hj
      simp [JArray.withElem, List.getElem?_set_ne (Ne.symm hj)]
  · rw [storeElem_oob arr i x hi] at h
    cases h

theorem filled_nElems (n : Nat) (x : α) (h : n ≤ 2147483647) : (JArray.filled n x).nElems = n := by
  simp [JArray.filled, JArray.nElems, Nat.min_eq_left h]

theorem filled_getElem? (n : Nat) (x : α) (h : n ≤ 2147483647) (j : Nat) (hj : j < n) :
    (JArray.filled n x).val[j]? = some x := by
  simp [JArray.filled, Nat.min_eq_left h, hj]

end Plumbing

/-! ## 4. The loads and stores

Each operation is `JArray.loadElem` or `JArray.storeElem` with the widening or the narrowing of its element
type (`Java.f_def`). In range, a load gives the element widened as the instruction says and a store
writes the value narrowed as the instruction says; out of range or on `null`, each throws what
`check.index` throws (`loadElem_throw_iff_check`). -/

section Ops

/-- A bind that ends in `pure` is a `map`: the exceptions are those of the first step. -/
theorem map_throw_iff {β γ : Type} (x : JResult β) (f : β → γ) (e : JExn) :
    (x >>= fun y => pure (f y) : JResult γ) = .throw e ↔ x = .throw e := by
  cases x <;> simp [bind, pure]

theorem map_ok_iff {β γ : Type} (x : JResult β) (f : β → γ) (r : γ) :
    (x >>= fun y => pure (f y) : JResult γ) = .ok r ↔ ∃ y, x = .ok y ∧ r = f y := by
  cases x <;> simp [bind, pure, eq_comm]

-- In range: the element, widened.
theorem iaload_ok (arr : JArray JInt) (i : JInt) (h : i.toNat < arr.nElems) :
    iaload (some arr) i = .ok (arr.val[i.toNat]'h) := by rw [iaload_def, loadElem_ok arr i h]
theorem laload_ok (arr : JArray JLong) (i : JInt) (h : i.toNat < arr.nElems) :
    laload (some arr) i = .ok (arr.val[i.toNat]'h) := by rw [laload_def, loadElem_ok arr i h]
theorem baload_ok (arr : JArray JByte) (i : JInt) (h : i.toNat < arr.nElems) :
    baload (some arr) i = .ok ((arr.val[i.toNat]'h).signExtend 32) := by rw [baload_def, loadElem_ok arr i h]; rfl
theorem zaload_ok (arr : JArray Bool) (i : JInt) (h : i.toNat < arr.nElems) :
    zaload (some arr) i = .ok (if arr.val[i.toNat]'h then 1#32 else 0#32) := by rw [zaload_def, loadElem_ok arr i h]; rfl
theorem caload_ok (arr : JArray JChar) (i : JInt) (h : i.toNat < arr.nElems) :
    caload (some arr) i = .ok ((arr.val[i.toNat]'h).setWidth 32) := by rw [caload_def, loadElem_ok arr i h]; rfl
theorem saload_ok (arr : JArray JShort) (i : JInt) (h : i.toNat < arr.nElems) :
    saload (some arr) i = .ok ((arr.val[i.toNat]'h).signExtend 32) := by rw [saload_def, loadElem_ok arr i h]; rfl
theorem aaload_ok {α : Type} (arr : JArray (JArrayRef α)) (i : JInt) (h : i.toNat < arr.nElems) :
    aaload (some arr) i = .ok (arr.val[i.toNat]'h) := by rw [aaload_def, loadElem_ok arr i h]

-- Out of range or `null`: the exception of `check.index`, and nothing else.
theorem iaload_throw_iff (a : JArrayRef JInt) (i : JInt) (e : JExn) :
    iaload a i = .throw e ↔ checkIndex a i = .throw e := by rw [iaload_def]; exact loadElem_throw_iff_check a i e
theorem laload_throw_iff (a : JArrayRef JLong) (i : JInt) (e : JExn) :
    laload a i = .throw e ↔ checkIndex a i = .throw e := by rw [laload_def]; exact loadElem_throw_iff_check a i e
theorem baload_throw_iff (a : JArrayRef JByte) (i : JInt) (e : JExn) :
    baload a i = .throw e ↔ checkIndex a i = .throw e := by
  rw [baload_def]; exact (map_throw_iff _ (fun x => x.signExtend 32) e).trans (loadElem_throw_iff_check a i e)
theorem zaload_throw_iff (a : JArrayRef Bool) (i : JInt) (e : JExn) :
    zaload a i = .throw e ↔ checkIndex a i = .throw e := by
  rw [zaload_def]; exact (map_throw_iff _ (fun x => if x then 1#32 else 0#32) e).trans (loadElem_throw_iff_check a i e)
theorem caload_throw_iff (a : JArrayRef JChar) (i : JInt) (e : JExn) :
    caload a i = .throw e ↔ checkIndex a i = .throw e := by
  rw [caload_def]; exact (map_throw_iff _ (fun x => x.setWidth 32) e).trans (loadElem_throw_iff_check a i e)
theorem saload_throw_iff (a : JArrayRef JShort) (i : JInt) (e : JExn) :
    saload a i = .throw e ↔ checkIndex a i = .throw e := by
  rw [saload_def]; exact (map_throw_iff _ (fun x => x.signExtend 32) e).trans (loadElem_throw_iff_check a i e)
theorem aaload_throw_iff {α : Type} (a : JArrayRef (JArrayRef α)) (i : JInt) (e : JExn) :
    aaload a i = .throw e ↔ checkIndex a i = .throw e := by rw [aaload_def]; exact loadElem_throw_iff_check a i e

-- Stores: in range, the narrowed value is written.
theorem iastore_ok (arr : JArray JInt) (i v : JInt) (h : i.toNat < arr.nElems) :
    iastore (some arr) i v = .ok (arr.withElem i.toNat v) := by rw [iastore_def, storeElem_ok arr i v h]
theorem lastore_ok (arr : JArray JLong) (i : JInt) (v : JLong) (h : i.toNat < arr.nElems) :
    lastore (some arr) i v = .ok (arr.withElem i.toNat v) := by rw [lastore_def, storeElem_ok arr i v h]
theorem bastore_ok (arr : JArray JByte) (i v : JInt) (h : i.toNat < arr.nElems) :
    bastore (some arr) i v = .ok (arr.withElem i.toNat (v.setWidth 8)) := by rw [bastore_def, storeElem_ok arr i _ h]
theorem zastore_ok (arr : JArray Bool) (i v : JInt) (h : i.toNat < arr.nElems) :
    zastore (some arr) i v = .ok (arr.withElem i.toNat ((v &&& 1#32) == 1#32)) := by rw [zastore_def, storeElem_ok arr i _ h]
theorem castore_ok (arr : JArray JChar) (i v : JInt) (h : i.toNat < arr.nElems) :
    castore (some arr) i v = .ok (arr.withElem i.toNat (v.setWidth 16)) := by rw [castore_def, storeElem_ok arr i _ h]
theorem sastore_ok (arr : JArray JShort) (i v : JInt) (h : i.toNat < arr.nElems) :
    sastore (some arr) i v = .ok (arr.withElem i.toNat (v.setWidth 16)) := by rw [sastore_def, storeElem_ok arr i _ h]
theorem aastore_ok {α : Type} (arr : JArray (JArrayRef α)) (i : JInt) (v : JArrayRef α) (h : i.toNat < arr.nElems) :
    aastore (some arr) i v = .ok (arr.withElem i.toNat v) := by rw [aastore_def, storeElem_ok arr i v h]

-- Out of range or `null`: the exception of `check.index`.
theorem iastore_throw_iff (a : JArrayRef JInt) (i v : JInt) (e : JExn) :
    iastore a i v = .throw e ↔ checkIndex a i = .throw e := by rw [iastore_def]; exact storeElem_throw_iff_check a i v e
theorem lastore_throw_iff (a : JArrayRef JLong) (i : JInt) (v : JLong) (e : JExn) :
    lastore a i v = .throw e ↔ checkIndex a i = .throw e := by rw [lastore_def]; exact storeElem_throw_iff_check a i v e
theorem bastore_throw_iff (a : JArrayRef JByte) (i v : JInt) (e : JExn) :
    bastore a i v = .throw e ↔ checkIndex a i = .throw e := by rw [bastore_def]; exact storeElem_throw_iff_check a i _ e
theorem zastore_throw_iff (a : JArrayRef Bool) (i v : JInt) (e : JExn) :
    zastore a i v = .throw e ↔ checkIndex a i = .throw e := by rw [zastore_def]; exact storeElem_throw_iff_check a i _ e
theorem castore_throw_iff (a : JArrayRef JChar) (i v : JInt) (e : JExn) :
    castore a i v = .throw e ↔ checkIndex a i = .throw e := by rw [castore_def]; exact storeElem_throw_iff_check a i _ e
theorem sastore_throw_iff (a : JArrayRef JShort) (i v : JInt) (e : JExn) :
    sastore a i v = .throw e ↔ checkIndex a i = .throw e := by rw [sastore_def]; exact storeElem_throw_iff_check a i _ e
theorem aastore_throw_iff {α : Type} (a : JArrayRef (JArrayRef α)) (i : JInt) (v : JArrayRef α) (e : JExn) :
    aastore a i v = .throw e ↔ checkIndex a i = .throw e := by rw [aastore_def]; exact storeElem_throw_iff_check a i v e

/-- The reference is tested before the index, for every operation: a `null` array throws
`NullPointerException` whatever the index (JVMS §6.5 `iaload`, `iastore`, …). -/
theorem checkIndex_none {α : Type} (i : JInt) :
    checkIndex (none : JArrayRef α) i = .throw JExn.nullPointerException := by simp [checkIndex_def]

end Ops

/-! ### What a load gives, and what a store leaves

A value stored and loaded back at the same index comes back as the JVMS narrows it: whole for `int`
and `long`, the low 8 bits sign-extended for `byte`, the low 16 sign-extended for `short`, zero-extended for
`char`, the low bit for `boolean`. -/

theorem loadElem_storeElem {α : Type} (arr arr' : JArray α) (i : JInt) (x : α)
    (h : JArray.storeElem (some arr) i x = .ok arr') : JArray.loadElem (some arr') i = .ok x := by
  obtain ⟨hlen, hi, hget, -⟩ := storeElem_spec arr arr' i x h
  have hi' : i.toNat < arr'.nElems := by rw [hlen]; exact hi
  rw [loadElem_ok arr' i hi']
  have : arr'.val[i.toNat]'hi' = x := by
    have h2 := hget
    rw [List.getElem?_eq_getElem hi'] at h2
    exact Option.some.inj h2
  rw [this]

theorem iastore_iaload (arr arr' : JArray JInt) (i v : JInt) (h : iastore (some arr) i v = .ok arr') :
    iaload (some arr') i = .ok v := by
  rw [iastore_def] at h; rw [iaload_def, loadElem_storeElem arr arr' i v h]

theorem lastore_laload (arr arr' : JArray JLong) (i : JInt) (v : JLong) (h : lastore (some arr) i v = .ok arr') :
    laload (some arr') i = .ok v := by
  rw [lastore_def] at h; rw [laload_def, loadElem_storeElem arr arr' i v h]

/-- A byte stored and loaded back is `i2b` of the `int`: "truncated to a byte", then "sign-extended". -/
theorem bastore_baload (arr arr' : JArray JByte) (i v : JInt) (h : bastore (some arr) i v = .ok arr') :
    baload (some arr') i = .ok (i2b v) := by
  rw [bastore_def] at h; rw [baload_def, loadElem_storeElem arr arr' i _ h, i2b_def]; rfl

theorem sastore_saload (arr arr' : JArray JShort) (i v : JInt) (h : sastore (some arr) i v = .ok arr') :
    saload (some arr') i = .ok (i2s v) := by
  rw [sastore_def] at h; rw [saload_def, loadElem_storeElem arr arr' i _ h, i2s_def]; rfl

/-- A char stored and loaded back is `i2c` of the `int`: truncated to 16 bits, then zero-extended. -/
theorem castore_caload (arr arr' : JArray JChar) (i v : JInt) (h : castore (some arr) i v = .ok arr') :
    caload (some arr') i = .ok (i2c v) := by
  rw [castore_def] at h; rw [caload_def, loadElem_storeElem arr arr' i _ h, i2c_def]; rfl

/-- A boolean stored and loaded back is the low bit of the `int` (JVMS §6.5 `bastore`: "narrowed by
taking the bitwise AND of value and 1"), so 2 comes back as 0 and 3 as 1. -/
theorem zastore_zaload (arr arr' : JArray Bool) (i v : JInt) (h : zastore (some arr) i v = .ok arr') :
    zaload (some arr') i = .ok (v &&& 1#32) := by
  rw [zastore_def] at h; rw [zaload_def, loadElem_storeElem arr arr' i _ h]
  show JResult.ok _ = _
  congr 1
  bv_decide

theorem aastore_aaload {α : Type} (arr arr' : JArray (JArrayRef α)) (i : JInt) (v : JArrayRef α)
    (h : aastore (some arr) i v = .ok arr') : aaload (some arr') i = .ok v := by
  rw [aastore_def] at h; rw [aaload_def, loadElem_storeElem arr arr' i v h]

/-- A store changes the one element: the length stays, and every other index reads as before. -/
theorem iastore_frame (arr arr' : JArray JInt) (i v : JInt) (h : iastore (some arr) i v = .ok arr') :
    arr'.nElems = arr.nElems ∧ ∀ j, j ≠ i.toNat → arr'.val[j]? = arr.val[j]? := by
  rw [iastore_def] at h
  obtain ⟨hlen, -, -, hrest⟩ := storeElem_spec arr arr' i v h
  exact ⟨hlen, hrest⟩

theorem bastore_frame (arr arr' : JArray JByte) (i v : JInt) (h : bastore (some arr) i v = .ok arr') :
    arr'.nElems = arr.nElems ∧ ∀ j, j ≠ i.toNat → arr'.val[j]? = arr.val[j]? := by
  rw [bastore_def] at h
  obtain ⟨hlen, -, -, hrest⟩ := storeElem_spec arr arr' i _ h
  exact ⟨hlen, hrest⟩

/-! ### The ranges

What a load of each narrow element type can give, as the JVMS states it. -/

theorem baload_range (a : JArrayRef JByte) (i : JInt) (r : JInt) (h : baload a i = .ok r) :
    -128 ≤ r.toInt ∧ r.toInt ≤ 127 := by
  rw [baload_def] at h
  obtain ⟨y, -, rfl⟩ := (map_ok_iff _ (fun (x : JByte) => x.signExtend 32) r).1 h
  rw [BitVec.toInt_signExtend_of_le (by omega)]
  have h1 := BitVec.le_toInt y
  have h2 := @BitVec.toInt_lt 8 y
  simp only [Nat.reduceSub, Int.reducePow, Int.reduceNeg] at h1 h2; omega

theorem saload_range (a : JArrayRef JShort) (i : JInt) (r : JInt) (h : saload a i = .ok r) :
    -32768 ≤ r.toInt ∧ r.toInt ≤ 32767 := by
  rw [saload_def] at h
  obtain ⟨y, -, rfl⟩ := (map_ok_iff _ (fun (x : JShort) => x.signExtend 32) r).1 h
  rw [BitVec.toInt_signExtend_of_le (by omega)]
  have h1 := BitVec.le_toInt y
  have h2 := @BitVec.toInt_lt 16 y
  simp only [Nat.reduceSub, Int.reducePow, Int.reduceNeg] at h1 h2; omega

theorem caload_range (a : JArrayRef JChar) (i : JInt) (r : JInt) (h : caload a i = .ok r) :
    0 ≤ r.toInt ∧ r.toInt ≤ 65535 := by
  rw [caload_def] at h
  obtain ⟨y, -, rfl⟩ := (map_ok_iff _ (fun (x : JChar) => x.setWidth 32) r).1 h
  have h1 : (y.setWidth 32).toNat = y.toNat := by
    rw [BitVec.toNat_setWidth]; exact Nat.mod_eq_of_lt (by have := y.isLt; omega)
  have h2 := y.isLt
  rw [BitVec.toInt_eq_toNat_cond, h1]
  split <;> omega

theorem zaload_bit (a : JArrayRef Bool) (i : JInt) (r : JInt) (h : zaload a i = .ok r) :
    r = 0#32 ∨ r = 1#32 := by
  rw [zaload_def] at h
  obtain ⟨y, -, rfl⟩ := (map_ok_iff _ (fun x : Bool => if x then 1#32 else 0#32) r).1 h
  cases y <;> simp

/-! ## 5. `arraylength` -/

theorem arraylength_none {α : Type} : arraylength (none : JArrayRef α) = .throw JExn.nullPointerException := by
  simp [arraylength_def]

/-- The length as an `int`: non-negative, and the number of elements. -/
theorem arraylength_some {α : Type} (arr : JArray α) :
    ∃ n, arraylength (some arr) = .ok n ∧ n.toInt = (arr.nElems : Int) ∧ 0 ≤ n.toInt := by
  refine ⟨BitVec.ofNat 32 arr.nElems, by simp [arraylength_def], ?_⟩
  have h := length_lt arr
  have h2 : (BitVec.ofNat 32 arr.nElems).toNat = arr.nElems := by
    simp only [BitVec.toNat_ofNat]; exact Nat.mod_eq_of_lt (by omega)
  rw [BitVec.toInt_eq_toNat_cond, h2]
  split <;> omega

/-! ## 6. Allocation

`newarray<T>` and `multianewarray<T>` test the counts and build the zero-filled arrays. -/

/-- The bound on a count that is not negative: it is the length of an array object. -/
theorem toNat_le_of_not_slt (n : JInt) (h : n.slt 0#32 = false) : 0 ≤ n.toInt ∧ n.toNat ≤ 2147483647 := by
  rw [BitVec.slt_eq_decide] at h
  simp at h
  rw [BitVec.toInt_eq_toNat_cond] at h ⊢
  have := n.isLt
  split at h <;> split <;> omega

theorem slt_zero_iff (n : JInt) : n.slt 0#32 = true ↔ n.toInt < 0 := by
  rw [BitVec.slt_eq_decide]; simp

/-- The five facts about `newarray` that the JVMS states, for any element type whose operation has the
shape of the six `newarray<T>`: a negative count throws `NegativeArraySizeException`; otherwise the array
has that many elements, each the zero of the type, and nothing throws. -/
theorem newarray_spec {α : Type} (z : α) (f : JInt → JResult (JArray α))
    (hf : ∀ n, f n = if n.slt 0#32 then .throw JExn.negativeArraySizeException
                      else .ok (JArray.filled n.toNat z)) (n : JInt) :
    (n.toInt < 0 ∧ f n = .throw JExn.negativeArraySizeException) ∨
    (0 ≤ n.toInt ∧ ∃ arr, f n = .ok arr ∧ arr.nElems = n.toNat ∧ ∀ j, j < n.toNat → arr.val[j]? = some z) := by
  by_cases h : n.slt 0#32 = true
  · left
    exact ⟨(slt_zero_iff n).1 h, by rw [hf n]; simp [h]⟩
  · right
    have hf' : n.slt 0#32 = false := by simpa using h
    obtain ⟨h0, hb⟩ := toNat_le_of_not_slt n hf'
    refine ⟨h0, JArray.filled n.toNat z, by rw [hf n]; simp [h], filled_nElems _ _ hb, ?_⟩
    intro j hj
    exact filled_getElem? _ _ hb j hj

theorem newarrayI_spec (n : JInt) :
    (n.toInt < 0 ∧ newarrayI n = .throw JExn.negativeArraySizeException) ∨
    (0 ≤ n.toInt ∧ ∃ arr, newarrayI n = .ok arr ∧ arr.nElems = n.toNat ∧ ∀ j, j < n.toNat → arr.val[j]? = some 0#32) :=
  newarray_spec 0#32 newarrayI (fun n => newarrayI_def n) n

theorem newarrayJ_spec (n : JInt) :
    (n.toInt < 0 ∧ newarrayJ n = .throw JExn.negativeArraySizeException) ∨
    (0 ≤ n.toInt ∧ ∃ arr, newarrayJ n = .ok arr ∧ arr.nElems = n.toNat ∧ ∀ j, j < n.toNat → arr.val[j]? = some 0#64) :=
  newarray_spec 0#64 newarrayJ (fun n => newarrayJ_def n) n

theorem newarrayB_spec (n : JInt) :
    (n.toInt < 0 ∧ newarrayB n = .throw JExn.negativeArraySizeException) ∨
    (0 ≤ n.toInt ∧ ∃ arr, newarrayB n = .ok arr ∧ arr.nElems = n.toNat ∧ ∀ j, j < n.toNat → arr.val[j]? = some 0#8) :=
  newarray_spec 0#8 newarrayB (fun n => newarrayB_def n) n

theorem newarrayC_spec (n : JInt) :
    (n.toInt < 0 ∧ newarrayC n = .throw JExn.negativeArraySizeException) ∨
    (0 ≤ n.toInt ∧ ∃ arr, newarrayC n = .ok arr ∧ arr.nElems = n.toNat ∧ ∀ j, j < n.toNat → arr.val[j]? = some 0#16) :=
  newarray_spec 0#16 newarrayC (fun n => newarrayC_def n) n

theorem newarrayS_spec (n : JInt) :
    (n.toInt < 0 ∧ newarrayS n = .throw JExn.negativeArraySizeException) ∨
    (0 ≤ n.toInt ∧ ∃ arr, newarrayS n = .ok arr ∧ arr.nElems = n.toNat ∧ ∀ j, j < n.toNat → arr.val[j]? = some 0#16) :=
  newarray_spec 0#16 newarrayS (fun n => newarrayS_def n) n

/-- A `boolean[]` starts as `false`, which a `baload` reads as 0. -/
theorem newarrayZ_spec (n : JInt) :
    (n.toInt < 0 ∧ newarrayZ n = .throw JExn.negativeArraySizeException) ∨
    (0 ≤ n.toInt ∧ ∃ arr, newarrayZ n = .ok arr ∧ arr.nElems = n.toNat ∧ ∀ j, j < n.toNat → arr.val[j]? = some false) :=
  newarray_spec false newarrayZ (fun n => newarrayZ_def n) n

/-- `newarray` throws exactly what `check.newsize` throws. -/
theorem newarrayI_throw_iff (n : JInt) (e : JExn) : newarrayI n = .throw e ↔ checkNewsize n = .throw e := by
  by_cases h : n.slt 0#32 = true <;> simp [newarrayI_def, checkNewsize_def, h]

theorem checkNewsize_iff (n : JInt) : checkNewsize n = .ok () ↔ 0 ≤ n.toInt := by
  by_cases h : n.slt 0#32 = true
  · have := (slt_zero_iff n).1 h
    simp [checkNewsize_def, h]; omega
  · have hf : n.slt 0#32 = false := by simpa using h
    have := (toNat_le_of_not_slt n hf).1
    simp [checkNewsize_def, h]; omega

/-! ### `multianewarray`

The array that `JArray.allocDims` makes: `n` elements; when counts remain, each element is a new array
of the next count, and the last dimension holds the zero. The operation throws when *any* count is
negative, tested before anything is made. -/

theorem allocDims_nil {α : Type} (z : α) (n : JInt) : JArray.allocDims z n [] = JArray.filled n.toNat z := rfl

/-- `n` copies of a value are no copy at all when `n` is 0: the value does not matter. -/
theorem filled_zero {α : Type} (x y : α) : JArray.filled 0 x = JArray.filled 0 y := by
  simp [JArray.filled]

/-- **Nothing is built below a count of 0** (JVMS §6.5: "If any of the count values is zero, no subsequent
dimensions are allocated"): the array of a count of 0 is the empty array, and `allocDims` does not look at
the counts after it. This is the definition's first branch: the row is never made, which is what keeps
`new int[0][Integer.MAX_VALUE]` free (the model's compiled code evaluates an argument before the function
that receives it, so `filled 0 (some row)` would make the row first: review `M3-T2`, `Strict.lean`). -/
theorem allocDims_zero_count {α : Type} (z : α) (n m : JInt) (rest : List JInt) (h : n.toNat = 0) :
    JArray.allocDims z n (m :: rest) = JArray.filled 0 none := by
  simp [JArray.allocDims, h]

/-- The meaning of the second equation, with or without the branch: the outer array is `n` copies of the
next array (for `n = 0` there is none, so the two sides are the empty array). The definition tests `n`
first; this equation is the one the JVMS words say, and every statement below about a positive count
uses it. -/
theorem allocDims_cons {α : Type} (z : α) (n m : JInt) (rest : List JInt) :
    JArray.allocDims z n (m :: rest) = JArray.filled n.toNat (some (JArray.allocDims z m rest)) := by
  by_cases h : n.toNat = 0
  · rw [allocDims_zero_count z n m rest h, h]
    exact filled_zero _ _
  · simp [JArray.allocDims, h]

/-- The outer array has `n` elements, and each one is the array of the next count (JVMS §6.5
`multianewarray`: "the first count is the length of the outermost array … each component is an array of
the next count"). -/
theorem allocDims_spec {α : Type} (z : α) (n m : JInt) (rest : List JInt) (hn : 0 ≤ n.toInt) :
    (JArray.allocDims z n (m :: rest)).nElems = n.toNat ∧
    ∀ j, j < n.toNat → (JArray.allocDims z n (m :: rest)).val[j]? = some (some (JArray.allocDims z m rest)) := by
  have hb : n.toNat ≤ 2147483647 := by
    have := n.isLt
    rw [BitVec.toInt_eq_toNat_cond] at hn
    split at hn <;> omega
  rw [allocDims_cons]
  exact ⟨filled_nElems _ _ hb, fun j hj => filled_getElem? _ _ hb j hj⟩

/-- The five facts for `multianewarray<T>`, for any leaf with the shape of the six operations: the
operation throws `NegativeArraySizeException` exactly when some count is negative (the first or any other,
also after a count of 0: `new int[0][-1]`), and otherwise it is `build`. -/
theorem multianewarray_spec {α : Type} (z : α)
    (f : (n : JInt) → (rest : List JInt) → JResult (JArray (JArrayRefN α rest.length)))
    (hf : ∀ n rest, f n rest = if n.slt 0#32 || rest.any (fun m => m.slt 0#32)
                                then .throw JExn.negativeArraySizeException
                                else .ok (JArray.allocDims z n rest)) (n : JInt) (rest : List JInt) :
    ((n.toInt < 0 ∨ ∃ m ∈ rest, m.toInt < 0) ∧ f n rest = .throw JExn.negativeArraySizeException) ∨
    ((0 ≤ n.toInt ∧ ∀ m ∈ rest, 0 ≤ m.toInt) ∧ f n rest = .ok (JArray.allocDims z n rest)) := by
  by_cases h : (n.slt 0#32 || rest.any (fun m => m.slt 0#32)) = true
  · left
    refine ⟨?_, by rw [hf n rest]; simp [h]⟩
    simp only [Bool.or_eq_true, List.any_eq_true] at h
    rcases h with h | ⟨m, hm, h⟩
    · exact Or.inl ((slt_zero_iff n).1 h)
    · exact Or.inr ⟨m, hm, (slt_zero_iff m).1 h⟩
  · right
    refine ⟨?_, by rw [hf n rest]; simp [h]⟩
    simp only [Bool.or_eq_true, List.any_eq_true, not_or, not_exists, not_and] at h
    obtain ⟨h1, h2⟩ := h
    refine ⟨?_, fun m hm => ?_⟩
    · have hf' : n.slt 0#32 = false := by simpa using h1
      exact (toNat_le_of_not_slt n hf').1
    · have hf' : m.slt 0#32 = false := by simpa using h2 m hm
      exact (toNat_le_of_not_slt m hf').1

theorem multianewarrayI_spec (n : JInt) (rest : List JInt) :
    ((n.toInt < 0 ∨ ∃ m ∈ rest, m.toInt < 0) ∧ multianewarrayI n rest = .throw JExn.negativeArraySizeException) ∨
    ((0 ≤ n.toInt ∧ ∀ m ∈ rest, 0 ≤ m.toInt) ∧ multianewarrayI n rest = .ok (JArray.allocDims 0#32 n rest)) :=
  multianewarray_spec 0#32 multianewarrayI (fun n rest => multianewarrayI_def n rest) n rest

theorem multianewarrayJ_spec (n : JInt) (rest : List JInt) :
    ((n.toInt < 0 ∨ ∃ m ∈ rest, m.toInt < 0) ∧ multianewarrayJ n rest = .throw JExn.negativeArraySizeException) ∨
    ((0 ≤ n.toInt ∧ ∀ m ∈ rest, 0 ≤ m.toInt) ∧ multianewarrayJ n rest = .ok (JArray.allocDims 0#64 n rest)) :=
  multianewarray_spec 0#64 multianewarrayJ (fun n rest => multianewarrayJ_def n rest) n rest

theorem multianewarrayB_spec (n : JInt) (rest : List JInt) :
    ((n.toInt < 0 ∨ ∃ m ∈ rest, m.toInt < 0) ∧ multianewarrayB n rest = .throw JExn.negativeArraySizeException) ∨
    ((0 ≤ n.toInt ∧ ∀ m ∈ rest, 0 ≤ m.toInt) ∧ multianewarrayB n rest = .ok (JArray.allocDims 0#8 n rest)) :=
  multianewarray_spec 0#8 multianewarrayB (fun n rest => multianewarrayB_def n rest) n rest

theorem multianewarrayC_spec (n : JInt) (rest : List JInt) :
    ((n.toInt < 0 ∨ ∃ m ∈ rest, m.toInt < 0) ∧ multianewarrayC n rest = .throw JExn.negativeArraySizeException) ∨
    ((0 ≤ n.toInt ∧ ∀ m ∈ rest, 0 ≤ m.toInt) ∧ multianewarrayC n rest = .ok (JArray.allocDims 0#16 n rest)) :=
  multianewarray_spec 0#16 multianewarrayC (fun n rest => multianewarrayC_def n rest) n rest

theorem multianewarrayS_spec (n : JInt) (rest : List JInt) :
    ((n.toInt < 0 ∨ ∃ m ∈ rest, m.toInt < 0) ∧ multianewarrayS n rest = .throw JExn.negativeArraySizeException) ∨
    ((0 ≤ n.toInt ∧ ∀ m ∈ rest, 0 ≤ m.toInt) ∧ multianewarrayS n rest = .ok (JArray.allocDims 0#16 n rest)) :=
  multianewarray_spec 0#16 multianewarrayS (fun n rest => multianewarrayS_def n rest) n rest

theorem multianewarrayZ_spec (n : JInt) (rest : List JInt) :
    ((n.toInt < 0 ∨ ∃ m ∈ rest, m.toInt < 0) ∧ multianewarrayZ n rest = .throw JExn.negativeArraySizeException) ∨
    ((0 ≤ n.toInt ∧ ∀ m ∈ rest, 0 ≤ m.toInt) ∧ multianewarrayZ n rest = .ok (JArray.allocDims false n rest)) :=
  multianewarray_spec false multianewarrayZ (fun n rest => multianewarrayZ_def n rest) n rest

/-- A count of 0 first, with no negative count anywhere, gives the empty array: `new int[0][m]…` allocates
nothing below (JVMS §6.5), whatever `m` and the counts after it (`allocDims_zero_count`). -/
theorem multianewarray_zero_outer {α : Type} (z : α)
    (f : (n : JInt) → (rest : List JInt) → JResult (JArray (JArrayRefN α rest.length)))
    (hf : ∀ n rest, f n rest = if n.slt 0#32 || rest.any (fun m => m.slt 0#32)
                                then .throw JExn.negativeArraySizeException
                                else .ok (JArray.allocDims z n rest))
    (m : JInt) (rest : List JInt) (hm : 0 ≤ m.toInt) (hr : ∀ k ∈ rest, 0 ≤ k.toInt) :
    ∃ arr, f 0#32 (m :: rest) = .ok arr ∧ arr.nElems = 0 := by
  rcases multianewarray_spec z f hf 0#32 (m :: rest) with ⟨hneg, _⟩ | ⟨_, h⟩
  · exfalso
    rcases hneg with h | ⟨k, hk, h⟩
    · simp at h
    · rcases List.mem_cons.1 hk with rfl | hk
      · omega
      · have := hr k hk; omega
  · refine ⟨_, h, ?_⟩
    rw [allocDims_zero_count z 0#32 m rest (by simp)]
    exact filled_nElems 0 none (by omega)

theorem multianewarrayI_zero_outer (m : JInt) (rest : List JInt) (hm : 0 ≤ m.toInt) (hr : ∀ k ∈ rest, 0 ≤ k.toInt) :
    ∃ arr, multianewarrayI 0#32 (m :: rest) = .ok arr ∧ arr.nElems = 0 :=
  multianewarray_zero_outer 0#32 multianewarrayI (fun n rest => multianewarrayI_def n rest) m rest hm hr

theorem multianewarrayJ_zero_outer (m : JInt) (rest : List JInt) (hm : 0 ≤ m.toInt) (hr : ∀ k ∈ rest, 0 ≤ k.toInt) :
    ∃ arr, multianewarrayJ 0#32 (m :: rest) = .ok arr ∧ arr.nElems = 0 :=
  multianewarray_zero_outer 0#64 multianewarrayJ (fun n rest => multianewarrayJ_def n rest) m rest hm hr

theorem multianewarrayB_zero_outer (m : JInt) (rest : List JInt) (hm : 0 ≤ m.toInt) (hr : ∀ k ∈ rest, 0 ≤ k.toInt) :
    ∃ arr, multianewarrayB 0#32 (m :: rest) = .ok arr ∧ arr.nElems = 0 :=
  multianewarray_zero_outer 0#8 multianewarrayB (fun n rest => multianewarrayB_def n rest) m rest hm hr

theorem multianewarrayC_zero_outer (m : JInt) (rest : List JInt) (hm : 0 ≤ m.toInt) (hr : ∀ k ∈ rest, 0 ≤ k.toInt) :
    ∃ arr, multianewarrayC 0#32 (m :: rest) = .ok arr ∧ arr.nElems = 0 :=
  multianewarray_zero_outer 0#16 multianewarrayC (fun n rest => multianewarrayC_def n rest) m rest hm hr

theorem multianewarrayS_zero_outer (m : JInt) (rest : List JInt) (hm : 0 ≤ m.toInt) (hr : ∀ k ∈ rest, 0 ≤ k.toInt) :
    ∃ arr, multianewarrayS 0#32 (m :: rest) = .ok arr ∧ arr.nElems = 0 :=
  multianewarray_zero_outer 0#16 multianewarrayS (fun n rest => multianewarrayS_def n rest) m rest hm hr

theorem multianewarrayZ_zero_outer (m : JInt) (rest : List JInt) (hm : 0 ≤ m.toInt) (hr : ∀ k ∈ rest, 0 ≤ k.toInt) :
    ∃ arr, multianewarrayZ 0#32 (m :: rest) = .ok arr ∧ arr.nElems = 0 :=
  multianewarray_zero_outer false multianewarrayZ (fun n rest => multianewarrayZ_def n rest) m rest hm hr

/-- With one count it is `newarray`: the two operations agree (so the IR's `multianewarray` with one
count, which the lifter writes as `newarray`, means the same). -/
theorem multianewarrayI_nil (n : JInt) : multianewarrayI n [] = newarrayI n := by
  rw [multianewarrayI_def, newarrayI_def]
  simp [JArray.allocDims]

/-! ## 7. The narrowing conversions and the boundary of a narrow type

JVMS §6.5: `i2b` "truncated to a byte, then sign-extended to an int"; `i2s` likewise; `i2c` "truncated to
char, then zero-extended". -/

theorem i2b_range (a : JInt) : -128 ≤ (i2b a).toInt ∧ (i2b a).toInt ≤ 127 := by
  rw [i2b_def, BitVec.toInt_signExtend_of_le (by omega)]
  have h1 := BitVec.le_toInt (a.setWidth 8)
  have h2 := @BitVec.toInt_lt 8 (a.setWidth 8)
  simp only [Nat.reduceSub, Int.reducePow, Int.reduceNeg] at h1 h2; omega

theorem i2s_range (a : JInt) : -32768 ≤ (i2s a).toInt ∧ (i2s a).toInt ≤ 32767 := by
  rw [i2s_def, BitVec.toInt_signExtend_of_le (by omega)]
  have h1 := BitVec.le_toInt (a.setWidth 16)
  have h2 := @BitVec.toInt_lt 16 (a.setWidth 16)
  simp only [Nat.reduceSub, Int.reducePow, Int.reduceNeg] at h1 h2; omega

theorem i2c_range (a : JInt) : 0 ≤ (i2c a).toInt ∧ (i2c a).toInt ≤ 65535 := by
  have h1 : (i2c a).toNat = (a.setWidth 16).toNat := by
    rw [i2c_def, BitVec.toNat_setWidth]
    exact Nat.mod_eq_of_lt (by have := (a.setWidth 16).isLt; omega)
  have h2 := (a.setWidth 16).isLt
  rw [BitVec.toInt_eq_toNat_cond, h1]
  split <;> omega

/-- A value already in range is unchanged: `i2b` of a byte is the byte. -/
theorem i2b_of_range (a : JInt) (h : -128 ≤ a.toInt ∧ a.toInt ≤ 127) : i2b a = a := by
  have h1 : (-128#32).sle a = true := by rw [BitVec.sle_iff_toInt_le]; simpa using h.1
  have h2 : a.sle 127#32 = true := by rw [BitVec.sle_iff_toInt_le]; simpa using h.2
  simp only [i2b_def]
  bv_decide

theorem i2s_of_range (a : JInt) (h : -32768 ≤ a.toInt ∧ a.toInt ≤ 32767) : i2s a = a := by
  have h1 : (-32768#32).sle a = true := by rw [BitVec.sle_iff_toInt_le]; simpa using h.1
  have h2 : a.sle 32767#32 = true := by rw [BitVec.sle_iff_toInt_le]; simpa using h.2
  simp only [i2s_def]
  bv_decide

theorem i2c_of_range (a : JInt) (h : 0 ≤ a.toInt ∧ a.toInt ≤ 65535) : i2c a = a := by
  have h1 : (0#32).sle a = true := by rw [BitVec.sle_iff_toInt_le]; simpa using h.1
  have h2 : a.sle 65535#32 = true := by rw [BitVec.sle_iff_toInt_le]; simpa using h.2
  simp only [i2c_def]
  bv_decide

/-- Narrowing twice is narrowing once, and a narrower type inside a wider one is the narrower one. -/
theorem i2b_i2b (a : JInt) : i2b (i2b a) = i2b a := by simp only [i2b_def]; bv_decide
theorem i2s_i2s (a : JInt) : i2s (i2s a) = i2s a := by simp only [i2s_def]; bv_decide
theorem i2c_i2c (a : JInt) : i2c (i2c a) = i2c a := by simp only [i2c_def]; bv_decide
theorem i2b_i2s (a : JInt) : i2b (i2s a) = i2b a := by simp only [i2b_def, i2s_def]; bv_decide
theorem i2b_i2c (a : JInt) : i2b (i2c a) = i2b a := by simp only [i2b_def, i2c_def]; bv_decide
theorem i2s_i2c (a : JInt) : i2s (i2c a) = i2s a := by simp only [i2s_def, i2c_def]; bv_decide

/-- The widening that `byte` and `short` have in common with `int`: `i2l` of a narrowed value is that value. -/
theorem i2l_i2b (a : JInt) : (i2l (i2b a)).toInt = (i2b a).toInt := by
  rw [i2l_def]; exact BitVec.toInt_signExtend_of_le (by omega)

/-! ### The boundary

`toByte` is what `ireturn` does in a method that returns `byte`, and `ofByte` the entry of a `byte`
argument. The boundary conversions agree with the instructions: `ofByte (toByte a)` is `i2b a`, and a value
that enters and leaves is the same value. -/

theorem ofByte_toByte (a : JInt) : ofByte (toByte a) = i2b a := by simp only [ofByte_def, toByte_def, i2b_def]
theorem ofShort_toShort (a : JInt) : ofShort (toShort a) = i2s a := by simp only [ofShort_def, toShort_def, i2s_def]
theorem ofChar_toChar (a : JInt) : ofChar (toChar a) = i2c a := by simp only [ofChar_def, toChar_def, i2c_def]

theorem toByte_ofByte (b : JByte) : toByte (ofByte b) = b := by simp only [toByte_def, ofByte_def]; bv_decide
theorem toShort_ofShort (s : JShort) : toShort (ofShort s) = s := by simp only [toShort_def, ofShort_def]; bv_decide
theorem toChar_ofChar (c : JChar) : toChar (ofChar c) = c := by simp only [toChar_def, ofChar_def]; bv_decide

/-- A cast before the narrowing at `ireturn` changes nothing: `toByte (i2b a)` is `toByte a`. -/
theorem toByte_i2b (a : JInt) : toByte (i2b a) = toByte a := by simp only [toByte_def, i2b_def]; bv_decide
theorem toShort_i2s (a : JInt) : toShort (i2s a) = toShort a := by simp only [toShort_def, i2s_def]; bv_decide
theorem toChar_i2c (a : JInt) : toChar (i2c a) = toChar a := by simp only [toChar_def, i2c_def]; bv_decide

/-- A `byte` argument enters as a value in range, and a `char` as a value in `0 … 65535`. -/
theorem ofByte_range (b : JByte) : -128 ≤ (ofByte b).toInt ∧ (ofByte b).toInt ≤ 127 := by
  rw [ofByte_def, BitVec.toInt_signExtend_of_le (by omega)]
  have h1 := BitVec.le_toInt b
  have h2 := @BitVec.toInt_lt 8 b
  simp only [Nat.reduceSub, Int.reducePow, Int.reduceNeg] at h1 h2; omega

theorem ofChar_range (c : JChar) : 0 ≤ (ofChar c).toInt ∧ (ofChar c).toInt ≤ 65535 := by
  have h1 : (ofChar c).toNat = c.toNat := by
    rw [ofChar_def, BitVec.toNat_setWidth]; exact Nat.mod_eq_of_lt (by have := c.isLt; omega)
  have h2 := c.isLt
  rw [BitVec.toInt_eq_toNat_cond, h1]
  split <;> omega

/-! ## 8. The tests of a reference -/

theorem isnull_none {α : Type} : isnull (none : Option α) = true := by simp [isnull_def]
theorem isnull_some {α : Type} (x : α) : isnull (some x) = false := by simp [isnull_def]
theorem notnull_eq_not_isnull {α : Type} (a : Option α) : notnull a = !isnull a := by
  cases a <;> simp [notnull_def, isnull_def]

/-- `check.nonnull` passes exactly when the reference is not `null`. -/
theorem checkNonnull_iff {α : Type} (a : Option α) :
    checkNonnull a = .ok () ↔ notnull a = true := by
  cases a <;> simp [checkNonnull_def, notnull_def]

theorem checkNonnull_none {α : Type} : checkNonnull (none : Option α) = .throw JExn.nullPointerException := by
  simp [checkNonnull_def]

/-! ## Axioms

The definitions use Lean's core axioms only, apart from the theorems that call `bv_decide`
(`docs/decisions.md` D0, D1). -/

/-- info: 'Java.iaload' does not depend on any axioms -/
#guard_msgs in
#print axioms Java.iaload

/-- info: 'Java.zastore' depends on axioms: [propext, Quot.sound] -/
#guard_msgs in
#print axioms Java.zastore

/-- info: 'Java.multianewarrayI' depends on axioms: [propext] -/
#guard_msgs in
#print axioms Java.multianewarrayI

/-- info: 'AchatesProof.Array.index_lt_iff' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms index_lt_iff

end AchatesProof.Array
