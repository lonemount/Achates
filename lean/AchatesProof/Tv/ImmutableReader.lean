import AchatesProof.Tv.Readiness

/-! Immutable reach certificates follow successful ordinary library readers.
Every declaring field is accounted for, and every node branch requires its
actual payload reader. A tag alone supplies no field contents. -/
namespace Sem.Tv
open Ir

def ReaderImmutable (doc : Doc) (α : Type) [Abs α] : Prop :=
  ∀ h v model, h.typed doc → Abs.abs (α := α) doc h v = some model →
    ImmutableReach doc h v

theorem abstract_reader_immutable {α : Type} [Abs α] (doc : Doc) (h : Heap)
    (v : Val) (model : α) (nullable : Bool) (reader : ReaderImmutable doc α)
    (typed : h.typed doc) (row : abstract doc h nullable v = some model) :
    ImmutableReach doc h v := by
  by_cases null : v = .ref none
  · subst v; intro n reached; cases reached
  · have test : (v == .ref none) = false := by
      cases v <;> try rfl
      rename_i identity
      cases identity with
      | none => exact False.elim (null rfl)
      | some n => rfl
    exact reader h v model typed (by simpa [abstract,test] using row)

theorem readerImmutable_I (doc : Doc) : ReaderImmutable doc JInt := by
  intro h v model _ row
  cases v <;> simp_all [Abs.abs,ImmutableReach,reach]

theorem readerImmutable_J (doc : Doc) : ReaderImmutable doc JLong := by
  intro h v model _ row
  cases v <;> simp_all [Abs.abs,ImmutableReach,reach]

theorem readerImmutable_Z (doc : Doc) : ReaderImmutable doc Bool := by
  intro h v model _ row
  cases v <;> simp_all [Abs.abs,ImmutableReach,reach]

theorem readerImmutable_B (doc : Doc) : ReaderImmutable doc JByte := by
  intro h v model _ row
  cases v <;> simp_all [Abs.abs,ImmutableReach,reach]

theorem readerImmutable_S (doc : Doc) : ReaderImmutable doc JShort := by
  intro h v model _ row
  cases v <;> simp_all [Abs.abs,ImmutableReach,reach]

def ImmutableField (doc : Doc) (h : Heap) (fields : List (InstanceKey × Val))
    (decl : InstanceKey × Field) : Prop :=
  ∃ v, lookup fields decl.1 = some v ∧ ImmutableReach doc h v

def ImmutableFields (doc : Doc) (h : Heap) (fields : List (InstanceKey × Val))
    (decls : List (InstanceKey × Field)) : Prop :=
  ∀ decl ∈ decls, ImmutableField doc h fields decl

theorem immutableFields_nil (doc : Doc) (h : Heap) (fields : List (InstanceKey × Val)) :
    ImmutableFields doc h fields [] := by intro _ member; cases member

theorem immutableFields_cons (doc : Doc) (h : Heap) (fields : List (InstanceKey × Val))
    (decl : InstanceKey × Field) (decls : List (InstanceKey × Field))
    (head : ImmutableField doc h fields decl) (tail : ImmutableFields doc h fields decls) :
    ImmutableFields doc h fields (decl::decls) := by
  intro d member
  rcases List.mem_cons.mp member with rfl | member
  · exact head
  · exact tail d member

theorem immutableField_reader {α : Type} [Abs α] (doc : Doc) (h : Heap)
    (fields : List (InstanceKey × Val)) (key : InstanceKey) (field : Field)
    (v : Val) (model : α) (reader : ReaderImmutable doc α) (typed : h.typed doc)
    (slot : lookup fields key = some v)
    (row : abstract doc h field.nullable v = some model) :
    ImmutableField doc h fields (key,field) :=
  ⟨v,slot,abstract_reader_immutable doc h v model field.nullable reader typed row⟩

theorem object_immutable_fields (doc : Doc) (h : Heap) (v : Val) (root : Nat) (cls : String)
    (fields : List (InstanceKey × Val)) (decls : List (InstanceKey × Field))
    (raw : v = .ref (some root)) (typed : h.typed doc) (stored : h.get root = some (.obj cls fields))
    (value : valueClass doc cls = true) (selected : fieldsOf doc cls = some decls)
    (immutable : ImmutableFields doc h fields decls) : ImmutableReach doc h v := by
  subst v
  intro n reached
  rcases reach_first h root n reached with rfl | ⟨slot,child,edge,tail⟩
  · exact ⟨cls,fields,stored,value⟩
  · cases slot with
    | elem i => simp [Edge,stored] at edge
    | field key =>
      simp only [Edge,stored] at edge
      have keys := (fieldsTyped_complete doc h cls fields decls
        (typed_get doc h root _ typed stored).2 selected).1
      have member : key ∈ decls.map Prod.fst := by
        rw [← keys]
        exact List.mem_map.mpr ⟨(key,.ref (some child)),lookup_mem fields key _ edge,rfl⟩
      obtain ⟨⟨k,f⟩,member,eq⟩ := List.mem_map.mp member
      change k = key at eq
      subst k
      obtain ⟨v,slot,hi⟩ := immutable (key,f) member
      have eq := Option.some.inj (slot.symm.trans edge)
      subst v
      exact hi n tail

theorem node_immutable_none {α : Type} (doc : Doc) (h : Heap) (raw : Val)
    (model : α) (row : (none : Option α) = some model) :
    ImmutableReach doc h raw := by cases row

theorem nodeBranch_immutable {α β : Type} [Abs (Option β)] (doc : Doc) (h : Heap)
    (raw : Val) (inject : β → α) (reader : ReaderImmutable doc (Option β))
    (typed : h.typed doc) (model : Option α)
    (row : nodeBranch (Abs.abs (α := Option β) doc h raw) inject = some model) :
    ImmutableReach doc h raw := by
  cases source : Abs.abs (α := Option β) doc h raw with
  | none => simp [nodeBranch,source] at row
  | some payload =>
    cases payload with
    | none => simp [nodeBranch,source] at row
    | some payload => exact reader h raw (some payload) typed source

theorem node_immutable_if {α : Type} (doc : Doc) (h : Heap) (raw : Val)
    (test : Bool) (left right : Option α)
    (hl : ∀ model, left = some model → ImmutableReach doc h raw)
    (hr : ∀ model, right = some model → ImmutableReach doc h raw)
    (model : α) (row : (if test then left else right) = some model) :
    ImmutableReach doc h raw := by
  split at row
  · exact hl model row
  · exact hr model row

theorem nodeRead_immutable {α : Type} (doc : Doc) (h : Heap) (raw : Val)
    (decode : String → Option α)
    (law : ∀ actual model, decode actual = some model → ImmutableReach doc h raw)
    (model : α) (row : nodeRead h raw decode = some model) :
    ImmutableReach doc h raw := by
  cases raw with
  | ref identity =>
    cases identity with
    | none => cases row
    | some n =>
      cases stored : h.get n with
      | none => simp [nodeRead,stored] at row
      | some object =>
        cases object with
        | arr _ _ => simp [nodeRead,stored] at row
        | obj actual _ => exact law actual model (by simpa [nodeRead,stored] using row)
  | int _ | long _ | bool _ | byte _ | short _ | char _ => cases row

end Sem.Tv
