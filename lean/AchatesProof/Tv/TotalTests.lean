import AchatesProof.Tv.Total

namespace Sem.Tv.TotalTests
open Ir

-- The same signed/unsigned carrier alias supports nested char arrays.
example (doc : Doc) : AbsTotal doc (.arr (.arr .C)) (JArrayRef (JArrayRef JChar)) :=
  absTotal_array doc (.arr .C) (absTotal_array doc .C (absTotal_char doc) rfl) rfl

achates_class "total.Empty" Empty

def cls : Class := {name := "total.Empty", kind := "class"}
def doc : Doc := {classes := [cls]}

theorem empty_total : AbsTotal doc (.cls "total.Empty") (Option Empty) := by
  apply absTotal_object doc "total.Empty" (by rfl)
    (subclass_exact doc "total.Empty" (by decide))
    (fun _ _ => some (some Empty.mk))
  · intro h v
    change ((objectFields h "total.Empty" v).bind (fun _ => some Empty.mk)).map some = _
    cases objectFields h "total.Empty" v <;> rfl
  · intro _ _ _ _ _ _ _
    exact ⟨some Empty.mk,rfl⟩

-- The reviewer's P3 class: a typed argument can have an analysed subclass
-- for which the superclass's model structure supplies no abstraction.
def childDoc : Doc := {classes := [cls, {name := "total.Child", kind := "final", super := "total.Empty"}]}
def childHeap : Heap := {next := 1, objs := [(0,.obj "total.Child" [])]}

example : ¬AbsTotal childDoc (.cls "total.Empty") (Option Empty) := by
  intro total
  have typed : childHeap.typed childDoc := by
    refine ⟨by decide,?_⟩
    intro n obj member
    change (n,obj) ∈ [(0,Obj.obj "total.Child" [])] at member
    simp only [List.mem_singleton,Prod.mk.injEq] at member
    obtain ⟨rfl,rfl⟩ := member
    refine ⟨by decide,Or.inl ⟨[],rfl,rfl,?_⟩⟩
    intro _ _ member
    cases member
  have accepted : accepts childDoc childHeap (.cls "total.Empty") (.ref (some 0)) = true := by decide
  have below : nonnullReach childDoc childHeap (.ref (some 0)) := by
    intro n reached
    cases n with
    | zero =>
      change ∀ decls k f, fieldsOf childDoc "total.Child" = some decls →
        (k,f) ∈ decls → _
      intro decls k f selected member
      have same : decls = [] := Option.some.inj selected.symm
      subst decls
      cases member
    | succ n => trivial
  obtain ⟨model,row⟩ := total childHeap (.ref (some 0)) typed (by
    intro _ _ _ c _ found _
    have cases := (findClass_record childDoc _ c found).1
    simp [childDoc] at cases
    rcases cases with rfl | rfl <;> rfl) accepted (by decide) below
  change none = some model at row
  cases row

end Sem.Tv.TotalTests
