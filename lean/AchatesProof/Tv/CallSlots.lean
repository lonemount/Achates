import AchatesProof.Tv.StaticFrame
import AchatesProof.Tv.ReadFrame
import AchatesProof.Tv.CallSubtree

/-! The caller's slots need not be read by the callee. Its `keepsReads`
and execution frame preserve both cases. Shared value objects use the
separate value clause; slots themselves need no tree or identity relation. -/
namespace Sem.Tv
open Ir

theorem RootPath.call_slots {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc id entry receiver h st roots)
    {i : Nat} {root : LiveRoot} {raw : Val} (path : RootPath doc h roots i root raw) :
    ∀ n, fp doc h raw n → ¬ slotReach doc id h st n := by
  intro n reached
  exact forest.slots root (List.mem_of_getElem? path.occurrence) n
    ⟨path.reached n reached.1,reached.2⟩

theorem call_scalar_slots (doc : Doc) (id : String) (h : Heap) (st : Statics)
    (raw : Val) (scalar : scalarValue raw = true) :
    ∀ n, fp doc h raw n → ¬ slotReach doc id h st n :=
  fun n reached => False.elim (scalar_noReach h raw scalar n reached.1)

theorem Forest.call_receiver_slots {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc id entry receiver h st roots) (root : LiveRoot)
    (member : root ∈ roots) (building : root.building = true) (n : Nat)
    (actual : root.value = .ref (some n)) :
    ∀ x, some n = some x → ¬ slotReach doc id h st x := by
  intro x same
  cases Option.some.inj same
  exact forest.buildingSlots root member building n actual

theorem call_caller_slots_frame (doc : Doc) (caller id : String) (e : Entry)
    (after : Heap) (st : Statics) (value : Option Val) (receiver : Option Nat)
    (keeps : keepsReads doc id e (.ok (.fine (after,st,value))))
    (ctor : ∀ m, method doc id = some m → isCtor m = true →
      ∃ n, receiver = some n ∧ e.args[0]? = some (.ref (some n)))
    (outside : HeapFrame e.heap after (ProtectedScope doc id e))
    (located : SlotsLocated doc caller e.heap e.statics)
    (apart : ∀ v ∈ e.args, ∀ n, fp doc e.heap v n → ¬ slotReach doc caller e.heap e.statics n)
    (receiverApart : ∀ n, receiver = some n → ¬ slotReach doc caller e.heap e.statics n) :
    HeapFrame e.heap after (slotReach doc caller e.heap e.statics) := by
  intro n slot
  by_cases args : ∃ v ∈ e.args, reach e.heap v n
  · obtain ⟨v,hv,reached⟩ := args
    obtain ⟨obj,stored⟩ := located n slot
    have immutable : ¬ MutableAt doc e.heap n := fun mutable => apart v hv n ⟨reached,mutable⟩ slot
    cases obj with
    | arr elem values => exact False.elim (immutable (by simp only [MutableAt,stored]))
    | obj cls fields =>
      have isValue : valueClass doc cls = true := by
        cases hc : valueClass doc cls
        · exact False.elim (immutable (by simp only [MutableAt,stored,hc]))
        · rfl
      exact call_keepsValues doc id e after st value receiver keeps ctor n cls fields stored isValue
        (fun actual => receiverApart n actual slot)
  · exact call_outside_arguments doc id e after st value keeps outside n (located n slot)
      (by intro v hv reached; exact args ⟨v,hv,reached⟩)

theorem Forest.call_building_slots {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h after : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc id entry receiver h st roots)
    (frame : HeapFrame h after (slotReach doc id h st)) (root : LiveRoot)
    (member : root ∈ roots) (building : root.building = true) (n : Nat)
    (actual : root.value = .ref (some n)) : ¬ slotReach doc id after st n :=
  fun slot => forest.buildingSlots root member building n actual
    ((slotReach_frame doc id h after st frame n).mp slot)

theorem Forest.call_retained_slots {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h after : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc id entry receiver h st roots)
    (slots : HeapFrame h after (slotReach doc id h st)) (root : LiveRoot)
    (member : root ∈ roots) (frame : HeapFrame h after (reach h root.value)) :
    ∀ n, fp doc after root.value n → ¬ slotReach doc id after st n := by
  intro n reached slot
  exact forest.slots root member n ((fp_of_frame doc h after root.value frame n).mp reached)
    ((slotReach_frame doc id h after st slots n).mp slot)

