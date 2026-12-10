import AchatesProof.Tv.Input
import AchatesProof.Tv.Object
import AchatesProof.Tv.Array

/-! Reference input inversion retains the actual heap identity and its
abstraction. A model array or object cannot be used as that identity: written
parameters must be read back at the identity present at entry. -/
namespace Sem.Tv
open Ir

theorem input_reference {α F : Type} [Abs α] [Fn F] (model : α → F) (doc : Doc)
    (m : Method) (e : Entry) (i : Nat) (p : Param) (r : JResult (Fn.Result F))
    (hp : (ordinaryParams m)[i]? = some p)
    (h : Fn.applyAt model doc m e i = some r) :
    ∃ v a, e.args[i]? = some v ∧ accepts doc e.heap p.ty v = true ∧
      abstract (α := α) doc e.heap p.nullable v (isCtor m && i == 0) = some a ∧
      Fn.applyAt (model a) doc m e (i+1) = some r := by
  cases hv : e.args[i]? with
  | none => simp [Fn.applyAt, hp, hv] at h
  | some v =>
    cases ht : accepts doc e.heap p.ty v with
    | false => simp [Fn.applyAt, hp, hv, ht] at h
    | true =>
      cases ha : abstract (α := α) doc e.heap p.nullable v (isCtor m && i == 0) with
      | none => simp [Fn.applyAt, hp, hv, ht, ha] at h
      | some a =>
        exact ⟨v,a,rfl,ht,ha,by simpa [Fn.applyAt, hp, hv, ht, ha] using h⟩

/-- Primitive words are read from `A`, rather than assumed from a model's
signature or the ownership checker's untrusted resolution. -/
theorem entry_nonnull (doc : Doc) (id : String) (ws : List Word) (e : Entry) (i : Nat)
    (hw : Word.nonnull i ∈ ws) (ha : A doc id ws e) :
    ∃ m v p, method doc id = some m ∧ e.args[i]? = some v ∧
      (ordinaryParams m)[i]? = some p ∧ (p.nullable = true ∨ v ≠ .ref none) ∧
      nonnullReach doc e.heap v := ha (.nonnull i) hw

theorem entry_unshared (doc : Doc) (id : String) (ws : List Word) (e : Entry) (i : Nat)
    (hw : Word.unshared i ∈ ws) (ha : A doc id ws e) :
    ∃ v, e.args[i]? = some v ∧ Tree doc e.heap v ∧
      ∀ n, fp doc e.heap v n → ¬ slotReach doc id e.heap e.statics n := ha (.unshared i) hw

theorem entry_disjoint (doc : Doc) (id : String) (ws : List Word) (e : Entry) (i j : Nat)
    (hw : Word.disjoint i j ∈ ws) (ha : A doc id ws e) :
    ∃ a b, e.args[i]? = some a ∧ e.args[j]? = some b ∧
      ∀ n, fp doc e.heap a n → ¬ fp doc e.heap b n := ha (.disjoint i j) hw

/-- When a reference parameter is written, its component refers to its
original entry identity even if its IR local was assigned another value. -/
theorem components_written_void (m : Method) (writes : List Nat) (e : Entry)
    (returned : Option Val) (post : List Component)
    (hc : isCtor m = false) (ht : m.ret.ty = .V)
    (hp : writes.mapM (fun i => do
      let p ← (ordinaryParams m)[i]?
      let v ← e.args[i]?
      some (p.ty,p.nullable,v)) = some post) :
    components m writes e returned = some post := by
  simp only [components, resultTy, hc, ht]
  change (writes.mapM (fun i => do
    let p : Param ← (ordinaryParams m)[i]?
    let v : Val ← e.args[i]?
    some (p.ty,p.nullable,v))).bind (fun p => some p) = some post
  rw [hp]
  rfl

end Sem.Tv
