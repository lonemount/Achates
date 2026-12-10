import AchatesProof.Tv.RootPath
import AchatesProof.Tv.PathUpdate
import AchatesProof.Tv.StoreFrame

/-! A descendant write changes one model row of a reference array. The raw
array and its child identity stay put. Uniqueness of mutable heap paths
frames the other rows, including arbitrary symbolic array lengths. -/
namespace Sem.Tv
open Ir

inductive MutablePath (doc : Doc) (h : Heap) (root : Nat) : Nat → List Slot → Prop where
  | refl (mutable : MutableAt doc h root) : MutablePath doc h root root []
  | step {a b : Nat} {path : List Slot} (prior : MutablePath doc h root a path)
      (slot : Slot) (edge : Edge h a slot b) (mutable : MutableAt doc h b) :
      MutablePath doc h root b (path ++ [slot])

theorem MutablePath.reached {doc : Doc} {h : Heap} {root n : Nat} {path : List Slot}
    (trace : MutablePath doc h root n path) : Reach h root n := by
  induction trace with
  | refl _ => exact Reach.refl
  | step _ slot edge _ ih => exact Reach.step ih slot edge

theorem MutablePath.mutable {doc : Doc} {h : Heap} {root n : Nat} {path : List Slot}
    (trace : MutablePath doc h root n path) : MutableAt doc h n := by
  cases trace with
  | refl mutable | step _ _ _ mutable => exact mutable

theorem MutablePath.mutableRoot {doc : Doc} {h : Heap} {root n : Nat} {path : List Slot}
    (trace : MutablePath doc h root n path) : MutableAt doc h root := by
  induction trace with
  | refl mutable => exact mutable
  | step _ _ _ _ ih => exact ih

theorem MutablePath.trans {doc : Doc} {h : Heap} {root a b : Nat} {left right : List Slot}
    (first : MutablePath doc h root a left) (second : MutablePath doc h a b right) :
    MutablePath doc h root b (left ++ right) := by
  induction second with
  | refl _ => simpa only [List.append_nil] using first
  | step _ slot edge mutable ih =>
    simpa only [List.append_assoc] using MutablePath.step ih slot edge mutable

theorem mutable_edge_source (doc : Doc) (h : Heap) (a b : Nat) (slot : Slot)
    (typed : h.typed doc) (layout : valueLayout doc = true)
    (edge : Edge h a slot b) (mutable : MutableAt doc h b) : MutableAt doc h a := by
  cases stored : h.get a with
  | none => cases slot <;> simp only [Edge,stored] at edge
  | some obj =>
    cases obj with
    | arr elem xs => simp only [MutableAt,stored]
    | obj cls fields =>
      cases value : valueClass doc cls with
      | false => simpa only [MutableAt,stored] using value
      | true =>
        obtain ⟨child,fs,ho,hv⟩ := typed_value_edge doc h a b slot typed layout cls fields stored value edge
        simp only [MutableAt,ho,hv,Bool.true_eq_false] at mutable

theorem mutablePath_of_reach (doc : Doc) (h : Heap) (root n : Nat)
    (typed : h.typed doc) (layout : valueLayout doc = true) (reached : Reach h root n)
    (mutable : MutableAt doc h n) : ∃ path, MutablePath doc h root n path := by
  induction reached with
  | refl => exact ⟨[],.refl mutable⟩
  | @step a b prior slot edge ih =>
    obtain ⟨path,trace⟩ := ih (mutable_edge_source doc h a b slot typed layout edge mutable)
    exact ⟨path ++ [slot],.step trace slot edge mutable⟩

theorem Tree.path_unique {doc : Doc} {h : Heap} {root n : Nat} {left right : List Slot}
    (tree : Tree doc h (.ref (some root))) (a : MutablePath doc h root n left)
    (b : MutablePath doc h root n right) : left = right := by
  induction a generalizing right with
  | refl mutable =>
    cases b with
    | refl _ => rfl
    | @step parent _ path prior slot edge _ =>
      exact False.elim (tree.2 parent slot root rfl ⟨prior.reached,prior.mutable⟩ edge)
  | @step parent n path prior slot edge mutable ih =>
    cases b with
    | refl _ =>
      exact False.elim (tree.2 parent slot root rfl ⟨prior.reached,prior.mutable⟩ edge)
    | @step other _ otherPath previous otherSlot otherEdge _ =>
      obtain ⟨same,slots⟩ := tree.1 parent other n slot otherSlot
        ⟨prior.reached,prior.mutable⟩ ⟨previous.reached,previous.mutable⟩
        ⟨Reach.step prior.reached slot edge,mutable⟩ edge otherEdge
      subst other
      subst otherSlot
      exact congrArg (· ++ [slot]) (ih previous)

theorem Tree.branches_separate (doc : Doc) (h : Heap) (root : Val) (parent child sibling target : Nat)
    (slot other : Slot) (typed : h.typed doc) (layout : valueLayout doc = true)
    (tree : Tree doc h root) (toParent : reach h root parent)
    (left : Edge h parent slot child) (right : Edge h parent other sibling) (different : slot ≠ other)
    (toTarget : Reach h child target) (mutable : MutableAt doc h target) : ¬ Reach h sibling target := by
  intro fromSibling
  cases root <;> try contradiction
  case ref r =>
    cases r with
    | none => contradiction
    | some root =>
      obtain ⟨tail,leftPath⟩ := mutablePath_of_reach doc h child target typed layout toTarget mutable
      obtain ⟨rest,rightPath⟩ := mutablePath_of_reach doc h sibling target typed layout fromSibling mutable
      have parentMutable := mutable_edge_source doc h parent child slot typed layout left leftPath.mutableRoot
      obtain ⟨initial,initialPath⟩ := mutablePath_of_reach doc h root parent typed layout toParent parentMutable
      have l := (MutablePath.step initialPath slot left leftPath.mutableRoot).trans leftPath
      have r := (MutablePath.step initialPath other right rightPath.mutableRoot).trans rightPath
      have same := Tree.path_unique tree l r
      simp only [List.append_assoc,List.cons_append,List.nil_append,List.append_cancel_left_eq] at same
      exact different (List.cons.inj same).1

