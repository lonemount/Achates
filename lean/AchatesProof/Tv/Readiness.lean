import AchatesProof.Tv.ReadView
import AchatesProof.Tv.Array
import AchatesProof.Tv.CallEntry
import AchatesProof.Tv.ClosedTree

/-! Readiness comes from the library reader, independently of ownership.
Only the immediate fields of a building receiver may be placeholders. A
nullable field still requires ordinary readiness below every nonnull child. -/
namespace Sem.Tv
open Ir

def ReaderReady (doc : Doc) (α : Type) [Abs α] : Prop :=
  ∀ h v model, h.typed doc → Abs.abs (α := α) doc h v = some model →
    v ≠ .ref none ∧ nonnullReach doc h v

theorem node_ready_none {α : Type} (doc : Doc) (h : Heap) (raw : Val)
    (model : α) (row : (none : Option α) = some model) :
    raw ≠ .ref none ∧ nonnullReach doc h raw := by cases row

theorem nodeBranch_ready {α β : Type} [Abs (Option β)] (doc : Doc) (h : Heap)
    (raw : Val) (inject : β → α) (ready : ReaderReady doc (Option β))
    (typed : h.typed doc) (model : Option α)
    (row : nodeBranch (Abs.abs (α := Option β) doc h raw) inject = some model) :
    raw ≠ .ref none ∧ nonnullReach doc h raw := by
  cases source : Abs.abs (α := Option β) doc h raw with
  | none => simp [nodeBranch,source] at row
  | some payload =>
    cases payload with
    | none => simp [nodeBranch,source] at row
    | some payload => exact ready h raw (some payload) typed source

theorem node_ready_if {α : Type} (doc : Doc) (h : Heap) (raw : Val)
    (test : Bool) (left right : Option α)
    (hl : ∀ model, left = some model → raw ≠ .ref none ∧ nonnullReach doc h raw)
    (hr : ∀ model, right = some model → raw ≠ .ref none ∧ nonnullReach doc h raw)
    (model : α) (row : (if test then left else right) = some model) :
    raw ≠ .ref none ∧ nonnullReach doc h raw := by
  split at row
  · exact hl model row
  · exact hr model row

theorem nodeRead_ready {α : Type} (doc : Doc) (h : Heap) (raw : Val)
    (decode : String → Option α)
    (law : ∀ actual model, decode actual = some model →
      raw ≠ .ref none ∧ nonnullReach doc h raw)
    (model : α) (row : nodeRead h raw decode = some model) :
    raw ≠ .ref none ∧ nonnullReach doc h raw := by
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

theorem readerReady_I (doc : Doc) : ReaderReady doc JInt := by
  intro h v model _ row
  cases v <;> simp_all [Abs.abs,nonnullReach,reach]

theorem readerReady_J (doc : Doc) : ReaderReady doc JLong := by
  intro h v model _ row
  cases v <;> simp_all [Abs.abs,nonnullReach,reach]

theorem readerReady_Z (doc : Doc) : ReaderReady doc Bool := by
  intro h v model _ row
  cases v <;> simp_all [Abs.abs,nonnullReach,reach]

theorem readerReady_B (doc : Doc) : ReaderReady doc JByte := by
  intro h v model _ row
  cases v <;> simp_all [Abs.abs,nonnullReach,reach]

theorem readerReady_S (doc : Doc) : ReaderReady doc JShort := by
  intro h v model _ row
  cases v <;> simp_all [Abs.abs,nonnullReach,reach]

theorem abstract_reader_ready {α : Type} [Abs α] (doc : Doc) (h : Heap)
    (v : Val) (model : α) (nullable : Bool) (ready : ReaderReady doc α)
    (typed : h.typed doc) (row : abstract doc h nullable v = some model) :
    nonnullReach doc h v ∧ (nullable = true ∨ v ≠ .ref none) := by
  by_cases null : v = .ref none
  · subst v
    refine ⟨by simp [nonnullReach,reach],?_⟩
    have test : (Val.ref none == .ref none) = true := rfl
    cases nullable with
    | false => simp only [abstract,test,ite_true,Bool.false_eq_true,ite_false] at row; cases row
    | true => exact Or.inl rfl
  · have test : (v == .ref none) = false := by
      cases v <;> try rfl
      rename_i identity
      cases identity with
      | none => exact False.elim (null rfl)
      | some n => rfl
    have ordinary : Abs.abs doc h v = some model := by simpa only [abstract,test,Bool.false_eq_true,ite_false] using row
    exact ⟨(ready h v model typed ordinary).2,Or.inr null⟩

