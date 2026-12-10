import AchatesProof.Tv.AccessEntry
import AchatesProof.Tv.FieldStore

/-! Concrete heap-read and store provenance. These rules inspect the actual
whole-assignment/place evaluators, including descriptor narrowing and keyed
fields. A protected set is arbitrary; allocation will additionally require
that its identities were stored before the allocation. -/
namespace Sem.Tv
open Ir

def StaticsAvoid (h : Heap) (scope : Nat → Prop) (statics : Statics) : Prop :=
  ∀ key v, lookup statics key = some v → Avoids h scope v

theorem arrayAt_inv (s : St) (p : Place) (n : Nat) (ty : Ty) (a : Arr)
    (ha : arrayAt s p = some (n,ty,a)) :
    ∃ name, p = .local name ∧ lookup s.locals name = some (.ref (some n)) ∧
      s.heap.get n = some (.arr ty a) := by
  cases p <;> try cases ha
  case «local» name =>
    simp only [arrayAt] at ha
    obtain ⟨v,hv,ha⟩ := Option.bind_eq_some_iff.mp ha
    cases v <;> try cases ha
    case ref r =>
      cases r <;> try cases ha
      case some id =>
        obtain ⟨obj,ho,ha⟩ := Option.bind_eq_some_iff.mp ha
        cases obj <;> try cases ha
        case arr elem xs =>
          dsimp only at ha
          split at ha
          · cases ha; exact ⟨name,rfl,hv,ho⟩
          · cases ha

theorem objectField_inv (doc : Doc) (s : St) (p : Place) (cls name : String)
    (n : Nat) (actual : String) (fields : List (InstanceKey × Val)) (f : Field) (v : Val)
    (ho : objectField doc s p cls name = some (n,actual,fields,f,v)) :
    ∃ base, p = .local base ∧ lookup s.locals base = some (.ref (some n)) ∧
      s.heap.get n = some (.obj actual fields) ∧ lookup fields (cls,name) = some v := by
  cases p <;> try cases ho
  case «local» base =>
    simp only [objectField] at ho
    obtain ⟨value,hv,ho⟩ := Option.bind_eq_some_iff.mp ho
    cases value <;> try cases ho
    case ref r =>
      cases r <;> try cases ho
      case some id =>
        obtain ⟨obj,hobj,ho⟩ := Option.bind_eq_some_iff.mp ho
        cases obj <;> try cases ho
        case obj actual fs =>
          obtain ⟨sub,_,ho⟩ := Option.bind_eq_some_iff.mp ho
          split at ho
          · cases ho
          · obtain ⟨c,_,ho⟩ := Option.bind_eq_some_iff.mp ho
            obtain ⟨field,_,ho⟩ := Option.bind_eq_some_iff.mp ho
            obtain ⟨old,hkey,ho⟩ := Option.bind_eq_some_iff.mp ho
            split at ho
            · cases ho; exact ⟨base,rfl,hv,hobj,hkey⟩
            · cases ho

theorem arrLoad_reference (a : Arr) (i : JInt) (r : Option Nat)
    (hr : a.load i = some (.ref r)) :
    ∃ xs, a = .refs xs ∧ xs.val[i.toNat]? = some r := by
  cases a <;> simp only [Arr.load] at hr
  all_goals try {
    obtain ⟨v,_,hv⟩ := Option.map_eq_some_iff.mp hr
    cases hv }
  case refs xs =>
    obtain ⟨_,_,hr⟩ := Option.bind_eq_some_iff.mp hr
    obtain ⟨v,hv,hr⟩ := Option.map_eq_some_iff.mp hr
    cases hr
    exact ⟨xs,rfl,hv⟩

