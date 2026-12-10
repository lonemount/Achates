import AchatesProof.Tv.CallExit
import AchatesProof.Tv.EntryState
import AchatesProof.Tv.ObjectStep
import AchatesProof.Tv.ResultBoundary
import AchatesProof.Tv.AccessInvariant

/-! Caller preservation and the new root inventory have different sources.
The callee's successful rows/shape justify the latter; its actual execution
frame and value clause compose preservation from the caller's original entry.
No equality between model values selects a root identity. -/
namespace Sem.Tv
open Ir

/-- A constructor receiver is either absent from the original caller heap
or is that caller activation's own excepted receiver. Mutable-footprint
freshness alone cannot establish this for a value-class object. -/
def ReceiverOrigin (entry : Entry) (receiver : Option Nat) (raw : Val) : Prop :=
  ∀ n, raw = .ref (some n) → entry.heap.get n = none ∨ receiver = some n

theorem receiverOrigin_fresh (entry : Entry) (receiver : Option Nat) (n : Nat)
    (fresh : entry.heap.get n = none) : ReceiverOrigin entry receiver (.ref (some n)) := by
  intro actual eq
  have same : n = actual := Option.some.inj (Val.ref.inj eq)
  subst actual
  exact Or.inl fresh

theorem receiverOrigin_own (entry : Entry) (n : Nat) :
    ReceiverOrigin entry (some n) (.ref (some n)) := by
  intro actual eq
  have same : n = actual := Option.some.inj (Val.ref.inj eq)
  subst actual
  exact Or.inr rfl

/-- Reconstruct any checked post-call root inventory while composing the
caller's original preservation scopes. Frames concern the actual execution;
post-root shape and readiness are separate obligations of the node walk. -/
theorem Forest.call_rebuild {doc : Doc} {id : String} {entry : Entry}
    {outerReceiver : Option Nat} {before after : Heap} {st : Statics} {roots : List LiveRoot}
    (prior : Forest doc id entry outerReceiver before st roots)
    (callee : String) (input : Entry) (value : Option Val) (receiver : Option Nat)
    (inputHeap : input.heap = before)
    (keeps : Sem.keepsReads doc callee input (.ok (.fine (after,st,value))))
    (ctor : ∀ m, method doc callee = some m → isCtor m = true →
      ∃ n, receiver = some n ∧ input.args[0]? = some (.ref (some n)))
    (freshOrOwn : ∀ n, receiver = some n → entry.heap.get n = none ∨ outerReceiver = some n)
    (readFrame : HeapFrame before after (fun n => slotReach doc id entry.heap entry.statics n ∧
      ∀ v ∈ entry.args, ¬ reach entry.heap v n))
    (post : List LiveRoot)
    (trees : ∀ r ∈ post, Tree doc after r.value)
    (apart : post.Pairwise (RootsApart doc after))
    (slots : ∀ r ∈ post, ∀ n, fp doc after r.value n → ¬ slotReach doc id after st n)
    (ready : ∀ r ∈ post, RootReady doc after r)
    (building : ∀ r ∈ post, r.building = true → ∃ n, r.value = .ref (some n))
    (buildingSlots : ∀ r ∈ post, r.building = true → ∀ n,
      r.value = .ref (some n) → ¬ slotReach doc id after st n) :
    Forest doc id entry outerReceiver after st post := by
  have values := call_keepsValues doc callee input after st value receiver keeps ctor
  rw [inputHeap] at values
  exact ⟨trees,apart,slots,ready,building,buildingSlots,
    heapFrame_trans entry.heap before after _ prior.reads readFrame,
    keepsValues_call doc entry.heap before after outerReceiver receiver prior.values values freshOrOwn⟩

