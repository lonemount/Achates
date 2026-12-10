import AchatesProof.Tv.ArrayParent

/-! Two field children of one object of a tree are separate subtrees: a write
at one child leaves everything the other reaches. Path uniqueness in the
tree, not a tag or address comparison, separates them. -/
namespace Sem.Tv
open Ir

theorem RootPath.reaches_object {doc : Doc} {h : Heap} {roots : List LiveRoot}
    {index : Nat} {root : LiveRoot} {raw : Val} {cls : String} {n : Nat}
    {fields : List (InstanceKey × Val)} (path : RootPath doc h roots index root raw)
    (view : ObjectFacts h raw cls n fields) : reach h root.value n :=
  path.reached n (by rw [view.raw]; exact Reach.refl)

theorem sibling_field_frame (doc : Doc) (h : Heap) (root : Val) (parent : Nat) (cls : String)
    (fields : List (InstanceKey × Val)) (x y : Nat) (s t : InstanceKey) (obj : Obj)
    (typed : h.typed doc) (layout : valueLayout doc = true) (tree : Tree doc h root)
    (toParent : reach h root parent) (stored : h.get parent = some (.obj cls fields))
    (slotX : lookup fields s = some (.ref (some x))) (slotY : lookup fields t = some (.ref (some y)))
    (different : s ≠ t) (mutable : MutableAt doc h y) :
    HeapFrame h (h.set y obj) (reach h (.ref (some x))) := by
  apply heap_set_reach_frame h y obj (.ref (some x))
  intro reached
  have edgeX : Edge h parent (.field s) x := by simp only [Edge,stored,slotX]
  have edgeY : Edge h parent (.field t) y := by simp only [Edge,stored,slotY]
  have ne : Slot.field t ≠ Slot.field s := fun same => different (Slot.field.inj same).symm
  exact Tree.branches_separate doc h root parent y x y (.field t) (.field s) typed layout tree toParent
    edgeY edgeX ne Reach.refl mutable reached

/-- A write below one field child of an object of a tree leaves everything
below another field child of that object: the branches are separate subtrees. -/
theorem branch_field_frame (doc : Doc) (h : Heap) (root : Val) (parent : Nat) (cls : String)
    (fields : List (InstanceKey × Val)) (x y z target : Nat) (s t : InstanceKey) (obj : Obj)
    (typed : h.typed doc) (layout : valueLayout doc = true) (tree : Tree doc h root)
    (toParent : reach h root parent) (stored : h.get parent = some (.obj cls fields))
    (slotX : lookup fields s = some (.ref (some x))) (slotY : lookup fields t = some (.ref (some y)))
    (different : s ≠ t) (toTarget : Reach h y target) (toFramed : Reach h x z)
    (mutable : MutableAt doc h target) :
    HeapFrame h (h.set target obj) (reach h (.ref (some z))) := by
  apply heap_set_reach_frame h target obj (.ref (some z))
  intro reached
  have edgeX : Edge h parent (.field s) x := by simp only [Edge,stored,slotX]
  have edgeY : Edge h parent (.field t) y := by simp only [Edge,stored,slotY]
  have ne : Slot.field t ≠ Slot.field s := fun same => different (Slot.field.inj same).symm
  exact Tree.branches_separate doc h root parent y x target (.field t) (.field s) typed layout tree toParent
    edgeY edgeX ne toTarget mutable (reach_trans h x z target toFramed reached)

theorem RootPath.reaches_array {α : Type} [Abs α] {doc : Doc} {h : Heap} {roots : List LiveRoot}
    {index : Nat} {root : LiveRoot} {raw : Val} {model : JArrayRef α} {n : Nat} {elem : Ty}
    {a : Arr} {xs : JArray α} (path : RootPath doc h roots index root raw)
    (view : ArrayFacts doc h raw model n elem a xs) : reach h root.value n :=
  path.reached n (by rw [view.raw]; exact Reach.refl)

/-- A reference element slot of a stored array is an edge. -/
theorem elem_edge_of_values (h : Heap) (parent : Nat) (elem : Ty) (a : Arr) (k z : Nat)
    (stored : h.get parent = some (.arr elem a)) (slot : a.values[k]? = some (.ref (some z))) :
    Edge h parent (.elem k) z := by
  cases a with
  | refs xs =>
    simp only [Arr.values,List.getElem?_map,Option.map_eq_some_iff] at slot
    obtain ⟨v,hv,same⟩ := slot
    cases same
    simp only [Edge,stored,hv]
  | _ =>
    simp only [Arr.values,List.getElem?_map,Option.map_eq_some_iff] at slot
    obtain ⟨_,_,same⟩ := slot
    cases same

