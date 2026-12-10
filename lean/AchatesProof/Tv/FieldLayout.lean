import AchatesProof.Tv.ReadView

/-! A typed object has exactly its declared field keys in record order.
Expose a finite value spine once, without assuming unique keys or replacing
raw identities by model values. Stores can then keep a bounded field list. -/
namespace Sem.Tv
open Ir

def canonicalFields : List InstanceKey → List (InstanceKey × Val) → List (InstanceKey × Val)
  | [],_ => []
  | key::keys,fields =>
    (key,(fields.head?.map Prod.snd).getD (.int 0)) :: canonicalFields keys fields.tail

theorem canonicalFields_eq (keys : List InstanceKey) (fields : List (InstanceKey × Val))
    (same : fields.map Prod.fst = keys) : canonicalFields keys fields = fields := by
  induction keys generalizing fields with
  | nil =>
    cases fields with
    | nil => rfl
    | cons kv rest => cases same
  | cons key keys ih =>
    cases fields with
    | nil => cases same
    | cons kv rest =>
      obtain ⟨head,tailEq⟩ := List.cons.inj same
      have tail := ih rest tailEq
      obtain ⟨k,v⟩ := kv
      change k = key at head
      simp only [canonicalFields,List.head?_cons,Option.map_some,Option.getD_some,List.tail_cons,tail]
      rw [head]

theorem typed_object_keys (doc : Doc) (h : Heap) (n : Nat) (actual : String)
    (fields : List (InstanceKey × Val)) (decls : List (InstanceKey × Field))
    (typed : h.typed doc) (stored : h.get n = some (.obj actual fields))
    (selected : fieldsOf doc actual = some decls) :
    fields.map Prod.fst = decls.map Prod.fst := by
  exact (fieldsTyped_complete doc h actual fields decls
    (typed_get doc h n _ typed stored).2 selected).1

theorem object_fields_eq (h : Heap) (raw : Val) (cls : String) (n : Nat)
    (fields current : List (InstanceKey × Val)) (same : current = fields)
    (view : ObjectFacts h raw cls n fields) : ObjectFacts h raw cls n current := by
  rw [same]; exact view

theorem field_fields_eq (doc : Doc) (h : Heap) (fields current : List (InstanceKey × Val))
    (cls name : String) (field : Field) (value : Val) (same : current = fields)
    (view : FieldFacts doc h fields cls name field value) :
    FieldFacts doc h current cls name field value := by
  rw [same]; exact view

end Sem.Tv
