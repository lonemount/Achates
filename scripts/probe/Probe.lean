/-! The gate's probe (M3-T13c, scripts/gate-probe.sh): a fixed file for `lean` to elaborate. Fixed: any change to it needs a new quiet
reading (scripts/gate-costs.tsv, "probe quiet cpu"). The kind of work the review sets make `lean` do: definitions, `decide`, `omega`, `simp`. -/

def sumTo : Nat → Nat
  | 0 => 0
  | n + 1 => (n + 1) + sumTo n

theorem sumTo_ge (n : Nat) : n ≤ sumTo n := by
  induction n with
  | zero => omega
  | succ k ih => simp only [sumTo]; omega

example : sumTo 100 = 5050 := by decide
example (a b c : Int) (h : a < b) (h' : b < c) : a + 1 < c + 1 := by omega
example (x y : Nat) (h : x ≤ y) : x * 3 ≤ y * 3 := by omega

theorem rev_rev (xs : List Nat) : xs.reverse.reverse = xs := by simp

inductive Op | add | mul | neg
  deriving DecidableEq, Repr

def Op.run : Op → Int → Int → Int
  | .add, a, b => a + b
  | .mul, a, b => a * b
  | .neg, a, _ => -a

example (o : Op) : o.run 3 4 = o.run 3 4 := by cases o <;> decide
example (a b : Int) : Op.run .add a b = Op.run .add b a := by simp [Op.run]; omega
example (a b : Int) : Op.run .mul a b = Op.run .mul b a := by simp [Op.run]; exact Int.mul_comm a b

theorem bv_small (x : BitVec 8) : x + 0 = x := by bv_omega

def collatz (fuel n : Nat) : Nat :=
  match fuel with
  | 0 => n
  | f + 1 => if n ≤ 1 then n else if n % 2 = 0 then collatz f (n / 2) else collatz f (3 * n + 1)

example : collatz 120 27 = 1 := by decide +kernel

theorem arith_chain (a b c d : Int) (h1 : a ≤ b) (h2 : b ≤ c) (h3 : c ≤ d) : a + b + c ≤ 3 * d := by omega
theorem nat_cases (n : Nat) : n % 4 < 4 := by omega
theorem list_len (xs ys : List Nat) : (xs ++ ys).length = ys.length + xs.length := by simp [Nat.add_comm]
example : (List.range 200).foldl (· + ·) 0 = 19900 := by decide +kernel
example : ∀ x : Fin 64, x.val < 64 := by decide
