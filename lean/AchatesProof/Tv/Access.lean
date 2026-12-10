import AchatesProof.Tv.Heap

/-! Reachability, rather than mutable footprints, determines which objects an
executor can access. These facts allow a protected original heap region to
remain inaccessible as locals, arrays and objects change. -/
namespace Sem.Tv
open Ir

def Avoids (h : Heap) (scope : Nat → Prop) (v : Val) : Prop :=
  ∀ n, reach h v n → ¬ scope n

theorem Avoids.root {h : Heap} {scope : Nat → Prop} {n : Nat}
    (hv : Avoids h scope (.ref (some n))) : ¬ scope n := hv n .refl

theorem Avoids.descendant {h : Heap} {scope : Nat → Prop} {v : Val} {n : Nat}
    (hv : Avoids h scope v) (hn : reach h v n) : Avoids h scope (.ref (some n)) := by
  intro x hx
  cases v <;> try cases hn
  case ref r =>
    cases r with
    | none => cases hn
    | some root => exact hv x (reach_trans h root n x hn hx)

theorem Avoids.widen {h : Heap} {scope : Nat → Prop} {v : Val}
    (hv : Avoids h scope v) : Avoids h scope (widen v) := by
  cases v <;> first | exact hv | intro n hn; cases hn

theorem Avoids.narrow {h : Heap} {scope : Nat → Prop} {ty : Ty} {v out : Val}
    (hv : Avoids h scope v) (hn : narrow ty v = some out) : Avoids h scope out := by
  cases ty <;> cases v <;> simp only [Sem.narrow] at hn <;> cases hn
  all_goals first | exact hv | intro n hn; cases hn

theorem avoids_field (h : Heap) (scope : Nat → Prop) (n : Nat) (cls : String)
    (fs : List (InstanceKey × Val)) (key : InstanceKey) (v : Val)
    (ho : h.get n = some (.obj cls fs)) (hv : lookup fs key = some v)
    (ha : Avoids h scope (.ref (some n))) : Avoids h scope v :=
  fun x hx => ha x (reach_field_sub h n cls fs key v ho hv x hx)

theorem avoids_elem (h : Heap) (scope : Nat → Prop) (n : Nat) (ty : Ty)
    (xs : JArray (Option Nat)) (i : Nat) (v : Option Nat)
    (ho : h.get n = some (.arr ty (.refs xs))) (hv : xs.val[i]? = some v)
    (ha : Avoids h scope (.ref (some n))) : Avoids h scope (.ref v) :=
  fun x hx => ha x (reach_elem_sub h n ty xs i v ho hv x hx)

/-- Every new edge out of an originally safe identity must still lead to an
originally safe identity. Induction on the *new* reach path then covers any
number of visits to changed nodes, including cycles. -/
theorem avoids_update (h h' : Heap) (scope : Nat → Prop)
    (edges : ∀ a slot b, Avoids h scope (.ref (some a)) → Edge h' a slot b →
      Avoids h scope (.ref (some b))) (v : Val) (hv : Avoids h scope v) : Avoids h' scope v := by
  cases v <;> try { intro n hn; cases hn }
  case ref r =>
    cases r with
    | none => intro n hn; cases hn
    | some root =>
      intro n hn
      have safe : Avoids h scope (.ref (some n)) := by
        induction hn with
        | refl => exact hv
        | step prior slot edge ih => exact edges _ slot _ ih edge
      exact safe.root

theorem avoids_set (h : Heap) (scope : Nat → Prop) (target : Nat) (obj : Obj)
    (newEdges : ∀ slot b, Edge (h.set target obj) target slot b →
      Avoids h scope (.ref (some b))) (v : Val) (hv : Avoids h scope v) :
    Avoids (h.set target obj) scope v := by
  apply avoids_update h (h.set target obj) scope _ v hv
  intro a slot b ha he
  by_cases eq : a = target
  · subst a; exact newEdges slot b he
  · have frame : (h.set target obj).get a = h.get a :=
      heap_set_frame h target obj (fun x => x ≠ target) (fun _ hx => hx) a eq
    exact ha.descendant (.step .refl slot ((edge_of_get_eq h _ a b slot frame).mp he))

theorem avoids_frame (h h' : Heap) (scope : Nat → Prop) (v : Val)
    (hf : HeapFrame h h' (reach h v)) (hv : Avoids h scope v) : Avoids h' scope v :=
  fun n hn => hv n ((val_reach_of_frame h h' v hf n).mp hn)

/-- A fresh address may not be treated as outside an arbitrary protected
set. The set must consist of original stored identities, and the fresh
address must be absent there. -/
theorem avoids_unallocated (h : Heap) (scope : Nat → Prop) (fresh : Nat)
    (old : ∀ n, scope n → ∃ obj, h.get n = some obj) (hf : h.get fresh = none) :
    Avoids h scope (.ref (some fresh)) := by
  intro n hn
  have eq : n = fresh := by
    induction hn with
    | refl => rfl
    | step prior slot edge ih =>
      subst ih
      cases slot <;> simp only [Edge,hf] at edge
  subst n
  intro hs
  obtain ⟨obj,ho⟩ := old fresh hs
  rw [hf] at ho
  cases ho

end Sem.Tv
