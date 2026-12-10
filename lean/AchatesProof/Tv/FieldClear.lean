import AchatesProof.Tv.FieldMove
import AchatesProof.Tv.ResultBoundary
import AchatesProof.Tv.ReadOrigin

/-! Clearing a nullable reference field removes an edge. Shape, protected
heap frames and declaration-driven readiness are proved independently. -/
namespace Sem.Tv
open Ir

/-- Deleting edges cannot create a reachable identity. -/
theorem reach_of_edge_subset (h h' : Heap)
    (edges : ∀ a slot b, Edge h' a slot b → Edge h a slot b) (v : Val) (n : Nat)
    (reached : reach h' v n) : reach h v n := by
  cases v <;> try contradiction
  case ref r =>
    cases r with
    | none => contradiction
    | some root =>
      induction reached with
      | refl => exact Reach.refl
      | @step a b _ slot edge ih => exact Reach.step ih slot (edges a slot b edge)

theorem fp_of_edge_subset (doc : Doc) (h h' : Heap)
    (edges : ∀ a slot b, Edge h' a slot b → Edge h a slot b)
    (mutable : ∀ n, MutableAt doc h' n → MutableAt doc h n) (v : Val) (n : Nat)
    (footprint : fp doc h' v n) : fp doc h v n :=
  ⟨reach_of_edge_subset h h' edges v n footprint.1,mutable n footprint.2⟩

theorem tree_of_edge_subset (doc : Doc) (h h' : Heap)
    (edges : ∀ a slot b, Edge h' a slot b → Edge h a slot b)
    (mutable : ∀ n, MutableAt doc h' n → MutableAt doc h n) (v : Val)
    (tree : Tree doc h v) : Tree doc h' v := by
  have fp' := fp_of_edge_subset doc h h' edges mutable v
  exact ⟨fun a b x s t ha hb hx ea eb =>
      tree.1 a b x s t (fp' a ha) (fp' b hb) (fp' x hx) (edges a s x ea) (edges b t x eb),
    fun a s root hv ha ea => tree.2 a s root hv (fp' a ha) (edges a s root ea)⟩

theorem slotReach_of_edge_subset (doc : Doc) (id : String) (h h' : Heap) (st : Statics)
    (edges : ∀ a slot b, Edge h' a slot b → Edge h a slot b) (n : Nat)
    (slot : slotReach doc id h' st n) : slotReach doc id h st n := by
  obtain ⟨key,member,value,found,reached⟩ := slot
  exact ⟨key,member,value,found,reach_of_edge_subset h h' edges value n reached⟩

/-- Edge deletion preserves shape, with readiness and the two protected heap
frames checked independently. No model-value equality supplies a heap frame. -/
theorem Forest.edgeSubset {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h h' : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc id entry receiver h st roots)
    (edges : ∀ a slot b, Edge h' a slot b → Edge h a slot b)
    (mutable : ∀ n, MutableAt doc h' n → MutableAt doc h n)
    (ready : ∀ r ∈ roots, RootReady doc h' r)
    (reads : HeapFrame h h' (fun n => slotReach doc id entry.heap entry.statics n ∧
      ∀ v ∈ entry.args, ¬ reach entry.heap v n))
    (values : KeepsValues doc entry.heap receiver h') :
    Forest doc id entry receiver h' st roots where
  trees r member := tree_of_edge_subset doc h h' edges mutable r.value (forest.trees r member)
  apart := forest.apart.imp fun {r q} apart =>
    ⟨fun n hr hq => apart.1 n
        (fp_of_edge_subset doc h h' edges mutable r.value n hr)
        (fp_of_edge_subset doc h h' edges mutable q.value n hq),
      fun building n same reached => apart.2.1 building n same
        (reach_of_edge_subset h h' edges q.value n reached),
      fun building n same reached => apart.2.2 building n same
        (reach_of_edge_subset h h' edges r.value n reached)⟩
  slots r member n footprint slot := forest.slots r member n
    (fp_of_edge_subset doc h h' edges mutable r.value n footprint)
    (slotReach_of_edge_subset doc id h h' st edges n slot)
  ready := ready
  building := forest.building
  buildingSlots r member building n same slot := forest.buildingSlots r member building n same
    (slotReach_of_edge_subset doc id h h' st edges n slot)
  reads := heapFrame_trans entry.heap h h' _ forest.reads reads
  values := values

/-- Clearing a field adds no edge, including when it replaces a nonnull child. -/
theorem field_null_edges (h : Heap) (target : Nat) (cls : String)
    (fields : List (InstanceKey × Val)) (key : InstanceKey)
    (object : h.get target = some (.obj cls fields)) :
    ∀ a slot b, Edge (h.set target (.obj cls (replaceField fields key (.ref none)))) a slot b →
      Edge h a slot b := by
  intro a slot b edge
  by_cases same : a = target
  · subst a
    cases slot with
    | elem _ => simp only [Edge,heap_get_set_same h target _ _ object] at edge
    | field k =>
      simp only [Edge,heap_get_set_same h target _ _ object] at edge
      change lookup (replaceField fields key (.ref none)) k = some (.ref (some b)) at edge
      rw [lookup_replaceField] at edge
      by_cases hk : k = key
      · subst k
        cases found : lookup fields key <;> simp_all
      · have old : lookup fields k = some (.ref (some b)) := by
          simpa only [beq_iff_eq,hk,↓reduceIte] using edge
        simpa only [Edge,object] using old
  · simpa only [Edge,heap_get_set,beq_iff_eq,same,↓reduceIte] using edge

theorem field_null_mutable (doc : Doc) (h : Heap) (target : Nat) (cls : String)
    (fields : List (InstanceKey × Val)) (key : InstanceKey)
    (object : h.get target = some (.obj cls fields)) (n : Nat) :
    MutableAt doc (h.set target (.obj cls (replaceField fields key (.ref none)))) n ↔ MutableAt doc h n := by
  by_cases same : n = target
  · subst n
    simp only [MutableAt,heap_get_set_same h target _ _ object,object]
  · simp only [MutableAt,heap_get_set,beq_iff_eq,same,↓reduceIte]

/-- Only nullable declarations may receive null outside the building exception. -/
theorem field_null_ready (doc : Doc) (h : Heap) (target : Nat) (cls : String)
    (fields : List (InstanceKey × Val)) (key : InstanceKey)
    (object : h.get target = some (.obj cls fields))
    (nullable : ∀ decls f, fieldsOf doc cls = some decls → (key,f) ∈ decls → f.nullable = true)
    (r : LiveRoot) (ready : RootReady doc h r) :
    RootReady doc (h.set target (.obj cls (replaceField fields key (.ref none)))) r := by
  refine ⟨ready.1,?_⟩
  intro n reached
  have before := reach_of_edge_subset h _ (field_null_edges h target cls fields key object) r.value n reached
  by_cases same : n = target
  · subst n
    rw [heap_get_set_same h target _ _ object]
    intro decls k f declarations member reference nonnull building
    rw [lookup_replaceField]
    by_cases hk : k = key
    · subst k
      have no := nullable decls f declarations member
      simp_all
    · have old := ready.2 target before
      simp only [object] at old
      simpa only [beq_iff_eq,hk,↓reduceIte] using
        old decls k f declarations member reference nonnull building
  · have unchanged : (h.set target (.obj cls (replaceField fields key (.ref none)))).get n = h.get n := by
      simp only [heap_get_set,beq_iff_eq,same,↓reduceIte]
    rw [unchanged]
    exact ready.2 n before

/-- Check every declaration of the stored key, including inherited records. -/
def fieldNullableAt (decls : List (InstanceKey × Field)) (key : InstanceKey) : Bool :=
  decls.all fun kf => kf.1 != key || kf.2.nullable

theorem fieldNullableAt_sound (decls : List (InstanceKey × Field)) (key : InstanceKey)
    (checked : fieldNullableAt decls key = true) :
    ∀ f, (key,f) ∈ decls → f.nullable = true := by
  intro f member
  have each := List.all_eq_true.mp checked (key,f) member
  simpa only [bne_self_eq_false,Bool.false_or] using each

theorem Forest.clearField {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc id entry receiver h st roots) (target : Nat) (cls : String)
    (fields : List (InstanceKey × Val)) (key : InstanceKey)
    (object : h.get target = some (.obj cls fields))
    (nullable : ∀ decls f, fieldsOf doc cls = some decls → (key,f) ∈ decls → f.nullable = true)
    (allowed : valueClass doc cls = false ∨ receiver = some target)
    (readScope : ∀ n, slotReach doc id entry.heap entry.statics n →
      (∀ v ∈ entry.args, ¬ reach entry.heap v n) → n ≠ target) :
    Forest doc id entry receiver (h.set target (.obj cls (replaceField fields key (.ref none)))) st roots := by
  apply forest.edgeSubset (field_null_edges h target cls fields key object)
    (fun n => (field_null_mutable doc h target cls fields key object n).mp)
  · intro r member
    exact field_null_ready doc h target cls fields key object nullable r (forest.ready r member)
  · apply heap_set_frame
    intro n hn
    exact readScope n hn.1 hn.2
  · rcases allowed with owned | receiver
    · exact keepsValues_set_owned doc entry.heap h _ target cls fields _ forest.values object owned
    · subst receiver
      exact keepsValues_set_receiver doc entry.heap h target _ forest.values

/-- The semantic store uses the actual null value and declaring descriptor. -/
theorem field_null_store (doc : Doc) (s : St) (base : Place) (cls name : String) (n : Nat)
    (actual : String) (fields : List (InstanceKey × Val)) (field : Field) (old value : Val)
    (resolved : objectField doc s base cls name = some (n,actual,fields,field,old))
    (reference : field.ty.isRef = true) (oldAccepted : accepts doc s.heap field.ty old = true)
    (identity : value = .ref none) (accepted : accepts doc s.heap field.ty (.ref none) = true) :
    storePlace doc s (.field base cls name) value =
      some {s with heap := s.heap.set n (.obj actual (replaceField fields (cls,name) (.ref none)))} := by
  subst identity
  exact store_field doc s base cls name n actual fields field old _ _ resolved
    (field_write_ref doc s.heap field.ty old none reference oldAccepted) accepted

theorem HeapState.clear_field {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (state : HeapState doc id entry receiver h st roots)
    (target : Nat) (cls : String) (fields : List (InstanceKey × Val)) (key : InstanceKey)
    (field : Field) (object : h.get target = some (.obj cls fields))
    (decls : List (InstanceKey × Field)) (declarations : fieldsOf doc cls = some decls)
    (fieldType : ∀ f, (key,f) ∈ decls → f.ty = field.ty)
    (nullable : ∀ f, (key,f) ∈ decls → f.nullable = true)
    (accepted : accepts doc h field.ty (.ref none) = true)
    (allowed : valueClass doc cls = false ∨ receiver = some target)
    (slots : ¬ slotReach doc id h st target)
    (readScope : ∀ n, slotReach doc id entry.heap entry.statics n →
      (∀ v ∈ entry.args, ¬ reach entry.heap v n) → n ≠ target) :
    HeapState doc id entry receiver
      (h.set target (.obj cls (replaceField fields key (.ref none)))) st roots := by
  let h' := h.set target (.obj cls (replaceField fields key (.ref none)))
  have typed : h'.typed doc := field_store_typed doc h target cls fields key field (.ref none)
    state.typed object decls declarations fieldType accepted
  have domain : DomainExtends h h' := domainExtends_set h target _ _ object rfl
  have frame : HeapFrame h h' (slotReach doc id h st) := by
    apply heap_set_frame
    intro n member same
    subst n
    exact slots member
  refine ⟨state.forest.clearField target cls fields key object ?_ allowed readScope,typed,
    domainExtends_trans entry.heap h h' state.domain domain,?_,
    slotsLocated_frame doc id h h' st state.slotsLocated frame,state.entrySlotsLocated⟩
  · intro found f selected member
    have same : found = decls := Option.some.inj (selected.symm.trans declarations)
    subst found
    exact nullable f member
  · intro r member
    exact located_of_domain doc h h' r.value typed domain (state.rootsLocated r member)

theorem slotBack_clear_field (doc : Doc) (id : String) (entry : Entry) (h : Heap) (st : Statics)
    (target : Nat) (cls : String) (fields : List (InstanceKey × Val)) (key : InstanceKey)
    (object : h.get target = some (.obj cls fields))
    (slots : ∀ n, slotReach doc id h st n → slotReach doc id entry.heap entry.statics n) :
    ∀ n, slotReach doc id (h.set target (.obj cls (replaceField fields key (.ref none)))) st n →
      slotReach doc id entry.heap entry.statics n := by
  intro n member
  exact slots n (slotReach_of_edge_subset doc id h _ st (field_null_edges h target cls fields key object) n member)

theorem ReadSafe.clear_field {doc : Doc} {id : String} {entry : Entry} {h : Heap} {raw : Val}
    (safe : ReadSafe doc id entry h raw) (target : Nat) (cls : String)
    (fields : List (InstanceKey × Val)) (key : InstanceKey)
    (object : h.get target = some (.obj cls fields)) :
    ReadSafe doc id entry (h.set target (.obj cls (replaceField fields key (.ref none)))) raw := by
  refine ⟨?_⟩
  intro n reached
  exact safe.avoids n (reach_of_edge_subset h _ (field_null_edges h target cls fields key object) raw n reached)

theorem ResultOrigin.clear_field {doc : Doc} {m : Method} {entry : Entry} {h : Heap} {raw : Val}
    (origin : ResultOrigin doc m entry h raw) (target : Nat) (cls : String)
    (fields : List (InstanceKey × Val)) (key : InstanceKey)
    (object : h.get target = some (.obj cls fields)) :
    ResultOrigin doc m entry (h.set target (.obj cls (replaceField fields key (.ref none)))) raw := by
  intro n footprint
  exact origin n (fp_of_edge_subset doc h _ (field_null_edges h target cls fields key object)
    (fun k => (field_null_mutable doc h target cls fields key object k).mp) raw n footprint)

theorem RootPath.object_not_slot {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    {index : Nat} {root : LiveRoot} {raw : Val} {target : Nat} {cls : String}
    {fields : List (InstanceKey × Val)}
    (forest : Forest doc id entry receiver h st roots)
    (path : RootPath doc h roots index root raw) (view : ObjectFacts h raw cls target fields)
    (access : MutableAt doc h target ∨ root.building = true ∧ root.value = .ref (some target)) :
    ¬ slotReach doc id h st target := by
  have member : root ∈ roots := List.mem_of_getElem? path.occurrence
  rcases access with owned | ⟨building,value⟩
  · exact forest.slots root member target ⟨path.reaches_object view,owned⟩
  · exact forest.buildingSlots root member building target value

end Sem.Tv
