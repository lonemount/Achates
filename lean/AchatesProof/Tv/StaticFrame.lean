import AchatesProof.Tv.StaticArray
import AchatesProof.Tv.CallExit
import AchatesProof.Tv.CallRetained

/-! The entry forest licenses a full frame of the read slots, including
immutable objects shared with arguments. No ownership shape is asked of a
slot itself. The current forest supplies the two preservation clauses. -/
namespace Sem.Tv
open Ir

structure SlotAnchor (doc : Doc) (id : String) (entry : Entry)
    (receiver : Option Nat) : Prop where
  located : SlotsLocated doc id entry.heap entry.statics
  apart : ∀ v ∈ entry.args, ∀ n, fp doc entry.heap v n →
    ¬ slotReach doc id entry.heap entry.statics n
  receiverApart : ∀ n, receiver = some n →
    ¬ slotReach doc id entry.heap entry.statics n

theorem slotAnchor_entry (doc : Doc) (id : String) (entry : Entry)
    (receiver : Option Nat) (roots : List LiveRoot)
    (forest : Forest doc id entry receiver entry.heap entry.statics roots)
    (args : roots.map LiveRoot.value = entry.args)
    (located : SlotsLocated doc id entry.heap entry.statics)
    (building : ∀ n, receiver = some n →
      ∃ r ∈ roots, r.building = true ∧ r.value = .ref (some n)) :
    SlotAnchor doc id entry receiver := by
  refine ⟨located,?_,?_⟩
  · intro v member n reached
    obtain ⟨r,hr,rfl⟩ := List.mem_map.mp (args ▸ member)
    exact forest.slots r hr n reached
  · intro n actual
    obtain ⟨r,hr,hb,hv⟩ := building n actual
    exact forest.buildingSlots r hr hb n hv

theorem slotAnchor_ordinary (doc : Doc) (id : String) (entry : Entry)
    (roots : List LiveRoot)
    (forest : Forest doc id entry none entry.heap entry.statics roots)
    (args : roots.map LiveRoot.value = entry.args)
    (located : SlotsLocated doc id entry.heap entry.statics) :
    SlotAnchor doc id entry none :=
  slotAnchor_entry doc id entry none roots forest args located (by intro _ h; cases h)

theorem slotAnchor_constructor (doc : Doc) (id : String) (entry : Entry)
    (receiver : Nat) (raw : Val) (roots : List LiveRoot)
    (forest : Forest doc id entry (some receiver) entry.heap entry.statics
      (⟨raw,false,true⟩::roots))
    (args : (⟨raw,false,true⟩::roots).map LiveRoot.value = entry.args)
    (located : SlotsLocated doc id entry.heap entry.statics)
    (actual : raw = .ref (some receiver)) :
    SlotAnchor doc id entry (some receiver) := by
  apply slotAnchor_entry doc id entry (some receiver) _ forest args located
  intro n same
  have same := Option.some.inj same
  subst n
  exact ⟨⟨raw,false,true⟩,List.mem_cons_self,rfl,actual⟩

