import AchatesProof.Tv.AccessEntry
import AchatesProof.Tv.EntryState

/-! IR-spec 2.7 and 3.1: static keys and values at the extraction anchor.
These facts impose no identity, tree or separation condition on a slot. -/
namespace Sem.Tv
open Ir

/-- The field triple, including its exact descriptor. -/
def constantKey : Constant → FieldKey
  | .scalar cls name ty _ | .array cls name ty _ _ => ⟨cls,name,ty⟩

/-- Read the existing word, without strengthening its domain. -/
theorem entry_constants (doc : Doc) (id : String) (words : List Word) (entry : Entry)
    (word : Word.extractedConstants ∈ words) (assumes : A doc id words entry) :
    constantsAgree doc id entry := assumes _ word

theorem constant_scalar_slot (doc : Doc) (id : String) (entry : Entry)
    (cls name : String) (ty : Ty) (text : String)
    (agrees : constantsAgree doc id entry)
    (member : Constant.scalar cls name ty text ∈ doc.constants)
    (read : (⟨cls,name,ty⟩ : FieldKey) ∈ reads doc id) :
    ∃ value, evalConst doc ty text = some value ∧
      lookup entry.statics (⟨cls,name,ty⟩ : FieldKey) = some value :=
  (agrees _ member read).2

theorem constant_array_slot (doc : Doc) (id : String) (entry : Entry)
    (cls name : String) (ty : Ty) (root : Nat) (nodes : List ConstantArray)
    (agrees : constantsAgree doc id entry)
    (member : Constant.array cls name ty root nodes ∈ doc.constants)
    (read : (⟨cls,name,ty⟩ : FieldKey) ∈ reads doc id) :
    ∃ identity, lookup entry.statics (⟨cls,name,ty⟩ : FieldKey) = some (.ref (some identity)) ∧
      constantArrayAgrees entry.heap nodes (nodes.length + 1) ty root identity :=
  (agrees _ member read).2

theorem constant_scalar_value (doc : Doc) (id : String) (entry : Entry)
    (cls name : String) (ty : Ty) (text : String) (value : Val)
    (agrees : constantsAgree doc id entry)
    (member : Constant.scalar cls name ty text ∈ doc.constants)
    (read : (⟨cls,name,ty⟩ : FieldKey) ∈ reads doc id)
    (evaluated : evalConst doc ty text = some value) :
    lookup entry.statics (⟨cls,name,ty⟩ : FieldKey) = some value := by
  obtain ⟨raw,hr,slot⟩ := constant_scalar_slot doc id entry cls name ty text agrees member read
  have same : raw = value := Option.some.inj (hr.symm.trans evaluated)
  simpa only [same] using slot

/-- A recorded array supplies a real stored root even if its children or
another slot reuse the same identity. Heap typing locates every descendant. -/
theorem constant_array_located (doc : Doc) (heap : Heap) (nodes : List ConstantArray)
    (fuel : Nat) (ty : Ty) (root identity : Nat) (typed : heap.typed doc)
    (agrees : constantArrayAgrees heap nodes fuel ty root identity) :
    Located heap (.ref (some identity)) := by
  cases fuel with
  | zero => cases agrees
  | succ fuel =>
    obtain ⟨_,_,_,_,_,_,_,stored,_⟩ := agrees
    exact located_of_stored doc heap identity _ typed stored

/-- Literal constants have no reachable heap identity. -/
theorem evalConst_located (doc : Doc) (heap : Heap) (ty : Ty) (text : String)
    (value : Val) (evaluated : evalConst doc ty text = some value) : Located heap value := by
  cases value <;> try { intro n reached; cases reached }
  case ref reference =>
    have null := evalConst_reference doc ty text reference evaluated
    subst reference
    intro n reached
    cases reached

def constantsCoverReads (doc : Doc) (id : String) : Bool :=
  (reads doc id).all fun key => doc.constants.any fun c => decide (constantKey c = key)

/-- The document's finite key check is independent of the entry heap.
Together with the existing word it locates every read slot, without asking
any slot to be an ownership root or to have a tree-shaped heap. -/
theorem slotsLocated_constants (doc : Doc) (id : String) (entry : Entry)
    (typed : entry.heap.typed doc) (agrees : constantsAgree doc id entry)
    (covered : constantsCoverReads doc id = true) :
    SlotsLocated doc id entry.heap entry.statics := by
  rintro n ⟨key,member,value,stored,reached⟩
  have found := List.all_eq_true.mp covered key member
  obtain ⟨c,hc,same⟩ := List.any_eq_true.mp found
  have same : constantKey c = key := of_decide_eq_true same
  subst key
  cases c with
  | scalar cls name ty text =>
    obtain ⟨raw,evaluated,slot⟩ := (agrees _ hc member).2
    have same : raw = value := Option.some.inj (slot.symm.trans stored)
    subst raw
    exact evalConst_located doc entry.heap ty text value evaluated n reached
  | array cls name ty root nodes =>
    obtain ⟨identity,slot,row⟩ := (agrees _ hc member).2
    have same : value = .ref (some identity) := Option.some.inj (stored.symm.trans slot)
    subst value
    exact constant_array_located doc entry.heap nodes _ ty root identity typed row n reached

/-- Whole-assignment static reads check the raw descriptor before widening. -/
theorem read_static (doc : Doc) (state : St) (cls name : String) (ty : Ty)
    (raw value : Val) (slot : lookup state.statics (⟨cls,name,ty⟩ : FieldKey) = some raw)
    (typed : accepts doc state.heap ty raw = true) (wide : fieldRead raw = some value) :
    readPlace doc state (.static cls name ty) = some value := by
  simp [readPlace,slot,typed,wide]

end Sem.Tv
