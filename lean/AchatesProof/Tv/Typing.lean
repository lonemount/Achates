import AchatesProof.Tv.Forest

/-! Heap typing and identity provenance for the reference simulation. The
entry heap's existing `Heap.typed` premise checks stored descriptor values;
it imposes no ownership restriction. In particular, allocation freshness
must follow from actual storage, rather than from footprint disjointness. -/
namespace Sem.Tv
open Ir

/-- The object-storage clause of `Heap.typed`, without its domain bound. -/
def ObjectTyped (doc : Doc) (h : Heap) : Obj → Prop
  | .arr elem a => a.typeOk elem = true ∧ ∀ v ∈ a.values, accepts doc h elem v = true
  | .obj cls fs => h.fieldsTyped doc cls fs

theorem fieldsTyped_complete (doc : Doc) (h : Heap) (cls : String)
    (fs : List (InstanceKey × Val)) (decls : List (InstanceKey × Field))
    (typed : h.fieldsTyped doc cls fs) (selected : fieldsOf doc cls = some decls) :
    fs.map Prod.fst = decls.map Prod.fst ∧
      ∀ k f, (k,f) ∈ decls → ∃ v, lookup fs k = some v ∧ accepts doc h f.ty v = true := by
  rcases typed with ⟨found,hd,keys,fields⟩ | ⟨absent,_⟩
  · have same : found = decls := Option.some.inj (hd.symm.trans selected)
    subst found
    exact ⟨keys,fields⟩
  · rw [selected] at absent
    cases absent

theorem lookup_mem {κ α : Type} [BEq κ] [LawfulBEq κ]
    (xs : List (κ × α)) (key : κ) (value : α) (hl : lookup xs key = some value) :
    (key,value) ∈ xs := by
  unfold lookup at hl
  cases hf : xs.find? (fun kv => kv.1 == key) with
  | none => simp [hf] at hl
  | some pair =>
    have hk : pair.1 = key := by simpa only [beq_iff_eq] using List.find?_some hf
    have hv : pair.2 = value := by simpa only [hf,Option.map_some,Option.some.injEq] using hl
    have hm := List.mem_of_find?_eq_some hf
    have hp : pair = (key,value) := Prod.ext hk hv
    simpa only [hp] using hm

theorem typed_get (doc : Doc) (h : Heap) (n : Nat) (obj : Obj)
    (ht : h.typed doc) (ho : h.get n = some obj) : n < h.next ∧ ObjectTyped doc h obj :=
  ht.2 n obj (lookup_mem h.objs n obj ho)

theorem accepts_reference_stored (doc : Doc) (h : Heap) (ty : Ty) (n : Nat)
    (ht : accepts doc h ty (.ref (some n)) = true) : ∃ obj, h.get n = some obj := by
  cases ho : h.get n with
  | some obj => exact ⟨obj,rfl⟩
  | none => cases ty <;> simp [accepts,ho] at ht

/-- Every target of an actual edge in a typed heap is allocated. The source
must also exist, even though `Reach.refl` alone requires no stored object. -/
theorem typed_edge_stored (doc : Doc) (h : Heap) (a b : Nat) (slot : Slot)
    (ht : h.typed doc) (he : Edge h a slot b) : ∃ obj, h.get b = some obj := by
  cases ho : h.get a with
  | none => simp [Edge,ho] at he
  | some obj =>
    have typed := (typed_get doc h a obj ht ho).2
    cases obj with
    | arr elem arr =>
      cases slot with
      | field key => simp only [Edge,ho] at he
      | elem i =>
        cases arr <;> try { simp only [Edge,ho] at he }
        case refs xs =>
          simp only [Edge,ho] at he
          apply accepts_reference_stored doc h elem b
          exact typed.2 _ (List.mem_map.mpr ⟨some b,List.mem_of_getElem? he,rfl⟩)
    | obj cls fs =>
      cases slot with
      | elem i => simp only [Edge,ho] at he
      | field key =>
        simp only [Edge,ho] at he
        rcases typed with typed | ⟨_,located⟩
        case inr => exact located key b he
        obtain ⟨decls,_,hkeys,hfields⟩ := typed
        have hk : key ∈ decls.map Prod.fst := by
          rw [← hkeys]
          exact List.mem_map.mpr ⟨(key,.ref (some b)),lookup_mem fs key _ he,rfl⟩
        obtain ⟨⟨k,f⟩,hm,hk⟩ := List.mem_map.mp hk
        change k = key at hk
        subst k
        obtain ⟨v,hv,haccepts⟩ := hfields key f hm
        have hv : v = .ref (some b) := Option.some.inj (hv.symm.trans he)
        subst v
        exact accepts_reference_stored doc h f.ty b haccepts