/-- A complete-call boundary can change root flags and order without changing
their raw values. Typed allocation-domain growth retains every old root's
location, including references whose descendants were replaced by the call. -/
theorem HeapState.call_rebuild {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {before after : Heap} {st : Statics} {roots post : List LiveRoot}
    (prior : HeapState doc id entry receiver before st roots)
    (typed : after.typed doc) (domain : DomainExtends before after)
    (forest : Forest doc id entry receiver after st post)
    (oldValues : ∀ r ∈ post, ∃ old ∈ roots, old.value = r.value) :
    HeapState doc id entry receiver after st post := by
  refine ⟨forest,typed,domainExtends_trans entry.heap before after prior.domain domain,?_,?_,prior.entrySlotsLocated⟩
  · intro root member
    obtain ⟨old,hm,eq⟩ := oldValues root member
    rw [← eq]
    exact located_of_domain doc before after old.value typed domain (prior.rootsLocated old hm)
  · rintro n ⟨key,hkey,v,hv,hr⟩
    have located : Located before v := fun x hx => prior.slotsLocated x ⟨key,hkey,v,hv,hx⟩
    exact located_of_domain doc before after v typed domain located n hr

/-- A returned root may be newly allocated. Its location is read from the
actual post-heap reader rather than attributed to an old root occurrence. -/
theorem HeapState.call_rebuild_located {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {before after : Heap} {st : Statics} {roots post : List LiveRoot}
    (prior : HeapState doc id entry receiver before st roots)
    (typed : after.typed doc) (domain : DomainExtends before after)
    (forest : Forest doc id entry receiver after st post)
    (located : ∀ r ∈ post, Located after r.value) :
    HeapState doc id entry receiver after st post := by
  refine ⟨forest,typed,domainExtends_trans entry.heap before after prior.domain domain,
    located,?_,prior.entrySlotsLocated⟩
  rintro n ⟨key,hkey,v,hv,hr⟩
  have located : Located before v := fun x hx => prior.slotsLocated x ⟨key,hkey,v,hv,hx⟩
  exact located_of_domain doc before after v typed domain located n hr

/-- Shape excludes the callee's old argument/slot reach. Actual execution
excludes the remaining stored old identities. Together every mutable
identity of an ordinary returned value is fresh in the pre-call heap. -/
theorem call_result_fresh (doc : Doc) (id : String) (m : Method) (input : Entry)
    (heap : Heap) (statics : Statics) (raw : Val)
    (ordinary : isCtor m = false) (named : m.id = id)
    (shaped : shape doc m input heap statics (some raw))
    (safe : Avoids heap (ProtectedScope doc id input) raw) :
    ∀ n, fp doc heap raw n → input.heap.get n = none := by
  intro n footprint
  have fresh := shaped.2.2.1 raw (by simp) n footprint
  cases stored : input.heap.get n with
  | none => rfl
  | some obj =>
    apply False.elim
    apply safe n footprint.1
    refine ⟨⟨obj,stored⟩,?_,?_⟩
    · simpa only [declaredArgs,ordinary,Bool.false_eq_true,ite_false] using fresh.1
    · simpa only [named] using fresh.2

theorem HeapState.call_resultOrigin {doc : Doc} {m : Method} {entry : Entry}
    {receiver : Option Nat} {before after : Heap} {st : Statics} {roots : List LiveRoot}
    (prior : HeapState doc m.id entry receiver before st roots) (raw : Val)
    (fresh : ∀ n, fp doc after raw n → before.get n = none)
    (args : OriginalArgsLocated m entry) : ResultOrigin doc m entry after raw := by
  apply resultOrigin_fresh doc m entry after raw _ args prior.entrySlotsLocated
  intro n footprint
  have absent := fresh n footprint
  cases original : entry.heap.get n with
  | none => rfl
  | some obj =>
    obtain ⟨obj',stored,_⟩ := prior.domain n obj original
    rw [absent] at stored
    cases stored

/-- A constructed receiver keeps its caller provenance. Each footprint node
after the call is either absent from the call's input heap (so from the
caller's entry heap) or, by the callee's access frame and its shape, was in
the receiver's own input footprint, where the receiver's prior origin applies. -/
theorem HeapState.ctor_resultOrigin {doc : Doc} {m : Method} {entry : Entry}
    {receiver : Option Nat} {before : Heap} {st : Statics} {roots : List LiveRoot}
    (prior : HeapState doc m.id entry receiver before st roots)
    (callee : Method) (id : String) (input : Entry) (after : Heap) (statics : Statics) (raw : Val)
    (value : Option Val) (heapEq : input.heap = before) (received : input.args[0]? = some raw)
    (ctor : isCtor callee = true) (named : callee.id = id)
    (shaped : shape doc callee input after statics (if isCtor callee then input.args[0]? else value))
    (access : ∀ v, Avoids input.heap (ProtectedScope doc id input) v →
      Avoids after (ProtectedScope doc id input) v)
    (domain : DomainExtends input.heap after)
    (origin : ResultOrigin doc m entry before raw)
    (args : OriginalArgsLocated m entry) : ResultOrigin doc m entry after raw := by
  simp only [ctor,ite_true,received] at shaped
  have safe := access raw (protectedScope_args doc id input raw (List.mem_of_getElem? received))
  intro n footprint
  have item := shaped.2.2.1 raw (by simp) n footprint
  cases stored : input.heap.get n with
  | none =>
    have absent : entry.heap.get n = none := by
      cases original : entry.heap.get n with
      | none => rfl
      | some obj =>
        obtain ⟨obj',inBefore,_⟩ := prior.domain n obj original
        rw [← heapEq,stored] at inBefore
        cases inBefore
    constructor
    · intro a member reached
      obtain ⟨obj,hs⟩ := args a member n reached
      rw [absent] at hs
      cases hs
    · intro reached
      obtain ⟨obj,hs⟩ := prior.entrySlotsLocated n reached
      rw [absent] at hs
      cases hs
  | some obj =>
    have mutable : MutableAt doc input.heap n := by
      obtain ⟨obj',later,tag⟩ := domain n obj stored
      have hm : MutableAt doc after n := footprint.2
      simp only [MutableAt,later] at hm
      simp only [MutableAt,stored]
      cases obj with
      | arr _ _ => trivial
      | obj cls _ =>
        cases obj' with
        | arr _ _ => exact False.elim tag
        | obj cls' _ =>
          have same : cls = cls' := tag
          subst same
          exact hm
    have own : reach input.heap raw n := by
      apply Classical.byContradiction
      intro unreached
      apply safe n footprint.1
      refine ⟨⟨obj,stored⟩,?_,by simpa only [named] using item.2⟩
      intro v member reached
      obtain ⟨rest,split⟩ : ∃ rest, input.args = raw :: rest := by
        cases hargs : input.args with
        | nil => simp only [hargs,List.getElem?_nil,reduceCtorEq] at received
        | cons head tail =>
          simp only [hargs,List.getElem?_cons_zero,Option.some.injEq] at received
          exact ⟨tail,by rw [received]⟩
      rw [split] at member
      rcases List.mem_cons.mp member with same | tail
      · subst same; exact unreached reached
      · apply item.1 v _ reached
        simpa only [declaredArgs,ctor,ite_true,split,List.drop_succ_cons,List.drop_zero] using tail
    exact origin n ⟨heapEq ▸ own,heapEq ▸ mutable⟩

/-- A caller value passed to a callee keeps its provenance: by the callee's
access frame each node it reaches after the call is fresh or was reached
before from one of the callee's arguments, each of which has its own; a
callee without static reads reaches no read slot. -/
theorem HeapState.arg_resultOrigin {doc : Doc} {m : Method} {entry : Entry}
    {receiver : Option Nat} {before : Heap} {st : Statics} {roots : List LiveRoot}
    (prior : HeapState doc m.id entry receiver before st roots)
    (id : String) (input : Entry) (after : Heap) (raw : Val)
    (heapEq : input.heap = before) (member : raw ∈ input.args)
    (access : ∀ v, Avoids input.heap (ProtectedScope doc id input) v →
      Avoids after (ProtectedScope doc id input) v)
    (domain : DomainExtends input.heap after)
    (readsNil : reads doc id = [])
    (origins : ∀ v ∈ input.args, ResultOrigin doc m entry before v)
    (args : OriginalArgsLocated m entry) : ResultOrigin doc m entry after raw := by
  have safe := access raw (protectedScope_args doc id input raw member)
  intro n footprint
  cases stored : input.heap.get n with
  | none =>
    have absent : entry.heap.get n = none := by
      cases original : entry.heap.get n with
      | none => rfl
      | some obj =>
        obtain ⟨obj',inBefore,_⟩ := prior.domain n obj original
        rw [← heapEq,stored] at inBefore
        cases inBefore
    constructor
    · intro a member reached
      obtain ⟨obj,hs⟩ := args a member n reached
      rw [absent] at hs
      cases hs
    · intro reached
      obtain ⟨obj,hs⟩ := prior.entrySlotsLocated n reached
      rw [absent] at hs
      cases hs
  | some obj =>
    have mutable : MutableAt doc input.heap n := by
      obtain ⟨obj',later,tag⟩ := domain n obj stored
      have hm : MutableAt doc after n := footprint.2
      simp only [MutableAt,later] at hm
      simp only [MutableAt,stored]
      cases obj with
      | arr _ _ => trivial
      | obj cls _ =>
        cases obj' with
        | arr _ _ => exact False.elim tag
        | obj cls' _ =>
          have same : cls = cls' := tag
          subst same
          exact hm
    have source : ∃ v ∈ input.args, reach input.heap v n := by
      apply Classical.byContradiction
      intro unreached
      apply safe n footprint.1
      refine ⟨⟨obj,stored⟩,?_,?_⟩
      · intro v hv reached
        exact unreached ⟨v,hv,reached⟩
      · intro ⟨key,hkey,_⟩
        rw [readsNil] at hkey
        cases hkey
    obtain ⟨v,hv,reached⟩ := source
    exact origins v hv n ⟨heapEq ▸ reached,heapEq ▸ mutable⟩

theorem null_noReach (h : Heap) : ∀ n, ¬ reach h (.ref none) n := fun _ reached => reached

/-- A scalar has an empty footprint: its provenance holds at every heap. -/
theorem resultOrigin_scalar (doc : Doc) (m : Method) (e : Entry) (h : Heap) (v : Val)
    (scalar : ∀ n, ¬ reach h v n) : ResultOrigin doc m e h v :=
  fun n footprint => False.elim (scalar n footprint.1)

/-- Shape is occurrence based. A permutation followed by a sublist cannot
manufacture another occurrence of a mutable argument or constructor result. -/
theorem call_shape_roots (doc : Doc) (m : Method) (input : Entry) (heap : Heap)
    (statics : Statics) (value : Option Val) (roots : List LiveRoot) (rest : List Val)
    (shaped : shape doc m input heap statics value)
    (order : (declaredArgs m input ++ value.toList).Perm (roots.map LiveRoot.value ++ rest))
    (built : ∀ r ∈ roots, r.building = false) :
    (∀ r ∈ roots, Tree doc heap r.value) ∧ roots.Pairwise (RootsApart doc heap) := by
  have pair := shaped.2.1.perm order (fun h n hb ha => h n ha hb)
  have selected := pair.sublist (List.sublist_append_left (roots.map LiveRoot.value) rest)
  refine ⟨?_,?_⟩
  · intro r hr
    exact shaped.1 r.value (order.symm.subset (List.mem_append_left rest (List.mem_map.mpr ⟨r,hr,rfl⟩)))
  · have raw := List.pairwise_map.mp selected
    exact raw.imp_of_mem fun ha hb h => ⟨h,
      by simp only [built _ ha,Bool.false_eq_true,false_implies],
      by simp only [built _ hb,Bool.false_eq_true,false_implies]⟩

theorem HeapState.object_receiverOrigin {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h h' : Heap} {st : Statics} {roots : List LiveRoot}
    (state : HeapState doc id entry receiver h st roots) (cls : String) (root : Nat)
    (allocated : allocObject doc cls h = some (h',root)) :
    ReceiverOrigin entry receiver (.ref (some root)) :=
  receiverOrigin_fresh entry receiver root (state.allocObject_fresh cls root allocated root Reach.refl)

/-- Scalar roots have no heap reach, but still keep their separate argument
occurrences for the caller's original-identity result boundary. -/
theorem Forest.scalar_cons {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc id entry receiver h st roots) (raw : Val)
    (scalar : scalarValue raw = true) :
    Forest doc id entry receiver h st (⟨raw,false,false⟩::roots) :=
  forest_insert_scalar doc id entry receiver h st [] roots raw false forest scalar

theorem call_old_root {roots : List LiveRoot} (index : Nat) (old : LiveRoot)
    (selected : roots[index]? = some old) :
    ∃ prior ∈ roots, prior.value = (LiveRoot.mk old.value old.nullable false).value :=
  ⟨old,List.mem_of_getElem? selected,rfl⟩

theorem call_old_located {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {before : Heap} {st : Statics} {roots : List LiveRoot}
    (prior : HeapState doc id entry receiver before st roots) (after : Heap)
    (typed : after.typed doc) (domain : DomainExtends before after) (raw : Val)
    (old : ∃ r ∈ roots, r.value = raw) : Located after raw := by
  obtain ⟨root,member,rfl⟩ := old
  exact located_of_domain doc before after root.value typed domain (prior.rootsLocated root member)

theorem call_no_read_frame (doc : Doc) (id : String) (entry : Entry) (before after : Heap)
    (empty : reads doc id = []) :
    HeapFrame before after (fun n => slotReach doc id entry.heap entry.statics n ∧
      ∀ v ∈ entry.args, ¬ reach entry.heap v n) := by
  rintro n ⟨⟨key,member,_⟩,_⟩
  rw [empty] at member
  cases member

theorem call_no_slots (doc : Doc) (id : String) (h : Heap) (st : Statics)
    (roots : List LiveRoot) (empty : reads doc id = []) :
    ∀ r ∈ roots, ∀ n, fp doc h r.value n → ¬ slotReach doc id h st n := by
  rintro _ _ _ _ ⟨key,member,_⟩
  rw [empty] at member
  cases member

theorem call_ctor_receiver (doc : Doc) (id : String) (m : Method) (entry : Entry) (n : Nat)
    (_selected : method doc id = some m) (arg : entry.args[0]? = some (.ref (some n))) :
    ∀ callee, method doc id = some callee → isCtor callee = true →
      ∃ root, some n = some root ∧ entry.args[0]? = some (.ref (some root)) :=
  fun _ _ _ => ⟨n,rfl,arg⟩

theorem call_ordinary_receiver (doc : Doc) (id : String) (m : Method) (entry : Entry)
    (selected : method doc id = some m) (ordinary : isCtor m = false) :
    ∀ callee, method doc id = some callee → isCtor callee = true →
      ∃ root, none = some root ∧ entry.args[0]? = some (.ref (some root)) := by
  intro callee found ctor
  have same : callee = m := Option.some.inj (found.symm.trans selected)
  subst callee
  rw [ordinary] at ctor
  cases ctor

theorem call_none_ne_some (x : Nat) : (none : Option Nat) ≠ some x := fun h => by cases h

/-- A callee keeps a value-class object other than its own constructor
receiver (`keepsReads`' second clause): the caller's view of it holds after
the call. -/
theorem ObjectFacts.call_keeps {doc : Doc} {id : String} {e : Entry} {h' : Heap} {st' : Statics}
    {v : Option Val} {raw : Val} {cls : String} {x : Nat} {fields : List (InstanceKey × Val)}
    (keeps : keepsReads doc id e (.ok (.fine (h',st',v))))
    (view : ObjectFacts e.heap raw cls x fields) (value : valueClass doc cls = true)
    (receiver : Option Nat)
    (sound : ∀ callee, method doc id = some callee → isCtor callee = true →
      ∃ root, receiver = some root ∧ e.args[0]? = some (.ref (some root)))
    (notReceiver : receiver ≠ some x) :
    ObjectFacts h' raw cls x fields := by
  refine ⟨view.raw,?_⟩
  have kept := keeps.2 x cls fields view.stored value (by
    intro m hm hc eq
    obtain ⟨root,hr,ha⟩ := sound m hm hc
    rw [eq] at ha
    cases ha
    exact notReceiver hr)
  rw [kept]
  exact view.stored

theorem receiverOrigin_none (entry : Entry) (receiver : Option Nat) :
    ∀ n, (none : Option Nat) = some n → entry.heap.get n = none ∨ receiver = some n := by
  intro n impossible
  cases impossible

theorem receiverOrigin_at (entry : Entry) (outerReceiver : Option Nat) (raw : Val) (receiver : Nat)
    (origin : ReceiverOrigin entry outerReceiver raw) (actual : raw = .ref (some receiver)) :
    ∀ n, some receiver = some n → entry.heap.get n = none ∨ outerReceiver = some n := by
  intro n same
  cases same
  exact origin receiver actual

theorem resultOrigin_immutable (doc : Doc) (m : Method) (entry : Entry) (h : Heap) (raw : Val)
    (immutable : ImmutableReach doc h raw) : ResultOrigin doc m entry h raw :=
  fun n footprint => False.elim (immutable.no_fp n footprint)

/-- Ordinary calls retain the complete argument prefix regardless of the
raw successful return. No return-value inversion is needed to read it. -/
theorem call_argument_roots (doc : Doc) (m : Method) (input : Entry) (heap : Heap)
    (statics : Statics) (value : Option Val) (roots : List LiveRoot) (rest : List Val)
    (shaped : shape doc m input heap statics value)
    (order : (declaredArgs m input).Perm (roots.map LiveRoot.value ++ rest))
    (built : ∀ r ∈ roots, r.building = false) :
    (∀ r ∈ roots, Tree doc heap r.value) ∧ roots.Pairwise (RootsApart doc heap) := by
  have argumentsPair :=  shaped.2.1.sublist (List.sublist_append_left (declaredArgs m input) value.toList)
  have pair := argumentsPair.perm order (fun h n hb ha => h n ha hb)
  have selected := pair.sublist (List.sublist_append_left (roots.map LiveRoot.value) rest)
  refine ⟨?_,?_⟩
  · intro r hr
    exact shaped.1 r.value (List.mem_append_left _
      (order.symm.subset (List.mem_append_left rest (List.mem_map.mpr ⟨r,hr,rfl⟩))))
  · have raw := List.pairwise_map.mp selected
    exact raw.imp_of_mem fun ha hb h => ⟨h,
      by simp only [built _ ha,Bool.false_eq_true,false_implies],
      by simp only [built _ hb,Bool.false_eq_true,false_implies]⟩

theorem call_keeps_statics (doc : Doc) (id : String) (input : Entry)
    (heap : Heap) (statics before : Statics) (value : Option Val)
    (same : statics = before) (keeps : keepsReads doc id input (.ok (.fine (heap,statics,value)))) :
    keepsReads doc id input (.ok (.fine (heap,before,value))) := by simpa only [same] using keeps

theorem call_shape_statics (doc : Doc) (m : Method) (input : Entry)
    (heap : Heap) (statics before : Statics) (value : Option Val)
    (same : statics = before) (shaped : shape doc m input heap statics value) :
    shape doc m input heap before value := by simpa only [same] using shaped

theorem HeapState.statics_eq {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {heap : Heap} {statics : Statics} {roots : List LiveRoot}
    (state : HeapState doc id entry receiver heap statics roots) (after : Statics)
    (same : after = statics) : HeapState doc id entry receiver heap after roots := by
  rw [same]; exact state

theorem call_no_slot_back (doc : Doc) (id : String) (entry : Entry) (heap : Heap) (statics : Statics)
    (empty : reads doc id = []) :
    ∀ n, slotReach doc id heap statics n → slotReach doc id entry.heap entry.statics n := by
  rintro _ ⟨key,member,_⟩
  rw [empty] at member
  cases member

theorem ResultOrigin.raw_eq {doc : Doc} {m : Method} {entry : Entry} {heap : Heap} {a b : Val}
    (origin : ResultOrigin doc m entry heap a) (same : a = b) : ResultOrigin doc m entry heap b := by
  rw [← same]; exact origin

theorem receiverOrigin_entry (entry : Entry) (n : Nat) (raw : Val)
    (original : entry.args[0]? = some raw) (actual : entry.args[0]? = some (.ref (some n))) :
    ReceiverOrigin entry (some n) raw := by
  have same : raw = .ref (some n) := Option.some.inj (original.symm.trans actual)
  rw [same]
  exact receiverOrigin_own entry n

theorem call_no_read_safe (doc : Doc) (id : String) (entry : Entry) (heap : Heap) (raw : Val)
    (empty : reads doc id = []) : ReadSafe doc id entry heap raw := by
  constructor
  rintro _ _ ⟨⟨key,member,_⟩,_⟩
  rw [empty] at member
  cases member

end Sem.Tv