/-- Changed roots use the executor's read-scope provenance. A full slot
frame carries their actual post-call identities back to stored caller slots;
mutable sharing with a callee input was already excluded at the call node. -/
theorem call_changed_slots (doc : Doc) (caller : String) (input : Entry)
    (after : Heap) (raw : Val)
    (located : SlotsLocated doc caller input.heap input.statics)
    (frame : HeapFrame input.heap after (slotReach doc caller input.heap input.statics))
    (apart : ∀ v ∈ input.args, ∀ n, fp doc input.heap v n →
      ¬ slotReach doc caller input.heap input.statics n)
    (safe : Avoids after (ReadScope input) raw) :
    ∀ n, fp doc after raw n → ¬ slotReach doc caller after input.statics n := by
  intro n footprint slot
  have prior := (slotReach_frame doc caller input.heap after input.statics frame n).mp slot
  apply safe n footprint.1
  refine ⟨located n prior,?_⟩
  intro v member reached
  have mutable : MutableAt doc input.heap n := by
    have later := footprint.2
    unfold MutableAt at *
    rw [frame n prior] at later
    exact later
  exact apart v member n ⟨reached,mutable⟩ prior

/-- An actual call argument either avoids caller slots, or has a checked
whole-reach frame, obtained for a scalar slot from its nonwritten row. -/
def CallSlotArg (doc : Doc) (caller : String) (e : Entry) (after : Heap) (raw : Val) : Prop :=
  (∀ n, fp doc e.heap raw n → ¬ slotReach doc caller e.heap e.statics n) ∨
    HeapFrame e.heap after (reach e.heap raw)

theorem call_slot_arg_apart (doc : Doc) (caller : String) (e : Entry) (after : Heap) (raw : Val)
    (apart : ∀ n, fp doc e.heap raw n → ¬ slotReach doc caller e.heap e.statics n) :
    CallSlotArg doc caller e after raw := Or.inl apart

theorem call_slot_arg_frame (doc : Doc) (caller : String) (e : Entry) (after : Heap) (raw : Val)
    (frame : HeapFrame e.heap after (reach e.heap raw)) :
    CallSlotArg doc caller e after raw := Or.inr frame

theorem call_caller_slots_frame_framed (doc : Doc) (caller id : String) (e : Entry)
    (after : Heap) (st : Statics) (value : Option Val) (receiver : Option Nat)
    (keeps : keepsReads doc id e (.ok (.fine (after,st,value))))
    (ctor : ∀ m, method doc id = some m → isCtor m = true →
      ∃ n, receiver = some n ∧ e.args[0]? = some (.ref (some n)))
    (outside : HeapFrame e.heap after (ProtectedScope doc id e))
    (located : SlotsLocated doc caller e.heap e.statics)
    (arguments : ∀ v ∈ e.args, CallSlotArg doc caller e after v)
    (receiverApart : ∀ n, receiver = some n → ¬ slotReach doc caller e.heap e.statics n) :
    HeapFrame e.heap after (slotReach doc caller e.heap e.statics) := by
  intro n slot
  by_cases args : ∃ v ∈ e.args, reach e.heap v n
  · obtain ⟨v,hv,reached⟩ := args
    by_cases mutable : MutableAt doc e.heap n
    · rcases arguments v hv with apart | framed
      · exact False.elim (apart n ⟨reached,mutable⟩ slot)
      · exact framed n reached
    · obtain ⟨obj,stored⟩ := located n slot
      cases obj with
      | arr elem values => exact False.elim (mutable (by simp only [MutableAt,stored]))
      | obj cls fields =>
        have isValue : valueClass doc cls = true := by
          cases hc : valueClass doc cls
          · exact False.elim (mutable (by simp only [MutableAt,stored,hc]))
          · rfl
        exact call_keepsValues doc id e after st value receiver keeps ctor n cls fields stored isValue
          (fun actual => receiverApart n actual slot)
  · exact call_outside_arguments doc id e after st value keeps outside n (located n slot)
      (by intro v hv reached; exact args ⟨v,hv,reached⟩)

def CallChangedSlotArg (doc : Doc) (caller : String) (e : Entry) (after : Heap)
    (raw arg : Val) : Prop :=
  (∀ n, fp doc e.heap arg n → ¬ slotReach doc caller e.heap e.statics n) ∨
    (HeapFrame e.heap after (reach e.heap arg) ∧ ∀ n, fp doc after raw n → ¬ fp doc after arg n)

theorem call_changed_slot_apart (doc : Doc) (caller : String) (e : Entry) (after : Heap) (raw arg : Val)
    (apart : ∀ n, fp doc e.heap arg n → ¬ slotReach doc caller e.heap e.statics n) :
    CallChangedSlotArg doc caller e after raw arg := Or.inl apart

theorem call_changed_slot_frame (doc : Doc) (caller : String) (e : Entry) (after : Heap) (raw arg : Val)
    (frame : HeapFrame e.heap after (reach e.heap arg))
    (apart : ∀ n, fp doc after raw n → ¬ fp doc after arg n) :
    CallChangedSlotArg doc caller e after raw arg := Or.inr ⟨frame,apart⟩

