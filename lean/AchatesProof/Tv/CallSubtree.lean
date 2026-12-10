import AchatesProof.Tv.CallBorrowed
import AchatesProof.Tv.CallFrame
import AchatesProof.Tv.CallRetained

/-! A complete call changes a borrowed subtree, rather than one heap cell.
The exterior includes shared immutable descendants: only the borrowed
mutable footprint is removed from the old caller tree. Actual execution
frames that exterior, and access transport keeps the changed subtree out
of its mutable identities. -/
namespace Sem.Tv
open Ir

def SubtreeExterior (doc : Doc) (h : Heap) (root child : Nat) (n : Nat) : Prop :=
  Reach h root n ∧ ¬ fp doc h (.ref (some child)) n

structure CallSubtree (doc : Doc) (before after : Heap) (root child : Nat) : Prop where
  frame : HeapFrame before after (SubtreeExterior doc before root child)
  avoids : ∀ n, SubtreeExterior doc before root child n →
    MutableAt doc before n → ¬ fp doc after (.ref (some child)) n

/-- A mutable edge entering the borrowed footprint from its exterior must
enter at the borrowed identity itself. Shared immutable nodes are exempt. -/
theorem Tree.subtree_entry (doc : Doc) (h : Heap) (root child a b : Nat) (slot : Slot)
    (typed : h.typed doc) (layout : valueLayout doc = true)
    (tree : Tree doc h (.ref (some root))) (toChild : Reach h root child)
    (outside : SubtreeExterior doc h root child a) (edge : Edge h a slot b)
    (inside : fp doc h (.ref (some child)) b) : b = child := by
  cases inside.1 with
  | refl => rfl
  | @step parent _ prior other last =>
    have pm := mutable_edge_source doc h parent b other typed layout last inside.2
    have am := mutable_edge_source doc h a b slot typed layout edge inside.2
    have same := tree.1 a parent b slot other ⟨outside.1,am⟩
      ⟨reach_trans h root child parent toChild prior,pm⟩
      ⟨reach_step h (.ref (some root)) a b slot outside.1 edge,inside.2⟩ edge last
    exact False.elim (outside.2 ⟨by simpa only [same.1,reach] using prior,am⟩)