/-- Two element children of one array of a tree are separate subtrees. -/
theorem sibling_elem_frame (doc : Doc) (h : Heap) (root : Val) (parent : Nat) (elem : Ty) (a : Arr)
    (x y i j : Nat) (obj : Obj)
    (typed : h.typed doc) (layout : valueLayout doc = true) (tree : Tree doc h root)
    (toParent : reach h root parent) (stored : h.get parent = some (.arr elem a))
    (slotX : a.values[i]? = some (.ref (some x))) (slotY : a.values[j]? = some (.ref (some y)))
    (different : i ≠ j) (mutable : MutableAt doc h y) :
    HeapFrame h (h.set y obj) (reach h (.ref (some x))) := by
  apply heap_set_reach_frame h y obj (.ref (some x))
  intro reached
  have edgeX := elem_edge_of_values h parent elem a i x stored slotX
  have edgeY := elem_edge_of_values h parent elem a j y stored slotY
  have ne : Slot.elem j ≠ Slot.elem i := fun same => different (Slot.elem.inj same).symm
  exact Tree.branches_separate doc h root parent y x y (.elem j) (.elem i) typed layout tree toParent
    edgeY edgeX ne Reach.refl mutable reached

/-- A write at an array of a root's tree leaves what its element child
reaches: the child never reaches its parent back (`Tree.descendant_ne`). -/
theorem child_elem_frame (doc : Doc) (h : Heap) (root : Val) (parent : Nat) (elem : Ty) (a : Arr)
    (x i : Nat) (obj : Obj)
    (typed : h.typed doc) (layout : valueLayout doc = true) (tree : Tree doc h root)
    (toParent : reach h root parent) (stored : h.get parent = some (.arr elem a))
    (slotX : a.values[i]? = some (.ref (some x))) (mutable : MutableAt doc h parent) :
    HeapFrame h (h.set parent obj) (reach h (.ref (some x))) := by
  apply heap_set_reach_frame h parent obj (.ref (some x))
  intro reached
  have edgeX := elem_edge_of_values h parent elem a i x stored slotX
  exact Tree.descendant_ne doc h root parent x parent (.elem i) typed layout tree toParent edgeX
    reached mutable rfl

/-- A write at an object of a root's tree leaves what its field child
reaches: the child never reaches its parent back (`Tree.descendant_ne`). -/
theorem child_field_frame (doc : Doc) (h : Heap) (root : Val) (parent : Nat) (cls : String)
    (fields : List (InstanceKey × Val)) (x : Nat) (key : InstanceKey) (obj : Obj)
    (typed : h.typed doc) (layout : valueLayout doc = true) (tree : Tree doc h root)
    (toParent : reach h root parent) (stored : h.get parent = some (.obj cls fields))
    (slotX : lookup fields key = some (.ref (some x))) (mutable : MutableAt doc h parent) :
    HeapFrame h (h.set parent obj) (reach h (.ref (some x))) := by
  apply heap_set_reach_frame h parent obj (.ref (some x))
  intro reached
  have edgeX : Edge h parent (.field key) x := by simp only [Edge,stored,slotX]
  exact Tree.descendant_ne doc h root parent x parent (.field key) typed layout tree toParent edgeX
    reached mutable rfl

/-- A field's value keeps its abstraction across a write at the object that
holds it: a scalar or null reads no heap, and a reference is a field child,
framed by the tree. A constructor's placeholder field may be either. -/
theorem abstract_field_child_frame {α : Type} [Abs α] (law : AbsFrame α) (doc : Doc) (h : Heap)
    (root : Val) (parent : Nat) (cls : String) (fields : List (InstanceKey × Val)) (key : InstanceKey)
    (obj : Obj) (v : Val) (typed : h.typed doc) (layout : valueLayout doc = true) (tree : Tree doc h root)
    (toParent : reach h root parent) (stored : h.get parent = some (.obj cls fields))
    (slot : lookup fields key = some v) (mutable : MutableAt doc h parent) (nullable ctor : Bool) :
    abstract (α := α) doc (h.set parent obj) nullable v ctor = abstract doc h nullable v ctor := by
  apply abstract_of_frame law
  cases v with
  | ref r =>
    cases r with
    | none => intro n reached; exact False.elim reached
    | some x => exact child_field_frame doc h root parent cls fields x key obj typed layout tree toParent stored slot mutable
  | _ => intro n reached; exact False.elim reached

/-- A write at a building receiver leaves what another root's tree reaches:
no other root reaches a building receiver (`RootsApart`'s isolation clause). -/
theorem RootPath.building_frame {doc : Doc} {h : Heap} {roots : List LiveRoot} {j : Nat}
    {a b : LiveRoot} {raw : Val} (other : RootPath doc h roots j b raw)
    (apart : RootsApart doc h a b) (target : Nat) (hb : a.building = true)
    (hv : a.value = .ref (some target)) (obj : Obj) :
    HeapFrame h (h.set target obj) (reach h raw) := by
  apply heap_set_reach_frame h target obj raw
  intro reached
  exact apart.2.1 hb target hv (other.reached target reached)

end Sem.Tv