theorem call_changed_slots_framed (doc : Doc) (caller : String) (input : Entry)
    (after : Heap) (raw : Val)
    (located : SlotsLocated doc caller input.heap input.statics)
    (frame : HeapFrame input.heap after (slotReach doc caller input.heap input.statics))
    (arguments : ∀ v ∈ input.args, CallChangedSlotArg doc caller input after raw v)
    (safe : Avoids after (ReadScope input) raw) :
    ∀ n, fp doc after raw n → ¬ slotReach doc caller after input.statics n := by
  intro n footprint slot
  have prior := (slotReach_frame doc caller input.heap after input.statics frame n).mp slot
  apply safe n footprint.1
  refine ⟨located n prior,?_⟩
  intro v member reached
  have mutable : MutableAt doc input.heap n := by
    have later := footprint.2
    unfold MutableAt at *
    rw [frame n prior] at later
    exact later
  rcases arguments v member with apart | ⟨framed,apart⟩
  · exact apart n ⟨reached,mutable⟩ prior
  · exact apart n footprint ((fp_of_frame doc input.heap after v framed n).mpr ⟨reached,mutable⟩)

/-- The dropped callee rows still participate in its post-call separation. -/
theorem call_shape_rest_apart (doc : Doc) (h : Heap) (source : List Val)
    (roots : List LiveRoot) (rest : List Val)
    (pair : source.Pairwise (fun a b => ∀ n, fp doc h a n → ¬ fp doc h b n))
    (order : source.Perm (roots.map LiveRoot.value ++ rest))
    (root : LiveRoot) (arg : Val) (member : root ∈ roots) (dropped : arg ∈ rest) :
    ∀ n, fp doc h root.value n → ¬ fp doc h arg n := by
  have ordered := pair.perm order (fun apart n hb ha => apart n ha hb)
  exact (List.pairwise_append.mp ordered).2.2 root.value
    (List.mem_map.mpr ⟨root,member,rfl⟩) arg dropped

theorem call_slots_identity (doc : Doc) (id : String) (heap : Heap) (statics : Statics)
    (raw actual : Val) (same : raw = actual)
    (apart : ∀ n, fp doc heap raw n → ¬ slotReach doc id heap statics n) :
    ∀ n, fp doc heap actual n → ¬ slotReach doc id heap statics n := by
  rw [← same]
  exact apart

/-- The parent of a borrowed argument combines its unchanged exterior with
that argument's checked post-call slot separation. -/
theorem CallSubtree.call_slots {doc : Doc} {before after : Heap} {root child : Nat}
    (call : CallSubtree doc before after root child) (id : String) (statics : Statics)
    (typed : before.typed doc) (layout : valueLayout doc = true)
    (tree : Tree doc before (.ref (some root))) (toChild : Reach before root child)
    (notBack : ¬ Reach before child root)
    (frame : HeapFrame before after (slotReach doc id before statics))
    (old : ∀ n, fp doc before (.ref (some root)) n → ¬ slotReach doc id before statics n)
    (inside : ∀ n, fp doc after (.ref (some child)) n → ¬ slotReach doc id after statics n) :
    ∀ n, fp doc after (.ref (some root)) n → ¬ slotReach doc id after statics n := by
  intro n footprint slot
  rcases call.footprint typed layout tree toChild notBack n footprint with exterior | changed
  · exact old n ⟨exterior.1.1,exterior.2⟩
      ((slotReach_frame doc id before after statics frame n).mp slot)
  · exact inside n changed slot

theorem readScope_argument (entry : Entry) (raw : Val) (member : raw ∈ entry.args) :
    Avoids entry.heap (ReadScope entry) raw := fun _ reached scope => scope.2 raw member reached

theorem SlotAnchor.call_read_frame {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h after : Heap} {st : Statics} {roots : List LiveRoot}
    (anchor : SlotAnchor doc id entry receiver) (forest : Forest doc id entry receiver h st roots)
    (same : st = entry.statics) (frame : HeapFrame h after (slotReach doc id h st)) :
    HeapFrame h after (fun n => slotReach doc id entry.heap entry.statics n ∧
      ∀ v ∈ entry.args, ¬ reach entry.heap v n) := by
  rintro n ⟨slot,_⟩
  apply frame n
  rw [same]
  exact (slotReach_frame doc id entry.heap h entry.statics (anchor.frame forest) n).mpr slot

theorem SlotAnchor.slot_back {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (anchor : SlotAnchor doc id entry receiver) (forest : Forest doc id entry receiver h st roots)
    (same : st = entry.statics) :
    ∀ n, slotReach doc id h st n → slotReach doc id entry.heap entry.statics n := by
  intro n slot
  rw [same] at slot
  exact (slotReach_frame doc id entry.heap h entry.statics (anchor.frame forest) n).mp slot

end Sem.Tv