theorem CallSubtree.reachable {doc : Doc} {h h' : Heap} {root child : Nat}
    (call : CallSubtree doc h h' root child)
    (typed : h.typed doc) (layout : valueLayout doc = true)
    (tree : Tree doc h (.ref (some root))) (toChild : Reach h root child)
    (notBack : ¬ Reach h child root) (n : Nat) (reached : Reach h' root n) :
    SubtreeExterior doc h root child n ∨ Reach h' child n := by
  induction reached with
  | refl => exact Or.inl ⟨.refl,fun hn => notBack hn.1⟩
  | @step a b prior slot edge ih =>
    rcases ih with outside | inside
    · have oldEdge := (edge_of_get_eq h h' a b slot (call.frame a outside)).mp edge
      have oldReach := reach_step h (.ref (some root)) a b slot outside.1 oldEdge
      by_cases inside : fp doc h (.ref (some child)) b
      · have same := Tree.subtree_entry doc h root child a b slot typed layout tree toChild outside oldEdge inside
        subst b
        exact Or.inr .refl
      · exact Or.inl ⟨oldReach,inside⟩
    · exact Or.inr (.step inside slot edge)

theorem CallSubtree.footprint {doc : Doc} {h h' : Heap} {root child : Nat}
    (call : CallSubtree doc h h' root child)
    (typed : h.typed doc) (layout : valueLayout doc = true)
    (tree : Tree doc h (.ref (some root))) (toChild : Reach h root child)
    (notBack : ¬ Reach h child root) (n : Nat) (footprint : fp doc h' (.ref (some root)) n) :
    (SubtreeExterior doc h root child n ∧ MutableAt doc h n) ∨
      fp doc h' (.ref (some child)) n := by
  rcases call.reachable typed layout tree toChild notBack n footprint.1 with outside | inside
  · have mutable : MutableAt doc h' n := footprint.2
    have old : MutableAt doc h n := by
      unfold MutableAt at *
      rw [call.frame n outside] at mutable
      exact mutable
    exact Or.inl ⟨outside,old⟩
  · exact Or.inr ⟨inside,footprint.2⟩

/-- A framed exterior edge has an old mutable target whenever its actual
post-call target is mutable. The target is either in the old child footprint
already, or is itself framed, including the shared-value case. -/
theorem CallSubtree.exterior_edge {doc : Doc} {h h' : Heap} {root child : Nat}
    (call : CallSubtree doc h h' root child) (a b : Nat) (slot : Slot)
    (outside : SubtreeExterior doc h root child a) (edge : Edge h' a slot b)
    (mutable : MutableAt doc h' b) :
    Edge h a slot b ∧ fp doc h (.ref (some root)) b := by
  have old := (edge_of_get_eq h h' a b slot (call.frame a outside)).mp edge
  have reached := reach_step h (.ref (some root)) a b slot outside.1 old
  refine ⟨old,reached,?_⟩
  by_cases inside : fp doc h (.ref (some child)) b
  · exact inside.2
  · change MutableAt doc h b
    unfold MutableAt at *
    rw [call.frame b ⟨reached,inside⟩] at mutable
    exact mutable

theorem CallSubtree.tree {doc : Doc} {h h' : Heap} {root child : Nat}
    (call : CallSubtree doc h h' root child)
    (typed : h.typed doc) (afterTyped : h'.typed doc) (layout : valueLayout doc = true)
    (tree : Tree doc h (.ref (some root))) (toChild : Reach h root child)
    (notBack : ¬ Reach h child root) (childTree : Tree doc h' (.ref (some child))) :
    Tree doc h' (.ref (some root)) := by
  have split := call.footprint typed layout tree toChild notBack
  have mixed : ∀ a b x s t, SubtreeExterior doc h root child a →
      fp doc h' (.ref (some child)) b → MutableAt doc h' x →
      Edge h' a s x → Edge h' b t x → False := by
    intro a b x s t outside inside mutable left right
    obtain ⟨old,oldTarget⟩ := call.exterior_edge a x s outside left mutable
    have inChild : fp doc h' (.ref (some child)) x := ⟨.step inside.1 t right,mutable⟩
    have oldChild : fp doc h (.ref (some child)) x := by
      classical
      by_cases yes : fp doc h (.ref (some child)) x
      · exact yes
      · exact False.elim (call.avoids x ⟨oldTarget.1,yes⟩ oldTarget.2 inChild)
    have same := Tree.subtree_entry doc h root child a x s typed layout tree toChild outside old oldChild
    subst x
    exact childTree.2 b t child rfl inside right
  refine ⟨?_,?_⟩
  · intro a b x s t ha hb hx left right
    rcases split a ha with ⟨outsideA,mutableA⟩ | insideA <;>
      rcases split b hb with ⟨outsideB,mutableB⟩ | insideB
    · obtain ⟨oldLeft,oldTarget⟩ := call.exterior_edge a x s outsideA left hx.2
      obtain ⟨oldRight,_⟩ := call.exterior_edge b x t outsideB right hx.2
      exact tree.1 a b x s t ⟨outsideA.1,mutableA⟩ ⟨outsideB.1,mutableB⟩ oldTarget oldLeft oldRight
    · exact False.elim (mixed a b x s t outsideA insideB hx.2 left right)
    · exact False.elim (mixed b a x t s outsideB insideA hx.2 right left)
    · exact childTree.1 a b x s t insideA insideB ⟨.step insideA.1 s left,hx.2⟩ left right
  · intro a slot actual identity ha edge
    have same : root = actual := Option.some.inj (Val.ref.inj identity)
    subst actual
    rcases split a ha with ⟨outside,mutable⟩ | inside
    · exact tree.2 a slot root rfl ⟨outside.1,mutable⟩
        ((edge_of_get_eq h h' a root slot (call.frame a outside)).mp edge)
    · obtain ⟨_,path⟩ := mutablePath_of_reach doc h' root a afterTyped layout ha.1 ha.2
      have exterior : SubtreeExterior doc h root child root := ⟨.refl,fun hn => notBack hn.1⟩
      have oldMutable : MutableAt doc h root := by
        simpa only [MutableAt,call.frame root exterior] using path.mutableRoot
      exact call.avoids root exterior oldMutable ⟨.step inside.1 slot edge,path.mutableRoot⟩

theorem CallSubtree.ready {doc : Doc} {h h' : Heap} {root child : Nat}
    (call : CallSubtree doc h h' root child)
    (typed : h.typed doc) (layout : valueLayout doc = true)
    (tree : Tree doc h (.ref (some root))) (toChild : Reach h root child)
    (notBack : ¬ Reach h child root)
    (ready : RootReady doc h ⟨.ref (some root),false,false⟩)
    (childReady : RootReady doc h' ⟨.ref (some child),false,false⟩) :
    RootReady doc h' ⟨.ref (some root),false,false⟩ := by
  refine ⟨ready.1,?_⟩
  intro n reached
  rcases call.reachable typed layout tree toChild notBack n reached with outside | inside
  · simpa only [call.frame n outside] using ready.2 n outside.1
  · simpa only [LiveRoot.building,LiveRoot.value,Bool.false_eq_true,true_or] using childReady.2 n inside

/-- A different changed callee root avoids this caller root's protected
exterior. Its separation from the changed child comes from callee shape. -/
theorem CallSubtree.apart_changed {doc : Doc} {before after : Heap} {root child : Nat}
    (call : CallSubtree doc before after root child)
    (typed : before.typed doc) (layout : valueLayout doc = true)
    (tree : Tree doc before (.ref (some root))) (toChild : Reach before root child)
    (notBack : ¬ Reach before child root) (scope : Nat → Prop) (other : Val)
    (exterior : ∀ n, SubtreeExterior doc before root child n → MutableAt doc before n → scope n)
    (safe : Avoids after scope other)
    (apart : ∀ n, fp doc after (.ref (some child)) n → ¬ fp doc after other n) :
    ∀ n, fp doc after (.ref (some root)) n → ¬ fp doc after other n := by
  intro n parent otherFootprint
  rcases call.footprint typed layout tree toChild notBack n parent with ⟨outside,mutable⟩ | inside
  · exact safe n otherFootprint.1 (exterior n outside mutable)
  · exact apart n inside otherFootprint

/-- An untouched caller root is separated from the expanded parent using
its actual reach frame and the old forest, as well as callee separation. -/
theorem CallSubtree.apart_retained {doc : Doc} {before after : Heap} {root child : Nat}
    (call : CallSubtree doc before after root child)
    (typed : before.typed doc) (layout : valueLayout doc = true)
    (tree : Tree doc before (.ref (some root))) (toChild : Reach before root child)
    (notBack : ¬ Reach before child root) (other : Val)
    (frame : HeapFrame before after (reach before other))
    (oldApart : ∀ n, fp doc before (.ref (some root)) n → ¬ fp doc before other n)
    (childApart : ∀ n, fp doc after (.ref (some child)) n → ¬ fp doc after other n) :
    ∀ n, fp doc after (.ref (some root)) n → ¬ fp doc after other n := by
  intro n parent otherFootprint
  rcases call.footprint typed layout tree toChild notBack n parent with ⟨outside,mutable⟩ | inside
  · exact oldApart n ⟨outside.1,mutable⟩ ((fp_of_frame doc before after other frame n).mp otherFootprint)
  · exact childApart n inside otherFootprint

/-- Two different caller occurrences may each contain one borrowed argument.
The two exteriors retain the old forest's separation; each changed child
avoids the other's exterior by the actual access certificate. -/
theorem CallSubtree.apart_graft {doc : Doc} {before after : Heap} {a b x y : Nat}
    (left : CallSubtree doc before after a x) (right : CallSubtree doc before after b y)
    (typed : before.typed doc) (layout : valueLayout doc = true)
    (treeA : Tree doc before (.ref (some a))) (treeB : Tree doc before (.ref (some b)))
    (toX : Reach before a x) (toY : Reach before b y)
    (notBackA : ¬ Reach before x a) (notBackB : ¬ Reach before y b)
    (scope : Nat → Prop)
    (exteriorA : ∀ n, SubtreeExterior doc before a x n → MutableAt doc before n → scope n)
    (exteriorB : ∀ n, SubtreeExterior doc before b y n → MutableAt doc before n → scope n)
    (safeX : Avoids after scope (.ref (some x))) (safeY : Avoids after scope (.ref (some y)))
    (oldApart : ∀ n, fp doc before (.ref (some a)) n → ¬ fp doc before (.ref (some b)) n)
    (childApart : ∀ n, fp doc after (.ref (some x)) n → ¬ fp doc after (.ref (some y)) n) :
    ∀ n, fp doc after (.ref (some a)) n → ¬ fp doc after (.ref (some b)) n := by
  intro n ha hb
  rcases left.footprint typed layout treeA toX notBackA n ha with ⟨outsideA,mutableA⟩ | insideA <;>
    rcases right.footprint typed layout treeB toY notBackB n hb with ⟨outsideB,mutableB⟩ | insideB
  · exact oldApart n ⟨outsideA.1,mutableA⟩ ⟨outsideB.1,mutableB⟩
  · exact safeY n insideB.1 (exteriorA n outsideA mutableA)
  · exact safeX n insideA.1 (exteriorB n outsideB mutableB)
  · exact childApart n insideA insideB

/-- Every mutable identity in the caller exterior is in the actual callee's
protected scope. The containing root is not treated as a separate argument. -/
theorem call_subtree_protected {doc : Doc} {caller : String} {outer input : Entry}
    {outerReceiver : Option Nat} {roots : List LiveRoot}
    (state : HeapState doc caller outer outerReceiver input.heap input.statics roots)
    (id : String) (root : LiveRoot) (rootAddress child : Nat) (member : root ∈ roots)
    (identity : root.value = .ref (some rootAddress))
    (arguments : ∀ v ∈ input.args, v = .ref (some child) ∨
      ∀ n, fp doc input.heap root.value n → ¬ fp doc input.heap v n)
    (reads : ∀ key ∈ Sem.reads doc id, key ∈ Sem.reads doc caller) :
    ∀ n, SubtreeExterior doc input.heap rootAddress child n →
      MutableAt doc input.heap n → ProtectedScope doc id input n := by
  have notArgs : ∀ n, SubtreeExterior doc input.heap rootAddress child n →
      MutableAt doc input.heap n → ∀ v ∈ input.args, ¬ reach input.heap v n := by
    intro n exterior mutable v hv reached
    rcases arguments v hv with same | apart
    · subst v
      exact exterior.2 ⟨reached,mutable⟩
    · exact apart n ⟨by simpa only [identity,reach] using exterior.1,mutable⟩ ⟨reached,mutable⟩
  have inScope : ∀ n, SubtreeExterior doc input.heap rootAddress child n →
      MutableAt doc input.heap n → ProtectedScope doc id input n := by
    intro n exterior mutable
    have reached : reach input.heap root.value n := by simpa only [identity,reach] using exterior.1
    refine ⟨state.rootsLocated root member n reached,notArgs n exterior mutable,?_⟩
    rintro ⟨key,hkey,v,hv,hr⟩
    exact state.forest.slots root member n ⟨reached,mutable⟩ ⟨key,reads key hkey,v,hv,hr⟩
  exact inScope

/-- Derive the exterior and its access protection from a real call. Exactly
one reference argument may use this caller-root occurrence; other arguments
are scalar or belong to different occurrences. Immutable sharing is allowed. -/
theorem CallSubtree.of_call {doc : Doc} {caller : String} {outer input : Entry}
    {outerReceiver : Option Nat} {roots : List LiveRoot}
    (state : HeapState doc caller outer outerReceiver input.heap input.statics roots)
    (id : String) (after : Heap) (statics : Statics) (result : Option Val) (receiver : Option Nat)
    (root : LiveRoot) (rootAddress child : Nat) (member : root ∈ roots)
    (identity : root.value = .ref (some rootAddress))
    (argument : .ref (some child) ∈ input.args)
    (arguments : ∀ v ∈ input.args, v = .ref (some child) ∨
      ∀ n, fp doc input.heap root.value n → ¬ fp doc input.heap v n)
    (reads : ∀ key ∈ Sem.reads doc id, key ∈ Sem.reads doc caller)
    (keeps : keepsReads doc id input (.ok (.fine (after,statics,result))))
    (ctor : ∀ m, method doc id = some m → isCtor m = true →
      ∃ n, receiver = some n ∧ input.args[0]? = some (.ref (some n)))
    (outside : HeapFrame input.heap after (ProtectedScope doc id input))
    (access : ∀ v, Avoids input.heap (ProtectedScope doc id input) v →
      Avoids after (ProtectedScope doc id input) v)
    (notReceiver : ∀ n, reach input.heap root.value n → receiver ≠ some n) :
    CallSubtree doc input.heap after rootAddress child := by
  have inScope := call_subtree_protected state id root rootAddress child member identity arguments reads
  refine ⟨?_,?_⟩
  · intro n exterior
    have reached : reach input.heap root.value n := by simpa only [identity,reach] using exterior.1
    obtain ⟨obj,stored⟩ := state.rootsLocated root member n reached
    by_cases mutable : MutableAt doc input.heap n
    · exact call_outside_arguments doc id input after statics result keeps outside n
        ⟨obj,stored⟩ (inScope n exterior mutable).2.1
    · cases obj with
      | arr elem a => exact False.elim (mutable (by simp only [MutableAt,stored]))
      | obj cls fields =>
        have value : valueClass doc cls = true := by
          cases test : valueClass doc cls
          · exact False.elim (mutable (by simp only [MutableAt,stored,test]))
          · rfl
        exact call_keepsValues doc id input after statics result receiver keeps ctor
          n cls fields stored value (notReceiver n reached)
  · intro n exterior mutable footprint
    exact access (.ref (some child)) (protectedScope_args doc id input _ argument)
      n footprint.1 (inScope n exterior mutable)

/-- Reconstruct the abstraction of a reference-array ancestor in the actual
post-call heap. The call need not be a single store or preserve its child's
descendants; only this parent record and the other slots are framed. -/
theorem array_parent_call {α : Type} [Abs α] (law : AbsFrame α)
    (doc : Doc) (before after : Heap) (raw : Val) (model : JArrayRef α)
    (parent : Nat) (elem : Ty) (a : Arr) (xs : JArray α) (index child : Nat) (changed : α)
    (view : ArrayFacts doc before raw model parent elem a xs)
    (slot : a.values[index]? = some (.ref (some child)))
    (parentFrame : after.get parent = before.get parent)
    (siblings : ∀ i v, a.values[i]? = some v → i ≠ index → HeapFrame before after (reach before v))
    (childAbs : Abs.abs doc after (.ref (some child)) = some changed) :
    ArrayFacts doc after raw (some (xs.withElem index changed)) parent elem a (xs.withElem index changed) := by
  refine ⟨view.raw,parentFrame.trans view.stored,view.carrier,view.typeOk,?_,rfl⟩
  have pairs := mapM_set_congr (Abs.abs (α := α) doc before) (Abs.abs (α := α) doc after)
    a.values xs.val index (.ref (some child)) changed view.pairwise
    (fun i v hv hi => (law doc before after v (siblings i v hv hi)).1) childAbs
  obtain ⟨bound,value⟩ := List.getElem?_eq_some_iff.mp slot
  rw [← value,List.set_getElem_self bound] at pairs
  exact pairs

/-- A complete call on one array child frames this ancestor's other slots,
using the containing tree rather than pretending its parent is disjoint
from the callee. The ancestor can itself be nested below the caller root. -/
theorem CallSubtree.array_parent {α : Type} [Abs α] (law : AbsFrame α)
    {doc : Doc} {before after : Heap} {root child : Nat}
    (call : CallSubtree doc before after root child)
    (typed : before.typed doc) (layout : valueLayout doc = true)
    (tree : Tree doc before (.ref (some root)))
    (raw : Val) (model : JArrayRef α) (parent : Nat) (elem : Ty) (a : Arr) (xs : JArray α)
    (index : Nat) (changed : α) (toParent : Reach before root parent)
    (view : ArrayFacts doc before raw model parent elem a xs)
    (slot : a.values[index]? = some (.ref (some child)))
    (childAbs : Abs.abs doc after (.ref (some child)) = some changed) :
    ArrayFacts doc after raw (some (xs.withElem index changed)) parent elem a (xs.withElem index changed) := by
  have edge := array_value_edge before parent elem a index child view.stored slot
  have toRoot : reach before (.ref (some root)) parent := toParent
  have parentFrame : after.get parent = before.get parent := by
    apply call.frame parent
    refine ⟨toParent,?_⟩
    intro inside
    exact Tree.descendant_ne doc before (.ref (some root)) parent child parent (.elem index)
      typed layout tree toRoot edge inside.1 inside.2 rfl
  apply array_parent_call law doc before after raw model parent elem a xs index child changed view slot parentFrame
  · intro i v hv different n reached
    have parentReach := reach_array_value_sub before parent elem a v view.stored (List.mem_of_getElem? hv) n reached
    apply call.frame n
    refine ⟨reach_trans before root parent n toParent parentReach,?_⟩
    intro inside
    cases v <;> try cases reached
    case ref address =>
      cases address with
      | none => cases reached
      | some sibling =>
        have other := array_value_edge before parent elem a i sibling view.stored hv
        exact Tree.branches_separate doc before (.ref (some root)) parent child sibling n
          (.elem index) (.elem i) typed layout tree toRoot edge other
          (by intro same; cases same; exact different rfl) inside.1 inside.2 reached
  · exact childAbs

/-- The called child may lie strictly below the next saved path component. -/
theorem CallSubtree.ancestor_frame {doc : Doc} {before after : Heap} {root child : Nat}
    (call : CallSubtree doc before after root child)
    (typed : before.typed doc) (layout : valueLayout doc = true)
    (tree : Tree doc before (.ref (some root)))
    (parent next : Nat) (slot : Slot) (toParent : Reach before root parent)
    (edge : Edge before parent slot next) (below : Reach before next child) :
    after.get parent = before.get parent := by
  apply call.frame parent
  refine ⟨toParent,?_⟩
  intro inside
  exact Tree.descendant_ne doc before (.ref (some root)) parent next parent slot
    typed layout tree toParent edge (reach_trans before next child parent below inside.1) inside.2 rfl

theorem CallSubtree.branch_frame {doc : Doc} {before after : Heap} {root child : Nat}
    (call : CallSubtree doc before after root child)
    (typed : before.typed doc) (layout : valueLayout doc = true)
    (tree : Tree doc before (.ref (some root)))
    (parent next sibling : Nat) (slot other : Slot) (toParent : Reach before root parent)
    (edge : Edge before parent slot next) (otherEdge : Edge before parent other sibling)
    (different : slot ≠ other) (below : Reach before next child) :
    HeapFrame before after (reach before (.ref (some sibling))) := by
  intro n reached
  apply call.frame n
  refine ⟨reach_trans before root parent n toParent
    (reach_trans before parent sibling n (.step .refl other otherEdge) reached),?_⟩
  intro inside
  exact Tree.branches_separate doc before (.ref (some root)) parent next sibling n slot other
    typed layout tree toParent edge otherEdge different
    (reach_trans before next child n below inside.1) inside.2 reached

theorem CallSubtree.array_ancestor {α : Type} [Abs α] (law : AbsFrame α)
    {doc : Doc} {before after : Heap} {root child : Nat}
    (call : CallSubtree doc before after root child)
    (typed : before.typed doc) (layout : valueLayout doc = true)
    (tree : Tree doc before (.ref (some root)))
    (raw : Val) (model : JArrayRef α) (parent next : Nat) (elem : Ty) (a : Arr) (xs : JArray α)
    (index : Nat) (changed : α) (toParent : Reach before root parent)
    (view : ArrayFacts doc before raw model parent elem a xs)
    (slot : a.values[index]? = some (.ref (some next))) (below : Reach before next child)
    (childAbs : Abs.abs doc after (.ref (some next)) = some changed) :
    ArrayFacts doc after raw (some (xs.withElem index changed)) parent elem a (xs.withElem index changed) := by
  have edge := array_value_edge before parent elem a index next view.stored slot
  apply array_parent_call law doc before after raw model parent elem a xs index next changed view slot
    (call.ancestor_frame typed layout tree parent next (.elem index) toParent edge below)
  · intro i v hv different n reached
    cases v <;> try cases reached
    case ref address =>
      cases address with
      | none => cases reached
      | some sibling =>
        exact call.branch_frame typed layout tree parent next sibling (.elem index) (.elem i)
          toParent edge (array_value_edge before parent elem a i sibling view.stored hv)
          (by intro same; cases same; exact different rfl) below n reached
  · exact childAbs

/-- A call on a proper child leaves its ancestor's own storage unchanged. -/
theorem CallSubtree.parent_frame {doc : Doc} {before after : Heap} {root child : Nat}
    (call : CallSubtree doc before after root child)
    (typed : before.typed doc) (layout : valueLayout doc = true)
    (tree : Tree doc before (.ref (some root)))
    (parent : Nat) (slot : Slot) (toParent : Reach before root parent)
    (edge : Edge before parent slot child) : after.get parent = before.get parent := by
  apply call.frame parent
  refine ⟨toParent,?_⟩
  intro inside
  exact Tree.descendant_ne doc before (.ref (some root)) parent child parent slot
    typed layout tree toParent edge inside.1 inside.2 rfl

theorem object_value_edge (h : Heap) (parent : Nat) (cls : String)
    (fields : List (InstanceKey × Val)) (key : InstanceKey) (child : Nat)
    (stored : h.get parent = some (.obj cls fields))
    (slot : lookup fields key = some (.ref (some child))) :
    Edge h parent (.field key) child := by
  simp only [Edge,stored,slot]

theorem CallSubtree.field_ancestor_sibling {doc : Doc} {before after : Heap} {root child : Nat}
    (call : CallSubtree doc before after root child)
    (typed : before.typed doc) (layout : valueLayout doc = true)
    (tree : Tree doc before (.ref (some root)))
    (parent next : Nat) (cls : String) (fields : List (InstanceKey × Val))
    (key other : InstanceKey) (value : Val) (toParent : Reach before root parent)
    (stored : before.get parent = some (.obj cls fields))
    (slot : lookup fields key = some (.ref (some next)))
    (sibling : lookup fields other = some value) (different : other ≠ key)
    (below : Reach before next child) : HeapFrame before after (reach before value) := by
  intro n reached
  cases value <;> try cases reached
  case ref address =>
    cases address with
    | none => cases reached
    | some siblingId =>
      exact call.branch_frame typed layout tree parent next siblingId (.field key) (.field other)
        toParent (object_value_edge before parent cls fields key next stored slot)
        (object_value_edge before parent cls fields other siblingId stored sibling)
        (by intro same; cases same; exact different rfl) below n reached

theorem ArrayFacts.with_identity {α : Type} [Abs α] {doc : Doc} {h : Heap}
    {raw : Val} {model : JArrayRef α} {n : Nat} {elem : Ty} {a : Arr} {xs : JArray α}
    (view : ArrayFacts doc h raw model n elem a xs) (other : Val)
    (same : other = .ref (some n)) : ArrayFacts doc h other model n elem a xs :=
  ⟨same,view.stored,view.carrier,view.typeOk,view.pairwise,view.modelEq⟩

theorem ObjectFacts.with_identity {h : Heap} {raw : Val} {cls : String} {n : Nat}
    {fields : List (InstanceKey × Val)} (view : ObjectFacts h raw cls n fields)
    (other : Val) (same : other = .ref (some n)) : ObjectFacts h other cls n fields :=
  ⟨same,view.stored⟩

theorem FieldFacts.value_eq {doc : Doc} {h : Heap} {fields : List (InstanceKey × Val)}
    {cls name : String} {field : Field} {value : Val}
    (view : FieldFacts doc h fields cls name field value) (other : Val)
    (same : value = other) : FieldFacts doc h fields cls name field other := by
  cases same
  exact view

/-- Field siblings are framed through their actual keys, including shared
immutable descendants. Equal model fields play no part in separation. -/
theorem CallSubtree.field_sibling {doc : Doc} {before after : Heap} {root child : Nat}
    (call : CallSubtree doc before after root child)
    (typed : before.typed doc) (layout : valueLayout doc = true)
    (tree : Tree doc before (.ref (some root)))
    (parent : Nat) (cls : String) (fields : List (InstanceKey × Val))
    (key other : InstanceKey) (value : Val) (toParent : Reach before root parent)
    (stored : before.get parent = some (.obj cls fields))
    (slot : lookup fields key = some (.ref (some child)))
    (sibling : lookup fields other = some value) (different : other ≠ key) :
    HeapFrame before after (reach before value) := by
  intro n reached
  apply call.frame n
  refine ⟨reach_trans before root parent n toParent
    (reach_field_sub before parent cls fields other value stored sibling n reached),?_⟩
  intro inside
  cases value <;> try cases reached
  case ref address =>
    cases address with
    | none => cases reached
    | some siblingId =>
      exact Tree.branches_separate doc before (.ref (some root)) parent child siblingId n
        (.field key) (.field other) typed layout tree toParent
        (object_value_edge before parent cls fields key child stored slot)
        (object_value_edge before parent cls fields other siblingId stored sibling)
        (by intro same; cases same; exact different rfl) inside.1 inside.2 reached

/-- A saved proper parent edge excludes a path from its child back to the
containing mutable root. This is derived from Tree, never an entry premise. -/
theorem Tree.child_no_back (doc : Doc) (h : Heap) (root parent child : Nat) (slot : Slot)
    (typed : h.typed doc) (layout : valueLayout doc = true)
    (tree : Tree doc h (.ref (some root))) (mutable : MutableAt doc h root)
    (toParent : Reach h root parent) (edge : Edge h parent slot child) :
    ¬ Reach h child root := by
  intro back
  cases back with
  | refl =>
    exact tree.2 parent slot root rfl
      ⟨toParent,mutable_edge_source doc h parent root slot typed layout edge mutable⟩ edge
  | @step last _ prior other final =>
    exact tree.2 last other root rfl
      ⟨reach_trans h root child last (.step toParent slot edge) prior,
        mutable_edge_source doc h last root other typed layout final mutable⟩ final

theorem call_shape_tree {doc : Doc} {h : Heap} {roots : List LiveRoot}
    (shape : (∀ r ∈ roots, Tree doc h r.value) ∧ roots.Pairwise (RootsApart doc h))
    (i : Nat) (root : LiveRoot) (atRoot : roots[i]? = some root) : Tree doc h root.value :=
  shape.1 root (List.mem_of_getElem? atRoot)

theorem call_shape_apart {doc : Doc} {h : Heap} {roots : List LiveRoot}
    (shape : (∀ r ∈ roots, Tree doc h r.value) ∧ roots.Pairwise (RootsApart doc h))
    (i j : Nat) (a b : LiveRoot) (left : roots[i]? = some a) (right : roots[j]? = some b)
    (different : i ≠ j) : RootsApart doc h a b := by
  obtain ⟨hi,ha⟩ := List.getElem?_eq_some_iff.mp left
  obtain ⟨hj,hb⟩ := List.getElem?_eq_some_iff.mp right
  subst a
  subst b
  rcases Nat.lt_or_gt_of_ne different with lt | gt
  · exact shape.2.rel_getElem_of_lt hi hj lt
  · exact rootsApart_symm doc h _ _ (shape.2.rel_getElem_of_lt hj hi gt)

theorem call_shape_nil (doc : Doc) (h : Heap) :
    (∀ r ∈ ([] : List LiveRoot), Tree doc h r.value) ∧
      ([] : List LiveRoot).Pairwise (RootsApart doc h) := ⟨by simp, .nil⟩

theorem call_shape_cons {doc : Doc} {h : Heap} (root : LiveRoot) (roots : List LiveRoot)
    (tree : Tree doc h root.value) (apart : ∀ r ∈ roots, RootsApart doc h root r)
    (rest : (∀ r ∈ roots, Tree doc h r.value) ∧ roots.Pairwise (RootsApart doc h)) :
    (∀ r ∈ root :: roots, Tree doc h r.value) ∧ (root :: roots).Pairwise (RootsApart doc h) := by
  refine ⟨?_,List.pairwise_cons.mpr ⟨apart,rest.2⟩⟩
  intro r hr
  rcases List.mem_cons.mp hr with rfl | hr
  · exact tree
  · exact rest.1 r hr

theorem rootsApart_built {doc : Doc} {h : Heap} (a b : LiveRoot)
    (left : a.building = false) (right : b.building = false)
    (apart : ∀ n, fp doc h a.value n → ¬ fp doc h b.value n) : RootsApart doc h a b :=
  ⟨apart,by simp only [left,Bool.false_eq_true,false_implies],
    by simp only [right,Bool.false_eq_true,false_implies]⟩

theorem call_tree_identity (doc : Doc) (h : Heap) (raw actual : Val)
    (identity : raw = actual) (tree : Tree doc h raw) : Tree doc h actual := by
  rw [← identity]
  exact tree

theorem call_reach_identity (h : Heap) (raw actual : Val) (n : Nat)
    (identity : raw = actual) (reached : reach h raw n) : reach h actual n := by
  rw [← identity]
  exact reached

theorem RootPath.to_identity {doc : Doc} {h : Heap} {roots : List LiveRoot}
    {i : Nat} {root : LiveRoot} {raw : Val} (path : RootPath doc h roots i root raw)
    (n : Nat) (identity : raw = .ref (some n)) : reach h root.value n :=
  path.reached n (by rw [identity]; exact Reach.refl)

theorem call_apart_identity (doc : Doc) (h : Heap) (a b actualA actualB : Val)
    (left : a = actualA) (right : b = actualB)
    (apart : ∀ n, fp doc h a n → ¬ fp doc h b n) :
    ∀ n, fp doc h actualA n → ¬ fp doc h actualB n := by
  rw [← left,← right]
  exact apart

theorem call_ready_raw (doc : Doc) (h : Heap) (raw actual : Val)
    (identity : raw = actual) (ready : RootReady doc h ⟨raw,false,false⟩) :
    RootReady doc h ⟨actual,false,false⟩ := by
  rw [← identity]
  exact ready

theorem ArrayFacts.abs_raw {α : Type} [Abs α] {doc : Doc} {h : Heap} {raw : Val}
    {model : JArrayRef α} {n : Nat} {elem : Ty} {a : Arr} {xs : JArray α}
    (view : ArrayFacts doc h raw model n elem a xs) :
    Abs.abs (α := JArrayRef α) doc h raw = some (some xs) := by
  rw [view.raw]
  exact view.abs

theorem ArrayFacts.call_writeback {α : Type} [Abs (JArrayRef α)] {doc : Doc} {h : Heap}
    {raw : Val} {model : JArrayRef (JArrayRef α)} {n : Nat} {elem : Ty} {a : Arr}
    {xs : JArray (JArrayRef α)} (view : ArrayFacts doc h raw model n elem a xs)
    (i : JInt) (changed : JArrayRef α) (bound : i.toNat < xs.val.length) :
    Java.aastore model i changed = .ok (xs.withElem i.toNat changed) := by
  rw [view.modelEq]
  exact AchatesProof.Array.aastore_ok xs i changed bound

theorem ArrayFacts.abs_model {α : Type} [Abs α] {doc : Doc} {h : Heap} {raw : Val}
    {model : JArrayRef α} {n : Nat} {elem : Ty} {a : Arr} {xs : JArray α}
    (view : ArrayFacts doc h raw model n elem a xs) :
    Abs.abs (α := JArrayRef α) doc h raw = some model :=
  view.abs_raw.trans (congrArg some view.modelEq.symm)

theorem call_ready_identity (doc : Doc) (h : Heap) (root : LiveRoot) (n : Nat)
    (identity : root.value = .ref (some n)) (built : root.building = false)
    (ready : RootReady doc h root) : RootReady doc h ⟨.ref (some n),false,false⟩ := by
  rcases root with ⟨raw,nullable,building⟩
  change raw = _ at identity
  subst raw
  change building = false at built
  subst building
  exact ⟨Or.inr (by intro bad; cases bad),ready.2⟩

end Sem.Tv
