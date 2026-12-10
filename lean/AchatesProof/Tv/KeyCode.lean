import Lean

/-! Exact numeric keys for string indices. The end marker distinguishes
the empty key from keys containing zero-valued characters. -/
namespace AchatesProof.Tv.KeyCode

private def digits : List Char → Nat
  | [] => 1
  | c :: rest => c.toNat + 4294967296 * digits rest

private theorem digit_lt (c : Char) : c.toNat < 4294967296 :=
  c.val.toNat_lt

private theorem digits_pos (chars : List Char) : 0 < digits chars := by
  induction chars with
  | nil => decide
  | cons c rest ih => simp only [digits]; omega

private theorem head_digit (c : Char) (rest : List Char) :
    digits (c :: rest) % 4294967296 = c.toNat := by
  simp [digits, Nat.mod_eq_of_lt (digit_lt c)]

private theorem tail_digits (c : Char) (rest : List Char) :
    digits (c :: rest) / 4294967296 = digits rest := by
  rw [digits, Nat.add_mul_div_left _ _ (by decide), Nat.div_eq_of_lt (digit_lt c), Nat.zero_add]

private theorem digits_injective {xs ys : List Char} (same : digits xs = digits ys) :
    xs = ys := by
  induction xs generalizing ys with
  | nil =>
    cases ys with
    | nil => rfl
    | cons c rest =>
      have tail := congrArg (· / 4294967296) same
      rw [tail_digits] at tail
      have positive := digits_pos rest
      change 0 = digits rest at tail
      omega
  | cons c rest ih =>
    cases ys with
    | nil =>
      have tail := congrArg (· / 4294967296) same
      rw [tail_digits] at tail
      have positive := digits_pos rest
      change digits rest = 0 at tail
      omega
    | cons d tail =>
      have head := congrArg (· % 4294967296) same
      have restEq := congrArg (· / 4294967296) same
      rw [head_digit, head_digit] at head
      rw [tail_digits, tail_digits] at restEq
      rw [Char.toNat_inj.mp head, ih restEq]

def encode (name : String) : Nat := digits name.toList

theorem encode_injective {a b : String} (same : encode a = encode b) : a = b :=
  String.toList_injective (digits_injective same)

theorem beq (a b : String) : (encode a == encode b) = (a == b) := by
  apply Bool.eq_iff_iff.mpr
  simp only [beq_iff_eq]
  exact ⟨encode_injective, congrArg encode⟩

end AchatesProof.Tv.KeyCode