/-- All identities reached by a live reference exist in the current heap. -/
def Located (h : Heap) (v : Val) : Prop :=
  ∀ n, reach h v n → ∃ obj, h.get n = some obj

theorem located_of_stored (doc : Doc) (h : Heap) (root : Nat) (obj : Obj)
    (ht : h.typed doc) (ho : h.get root = some obj) : Located h (.ref (some root)) := by
  intro n hn
  induction hn with
  | refl => exact ⟨obj,ho⟩
  | step _ slot edge _ => exact typed_edge_stored doc h _ _ slot ht edge

theorem located_of_accepts (doc : Doc) (h : Heap) (ty : Ty) (v : Val)
    (ht : h.typed doc) (hv : accepts doc h ty v = true) : Located h v := by
  cases v <;> try { intro n hn; cases hn }
  case ref r =>
    cases r with
    | none => intro n hn; cases hn
    | some root =>
      obtain ⟨obj,ho⟩ := accepts_reference_stored doc h ty root hv
      exact located_of_stored doc h root obj ht ho

theorem located_frame (h h' : Heap) (v : Val) (hl : Located h v)
    (hf : HeapFrame h h' (reach h v)) : Located h' v := by
  intro n hn
  have old := (val_reach_of_frame h h' v hf n).mp hn
  obtain ⟨obj,ho⟩ := hl n old
  exact ⟨obj,(hf n old).trans ho⟩

theorem located_not_fresh (h h' : Heap) (obj : Obj) (fresh : Nat) (v : Val)
    (ha : h.alloc obj = some (h',fresh)) (hl : Located h v) : ¬ reach h v fresh := by
  intro hn
  obtain ⟨old,ho⟩ := hl fresh hn
  rw [heap_alloc_fresh h h' obj fresh ha] at ho
  cases ho

theorem located_alloc_frame (h h' : Heap) (obj : Obj) (fresh : Nat) (v : Val)
    (ha : h.alloc obj = some (h',fresh)) (hl : Located h v) :
    HeapFrame h h' (reach h v) := by
  intro n hn
  apply heap_alloc_frame h h' obj fresh ha n
  intro he
  subst n
  exact located_not_fresh h h' obj fresh v ha hl hn

/-- Descriptor checks inspect the object class, or the array element tag and
storage kind. They do not inspect the current field or element values. An
array also keeps its length: a store writes one element of the same array. -/
def SameTag : Obj → Obj → Prop
  | .arr elem a, .arr elem' a' =>
    elem = elem' ∧ (∀ ty, a.typeOk ty = a'.typeOk ty) ∧ a.values.length = a'.values.length
  | .obj cls _, .obj cls' _ => cls = cls'
  | _, _ => False

def TagsPreserved (h h' : Heap) : Prop :=
  ∀ n obj, h.get n = some obj → ∃ obj', h'.get n = some obj' ∧ SameTag obj obj'

theorem sameTag_refl (obj : Obj) : SameTag obj obj := by
  cases obj with
  | arr _ _ => exact ⟨rfl,fun _ => rfl,rfl⟩
  | obj _ _ => rfl

theorem accepts_of_tags (doc : Doc) (h h' : Heap) (ty : Ty) (v : Val)
    (hp : TagsPreserved h h') (ha : accepts doc h ty v = true) :
    accepts doc h' ty v = true := by
  cases v <;> cases ty <;> simp only [accepts] at ha ⊢ <;> try contradiction <;> try rfl
  case ref.arr r elem =>
    split at ha
    · contradiction
    · rename_i shape
      simp only [shape]
      cases r with
      | none => rfl
      | some n =>
        cases ho : h.get n with
        | none => simp only [ho,Bool.false_eq_true] at ha
        | some obj =>
          obtain ⟨obj',ho',ht⟩ := hp n obj ho
          cases obj with
          | obj cls fs => simp only [ho,Bool.false_eq_true] at ha
          | arr actual a =>
            cases obj' with
            | obj cls fs => cases ht
            | arr actual' a' =>
              obtain ⟨he,hkind,_⟩ := ht
              subst actual'
              simpa only [ho,ho',← hkind elem,Bool.false_eq_true,↓reduceIte] using ha
  case ref.cls r cls =>
    split at ha
    · contradiction
    · rename_i known
      simp only [known]
      cases r with
      | none => exact ha
      | some n =>
        cases ho : h.get n with
        | none => simp only [ho,Bool.false_eq_true] at ha
        | some obj =>
          obtain ⟨obj',ho',ht⟩ := hp n obj ho
          cases obj <;> cases obj' <;> simp_all [SameTag]

theorem objectTyped_of_tags (doc : Doc) (h h' : Heap) (obj : Obj)
    (hp : TagsPreserved h h') (ht : ObjectTyped doc h obj) : ObjectTyped doc h' obj := by
  cases obj with
  | arr elem a => exact ⟨ht.1,fun v hv => accepts_of_tags doc h h' elem v hp (ht.2 v hv)⟩
  | obj cls fs =>
    rcases ht with ⟨decls,hd,hkeys,hfields⟩ | ⟨absent,located⟩
    · apply Or.inl
      refine ⟨decls,hd,hkeys,?_⟩
      intro k f hf
      obtain ⟨v,hv,ha⟩ := hfields k f hf
      exact ⟨v,hv,accepts_of_tags doc h h' f.ty v hp ha⟩
    · apply Or.inr
      refine ⟨absent,?_⟩
      intro key n stored
      obtain ⟨obj,ho⟩ := located key n stored
      obtain ⟨obj',ho',_⟩ := hp n obj ho
      exact ⟨obj',ho'⟩

theorem set_tags (h : Heap) (target : Nat) (before after : Obj)
    (ho : h.get target = some before) (hs : SameTag before after) :
    TagsPreserved h (h.set target after) := by
  intro n old hn
  by_cases he : n = target
  · subst n
    have hold : old = before := Option.some.inj (hn.symm.trans ho)
    subst old
    exact ⟨after,heap_get_set_same h target before after ho,hs⟩
  · exact ⟨old,(heap_set_frame h target after (fun k => k ≠ target) (fun _ hk => hk) n he).trans hn,
      sameTag_refl old⟩

theorem typed_set (doc : Doc) (h : Heap) (target : Nat) (before after : Obj)
    (ht : h.typed doc) (ho : h.get target = some before) (hs : SameTag before after)
    (ha : ObjectTyped doc (h.set target after) after) : (h.set target after).typed doc := by
  have hp := set_tags h target before after ho hs
  have hkeys : (h.set target after).objs.map Prod.fst = h.objs.map Prod.fst := by
    simp only [Heap.set,List.map_map]
    congr 1
    funext kv
    dsimp only [Function.comp_apply]
    split <;> simp_all
  refine ⟨by rw [hkeys]; exact ht.1,?_⟩
  intro n obj hm
  change (n,obj) ∈ h.objs.map (fun kv => if kv.1 == target then (target,after) else kv) at hm
  obtain ⟨⟨k,old⟩,hmember,he⟩ := List.mem_map.mp hm
  change (if k == target then (target,after) else (k,old)) = (n,obj) at he
  by_cases hk : k = target
  · subst k
    simp only [BEq.rfl,↓reduceIte,Prod.mk.injEq] at he
    obtain ⟨rfl,rfl⟩ := he
    exact ⟨(ht.2 target old hmember).1,ha⟩
  · simp only [beq_iff_eq,hk,↓reduceIte,Prod.mk.injEq] at he
    obtain ⟨rfl,rfl⟩ := he
    exact ⟨(ht.2 k old hmember).1,objectTyped_of_tags doc h _ old hp (ht.2 k old hmember).2⟩

theorem alloc_tags (h h' : Heap) (obj : Obj) (fresh : Nat)
    (ha : h.alloc obj = some (h',fresh)) : TagsPreserved h h' := by
  intro n old ho
  have hn : n ≠ fresh := by
    intro he
    subst n
    rw [heap_alloc_fresh h h' obj fresh ha] at ho
    cases ho
  exact ⟨old,(heap_alloc_frame h h' obj fresh ha n hn).trans ho,sameTag_refl old⟩

/-- The new object is checked in the post-heap: it may point to objects
allocated earlier while constructing a multidimensional array. -/
theorem typed_alloc (doc : Doc) (h h' : Heap) (obj : Obj) (fresh : Nat)
    (ht : h.typed doc) (ha : h.alloc obj = some (h',fresh))
    (ho : ObjectTyped doc h' obj) : h'.typed doc := by
  have hp := alloc_tags h h' obj fresh ha
  have hi : ∀ n old, (n,old) ∈ h.objs → n < h.next ∧ ObjectTyped doc h' old := by
    intro n old hm
    exact ⟨(ht.2 n old hm).1,objectTyped_of_tags doc h h' old hp (ht.2 n old hm).2⟩
  simp only [Heap.alloc] at ha
  split at ha
  · cases ha
  · cases ha
    constructor
    · simp only [List.map_cons,List.nodup_cons]
      refine ⟨?_,ht.1⟩
      intro hm
      obtain ⟨⟨n,old⟩,hm,he⟩ := List.mem_map.mp hm
      change n = h.next at he
      subst n
      exact Nat.lt_irrefl h.next (ht.2 h.next old hm).1
    · intro n old hm
      rcases List.mem_cons.mp hm with he | hm
      · cases he
        exact ⟨Nat.lt_succ_self _,ho⟩
      · exact ⟨Nat.lt_succ_of_lt (hi n old hm).1,(hi n old hm).2⟩

theorem sameTag_trans {a b c : Obj} (hab : SameTag a b) (hbc : SameTag b c) : SameTag a c := by
  cases a <;> cases b <;> cases c <;> simp only [SameTag] at hab hbc ⊢
  · exact ⟨hab.1.trans hbc.1,fun ty => (hab.2.1 ty).trans (hbc.2.1 ty),hab.2.2.trans hbc.2.2⟩
  · exact hab.trans hbc

/-- Identity provenance does not assert that an old object's contents stay
unchanged. Stores preserve its existence and its tag (an array's element
descriptor, an object's class); frames supply content equality. -/
def DomainExtends (before after : Heap) : Prop :=
  ∀ n obj, before.get n = some obj → ∃ obj', after.get n = some obj' ∧ SameTag obj obj'

theorem domainExtends_refl (h : Heap) : DomainExtends h h :=
  fun _ obj ho => ⟨obj,ho,sameTag_refl obj⟩

theorem domainExtends_trans (a b c : Heap) (hab : DomainExtends a b)
    (hbc : DomainExtends b c) : DomainExtends a c := by
  intro n obj ho
  obtain ⟨obj',ho',ht⟩ := hab n obj ho
  obtain ⟨obj'',ho'',ht'⟩ := hbc n obj' ho'
  exact ⟨obj'',ho'',sameTag_trans ht ht'⟩

theorem domainExtends_alloc (h h' : Heap) (obj : Obj) (fresh : Nat)
    (ha : h.alloc obj = some (h',fresh)) : DomainExtends h h' :=
  alloc_tags h h' obj fresh ha

theorem domainExtends_set (h : Heap) (target : Nat) (before after : Obj)
    (ho : h.get target = some before) (hs : SameTag before after) :
    DomainExtends h (h.set target after) :=
  set_tags h target before after ho hs

theorem domainExtends_of_tags {h h' : Heap} (hp : TagsPreserved h h') : DomainExtends h h' := hp

/-- An array keeps its element descriptor across every extension. -/
theorem domainExtends_array (before after : Heap) (n : Nat) (elem elem' : Ty) (a a' : Arr)
    (he : DomainExtends before after) (ho : before.get n = some (.arr elem a))
    (ho' : after.get n = some (.arr elem' a')) : elem' = elem := by
  obtain ⟨obj,hn,ht⟩ := he n _ ho
  rw [ho'] at hn
  cases hn
  exact ht.1.symm

/-- An array keeps its length across every extension. -/
theorem domainExtends_length (before after : Heap) (n : Nat) (elem elem' : Ty) (a a' : Arr)
    (he : DomainExtends before after) (ho : before.get n = some (.arr elem a))
    (ho' : after.get n = some (.arr elem' a')) : a.values.length = a'.values.length := by
  obtain ⟨obj,hn,ht⟩ := he n _ ho
  rw [ho'] at hn
  cases hn
  exact ht.2.2

theorem located_of_domain (doc : Doc) (h h' : Heap) (v : Val)
    (ht : h'.typed doc) (he : DomainExtends h h') (hl : Located h v) : Located h' v := by
  cases v <;> try { intro n hn; cases hn }
  case ref r =>
    cases r with
    | none => intro n hn; cases hn
    | some root =>
      obtain ⟨obj,ho⟩ := hl root Reach.refl
      obtain ⟨obj',ho',_⟩ := he root obj ho
      exact located_of_stored doc h' root obj' ht ho'

theorem alloc_not_in_entry (entry h h' : Heap) (obj : Obj) (fresh : Nat)
    (he : DomainExtends entry h) (ha : h.alloc obj = some (h',fresh)) :
    entry.get fresh = none := by
  cases ho : entry.get fresh with
  | none => rfl
  | some old =>
    obtain ⟨now,hn,_⟩ := he fresh old ho
    rw [heap_alloc_fresh h h' obj fresh ha] at hn
    cases hn

def SlotsLocated (doc : Doc) (id : String) (h : Heap) (st : Statics) : Prop :=
  ∀ n, slotReach doc id h st n → ∃ obj, h.get n = some obj

theorem slotsLocated_empty (doc : Doc) (id : String) (h : Heap) (st : Statics)
    (hr : reads doc id = []) : SlotsLocated doc id h st := by
  rintro n ⟨k,hk,_,_,_⟩
  simp only [hr,List.not_mem_nil] at hk

theorem slotsLocated_frame (doc : Doc) (id : String) (h h' : Heap) (st : Statics)
    (hl : SlotsLocated doc id h st) (hf : HeapFrame h h' (slotReach doc id h st)) :
    SlotsLocated doc id h' st := by
  intro n hn
  have old := (slotReach_frame doc id h h' st hf n).mp hn
  obtain ⟨obj,ho⟩ := hl n old
  exact ⟨obj,(hf n old).trans ho⟩

end Sem.Tv