theorem reach_first (h : Heap) (root n : Nat) (reached : Reach h root n) :
    n = root ∨ ∃ slot child, Edge h root slot child ∧ Reach h child n := by
  induction reached with
  | refl => exact Or.inl rfl
  | @step a b prior slot edge ih =>
    rcases ih with eq | ⟨first,child,head,tail⟩
    · subst a; exact Or.inr ⟨slot,b,edge,.refl⟩
    · exact Or.inr ⟨first,child,head,.step tail slot edge⟩

theorem mapM_member_some {α β : Type} (xs : List α) (f : α → Option β)
    (ys : List β) (row : xs.mapM f = some ys) (x : α) (member : x ∈ xs) :
    ∃ y, f x = some y := by
  induction xs generalizing ys with
  | nil => cases member
  | cons head tail ih =>
    cases hx : f head with
    | none => simp [List.mapM_cons,hx] at row
    | some y =>
      cases ht : tail.mapM f with
      | none => simp [List.mapM_cons,hx,ht] at row
      | some rest =>
        rcases List.mem_cons.mp member with rfl | member
        · exact ⟨y,hx⟩
        · exact ih rest ht member

theorem readerReady_array {α : Type} [Abs α] (doc : Doc) (ready : ReaderReady doc α) :
    ReaderReady doc (JArrayRef α) := by
  intro h v model typed row
  obtain ⟨root,elem,a,xs,raw,stored,_,_,pairwise,_⟩ := abs_array_inv doc h v model row
  subst v
  refine ⟨by simp,?_⟩
  have elements : ∀ v ∈ a.values, v ≠ .ref none ∧ nonnullReach doc h v := by
    intro v member
    obtain ⟨x,hx⟩ := mapM_member_some a.values _ xs.val pairwise v member
    exact ready h v x typed hx
  intro n reached
  rcases reach_first h root n reached with rfl | ⟨slot,child,edge,tail⟩
  · simp only [stored]
    cases a <;> try trivial
    case refs refs =>
      intro x member null
      have bad := (elements (.ref x) (List.mem_map.mpr ⟨x,member,rfl⟩)).1
      exact bad (by rw [null])
  · have childReady : nonnullReach doc h (.ref (some child)) := by
      cases a <;> cases slot <;> simp only [Edge,stored] at edge
      case refs.elem refs index =>
        exact (elements (.ref (some child)) (by
          simp only [Arr.values,List.mem_map]
          exact ⟨some child,List.mem_of_getElem? edge,rfl⟩)).2
    exact childReady n tail

def ReadyField (doc : Doc) (h : Heap) (fields : List (InstanceKey × Val))
    (building : Bool) (decl : InstanceKey × Field) : Prop :=
  ∃ v, lookup fields decl.1 = some v ∧ nonnullReach doc h v ∧
    (building = true ∨ decl.2.nullable = true ∨ v ≠ .ref none)

def ReadyFields (doc : Doc) (h : Heap) (fields : List (InstanceKey × Val))
    (building : Bool) (decls : List (InstanceKey × Field)) : Prop :=
  ∀ decl ∈ decls, ReadyField doc h fields building decl

theorem readyFields_nil (doc : Doc) (h : Heap) (fields : List (InstanceKey × Val)) (building : Bool) :
    ReadyFields doc h fields building [] := by intro _ member; cases member

theorem readyFields_cons (doc : Doc) (h : Heap) (fields : List (InstanceKey × Val))
    (building : Bool) (decl : InstanceKey × Field) (decls : List (InstanceKey × Field))
    (head : ReadyField doc h fields building decl) (tail : ReadyFields doc h fields building decls) :
    ReadyFields doc h fields building (decl::decls) := by
  intro d member
  rcases List.mem_cons.mp member with rfl | member
  · exact head
  · exact tail d member

theorem readyField_reader {α : Type} [Abs α] (doc : Doc) (h : Heap)
    (fields : List (InstanceKey × Val)) (building : Bool) (key : InstanceKey) (field : Field)
    (v : Val) (model : α) (ready : ReaderReady doc α) (typed : h.typed doc)
    (slot : lookup fields key = some v)
    (row : abstract doc h (field.nullable || building) v = some model) :
    ReadyField doc h fields building (key,field) := by
  have facts := abstract_reader_ready doc h v model (field.nullable || building) ready typed row
  refine ⟨v,slot,facts.1,?_⟩
  rcases facts.2 with hn | hn
  · rcases Bool.or_eq_true_iff.mp hn with hn | hn
    · exact Or.inr (Or.inl hn)
    · exact Or.inl hn
  · exact Or.inr (Or.inr hn)