theorem readPlace_avoids (doc : Doc) (s : St) (scope : Nat → Prop)
    (locals : LocalsAvoid s.heap scope s.locals) (p : Place) (v : Val)
    (statics : ∀ cls name ty, p = .static cls name ty → ∀ value,
      lookup s.statics ⟨cls,name,ty⟩ = some value → Avoids s.heap scope value)
    (hr : readPlace doc s p = some v) : Avoids s.heap scope v := by
  cases p with
  | «local» name => exact locals name v hr
  | elem base index =>
    obtain ⟨⟨n,ty,a⟩,ha,hr⟩ := Option.bind_eq_some_iff.mp hr
    obtain ⟨iv,hiv,hr⟩ := Option.bind_eq_some_iff.mp hr
    cases iv with
    | int i =>
      obtain ⟨out,hload,hr⟩ := Option.bind_eq_some_iff.mp hr
      have eq : out = v := by
        cases ty with
        | arr elem =>
          dsimp only at hr
          split at hr
          · exact Option.some.inj hr
          · cases hr
        | _ => exact Option.some.inj hr
      subst out
      cases v with
      | ref r =>
        obtain ⟨xs,rfl,hvalue⟩ := arrLoad_reference a i r hload
        obtain ⟨name,_,hv,ho⟩ := arrayAt_inv s base n ty (.refs xs) ha
        exact avoids_elem s.heap scope n ty xs i.toNat r ho hvalue (locals name _ hv)
      | _ => intro x hx; cases hx
    | long _ | bool _ | byte _ | short _ | char _ | ref _ => cases hr
  | field base cls name =>
    obtain ⟨⟨n,actual,fields,f,old⟩,ho,hr⟩ := Option.bind_eq_some_iff.mp hr
    obtain ⟨base,_,hv,hobj,hkey⟩ := objectField_inv doc s base cls name n actual fields f old ho
    exact fieldRead_avoids s.heap scope old v
      (avoids_field s.heap scope n actual fields (cls,name) old hobj hkey (locals base _ hv)) hr
  | static cls name ty =>
    obtain ⟨old,ho,hr⟩ := Option.bind_eq_some_iff.mp hr
    split at hr
    · exact fieldRead_avoids s.heap scope old v (statics cls name ty rfl old ho) hr
    · cases hr

theorem fieldWrite_reference (ty : Ty) (old v : Val) (r : Option Nat)
    (hw : fieldWrite ty old v = some (.ref r)) : v = .ref r := by
  unfold fieldWrite at hw
  split at hw <;> try cases hw
  all_goals try {
    obtain ⟨value,_,hv⟩ := Option.map_eq_some_iff.mp hw
    cases hv }
  all_goals simpa only [Java.putfield_def,JField.storeField,pureValue,Option.some.injEq] using hw

