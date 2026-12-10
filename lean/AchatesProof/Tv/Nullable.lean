import AchatesProof.Tv.ReadBoundary
import AchatesProof.Tv.ReadView

/-! Nullable boundaries retain the raw JVM reference. A null model value is
licensed by the library instance's actual null row, never by a path hint. -/
namespace Sem.Tv
open Ir

theorem accepts_reference (doc : Doc) (heap : Heap) (ty : Ty) (value : Val)
    (reference : ty.isRef = true) (accepted : accepts doc heap ty value = true) :
    ∃ raw, value = .ref raw := by
  cases value with
  | ref raw => exact ⟨raw,rfl⟩
  | _ => cases ty <;> simp_all [Ty.isRef,accepts]

theorem nullable_null {α : Type} [Abs (Option α)] (doc : Doc) (heap : Heap)
    (ctor : Bool) (model : Option α)
    (nul : Abs.nul (α := Option α) = some none)
    (row : abstract doc heap true (.ref none) ctor = some model) : model = none := by
  have test : (Val.ref none == Val.ref none) = true := rfl
  simpa only [abstract,test,ite_true,nul,Option.some.injEq] using row.symm

theorem nullable_nonnull {α : Type} [Abs α] (doc : Doc) (heap : Heap)
    (identity : Nat) (ctor : Bool) (model : α)
    (row : abstract doc heap true (.ref (some identity)) ctor = some model) :
    abstract doc heap false (.ref (some identity)) ctor = some model := by
  have test : (Val.ref (some identity) == Val.ref none) = false := rfl
  simpa only [abstract,test,Bool.false_eq_true,ite_false] using row

/-- A field's descriptor supplies its raw reference; nullable decoding may
retain that spelling instead of substituting through a method continuation. -/
theorem nullable_null_at {α : Type} [Abs (Option α)] (doc : Doc) (heap : Heap)
    (raw : Val) (ctor : Bool) (model : Option α)
    (identity : raw = .ref none) (nul : Abs.nul (α := Option α) = some none)
    (row : abstract doc heap true raw ctor = some model) : model = none := by
  rw [identity] at row
  exact nullable_null doc heap ctor model nul row

theorem nullable_nonnull_at {α : Type} [Abs α] (doc : Doc) (heap : Heap)
    (raw : Val) (identity : Nat) (ctor : Bool) (model : α)
    (address : raw = .ref (some identity))
    (row : abstract doc heap true raw ctor = some model) :
    abstract doc heap false raw ctor = some model := by
  rw [address] at row ⊢
  exact nullable_nonnull doc heap identity ctor model row

theorem field_read_reference (raw : Val) (reference : Option Nat)
    (identity : raw = .ref reference) : fieldRead raw = some raw := by
  rw [identity]
  exact field_read_ref reference

/-- A nullable array reader keeps the nullness of its actual semantic raw
reference. Array contents and the heap do not determine that nullness. -/
theorem nullable_array_isnull {α : Type} [Abs α] (doc : Doc) (heap : Heap)
    (raw : Val) (ctor : Bool) (model : JArrayRef α)
    (row : abstract doc heap true raw ctor = some model) :
    Java.isnull model = (raw == .ref none) := by
  by_cases null : raw = .ref none
  · subst raw
    have same := nullable_null doc heap ctor model rfl row
    rw [same,Java.isnull_def]
    rfl
  · have hn : (raw == .ref none) = false := by
      cases raw <;> try rfl
      rename_i r
      cases r
      · exact False.elim (null rfl)
      · rfl
    have strict : abstract doc heap false raw ctor = some model := by
      simpa only [abstract,hn,Bool.false_eq_true,ite_false] using row
    obtain ⟨n,elem,a,xs,_,_,_,_,_,same⟩ := abstract_array_inv doc heap raw model ctor strict
    rw [same,Java.isnull_def,hn]
    rfl

theorem model_nullable_writeback {A : Type} (before after : Option A)
    (same : Java.isnull before = Java.isnull after) :
    (if Java.isnull before then JResult.ok before else .ok after) = JResult.ok after := by
  cases before <;> cases after <;> simp_all [Java.isnull_def]

theorem model_nullable_argument {A : Type} (before after : Option A)
    (same : Java.isnull before = Java.isnull after) :
    (if Java.isnull before then JResult.ok none else .ok after) = JResult.ok after := by
  cases before <;> cases after <;> simp_all [Java.isnull_def]

/-- A checked nullness relation is independent of the two payload carriers. -/
theorem isnull_eq_of_nonnull_check {A B : Type} (raw : Option A) (model : Option B)
    (same : Java.checkNonnull raw = Java.checkNonnull model) :
    Java.isnull raw = Java.isnull model := by
  cases raw <;> cases model <;> simp_all [Java.checkNonnull_def,Java.isnull_def]

theorem notnull_eq_of_nonnull_check {A B : Type} (raw : Option A) (model : Option B)
    (same : Java.checkNonnull raw = Java.checkNonnull model) :
    Java.notnull raw = Java.notnull model := by
  cases raw <;> cases model <;> simp_all [Java.checkNonnull_def,Java.notnull_def]
/-- A successful nullable array row still establishes that the semantic
value is a reference, even when neither its address nor nullness is known. -/
theorem nullable_array_reference {α : Type} [Abs α] (doc : Doc) (heap : Heap)
    (raw : Val) (ctor : Bool) (model : JArrayRef α)
    (row : abstract doc heap true raw ctor = some model) :
    ∃ reference, raw = .ref reference := by
  by_cases null : raw = .ref none
  · exact ⟨none,null⟩
  · have hn : (raw == .ref none) = false := by
      cases raw <;> try rfl
      rename_i reference
      cases reference
      · exact False.elim (null rfl)
      · rfl
    have strict : abstract doc heap false raw ctor = some model := by
      simpa only [abstract,hn,Bool.false_eq_true,ite_false] using row
    obtain ⟨n,_,_,_,identity,_⟩ := abstract_array_inv doc heap raw model ctor strict
    exact ⟨some n,identity⟩

theorem raw_reference_isnull (raw : Val) (reference : Option Nat)
    (identity : raw = .ref reference) : (raw == .ref none) = Java.isnull reference := by
  rw [identity]
  cases reference <;> rw [Java.isnull_def] <;> rfl

theorem checkNonnull_of_isnull {A B : Type} (raw : Option A) (model : Option B)
    (same : Java.isnull raw = Java.isnull model) : Java.checkNonnull raw = Java.checkNonnull model := by
  cases raw <;> cases model <;> simp_all [Java.isnull_def,Java.checkNonnull_def]

/-- A successful nonnull check licenses the strict reader of this same raw
array. No address or array contents are selected through the model value. -/
theorem nullable_array_checked {α : Type} [Abs α] (doc : Doc) (heap : Heap)
    (raw : Val) (ctor : Bool) (model : JArrayRef α)
    (row : abstract doc heap true raw ctor = some model)
    (checked : Java.checkNonnull model = .ok ()) :
    abstract doc heap false raw ctor = some model := by
  by_cases null : raw = .ref none
  · subst raw
    have same := nullable_null doc heap ctor model rfl row
    simp [same,Java.checkNonnull_def] at checked
  · have hn : (raw == .ref none) = false := by
      cases raw <;> try rfl
      rename_i reference
      cases reference
      · exact False.elim (null rfl)
      · rfl
    simpa only [abstract,hn,Bool.false_eq_true,ite_false] using row

end Sem.Tv
