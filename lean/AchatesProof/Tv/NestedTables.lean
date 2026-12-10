import AchatesProof.Tv.ReadFrame
import AchatesProof.Tv.CellsKept
namespace Sem.Tv.NestedRead
open Ir

def TableLocals (doc : Doc) (h : Heap) (types : String → Option Ty) (locals : Locals) : Prop :=
  ∀ name ty, types name = some ty → ∀ raw, lookup locals name = some raw → accepts doc h ty raw = true

theorem TableLocals.transport {doc : Doc} {h h' : Heap} {types : String → Option Ty} {locals : Locals}
    (typed : TableLocals doc h types locals) (domain : DomainExtends h h') : TableLocals doc h' types locals := by
  intro name ty member raw looked
  exact accepts_of_tags doc h h' ty raw domain (typed name ty member raw looked)

theorem TableLocals.bind (doc : Doc) (h : Heap) (types : String → Option Ty) (locals : Locals)
    (typed : TableLocals doc h types locals) (name : String) (raw : Val)
    (accepted : ∀ ty, types name = some ty → accepts doc h ty raw = true) :
    TableLocals doc h types ((name,raw)::locals) := by
  intro key ty member out looked
  by_cases same : name = key
  · rw [lookup_cons_eq name key raw locals same] at looked
    cases looked
    exact accepted ty (same.symm ▸ member)
  · exact typed key ty member out ((lookup_cons_ne name key raw locals same).symm.trans looked)

theorem TableLocals.setLocal (doc : Doc) (h : Heap) (types : String → Option Ty) (locals : Locals)
    (typed : TableLocals doc h types locals) (name : String) (raw : Val)
    (accepted : ∀ ty, types name = some ty → accepts doc h ty raw = true) :
    TableLocals doc h types (Sem.setLocal name raw locals) := by
  intro key ty member out looked
  rw [lookup_setLocal] at looked
  exact TableLocals.bind doc h types locals typed name raw accepted key ty member out looked

theorem arr_store_typeOk (a after : Arr) (i : JInt) (value : Val)
    (stored : a.store i value = some after) : ∀ ty, a.typeOk ty = after.typeOk ty := by
  cases a <;> cases value <;> simp only [Arr.store] at stored <;> try cases stored
  case refs.ref =>
    obtain ⟨_,_,same⟩ := Option.bind_eq_some_iff.mp stored
    cases same
    intro ty
    cases ty <;> rfl
  all_goals
    obtain ⟨xs,_,same⟩ := Option.map_eq_some_iff.mp stored
    subst after
    intro ty
    cases ty <;> rfl

theorem storePlace_domain (doc : Doc) (s after : St) (p : Place) (v : Val)
    (stored : storePlace doc s p v = some after) : DomainExtends s.heap after.heap := by
  cases p with
  | «local» name => cases stored
  | static cls name ty => cases stored
  | elem base index =>
    obtain ⟨⟨target,ty,a⟩,array,stored⟩ := Option.bind_eq_some_iff.mp stored
    obtain ⟨iv,_,stored⟩ := Option.bind_eq_some_iff.mp stored
    cases iv with
    | int i =>
      have done (out : Arr) (changed : a.store i v = some out)
          (eq : some {s with heap := s.heap.set target (.arr ty out)} = some after) :
          DomainExtends s.heap after.heap := by
        cases eq
        obtain ⟨key,_,_,old⟩ := arrayAt_inv s base target ty a array
        exact domainExtends_set s.heap target (.arr ty a) (.arr ty out) old
          ⟨rfl,arr_store_typeOk a out i v changed,(Arr.store_length a i v out changed).symm⟩
      cases ty <;> dsimp only at stored
      case arr elem =>
        split at stored
        · cases stored
        · obtain ⟨out,changed,stored⟩ := Option.bind_eq_some_iff.mp stored
          exact done out changed stored
      all_goals
        obtain ⟨out,changed,stored⟩ := Option.bind_eq_some_iff.mp stored
        exact done out changed stored
    | long _ | bool _ | byte _ | short _ | char _ | ref _ => cases stored
  | field base cls name =>
    obtain ⟨⟨target,actual,fields,f,old⟩,field,stored⟩ := Option.bind_eq_some_iff.mp stored
    obtain ⟨value,_,stored⟩ := Option.bind_eq_some_iff.mp stored
    split at stored
    · cases stored
    · cases stored
      obtain ⟨key,_,_,old,_⟩ := objectField_inv doc s base cls name target actual fields f _ field
      exact domainExtends_set s.heap target _ _ old rfl

theorem accepts_array_widen (doc : Doc) (h : Heap) (elem : Ty) (v : Val)
    (accepted : accepts doc h (.arr elem) v = true) : accepts doc h (.arr elem) (widen v) = true := by
  cases v <;> try cases accepted
  exact accepted

theorem table_element_accepts (doc : Doc) (s : St) (types : String → Option Ty)
    (typed : TableLocals doc s.heap types s.locals) (name : String) (elem : Ty)
    (member : types name = some (.arr (.arr elem))) (index : Ir.Expr) (value : Val)
    (read : readPlace doc s (.elem (.local name) index) = some value) :
    accepts doc s.heap (.arr elem) value = true := by
  obtain ⟨⟨target,actual,a⟩,array,read⟩ := Option.bind_eq_some_iff.mp read
  obtain ⟨iv,_,read⟩ := Option.bind_eq_some_iff.mp read
  cases iv with
  | int i =>
    obtain ⟨out,_,read⟩ := Option.bind_eq_some_iff.mp read
    obtain ⟨key,eq,looked,stored⟩ := arrayAt_inv s (.local name) target actual a array
    cases eq
    have accepted := typed name (.arr (.arr elem)) member _ looked
    simp only [accepts] at accepted
    split at accepted
    · cases accepted
    · simp only [stored,Bool.and_eq_true] at accepted
      have same := ty_beq_eq actual (.arr elem) accepted.1
      subst actual
      dsimp only at read
      split at read
      · cases read
        assumption
      · cases read
  | long _ | bool _ | byte _ | short _ | char _ | ref _ => cases read

inductive TableSource (types : String → Option Ty) : Ty → Ir.Expr → Prop
  | copy (name : String) (elem : Ty) (member : types name = some (.arr elem)) :
      TableSource types (.arr elem) (.load (.local name))
  | static (cls name : String) (elem : Ty) :
      TableSource types (.arr elem) (.load (.static cls name (.arr elem)))
  | element (name : String) (elem : Ty) (index : Ir.Expr)
      (member : types name = some (.arr (.arr elem))) :
      TableSource types (.arr elem) (.load (.elem (.local name) index))

theorem tableSource_evalAssign (doc : Doc) (s after : St) (types : String → Option Ty)
    (typed : TableLocals doc s.heap types s.locals) (ty : Ty) (e : Ir.Expr)
    (source : TableSource types ty e) (v : Val) (he : evalAssign doc s e = some (after,v)) :
    accepts doc after.heap ty v = true := by
  cases source with
  | copy name elem member =>
    obtain ⟨out,looked,he⟩ := Option.bind_eq_some_iff.mp he
    cases he
    exact typed name (.arr elem) member v looked
  | static cls name elem =>
    obtain ⟨out,read,he⟩ := Option.bind_eq_some_iff.mp he
    cases he
    obtain ⟨raw,_,read⟩ := Option.bind_eq_some_iff.mp read
    split at read
    · rename_i accepted
      rw [fieldRead_widen] at read
      cases read
      exact accepts_array_widen doc s.heap elem raw accepted
    · cases read
  | element name elem index member =>
    obtain ⟨out,read,he⟩ := Option.bind_eq_some_iff.mp he
    cases he
    exact table_element_accepts doc s types typed name elem member index v read

inductive ArraySource (names arrays : List String) (types : String → Option Ty) : Ir.Expr → Prop
  | prior (e : Ir.Expr) (source : ReadArraySource names arrays e) : ArraySource names arrays types e
  | element (name : String) (elem : Ty) (index : Ir.Expr)
      (member : types name = some (.arr (.arr elem))) (scalar : elem.isRef = false) :
      ArraySource names arrays types (.load (.elem (.local name) index))

theorem arraySource_evalAssign (doc : Doc) (s after : St) (scope : Nat → Prop)
    (names arrays : List String) (types : String → Option Ty)
    (locals : ReadLocals s.heap scope names s.locals) (readable : ReadArrays s.heap scope arrays s.locals)
    (stored : ScopeStored s.heap scope) (typed : TableLocals doc s.heap types s.locals)
    (e : Ir.Expr) (source : ArraySource names arrays types e) (v : Val)
    (he : evalAssign doc s e = some (after,v)) : ReadArray after.heap scope v := by
  cases source with
  | prior e source => exact readArraySource_evalAssign doc s after scope names arrays locals readable stored e source v he
  | element name elem index member scalar =>
    obtain ⟨out,read,he⟩ := Option.bind_eq_some_iff.mp he
    cases he
    exact ReadArray.of_accepts doc s.heap scope elem v scalar
      (table_element_accepts doc s types typed name elem member index v read)
end Sem.Tv.NestedRead