theorem arrStore_edges (h : Heap) (target : Nat) (ty : Ty) (a a' : Arr)
    (i : JInt) (v : Val) (ho : h.get target = some (.arr ty a))
    (hs : a.store i v = some a') :
    ∀ n slot b, Edge (h.set target (.arr ty a')) n slot b →
      Edge h n slot b ∨ v = .ref (some b) := by
  intro n slot b he
  by_cases hn : n = target
  · subst n
    cases a <;> cases v <;> simp only [Arr.store] at hs <;> try cases hs
    all_goals try {
      obtain ⟨xs,_,hxs⟩ := Option.map_eq_some_iff.mp hs
      cases hxs
      cases slot <;> simp only [Edge,heap_get_set_same h target _ _ ho] at he }
    case refs.ref xs r =>
      obtain ⟨_,_,hs⟩ := Option.bind_eq_some_iff.mp hs
      cases hs
      cases slot with
      | field key => simp only [Edge,heap_get_set_same h target _ _ ho] at he
      | elem index =>
        simp only [Edge,heap_get_set_same h target _ _ ho,JArray.withElem,List.getElem?_set] at he
        split at he
        · split at he
          · exact Or.inr (congrArg Val.ref (Option.some.inj he))
          · cases he
        · exact Or.inl (by simpa only [Edge,ho] using he)
  · exact Or.inl (by simpa only [Edge,heap_get_set,beq_iff_eq,hn,↓reduceIte] using he)

theorem fieldStore_edges (h : Heap) (target : Nat) (cls : String)
    (fields : List (InstanceKey × Val)) (key : InstanceKey) (v : Val)
    (ho : h.get target = some (.obj cls fields)) :
    ∀ n slot b, Edge (h.set target (.obj cls (replaceField fields key v))) n slot b →
      Edge h n slot b ∨ v = .ref (some b) := by
  intro n slot b he
  by_cases hn : n = target
  · subst n
    cases slot with
    | elem index => simp only [Edge,heap_get_set_same h target _ _ ho] at he
    | field k =>
      simp only [Edge,heap_get_set_same h target _ _ ho,lookup_replaceField] at he
      split at he
      · obtain ⟨old,_,hv⟩ := Option.map_eq_some_iff.mp he
        exact Or.inr hv
      · exact Or.inl (by simpa only [Edge,ho] using he)
  · exact Or.inl (by simpa only [Edge,heap_get_set,beq_iff_eq,hn,↓reduceIte] using he)

/-- Every successful store changes one accessible object, retains locals and
statics, and creates edges only to the actual stored reference. -/
theorem storePlace_effect (doc : Doc) (s after : St) (scope : Nat → Prop)
    (locals : LocalsAvoid s.heap scope s.locals) (p : Place) (v : Val)
    (hs : storePlace doc s p v = some after) :
    after.locals = s.locals ∧ after.statics = s.statics ∧ ∃ target obj,
      after.heap = s.heap.set target obj ∧ ¬ scope target ∧
      ∀ n slot b, Edge after.heap n slot b → Edge s.heap n slot b ∨ v = .ref (some b) := by
  cases p <;> try cases hs
  case elem base index =>
    obtain ⟨⟨n,ty,a⟩,ha,hs⟩ := Option.bind_eq_some_iff.mp hs
    obtain ⟨iv,hiv,hs⟩ := Option.bind_eq_some_iff.mp hs
    cases iv with
    | int i =>
      obtain ⟨name,_,hv,ho⟩ := arrayAt_inv s base n ty a ha
      have finish : (do
          let out ← a.store i v
          pure {s with heap := s.heap.set n (.arr ty out)}) = some after →
          after.locals = s.locals ∧ after.statics = s.statics ∧ ∃ target obj,
            after.heap = s.heap.set target obj ∧ ¬ scope target ∧
            ∀ x slot b, Edge after.heap x slot b → Edge s.heap x slot b ∨ v = .ref (some b) := by
        intro h
        obtain ⟨out,hw,h⟩ := Option.bind_eq_some_iff.mp h
        cases h
        exact ⟨rfl,rfl,n,.arr ty out,rfl,(locals name _ hv).root,arrStore_edges s.heap n ty a out i v ho hw⟩
      cases ty with
      | arr elem =>
        dsimp only at hs
        split at hs
        · cases hs
        · exact finish hs
      | _ => exact finish hs
    | long _ | bool _ | byte _ | short _ | char _ | ref _ => cases hs
  case field base cls name =>
    obtain ⟨⟨n,actual,fields,f,old⟩,ho,hs⟩ := Option.bind_eq_some_iff.mp hs
    obtain ⟨value,hw,hs⟩ := Option.bind_eq_some_iff.mp hs
    split at hs
    · cases hs
    · cases hs
      obtain ⟨base,_,hv,hobj,_⟩ := objectField_inv doc s base cls name n actual fields f old ho
      refine ⟨rfl,rfl,n,.obj actual (replaceField fields (cls,name) value),rfl,(locals base _ hv).root,?_⟩
      intro x slot b he
      rcases fieldStore_edges s.heap n actual fields (cls,name) value hobj x slot b he with prior | eq
      · exact Or.inl prior
      · subst value
        exact Or.inr (fieldWrite_reference f.ty old v (some b) hw)

theorem storePlace_avoids (doc : Doc) (s after : St) (scope : Nat → Prop)
    (locals : LocalsAvoid s.heap scope s.locals) (p : Place) (v : Val)
    (safe : Avoids s.heap scope v) (hs : storePlace doc s p v = some after) :
    after.locals = s.locals ∧ after.statics = s.statics ∧ HeapFrame s.heap after.heap scope ∧
      (∀ value, Avoids s.heap scope value → Avoids after.heap scope value) := by
  obtain ⟨hl,hst,target,obj,hheap,htarget,edges⟩ := storePlace_effect doc s after scope locals p v hs
  refine ⟨hl,hst,?_,?_⟩
  · rw [hheap]
    exact heap_set_frame s.heap target obj scope (by intro n hn eq; subst n; exact htarget hn)
  · apply avoids_update s.heap after.heap scope
    intro n slot b hn he
    rcases edges n slot b he with prior | eq
    · exact hn.descendant (.step .refl slot prior)
    · rw [eq] at safe
      exact safe

end Sem.Tv
