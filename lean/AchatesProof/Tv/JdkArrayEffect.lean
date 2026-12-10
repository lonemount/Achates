import AchatesProof.Tv.ReadFrame

/-! IR-spec 7.2: primitive bulk rows change one argument identity or allocate
one fresh leaf. These certificates describe actual successful external runs;
no lifted method, model abstraction or continuation occurs. -/
namespace Sem.Tv
open Ir

/-- The complete heap effect, including the returned identity. -/
inductive JdkArrayEffect (s : St) (writes : List Val) : St → Option Val → Prop
  | write (n : Nat) (obj : Obj) (member : Val.ref (some n) ∈ writes)
      (stored : ∃ elem a, s.heap.get n = some (.arr elem a)) (leaf : LeafObject obj) :
      JdkArrayEffect s writes {s with heap := s.heap.set n obj} none
  | alloc (h : Heap) (n : Nat) (obj : Obj) (leaf : LeafObject obj)
      (allocated : s.heap.alloc obj = some (h,n)) :
      JdkArrayEffect s writes {s with heap := h} (some (.ref (some n)))

theorem arrayArg_origin {α : Type} (s : St) (r id : Option Nat) (elem : Ty)
    (pick : Arr → Option (JArray α)) (a : JArrayRef α)
    (read : arrayArg s r elem pick = some (id,a)) : id = r := by
  cases r with
  | none => cases read; rfl
  | some n =>
    simp only [arrayArg] at read
    obtain ⟨obj,_,read⟩ := Option.bind_eq_some_iff.mp read
    cases obj with
    | obj _ _ => cases read
    | arr actual contents =>
      change (if (actual != elem || !contents.typeOk elem) then none else do
        let out ← pick contents
        pure (some n,some out)) = some (id,a) at read
      split at read
      · cases read
      · obtain ⟨out,_,read⟩ := Option.bind_eq_some_iff.mp read
        cases read
        rfl

theorem arrayArg_stored {α : Type} (s : St) (r : Option Nat) (n : Nat) (elem : Ty)
    (pick : Arr → Option (JArray α)) (a : JArrayRef α)
    (read : arrayArg s r elem pick = some (some n,a)) :
    ∃ actual contents, s.heap.get n = some (.arr actual contents) := by
  have origin := arrayArg_origin s r (some n) elem pick a read
  subst r
  simp only [arrayArg] at read
  obtain ⟨obj,stored,read⟩ := Option.bind_eq_some_iff.mp read
  cases obj with
  | obj _ _ => cases read
  | arr actual contents => exact ⟨actual,contents,stored⟩

theorem jdkFill_effect {α : Type} (s post : St) (r : Option Nat) (elem : Ty)
    (pick : Arr → Option (JArray α)) (wrap : JArray α → Arr)
    (leaf : ∀ a, LeafObject (.arr elem (wrap a)))
    (value : α) (model : JArrayRef α → α → JResult (JArrayRef α)) (v : Option Val)
    (run : jdkFill s r elem pick wrap value model = .ok (.fine (post,v))) :
    JdkArrayEffect s [.ref r] post v := by
  simp only [jdkFill] at run
  cases read : arrayArg s r elem pick with
  | none => simp only [read] at run; cases run
  | some pair =>
    obtain ⟨id,a⟩ := pair
    simp only [read] at run
    obtain ⟨out,_,run⟩ := (JResult.bind_eq_ok_iff _ _ _).mp run
    cases id with
    | none => cases out <;> cases run
    | some n =>
      cases out with
      | none => cases run
      | some out =>
        cases run
        have origin := arrayArg_origin s r (some n) elem pick _ read
        exact .write n _ (by simp only [← origin,List.mem_singleton])
          (arrayArg_stored s _ n elem pick _ read) (leaf out)

theorem jdkCopyOf_effect {α : Type} (s post : St) (r : Option Nat) (elem : Ty)
    (pick : Arr → Option (JArray α)) (wrap : JArray α → Arr)
    (leaf : ∀ a, LeafObject (.arr elem (wrap a)))
    (n : JInt) (model : JArrayRef α → JInt → JResult (JArrayRef α)) (v : Option Val)
    (run : jdkCopyOf s r elem pick wrap n model = .ok (.fine (post,v))) :
    JdkArrayEffect s [] post v := by
  simp only [jdkCopyOf] at run
  cases read : arrayArg s r elem pick with
  | none => simp only [read] at run; cases run
  | some pair =>
    obtain ⟨id,a⟩ := pair
    simp only [read] at run
    obtain ⟨out,_,run⟩ := (JResult.bind_eq_ok_iff _ _ _).mp run
    cases out with
    | none => cases run
    | some a =>
      cases allocated : s.heap.alloc (.arr elem (wrap a)) with
      | none => simp only [allocated] at run; cases run
      | some pair =>
        obtain ⟨h,fresh⟩ := pair
        simp only [allocated] at run
        cases run
        exact .alloc h fresh _ (leaf a) allocated

