import AchatesProof.Tv.StoreBoundary
import AchatesProof.Tv.Allocation
import AchatesProof.Tv.Subtree
import AchatesProof.Tv.NestedTyping

/-! Reference results require both a current forest occurrence and provenance
against the original entry. A constructor returns its original receiver;
ordinary reference returns must justify their own footprint separately. -/
namespace Sem.Tv
open Ir

def ResultOrigin (doc : Doc) (m : Method) (e : Entry) (h : Heap) (v : Val) : Prop :=
  ∀ n, fp doc h v n →
    (∀ a ∈ declaredArgs m e, ¬ reach e.heap a n) ∧
    ¬ slotReach doc m.id e.heap e.statics n

theorem resultOrigin_ctor (doc : Doc) (m : Method) (e : Entry) (v : Val)
    (hm : method doc m.id = some m) (hc : isCtor m = true)
    (entry : ctorEntry doc m.id e) (raw : e.args[0]? = some v) :
    ResultOrigin doc m e e.heap v := by
  simp only [ctorEntry,hm,hc,Bool.not_true,Bool.false_eq_true,ite_false] at entry
  obtain ⟨n,actual,fields,arg,_,_,_,_,_,apart,slots⟩ := entry
  have same : v = .ref (some n) := Option.some.inj (raw.symm.trans arg)
  subst v
  intro x footprint
  refine ⟨?_,slots x footprint⟩
  intro a member reached
  have member : a ∈ e.args.drop 1 := by simpa only [declaredArgs,hc,ite_true] using member
  exact apart a member x footprint ⟨reached,footprint.2⟩

/-- Absence from the original heap proves freshness only with located entry
arguments and read slots. A counter or model value alone proves neither. -/
theorem resultOrigin_fresh (doc : Doc) (m : Method) (e : Entry) (h : Heap) (v : Val)
    (fresh : ∀ n, fp doc h v n → e.heap.get n = none)
    (args : ∀ a ∈ declaredArgs m e, Located e.heap a)
    (slots : SlotsLocated doc m.id e.heap e.statics) : ResultOrigin doc m e h v := by
  intro n footprint
  have absent := fresh n footprint
  constructor
  · intro a member reached
    obtain ⟨obj,stored⟩ := args a member n reached
    rw [absent] at stored
    cases stored
  · intro reached
    obtain ⟨obj,stored⟩ := slots n reached
    rw [absent] at stored
    cases stored

theorem resultOrigin_leaf (doc : Doc) (m : Method) (e : Entry) (h : Heap) (n : Nat) (obj : Obj)
    (stored : h.get n = some obj) (leaf : LeafObject obj) (absent : e.heap.get n = none)
    (args : ∀ a ∈ declaredArgs m e, Located e.heap a)
    (slots : SlotsLocated doc m.id e.heap e.statics) :
    ResultOrigin doc m e h (.ref (some n)) := by
  apply resultOrigin_fresh doc m e h (.ref (some n)) _ args slots
  intro x footprint
  have same := leaf_reach h n x obj stored leaf footprint.1
  subst x
  exact absent

