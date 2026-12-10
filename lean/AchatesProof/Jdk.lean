import AchatesExec
import AchatesProof.SealedEquations

/-!
# The M5 JDK models: ranges and compiled edge checks

The range equivalences justify unsigned checks against D4's array bound. The
worked values follow IR 7.2 and the pinned JDK (notes/m5-t2b-jdk.md). `#guard`
runs compiled public models, so these checks also exercise their substitutions.
M5-T3 adds the shared JVM/Lean conformance protocol; this module does not change it.
-/

namespace AchatesProof.Jdk

/-- Unsigned range tests express signed mathematical ranges without overflowing addition. -/
theorem bulkRange_iff (pos len : JInt) (n : Nat) (hn : n ≤ 2147483647) :
    (pos.toNat ≤ n ∧ len.toNat ≤ n - pos.toNat) ↔
    (0 ≤ pos.toInt ∧ 0 ≤ len.toInt ∧ pos.toInt ≤ (n : Int) ∧
      len.toInt ≤ (n : Int) - pos.toInt) := by
  simp only [BitVec.toInt_eq_toNat_cond]
  have := pos.isLt
  have := len.isLt
  split <;> split <;> omega

/-- The copy length test rejects exactly the negative Java ints. -/
theorem copyLength_iff (n : JInt) : n.toNat ≤ 2147483647 ↔ 0 ≤ n.toInt := by
  rw [BitVec.toInt_eq_toNat_cond]
  have := n.isLt
  split <;> omega

/-- Copying preserves the destination length, not merely its maximum bound. -/
theorem arraycopy_length {α : Type} (src dst : JArray α) (sp dp n : JInt)
    (out : JArray α)
    (h : Jdk.System.arraycopy (some src) sp (some dst) dp n = .ok (some out)) :
    out.val.length = dst.val.length := by
  simp only [Jdk.System.arraycopy_def] at h
  split at h
  next hr =>
    cases h
    simp only [List.length_append, List.length_take, List.length_drop]
    omega
  next => cases h

/-- CopyOf returns exactly the requested length on every successful call. -/
theorem copyOf_length {α : Type} (src out : JArray α) (n : JInt) (zero : α)
    (h : JArray.jdkCopyOf (some src) n zero = .ok (some out)) :
    out.val.length = n.toNat := by
  simp only [JArray.jdkCopyOf] at h
  split at h
  next =>
    cases h
    simp only [List.length_append, List.length_take, List.length_replicate]
    omega
  next => cases h

private def arr {α : Type} (xs : List α) (h : xs.length ≤ 2147483647 := by decide) :
    JArrayRef α := some ⟨xs, h⟩

-- Signed selection, wrapping abs, both widths and equal operands.
#guard Jdk.Math.abs_i 0x80000000#32 = .ok 0x80000000#32
#guard Jdk.Math.abs_j 0x8000000000000000#64 = .ok 0x8000000000000000#64
#guard Jdk.Math.abs_i 0xffffffff#32 = .ok 1#32
#guard Jdk.Math.abs_j 0xffffffffffffffff#64 = .ok 1#64
#guard Jdk.Math.abs_i 0x7fffffff#32 = .ok 0x7fffffff#32
#guard Jdk.Math.abs_j 0x7fffffffffffffff#64 = .ok 0x7fffffffffffffff#64
#guard Jdk.Math.min_i 0x80000000#32 0x7fffffff#32 = .ok 0x80000000#32
#guard Jdk.Math.min_j 0x8000000000000000#64 0x7fffffffffffffff#64 = .ok 0x8000000000000000#64
#guard Jdk.Math.max_i 0x80000000#32 0x7fffffff#32 = .ok 0x7fffffff#32
#guard Jdk.Math.max_j 0x8000000000000000#64 0x7fffffffffffffff#64 = .ok 0x7fffffffffffffff#64
#guard ([0#32, 1#32, 0xffffffff#32, 0x80000000#32]).all fun x =>
  Jdk.Math.min_i x x == .ok x && Jdk.Math.max_i x x == .ok x
#guard ([0#64, 1#64, 0xffffffffffffffff#64, 0x8000000000000000#64]).all fun x =>
  Jdk.Math.min_j x x == .ok x && Jdk.Math.max_j x x == .ok x

