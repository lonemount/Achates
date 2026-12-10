import Lean
open Lean
/-- a docstring -/
structure P where
  x : Nat
  y : Float := 1.5
  deriving Repr, BEq, Inhabited
inductive T | leaf | node (l r : T) deriving DecidableEq, Repr
mutual
inductive Ev | z | s (o : Od)
inductive Od | s (e : Ev)
end
inductive Rose | mk (kids : List Rose)
def fl : Float := 3.25
def bytes : ByteArray := ByteArray.mk #[1, 2, 3]
def fa : FloatArray := FloatArray.mk #[1.0]
def big : Nat := 2^200
def neg : Int := -5
def str := "αβγ\n"
def ch := 'x'
def u64 : UInt64 := 0xFFFFFFFFFFFFFFFF
def arr : Array Nat := #[1, 2, 3]
partial def loop (n : Nat) : Nat := loop (n + 1)
unsafe def castU (n : Nat) : Int := unsafeCast n
@[implemented_by castU] opaque castSafe (n : Nat) : Int
@[extern "lean_nat_add"] opaque extAdd (a b : Nat) : Nat
def wf (n : Nat) : Nat := if h : n = 0 then 0 else wf (n / 2)
termination_by n
decreasing_by omega
def structural : Nat → Nat | 0 => 1 | n + 1 => structural n + 1
theorem t1 : ∀ n, structural n = n + 1 := by intro n; induction n <;> simp_all [structural]
theorem t2 (x y : BitVec 32) : x + y = y + x := by bv_omega
theorem t3 (a b : Nat) (h : a < b) : a ≤ b := by omega
theorem t4 : (10 : Nat) < 20 := by decide
@[simp] theorem t5 : fl = fl := rfl
instance : ToString P := ⟨fun p => toString p.x⟩
class C (α : Type) where c : α
instance : C Nat := ⟨0⟩
macro "mymac" : term => `(42)
syntax "mysyn" term : term
notation "⟪" x "⟫" => (x, x)
def useMac := mymac
initialize counter : IO.Ref Nat ← IO.mkRef 0
def thunk : Thunk Nat := Thunk.mk fun _ => 5
def task : Task Nat := Task.spawn fun _ => 5
abbrev A := Nat
def quotUse : Quot (fun (a b : Nat) => True) := Quot.mk _ 0
noncomputable def nc : Nat := Classical.choice ⟨0⟩
set_option pp.all true in
def withOpt := 1
def lev.{u, v} (α : Sort u) (β : Sort v) : Sort (max (max 1 u) v) := PProd α β
def proj (p : Nat × Nat) := p.1
def letv := let x := 1; x + 1
def md := (1 : Nat)
elab "myelab" : term => return mkNatLit 1
register_option my.opt : Bool := { defValue := true }