theorem jdkArraycopy_effect {α : Type} (s post : St) (src dst : Option Nat)
    (sp dp len : JInt) (elem : Ty) (pick : Arr → Option (JArray α)) (wrap : JArray α → Arr)
    (leaf : ∀ a, LeafObject (.arr elem (wrap a))) (v : Option Val)
    (run : jdkArraycopy s src dst sp dp len elem pick wrap = .ok (.fine (post,v))) :
    JdkArrayEffect s [.ref dst] post v := by
  simp only [jdkArraycopy] at run
  cases source : arrayArg s src elem pick <;> cases destination : arrayArg s dst elem pick <;>
    simp only [source,destination] at run <;> try cases run
  case some.some a b =>
    obtain ⟨_,a⟩ := a
    obtain ⟨id,b⟩ := b
    obtain ⟨out,_,run⟩ := (JResult.bind_eq_ok_iff _ _ _).mp run
    cases id with
    | none => cases out <;> cases run
    | some n =>
      cases out with
      | none => cases run
      | some out =>
        cases run
        have origin := arrayArg_origin s dst (some n) elem pick _ destination
        exact .write n _ (by simp only [← origin,List.mem_singleton])
          (arrayArg_stored s _ n elem pick _ destination) (leaf out)

theorem arraycopy_effect (s post : St) (src dst : Option Nat) (sp dp len : JInt) (v : Option Val)
    (run : arraycopy s src dst sp dp len = .ok (.fine (post,v))) :
    JdkArrayEffect s [.ref dst] post v := by
  let tag : Option Ty := do
    let n ← src.or dst
    let .arr t _ ← s.heap.get n | none
    pure t
  change (match tag with
    | some .I => jdkArraycopy s src dst sp dp len .I (fun | .i a => some a | _ => none) Arr.i
    | some .J => jdkArraycopy s src dst sp dp len .J (fun | .j a => some a | _ => none) Arr.j
    | some .Z => jdkArraycopy s src dst sp dp len .Z (fun | .z a => some a | _ => none) Arr.z
    | some .B => jdkArraycopy s src dst sp dp len .B (fun | .b a => some a | _ => none) Arr.b
    | some .S => jdkArraycopy s src dst sp dp len .S (fun | .s a => some a | _ => none) Arr.s
    | some .C => jdkArraycopy s src dst sp dp len .C (fun | .c a => some a | _ => none) Arr.c
    | _ => if src.isNone && dst.isNone then
        jdkArraycopy s src dst sp dp len .I (fun | .i a => some a | _ => none) Arr.i
      else .ok .stuck) = .ok (.fine (post,v)) at run
  cases ht : tag with
  | none =>
    simp only [ht] at run
    split at run
    · (apply jdkArraycopy_effect s post src dst sp dp len _ _ _ _ v run; intro a; trivial)
    · cases run
  | some ty =>
    cases ty <;> simp only [ht] at run
    all_goals first
      | (apply jdkArraycopy_effect s post src dst sp dp len _ _ _ _ v run; intro a; trivial)
      | split at run
        · (apply jdkArraycopy_effect s post src dst sp dp len _ _ _ _ v run; intro a; trivial)
        · cases run

/-- Write safety comes from actual argument provenance. A readonly source
can alias a protected slot. Freshness additionally needs a stored scope. -/
theorem JdkArrayEffect.read (original : Heap) (scope : Nat → Prop)
    (names arrays : List String) (s post : St) (writes : List Val) (value : Option Val)
    (state : ReadState original scope names arrays s) (stored : ScopeStored original scope)
    (safe : ∀ v ∈ writes, Avoids s.heap scope v) (effect : JdkArrayEffect s writes post value) :
    ReadState original scope names arrays post ∧ ∀ v, value = some v → Avoids post.heap scope v := by
  have finish (h : Heap) (frame : HeapFrame s.heap h scope)
      (transport : ∀ v, Avoids s.heap scope v → Avoids h scope v) :
      ReadState original scope names arrays {s with heap := h} :=
    ⟨heapFrame_trans original s.heap h scope state.frame frame,
      fun name member v hv => transport v (state.locals name member v hv),
      fun v hv => transport v (state.transport v hv),
      fun name member v hv => (state.arrays name member v hv).transport frame transport⟩
  cases effect with
  | write n obj member prior leaf =>
    have frame := heap_set_frame s.heap n obj scope
      (by intro x hx eq; subst x; exact (safe _ member).root hx)
    have transport : ∀ v, Avoids s.heap scope v → Avoids (s.heap.set n obj) scope v := by
      apply avoids_set s.heap scope n obj
      intro slot b edge
      obtain ⟨elem,a,present⟩ := prior
      exact False.elim (leaf_no_edge _ n b obj slot (by
        simp only [heap_get_set,present,beq_self_eq_true,↓reduceIte,Option.map_some]) leaf edge)
    exact ⟨finish _ frame transport,by intro v eq; cases eq⟩
  | alloc h n obj leaf allocated =>
    obtain ⟨frame,transport,result⟩ := heap_alloc_leaf_avoids s.heap h scope obj n
      (state.stored stored) allocated leaf
    exact ⟨finish h frame transport,by intro v eq; cases eq; exact result⟩

end Sem.Tv