theorem ResultOrigin.fp_back {doc : Doc} {m : Method} {e : Entry} {h h' : Heap} {v : Val}
    (origin : ResultOrigin doc m e h v)
    (back : ∀ n, fp doc h' v n → fp doc h v n) : ResultOrigin doc m e h' v :=
  fun n footprint => origin n (back n footprint)

/-- Scalar stores preserve the reference graph and the dynamic object tag.
This carries origin, independently of the updated abstraction row. -/
theorem ResultOrigin.scalar_store {doc : Doc} {m : Method} {e : Entry} {h : Heap} {v : Val}
    (origin : ResultOrigin doc m e h v) (target : Nat) (before after : Obj)
    (stored : h.get target = some before) (tag : SameTag before after)
    (edges : ∀ a slot b, Edge (h.set target after) a slot b ↔ Edge h a slot b) :
    ResultOrigin doc m e (h.set target after) v := by
  apply origin.fp_back
  intro n footprint
  exact ⟨(val_reach_of_edges h (h.set target after) edges v n).mp footprint.1,
    (set_mutable doc h target before after stored tag n).mp footprint.2⟩

theorem ResultOrigin.scalar_set {doc : Doc} {m : Method} {e : Entry} {h : Heap} {v : Val}
    (origin : ResultOrigin doc m e h v) (target : Nat) (before after : Obj)
    (stored : h.get target = some before) (tags : TagsPreserved h (h.set target after))
    (edges : ∀ a slot b, Edge (h.set target after) a slot b ↔ Edge h a slot b) :
    ResultOrigin doc m e (h.set target after) v := by
  obtain ⟨actual,found,tag⟩ := tags target before stored
  have same : actual = after := Option.some.inj
    (found.symm.trans (heap_get_set_same h target before after stored))
  subst actual
  exact origin.scalar_store target before after stored tag edges

theorem unchanged_parameter_receiver {α : Type} [Abs α] (doc : Doc) (m : Method)
    (entry : Entry) (h : Heap) (writes : List Nat) (i : Nat)
    (ctor : isCtor m = true) (index : i = 0) :
    ∀ p v, (ordinaryParams m)[i]? = some p → entry.args[i]? = some v →
      p.ty.isRef = true → i ∉ writes → (isCtor m = false ∨ i ≠ 0) →
      abstract (α := α) doc h p.nullable v = abstract doc entry.heap p.nullable v := by
  intro _ _ _ _ _ _ ordinary
  rcases ordinary with ordinary | ordinary
  · rw [ctor] at ordinary; cases ordinary
  · exact False.elim (ordinary index)

theorem result_values_entry_args (m : Method) (e : Entry) (values : List Val)
    (roots : List LiveRoot) (v : Val) (args : e.args = values)
    (selected : roots.map LiveRoot.value = (if isCtor m then values.drop 1 else values) ++ [v]) :
    roots.map LiveRoot.value = declaredArgs m e ++ [v] := by
  simpa only [declaredArgs,args] using selected

theorem Forest.prefix {doc : Doc} {id : String} {e : Entry} {receiver : Option Nat}
    {h : Heap} {st : Statics} {roots rest : List LiveRoot}
    (forest : Forest doc id e receiver h st (roots ++ rest)) :
    Forest doc id e receiver h st roots :=
  forest.restrict (List.sublist_append_left roots rest)

/-- Selection and permutation preserve occurrences, including equal-valued
immutable arguments. The result must have a separate selected occurrence. -/
theorem shape_forest_result (doc : Doc) (m : Method) (e : Entry)
    (receiver : Option Nat) (h : Heap) (st : Statics) (roots : List LiveRoot) (v : Val)
    (values : roots.map LiveRoot.value = declaredArgs m e ++ [v])
    (forest : Forest doc m.id e receiver h st roots)
    (origin : ResultOrigin doc m e h v)
    (slots : ∀ n, slotReach doc m.id h st n → slotReach doc m.id e.heap e.statics n) :
    shape doc m e h st (some v) := by
  simp only [shape,Option.toList_some]
  refine ⟨?_,?_,?_,?_⟩
  · rw [← values]
    intro a member
    obtain ⟨r,hr,rfl⟩ := List.mem_map.mp member
    exact forest.trees r hr
  · rw [← values]
    exact List.pairwise_map.mpr (forest.apart.imp fun apart => apart.1)
  · intro r member n footprint
    have same : r = v := by simpa using member
    subst r
    exact origin n footprint
  · intro _ _ n _ reached
    exact slots n reached

theorem shape_ctor_entry_arg (doc : Doc) (m : Method) (e : Entry) (h : Heap) (st : Statics)
    (v : Val) (returned : Option Val) (ctor : isCtor m = true)
    (arg : e.args[0]? = some v) (resultShape : shape doc m e h st (some v)) :
    shape doc m e h st (if isCtor m then e.args[0]? else returned) := by
  simpa only [ctor,ite_true,arg] using resultShape

/-- The constructor exception in keepsReads must name the actual receiver.
The shape premise is the unchanged statement's result shape, never a model
equality or a property of a parent storage record alone. -/
theorem resultRel_forest_shape {F : Type} [Fn F] (doc : Doc) (m : Method) (e : Entry)
    (writes : List Nat) (receiver : Option Nat) (h : Heap) (st : Statics)
    (returned : Option Val) (roots : List LiveRoot) (cs : List Component) (model : Fn.Result F)
    (hm : method doc m.id = some m) (forest : Forest doc m.id e receiver h st roots)
    (receiverSound : ∀ n, receiver = some n → isCtor m = true ∧ e.args[0]? = some (.ref (some n)))
    (components : Sem.components m writes e returned = some cs)
    (rows : AbsRes.agrees doc h cs model)
    (unchanged : Fn.unchangedAt (F := F) doc m e h writes 0)
    (resultShape : shape doc m e h st (if isCtor m then e.args[0]? else returned)) :
    Reference.ResultRel (F := F) doc m.id writes e (.fine (h,st,returned)) model := by
  refine ⟨⟨m,cs,hm,components,rows,unchanged,resultShape⟩,?_⟩
  exact forest.keepsReads (fun n hn => ⟨m,hm,receiverSound n hn⟩) returned

theorem receiver_sound_none (m : Method) (e : Entry) :
    ∀ n, none = some n → isCtor m = true ∧ e.args[0]? = some (.ref (some n)) := by
  intro _ impossible; cases impossible

theorem receiver_sound_some (m : Method) (e : Entry) (receiver : Nat)
    (ctor : isCtor m = true) (arg : e.args[0]? = some (.ref (some receiver))) :
    ∀ n, some receiver = some n → isCtor m = true ∧ e.args[0]? = some (.ref (some n)) := by
  intro n same
  have same := Option.some.inj same
  subst n
  exact ⟨ctor,arg⟩

/-- Decode the constructor exception against the actual raw entry value.
The receiver witness and the object's abstraction witness need not be the
same local constant; their identities agree through entry position zero. -/
theorem receiver_at_identity (e : Entry) (receiver target : Nat) (raw : Val)
    (received : e.args[0]? = some (.ref (some receiver)))
    (selected : e.args[0]? = some raw) (identity : raw = .ref (some target)) :
    some receiver = some target := by
  rw [identity] at selected
  have same := Option.some.inj (received.symm.trans selected)
  cases same
  rfl

theorem ArrayFacts.return_accepts {α : Type} [Abs α] {doc : Doc} {h : Heap}
    {raw : Val} {model : JArrayRef α} {n : Nat} {elem : Ty} {a : Arr} {xs : JArray α}
    (view : ArrayFacts doc h raw model n elem a xs) (expected : Ty)
    (same : elem = expected) (shape : (Ty.arr expected).arrayShape.isNone = false) :
    accepts doc h (.arr expected) raw = true := by
  subst expected
  rw [view.raw]
  simp [accepts,shape,view.stored,view.typeOk,ty_beq_self]

theorem ObjectFacts.return_accepts {h : Heap} {raw : Val} {cls : String} {n : Nat}
    {fields : List (InstanceKey × Val)} (view : ObjectFacts h raw cls n fields)
    (doc : Doc) (expected : String) (declared : (findClass doc expected).isNone = false)
    (sub : (subclass doc cls expected).getD false = true) :
    accepts doc h (.cls expected) raw = true := by
  rw [view.raw]
  simp [accepts,declared,view.stored,sub]

theorem finish_return_reference (doc : Doc) (m : Method) (state : St) (v : Val)
    (reference : m.ret.ty.isRef = true) (accepted : accepts doc state.heap m.ret.ty v = true) :
    finish doc m state (.ret (some v)) = .ok (.fine (state.heap,state.statics,some v)) := by
  cases ty : m.ret.ty <;> simp_all [finish,returnOk,Ty.isRef]

end Sem.Tv