theorem Tree.descendant_ne (doc : Doc) (h : Heap) (root : Val) (parent child target : Nat)
    (slot : Slot) (typed : h.typed doc) (layout : valueLayout doc = true)
    (tree : Tree doc h root) (toParent : reach h root parent)
    (edge : Edge h parent slot child) (toTarget : Reach h child target)
    (mutable : MutableAt doc h target) : parent ≠ target := by
  intro same
  subst target
  cases root <;> try contradiction
  case ref r =>
    cases r with
    | none => contradiction
    | some root =>
      obtain ⟨tail,path⟩ := mutablePath_of_reach doc h child parent typed layout toTarget mutable
      obtain ⟨initial,first⟩ := mutablePath_of_reach doc h root parent typed layout toParent mutable
      have last := (MutablePath.step first slot edge path.mutableRoot).trans path
      have lengths := congrArg List.length (Tree.path_unique tree first last)
      simp only [List.length_append,List.length_singleton] at lengths
      omega

theorem array_value_edge (h : Heap) (parent : Nat) (elem : Ty) (a : Arr) (i child : Nat)
    (stored : h.get parent = some (.arr elem a)) (slot : a.values[i]? = some (.ref (some child))) :
    Edge h parent (.elem i) child := by
  cases a <;> simp only [Arr.values,List.getElem?_map] at slot
  all_goals
    obtain ⟨v,hv,eq⟩ := Option.map_eq_some_iff.mp slot
    cases eq
  simp only [Edge,stored]
  exact hv

theorem array_slot_bound {α : Type} [Abs α] (doc : Doc) (h : Heap) (raw : Val)
    (model : JArrayRef α) (n : Nat) (elem : Ty) (a : Arr) (xs : JArray α)
    (i : Nat) (value : Val) (view : ArrayFacts doc h raw model n elem a xs)
    (slot : a.values[i]? = some value) : i < xs.val.length := by
  rw [← mapM_length _ _ _ view.pairwise]
  exact (List.getElem?_eq_some_iff.mp slot).1

theorem ArrayFacts.abs {α : Type} [Abs α] {doc : Doc} {h : Heap} {raw : Val}
    {model : JArrayRef α} {n : Nat} {elem : Ty} {a : Arr} {xs : JArray α}
    (view : ArrayFacts doc h raw model n elem a xs) :
    Abs.abs (α := JArrayRef α) doc h (.ref (some n)) = some (some xs) :=
  abs_array doc h n elem a xs view.stored view.carrier view.typeOk view.pairwise

/-- Transport the parent at one actual slot. Other slots are framed by the
tree of the recorded live-root occurrence; a shared immutable descendant
does not become a mutable alias. -/
theorem array_parent_update {α : Type} [Abs α] (law : AbsFrame α)
    (doc : Doc) (h : Heap) (roots : List LiveRoot) (rootIndex : Nat) (root : LiveRoot)
    (raw : Val) (model : JArrayRef α) (parent : Nat) (elem : Ty) (a : Arr) (xs : JArray α)
    (index child target : Nat) (replacement : Obj) (changed : α)
    (typed : h.typed doc) (layout : valueLayout doc = true) (tree : Tree doc h root.value)
    (origin : RootPath doc h roots rootIndex root raw)
    (view : ArrayFacts doc h raw model parent elem a xs)
    (slot : a.values[index]? = some (.ref (some child)))
    (toTarget : Reach h child target) (mutable : MutableAt doc h target)
    (childAbs : Abs.abs doc (h.set target replacement) (.ref (some child)) = some changed) :
    ArrayFacts doc (h.set target replacement) raw (some (xs.withElem index changed))
      parent elem a (xs.withElem index changed) := by
  have toParent : reach h root.value parent := origin.reached parent (by rw [view.raw]; exact Reach.refl)
  have edge := array_value_edge h parent elem a index child view.stored slot
  have different := Tree.descendant_ne doc h root.value parent child target (.elem index)
    typed layout tree toParent edge toTarget mutable
  have kept : (h.set target replacement).get parent = some (.arr elem a) := by
    rw [heap_get_set]
    simp only [beq_iff_eq,different,↓reduceIte,view.stored]
  refine ⟨view.raw,kept,view.carrier,view.typeOk,?_,rfl⟩
  have pairs := mapM_set_congr (Abs.abs (α := α) doc h)
    (Abs.abs (α := α) doc (h.set target replacement)) a.values xs.val index
    (.ref (some child)) changed view.pairwise ?_ childAbs
  · obtain ⟨bound,value⟩ := List.getElem?_eq_some_iff.mp slot
    rw [← value,List.set_getElem_self bound] at pairs
    exact pairs
  · intro i v hv hi
    apply (law doc h (h.set target replacement) v _).1
    apply heap_set_reach_frame
    intro reached
    cases v <;> try contradiction
    case ref r =>
      cases r with
      | none => contradiction
      | some sibling =>
        have other := array_value_edge h parent elem a i sibling view.stored hv
        exact Tree.branches_separate doc h root.value parent child sibling target (.elem index) (.elem i)
          typed layout tree toParent edge other (by intro same; cases same; exact hi rfl) toTarget mutable reached

end Sem.Tv
