import AchatesProof.Tv.Value
import AchatesProof.Tv.ArrayView
import AchatesProof.Tv.StoreFrame

/-! A borrowed reference retains a checked occurrence of its live root and
the inclusion of its actual heap reach in that root. Read-slot avoidance
alone does not select such an occurrence. -/
namespace Sem.Tv
open Ir

structure RootPath (doc : Doc) (h : Heap) (roots : List LiveRoot)
    (index : Nat) (root : LiveRoot) (raw : Val) : Prop where
  occurrence : roots[index]? = some root
  reached : ∀ n, reach h raw n → reach h root.value n

theorem mutable_at_array (doc : Doc) (h : Heap) (n : Nat) (elem : Ty) (a : Arr)
    (stored : h.get n = some (.arr elem a)) : MutableAt doc h n := by
  simp only [MutableAt,stored]

theorem mutable_at_object (doc : Doc) (h : Heap) (n : Nat) (cls : String)
    (fields : List (InstanceKey × Val)) (stored : h.get n = some (.obj cls fields))
    (owned : valueClass doc cls = false) : MutableAt doc h n := by
  simpa only [MutableAt,stored] using owned

theorem rootPath_root (doc : Doc) (h : Heap) (roots : List LiveRoot)
    (index : Nat) (root : LiveRoot) (occurrence : roots[index]? = some root) :
    RootPath doc h roots index root root.value := ⟨occurrence,fun _ h => h⟩

theorem RootPath.raw_eq {doc : Doc} {h : Heap} {roots : List LiveRoot}
    {index : Nat} {root : LiveRoot} {raw value : Val}
    (path : RootPath doc h roots index root raw) (same : raw = value) :
    RootPath doc h roots index root value := by
  rw [← same]
  exact path

theorem RootPath.field {doc : Doc} {h : Heap} {roots : List LiveRoot}
    {index : Nat} {root : LiveRoot} {raw : Val}
    (path : RootPath doc h roots index root raw) (cls : String) (n : Nat)
    (fields : List (InstanceKey × Val)) (key : InstanceKey) (value : Val)
    (view : ObjectFacts h raw cls n fields) (slot : lookup fields key = some value) :
    RootPath doc h roots index root value := by
  refine ⟨path.occurrence,?_⟩
  intro x reached
  apply path.reached x
  rw [view.raw]
  exact reach_field_sub h n cls fields key value view.stored slot x reached

theorem RootPath.element {α : Type} [Abs α] {doc : Doc} {h : Heap} {roots : List LiveRoot}
    {index : Nat} {root : LiveRoot} {raw : Val}
    (path : RootPath doc h roots index root raw) (model : JArrayRef α) (n : Nat)
    (elem : Ty) (a : Arr) (xs : JArray α) (i : Nat) (value : Val)
    (view : ArrayFacts doc h raw model n elem a xs) (slot : a.values[i]? = some value) :
    RootPath doc h roots index root value :=
  ⟨path.occurrence,fun x reached => path.reached x (by
    rw [view.raw]
    exact reach_array_value_sub h n elem a value view.stored (List.mem_of_getElem? slot) x reached)⟩

theorem RootPath.widen {doc : Doc} {h : Heap} {roots : List LiveRoot}
    {index : Nat} {root : LiveRoot} {raw : Val}
    (path : RootPath doc h roots index root raw) :
    RootPath doc h roots index root (widen raw) := by
  refine ⟨path.occurrence,?_⟩
  cases raw <;> exact path.reached

theorem RootPath.fieldRead {doc : Doc} {h : Heap} {roots : List LiveRoot}
    {index : Nat} {root : LiveRoot} {raw value : Val}
    (path : RootPath doc h roots index root raw) (read : fieldRead raw = some value) :
    RootPath doc h roots index root value :=
  path.widen.raw_eq (Option.some.inj ((fieldRead_widen raw).symm.trans read))

theorem RootPath.sameGraph {doc : Doc} {h h' : Heap} {roots : List LiveRoot}
    {index : Nat} {root : LiveRoot} {raw : Val}
    (path : RootPath doc h roots index root raw)
    (edges : ∀ a slot b, Edge h' a slot b ↔ Edge h a slot b) :
    RootPath doc h' roots index root raw :=
  ⟨path.occurrence,fun n reached => (val_reach_of_edges h h' edges root.value n).mpr
    (path.reached n ((val_reach_of_edges h h' edges raw n).mp reached))⟩

theorem RootPath.store_frame {doc : Doc} {h : Heap} {roots : List LiveRoot}
    {i j : Nat} {a b : LiveRoot} {raw kept : Val}
    (source : RootPath doc h roots i a raw) (other : RootPath doc h roots j b kept)
    (target : Nat) (replacement : Obj) (apart : RootsApart doc h a b)
    (identity : raw = .ref (some target)) (mutable : MutableAt doc h target) :
    HeapFrame h (h.set target replacement) (reach h kept) := by
  have frame := apart.store_frame doc h a b target replacement (Or.inl
    ⟨source.reached target (by rw [identity]; exact Reach.refl),mutable⟩)
  exact fun n reached => frame n (other.reached n reached)

end Sem.Tv