-- Counts at zero, all ones, and every single bit (including the sign bit).
#guard Jdk.Integer.numberOfLeadingZeros 0#32 = .ok 32#32
#guard Jdk.Integer.numberOfTrailingZeros 0#32 = .ok 32#32
#guard Jdk.Integer.bitCount 0#32 = .ok 0#32
#guard Jdk.Long.numberOfLeadingZeros 0#64 = .ok 64#32
#guard Jdk.Long.numberOfTrailingZeros 0#64 = .ok 64#32
#guard Jdk.Long.bitCount 0#64 = .ok 0#32
#guard Jdk.Integer.numberOfLeadingZeros 0xffffffff#32 = .ok 0#32
#guard Jdk.Integer.numberOfTrailingZeros 0xffffffff#32 = .ok 0#32
#guard Jdk.Integer.bitCount 0xffffffff#32 = .ok 32#32
#guard Jdk.Long.numberOfLeadingZeros 0xffffffffffffffff#64 = .ok 0#32
#guard Jdk.Long.numberOfTrailingZeros 0xffffffffffffffff#64 = .ok 0#32
#guard Jdk.Long.bitCount 0xffffffffffffffff#64 = .ok 64#32
#guard (List.range 32).all fun k =>
  let x := 1#32 <<< k
  Jdk.Integer.numberOfLeadingZeros x == .ok (BitVec.ofNat 32 (31 - k)) &&
  Jdk.Integer.numberOfTrailingZeros x == .ok (BitVec.ofNat 32 k) &&
  Jdk.Integer.bitCount x == .ok 1#32
#guard (List.range 64).all fun k =>
  let x := 1#64 <<< k
  Jdk.Long.numberOfLeadingZeros x == .ok (BitVec.ofNat 32 (63 - k)) &&
  Jdk.Long.numberOfTrailingZeros x == .ok (BitVec.ofNat 32 k) &&
  Jdk.Long.bitCount x == .ok 1#32
#guard Jdk.Integer.bitCount 0xaaaaaaaa#32 = .ok 16#32
#guard Jdk.Long.bitCount 0xaaaaaaaaaaaaaaaa#64 = .ok 32#32
#guard Jdk.Integer.bitCount 0x7fffffff#32 = .ok 31#32
#guard Jdk.Long.bitCount 0x7fffffffffffffff#64 = .ok 63#32

-- Rotations: complete turns, negative distances, and words with bits at both ends.
#guard Jdk.Integer.rotateLeft 0x80000001#32 1#32 = .ok 3#32
#guard Jdk.Integer.rotateRight 0x80000001#32 1#32 = .ok 0xc0000000#32
#guard Jdk.Long.rotateLeft 0x8000000000000001#64 1#32 = .ok 3#64
#guard Jdk.Long.rotateRight 0x8000000000000001#64 1#32 = .ok 0xc000000000000000#64
#guard Jdk.Integer.rotateLeft 0x80000001#32 0xffffffff#32 = .ok 0xc0000000#32
#guard Jdk.Integer.rotateRight 0x80000001#32 0xffffffff#32 = .ok 3#32
#guard Jdk.Long.rotateLeft 0x8000000000000001#64 0xffffffff#32 = .ok 0xc000000000000000#64
#guard Jdk.Long.rotateRight 0x8000000000000001#64 0xffffffff#32 = .ok 3#64
#guard ([0#32, 32#32, 64#32, 0x80000000#32]).all fun n =>
  Jdk.Integer.rotateLeft 0x12345678#32 n == .ok 0x12345678#32 &&
  Jdk.Integer.rotateRight 0x12345678#32 n == .ok 0x12345678#32
#guard ([0#32, 64#32, 128#32, 0x80000000#32]).all fun n =>
  Jdk.Long.rotateLeft 0x123456789abcdef0#64 n == .ok 0x123456789abcdef0#64 &&
  Jdk.Long.rotateRight 0x123456789abcdef0#64 n == .ok 0x123456789abcdef0#64
#guard Jdk.Integer.rotateLeft 1#32 33#32 = .ok 2#32
#guard Jdk.Integer.rotateRight 1#32 31#32 = .ok 2#32
#guard Jdk.Long.rotateLeft 1#64 65#32 = .ok 2#64
#guard Jdk.Long.rotateRight 1#64 63#32 = .ok 2#64