theorem object_ready_fields (doc : Doc) (h : Heap) (root : Nat) (cls : String)
    (fields : List (InstanceKey × Val)) (decls : List (InstanceKey × Field)) (building : Bool)
    (typed : h.typed doc) (stored : h.get root = some (.obj cls fields))
    (selected : fieldsOf doc cls = some decls) (ready : ReadyFields doc h fields building decls) :
    RootReady doc h ⟨.ref (some root),false,building⟩ := by
  refine ⟨by simp,?_⟩
  intro n reached
  rcases reach_first h root n reached with rfl | ⟨slot,child,edge,tail⟩
  · simp only [stored]
    intro actual key field selection member _ nonnull ordinary
    have eq := Option.some.inj (selected.symm.trans selection)
    subst actual
    obtain ⟨v,slot,_,hn⟩ := ready (key,field) member
    rcases hn with built | nullable | notnull
    · rcases ordinary with ordinary | impossible
      · simp_all
      · exact False.elim (impossible rfl)
    · simp_all
    · rw [slot]; exact fun eq => notnull (Option.some.inj eq)
  · have childReady : nonnullReach doc h (.ref (some child)) := by
      cases slot with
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
        obtain ⟨v,slot,nonnull,_⟩ := ready (key,f) member
        have eq := Option.some.inj (slot.symm.trans edge)
        simpa only [eq] using nonnull
    have result := childReady n tail
    cases ho : h.get n with
    | none => trivial
    | some obj => cases obj with
      | arr elem a => cases a <;> first | trivial | simpa only [ho] using result
      | obj cls fs =>
        simp only [ho] at result
        intro ds k f hd hm ht hn _
        exact result ds k f hd hm ht hn

theorem object_nonnull_fields (doc : Doc) (h : Heap) (v : Val) (root : Nat) (cls : String)
    (fields : List (InstanceKey × Val)) (decls : List (InstanceKey × Field))
    (raw : v = .ref (some root)) (typed : h.typed doc) (stored : h.get root = some (.obj cls fields))
    (selected : fieldsOf doc cls = some decls) (ready : ReadyFields doc h fields false decls) :
    v ≠ .ref none ∧ nonnullReach doc h v := by
  subst v
  exact ⟨by simp,rootReady_nonnull doc h _
    (object_ready_fields doc h root cls fields decls false typed stored selected ready) rfl⟩

theorem rootReady_raw (doc : Doc) (h : Heap) (v : Val) (root : Nat) (building : Bool)
    (raw : v = .ref (some root)) (ready : RootReady doc h ⟨.ref (some root),false,building⟩) :
    RootReady doc h ⟨v,false,building⟩ := raw ▸ ready

/-- Changing the root's nullable flag requires its new root-nullness clause;
all descendant-field requirements and the building flag stay the same. -/
theorem rootReady_nullability (doc : Doc) (h : Heap) (raw : Val)
    (sourceNullable targetNullable building : Bool)
    (ready : RootReady doc h ⟨raw,sourceNullable,building⟩)
    (nonnull : targetNullable = true ∨ raw ≠ .ref none) :
    RootReady doc h ⟨raw,targetNullable,building⟩ := ⟨nonnull,ready.2⟩

theorem ctor_ready_at (doc : Doc) (e : Entry) (v : Val) (root : Nat)
    (argument : e.args[0]? = some v) (receiver : e.args[0]? = some (.ref (some root)))
    (ready : RootReady doc e.heap ⟨v,false,true⟩) :
    RootReady doc e.heap ⟨.ref (some root),false,true⟩ := by
  have eq := Option.some.inj (argument.symm.trans receiver)
  simpa only [eq] using ready

theorem ctor_position (e : Entry) (i : Nat) (v : Val) (nullable : Bool)
    (nonzero : i ≠ 0) (argument : e.args[i]? = some v) :
    (LiveRoot.mk v nullable false).building = false ∧ ∃ j, j ≠ 0 ∧ e.args[j]? = some v :=
  ⟨rfl,i,nonzero,argument⟩

theorem forest_ctor_argument (doc : Doc) (id : String) (e : Entry) (root : Nat)
    (roots : List LiveRoot) (v : Val)
    (argument : e.args[0]? = some v) (receiver : e.args[0]? = some (.ref (some root)))
    (forest : Forest doc id e (some root) e.heap e.statics (⟨.ref (some root),false,true⟩::roots)) :
    Forest doc id e (some root) e.heap e.statics (⟨v,false,true⟩::roots) := by
  have eq := Option.some.inj (argument.symm.trans receiver)
  simpa only [eq] using forest

end Sem.Tv