theorem SlotAnchor.frame {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {heap : Heap} {statics : Statics} {roots : List LiveRoot}
    (anchor : SlotAnchor doc id entry receiver)
    (forest : Forest doc id entry receiver heap statics roots) :
    HeapFrame entry.heap heap (slotReach doc id entry.heap entry.statics) := by
  intro n slot
  by_cases args : ∃ v ∈ entry.args, reach entry.heap v n
  · obtain ⟨v,hv,reached⟩ := args
    obtain ⟨obj,stored⟩ := anchor.located n slot
    have immutable : ¬ MutableAt doc entry.heap n :=
      fun mutable => anchor.apart v hv n ⟨reached,mutable⟩ slot
    cases obj with
    | arr elem values => exact False.elim (immutable (by simp only [MutableAt,stored]))
    | obj cls fields =>
      have value : valueClass doc cls = true := by
        cases hc : valueClass doc cls
        · exact False.elim (immutable (by simp only [MutableAt,stored,hc]))
        · rfl
      exact forest.values n cls fields stored value (fun actual => anchor.receiverApart n actual slot)
  · exact forest.reads n ⟨slot,by intro v hv reached; exact args ⟨v,hv,reached⟩⟩

theorem SlotAnchor.reach_frame {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {heap : Heap} {statics : Statics} {roots : List LiveRoot}
    (anchor : SlotAnchor doc id entry receiver)
    (forest : Forest doc id entry receiver heap statics roots)
    (key : FieldKey) (raw : Val) (read : key ∈ reads doc id)
    (slot : lookup entry.statics key = some raw) :
    HeapFrame entry.heap heap (reach entry.heap raw) :=
  fun n reached => anchor.frame forest n ⟨key,read,raw,slot,reached⟩

theorem constantArrayAgrees_frame (before after : Heap) (nodes : List ConstantArray)
    (fuel : Nat) (ty : Ty) (root identity : Nat)
    (agrees : constantArrayAgrees before nodes fuel ty root identity)
    (frame : HeapFrame before after (reach before (.ref (some identity)))) :
    constantArrayAgrees after nodes fuel ty root identity := by
  induction fuel generalizing ty root identity with
  | zero => exact False.elim agrees
  | succ fuel ih =>
    obtain ⟨node,member,named,tag,elem,a,type,stored,valid,length,values⟩ := agrees
    refine ⟨node,member,named,tag,elem,a,type,(frame identity Reach.refl).trans stored,valid,length,?_⟩
    intro i x selected
    have row := values i x selected
    cases x with
    | scalar text => exact row
    | ref child =>
      obtain ⟨next,slot,childValue⟩ := row
      refine ⟨next,slot,ih elem child next childValue ?_⟩
      intro n reached
      exact frame n (reach_array_value_sub before identity elem a (.ref (some next)) stored
        (List.mem_of_getElem? slot) n reached)

/-- Restrict the caller's original value agreement to the callee's actual
read set, at the current heap. A slot's identity is never compared with a
record identity, nor is a slot tree assumed. -/
theorem SlotAnchor.callee_constants {doc : Doc} {caller : String} {entry : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (anchor : SlotAnchor doc caller entry receiver) (forest : Forest doc caller entry receiver h st roots)
    (agrees : constantsAgree doc caller entry) (same : st = entry.statics)
    (id : String) (input : Entry) (heap : input.heap = h) (statics : input.statics = st)
    (subset : ∀ key ∈ reads doc id, key ∈ reads doc caller) : constantsAgree doc id input := by
  intro c member
  dsimp only
  intro read
  have old := agrees c member (subset _ read)
  rw [statics,same]
  refine ⟨old.1,?_⟩
  cases c with
  | scalar cls name ty text => exact old.2
  | array cls name ty root nodes =>
    obtain ⟨n,slot,value⟩ := old.2
    refine ⟨n,slot,?_⟩
    rw [heap]
    exact constantArrayAgrees_frame entry.heap h nodes (nodes.length+1) ty root n value
      (anchor.reach_frame forest ⟨cls,name,ty⟩ (.ref (some n)) (subset _ read) slot)

/-- A descriptor-checked entry slot, indexed separately from mutable roots. -/
structure StaticValue (doc : Doc) (id : String) (entry : Entry)
    (key : FieldKey) (raw : Val) : Prop where
  read : key ∈ reads doc id
  slot : lookup entry.statics key = some raw
  accepted : accepts doc entry.heap key.ty raw = true

theorem StaticValue.current {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {heap : Heap} {statics : Statics} {roots : List LiveRoot}
    {key : FieldKey} {raw : Val} (value : StaticValue doc id entry key raw)
    (anchor : SlotAnchor doc id entry receiver)
    (forest : Forest doc id entry receiver heap statics roots)
    (same : statics = entry.statics) :
    lookup statics key = some raw ∧ accepts doc heap key.ty raw = true := by
  refine ⟨same ▸ value.slot,?_⟩
  rw [accepts_frame doc entry.heap heap key.ty raw
    (anchor.reach_frame forest key raw value.read value.slot)]
  exact value.accepted

end Sem.Tv