-- Saved-source overlap in both directions, identity and separate arrays.
#guard Jdk.System.arraycopy (arr [1#32, 2#32, 3#32, 4#32]) 0#32
  (arr [1#32, 2#32, 3#32, 4#32]) 1#32 3#32 = .ok (arr [1#32, 1#32, 2#32, 3#32])
#guard Jdk.System.arraycopy (arr [1#32, 2#32, 3#32, 4#32]) 1#32
  (arr [1#32, 2#32, 3#32, 4#32]) 0#32 3#32 = .ok (arr [2#32, 3#32, 4#32, 4#32])
#guard Jdk.System.arraycopy (arr [1#32, 2#32]) 0#32
  (arr [1#32, 2#32]) 0#32 2#32 = .ok (arr [1#32, 2#32])
#guard Jdk.System.arraycopy (arr [7#32, 8#32]) 1#32
  (arr [1#32, 2#32, 3#32]) 1#32 1#32 = .ok (arr [1#32, 8#32, 3#32])
#guard Jdk.System.arraycopy (arr ([] : List JInt)) 0#32 (arr []) 0#32 0#32 = .ok (arr [])
#guard Jdk.System.arraycopy (arr [7#32]) 1#32 (arr [8#32]) 1#32 0#32 = .ok (arr [8#32])
#guard Jdk.System.arraycopy (none : JArrayRef JInt) 0xffffffff#32 (arr []) 0xffffffff#32
  0xffffffff#32 = .throw JExn.nullPointerException
#guard Jdk.System.arraycopy (arr ([] : List JInt)) 0xffffffff#32 none 0xffffffff#32
  0xffffffff#32 = .throw JExn.nullPointerException
#guard ([0xffffffff#32, 0x80000000#32, 0x7fffffff#32, 2#32]).all fun n =>
  Jdk.System.arraycopy (arr [1#32]) n (arr [2#32]) 0#32 0#32 ==
    .throw JExn.arrayIndexOutOfBoundsException &&
  Jdk.System.arraycopy (arr [1#32]) 0#32 (arr [2#32]) n 0#32 ==
    .throw JExn.arrayIndexOutOfBoundsException &&
  Jdk.System.arraycopy (arr [1#32]) 0#32 (arr [2#32]) 0#32 n ==
    .throw JExn.arrayIndexOutOfBoundsException
#guard Jdk.System.arraycopy (arr [1#32]) 1#32 (arr [2#32]) 0#32 1#32 =
  .throw JExn.arrayIndexOutOfBoundsException
#guard Jdk.System.arraycopy (arr [1#32]) 0#32 (arr [2#32]) 1#32 1#32 =
  .throw JExn.arrayIndexOutOfBoundsException
#guard Jdk.System.arraycopy (arr [1#32]) 0x7fffffff#32 (arr [2#32]) 0#32 1#32 =
  .throw JExn.arrayIndexOutOfBoundsException

-- Descriptor I: fill, grow, shrink, equal length, empty, negative and null.
#guard Jdk.Arrays.fill_i (arr [0#32, 1#32, 0#32]) 0x80000000#32 =
  .ok (arr [0x80000000#32, 0x80000000#32, 0x80000000#32])
#guard Jdk.Arrays.fill_i (arr []) 0x80000000#32 = .ok (arr [])
#guard Jdk.Arrays.fill_i none 0x80000000#32 = .throw JExn.nullPointerException
#guard Jdk.Arrays.copyOf_i (arr [0x80000000#32, 1#32]) 4#32 =
  .ok (arr [0x80000000#32, 1#32, 0#32, 0#32])
#guard Jdk.Arrays.copyOf_i (arr [0x80000000#32, 1#32]) 1#32 = .ok (arr [0x80000000#32])
#guard Jdk.Arrays.copyOf_i (arr [0x80000000#32, 1#32]) 2#32 = .ok (arr [0x80000000#32, 1#32])
#guard Jdk.Arrays.copyOf_i (arr [0x80000000#32, 1#32]) 0#32 = .ok (arr [])
#guard Jdk.Arrays.copyOf_i (arr []) 2#32 = .ok (arr [0#32, 0#32])
#guard Jdk.Arrays.copyOf_i (arr []) 0xffffffff#32 = .throw JExn.negativeArraySizeException
#guard Jdk.Arrays.copyOf_i (arr []) 0x80000000#32 = .throw JExn.negativeArraySizeException
#guard Jdk.Arrays.copyOf_i none 0xffffffff#32 = .throw JExn.nullPointerException
#guard Jdk.Arrays.copyOf_i none 0#32 = .throw JExn.nullPointerException
#guard Jdk.System.arraycopy (arr [0x80000000#32, 1#32]) 0#32 (arr [0#32, 0#32]) 0#32 2#32 =
  .ok (arr [0x80000000#32, 1#32])

-- Descriptor J: fill, grow, shrink, equal length, empty, negative and null.
#guard Jdk.Arrays.fill_j (arr [0#64, 1#64, 0#64]) 0x8000000000000000#64 =
  .ok (arr [0x8000000000000000#64, 0x8000000000000000#64, 0x8000000000000000#64])
#guard Jdk.Arrays.fill_j (arr []) 0x8000000000000000#64 = .ok (arr [])
#guard Jdk.Arrays.fill_j none 0x8000000000000000#64 = .throw JExn.nullPointerException
#guard Jdk.Arrays.copyOf_j (arr [0x8000000000000000#64, 1#64]) 4#32 =
  .ok (arr [0x8000000000000000#64, 1#64, 0#64, 0#64])
#guard Jdk.Arrays.copyOf_j (arr [0x8000000000000000#64, 1#64]) 1#32 = .ok (arr [0x8000000000000000#64])
#guard Jdk.Arrays.copyOf_j (arr [0x8000000000000000#64, 1#64]) 2#32 = .ok (arr [0x8000000000000000#64, 1#64])
#guard Jdk.Arrays.copyOf_j (arr [0x8000000000000000#64, 1#64]) 0#32 = .ok (arr [])
#guard Jdk.Arrays.copyOf_j (arr []) 2#32 = .ok (arr [0#64, 0#64])
#guard Jdk.Arrays.copyOf_j (arr []) 0xffffffff#32 = .throw JExn.negativeArraySizeException
#guard Jdk.Arrays.copyOf_j (arr []) 0x80000000#32 = .throw JExn.negativeArraySizeException
#guard Jdk.Arrays.copyOf_j none 0xffffffff#32 = .throw JExn.nullPointerException
#guard Jdk.Arrays.copyOf_j none 0#32 = .throw JExn.nullPointerException
#guard Jdk.System.arraycopy (arr [0x8000000000000000#64, 1#64]) 0#32 (arr [0#64, 0#64]) 0#32 2#32 =
  .ok (arr [0x8000000000000000#64, 1#64])

-- Descriptor B: fill, grow, shrink, equal length, empty, negative and null.
#guard Jdk.Arrays.fill_b (arr [0#8, 1#8, 0#8]) 0xff#8 =
  .ok (arr [0xff#8, 0xff#8, 0xff#8])
#guard Jdk.Arrays.fill_b (arr []) 0xff#8 = .ok (arr [])
#guard Jdk.Arrays.fill_b none 0xff#8 = .throw JExn.nullPointerException
#guard Jdk.Arrays.copyOf_b (arr [0xff#8, 1#8]) 4#32 =
  .ok (arr [0xff#8, 1#8, 0#8, 0#8])
#guard Jdk.Arrays.copyOf_b (arr [0xff#8, 1#8]) 1#32 = .ok (arr [0xff#8])
#guard Jdk.Arrays.copyOf_b (arr [0xff#8, 1#8]) 2#32 = .ok (arr [0xff#8, 1#8])
#guard Jdk.Arrays.copyOf_b (arr [0xff#8, 1#8]) 0#32 = .ok (arr [])
#guard Jdk.Arrays.copyOf_b (arr []) 2#32 = .ok (arr [0#8, 0#8])
#guard Jdk.Arrays.copyOf_b (arr []) 0xffffffff#32 = .throw JExn.negativeArraySizeException
#guard Jdk.Arrays.copyOf_b (arr []) 0x80000000#32 = .throw JExn.negativeArraySizeException
#guard Jdk.Arrays.copyOf_b none 0xffffffff#32 = .throw JExn.nullPointerException
#guard Jdk.Arrays.copyOf_b none 0#32 = .throw JExn.nullPointerException
#guard Jdk.System.arraycopy (arr [0xff#8, 1#8]) 0#32 (arr [0#8, 0#8]) 0#32 2#32 =
  .ok (arr [0xff#8, 1#8])

-- Descriptor S: fill, grow, shrink, equal length, empty, negative and null.
#guard Jdk.Arrays.fill_s (arr [0#16, 1#16, 0#16]) 0x8000#16 =
  .ok (arr [0x8000#16, 0x8000#16, 0x8000#16])
#guard Jdk.Arrays.fill_s (arr []) 0x8000#16 = .ok (arr [])
#guard Jdk.Arrays.fill_s none 0x8000#16 = .throw JExn.nullPointerException
#guard Jdk.Arrays.copyOf_s (arr [0x8000#16, 1#16]) 4#32 =
  .ok (arr [0x8000#16, 1#16, 0#16, 0#16])
#guard Jdk.Arrays.copyOf_s (arr [0x8000#16, 1#16]) 1#32 = .ok (arr [0x8000#16])
#guard Jdk.Arrays.copyOf_s (arr [0x8000#16, 1#16]) 2#32 = .ok (arr [0x8000#16, 1#16])
#guard Jdk.Arrays.copyOf_s (arr [0x8000#16, 1#16]) 0#32 = .ok (arr [])
#guard Jdk.Arrays.copyOf_s (arr []) 2#32 = .ok (arr [0#16, 0#16])
#guard Jdk.Arrays.copyOf_s (arr []) 0xffffffff#32 = .throw JExn.negativeArraySizeException
#guard Jdk.Arrays.copyOf_s (arr []) 0x80000000#32 = .throw JExn.negativeArraySizeException
#guard Jdk.Arrays.copyOf_s none 0xffffffff#32 = .throw JExn.nullPointerException
#guard Jdk.Arrays.copyOf_s none 0#32 = .throw JExn.nullPointerException
#guard Jdk.System.arraycopy (arr [0x8000#16, 1#16]) 0#32 (arr [0#16, 0#16]) 0#32 2#32 =
  .ok (arr [0x8000#16, 1#16])

-- Descriptor C: fill, grow, shrink, equal length, empty, negative and null.
#guard Jdk.Arrays.fill_c (arr [0#16, 1#16, 0#16]) 0xffff#16 =
  .ok (arr [0xffff#16, 0xffff#16, 0xffff#16])
#guard Jdk.Arrays.fill_c (arr []) 0xffff#16 = .ok (arr [])
#guard Jdk.Arrays.fill_c none 0xffff#16 = .throw JExn.nullPointerException
#guard Jdk.Arrays.copyOf_c (arr [0xffff#16, 1#16]) 4#32 =
  .ok (arr [0xffff#16, 1#16, 0#16, 0#16])
#guard Jdk.Arrays.copyOf_c (arr [0xffff#16, 1#16]) 1#32 = .ok (arr [0xffff#16])
#guard Jdk.Arrays.copyOf_c (arr [0xffff#16, 1#16]) 2#32 = .ok (arr [0xffff#16, 1#16])
#guard Jdk.Arrays.copyOf_c (arr [0xffff#16, 1#16]) 0#32 = .ok (arr [])
#guard Jdk.Arrays.copyOf_c (arr []) 2#32 = .ok (arr [0#16, 0#16])
#guard Jdk.Arrays.copyOf_c (arr []) 0xffffffff#32 = .throw JExn.negativeArraySizeException
#guard Jdk.Arrays.copyOf_c (arr []) 0x80000000#32 = .throw JExn.negativeArraySizeException
#guard Jdk.Arrays.copyOf_c none 0xffffffff#32 = .throw JExn.nullPointerException
#guard Jdk.Arrays.copyOf_c none 0#32 = .throw JExn.nullPointerException
#guard Jdk.System.arraycopy (arr [0xffff#16, 1#16]) 0#32 (arr [0#16, 0#16]) 0#32 2#32 =
  .ok (arr [0xffff#16, 1#16])

-- Descriptor Z: fill, grow, shrink, equal length, empty, negative and null.
#guard Jdk.Arrays.fill_z (arr [false, true, false]) true =
  .ok (arr [true, true, true])
#guard Jdk.Arrays.fill_z (arr []) true = .ok (arr [])
#guard Jdk.Arrays.fill_z none true = .throw JExn.nullPointerException
#guard Jdk.Arrays.copyOf_z (arr [true, true]) 4#32 =
  .ok (arr [true, true, false, false])
#guard Jdk.Arrays.copyOf_z (arr [true, true]) 1#32 = .ok (arr [true])
#guard Jdk.Arrays.copyOf_z (arr [true, true]) 2#32 = .ok (arr [true, true])
#guard Jdk.Arrays.copyOf_z (arr [true, true]) 0#32 = .ok (arr [])
#guard Jdk.Arrays.copyOf_z (arr []) 2#32 = .ok (arr [false, false])
#guard Jdk.Arrays.copyOf_z (arr []) 0xffffffff#32 = .throw JExn.negativeArraySizeException
#guard Jdk.Arrays.copyOf_z (arr []) 0x80000000#32 = .throw JExn.negativeArraySizeException
#guard Jdk.Arrays.copyOf_z none 0xffffffff#32 = .throw JExn.nullPointerException
#guard Jdk.Arrays.copyOf_z none 0#32 = .throw JExn.nullPointerException
#guard Jdk.System.arraycopy (arr [true, true]) 0#32 (arr [false, false]) 0#32 2#32 =
  .ok (arr [true, true])

end AchatesProof.Jdk
