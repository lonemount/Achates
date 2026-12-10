import AchatesProof.Tv.CallTransport
import AchatesProof.Tv.AccessInvariant
import AchatesProof.Tv.RootPath

/-! Retained roots are framed on full reach. Changed argument roots use the
executor's access transport; their old mutable separation is insufficient
after arbitrary callee stores. Occurrences remain distinct throughout. -/
namespace Sem.Tv
open Ir

theorem call_path_apart {doc : Doc} {id : String} {outer : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc id outer receiver h st roots)
    (i j : Nat) (kept source : LiveRoot) (raw : Val)
    (atKept : roots[i]? = some kept) (path : RootPath doc h roots j source raw)
    (different : i ≠ j) : ∀ n, fp doc h kept.value n → ¬ fp doc h raw n := by
  intro n hk hr
  exact (forest.apart_at i j kept source atKept path.occurrence different).1 n hk
    ⟨path.reached n hr.1,hr.2⟩

theorem call_scalar_apart (doc : Doc) (h : Heap) (kept raw : Val)
    (scalar : scalarValue raw = true) : ∀ n, fp doc h kept n → ¬ fp doc h raw n :=
  fun n _ hr => scalar_noReach h raw scalar n hr.1

/-- The actual constructor entry supplies the receiver identity. Its building
occurrence, rather than mutable disjointness, excludes shared value receivers. -/
theorem call_retained_not_receiver {doc : Doc} {id : String} {outer : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc id outer receiver h st roots)
    (i j : Nat) (kept source : LiveRoot) (n : Nat)
    (atKept : roots[i]? = some kept) (atSource : roots[j]? = some source)
    (different : i ≠ j) (building : source.building = true)
    (actual : source.value = .ref (some n)) :
    ∀ x, reach h kept.value x → (some n : Option Nat) ≠ some x := by
  intro x hx eq
  have same : n = x := Option.some.inj eq
  subst x
  exact (forest.apart_at i j kept source atKept atSource different).2.2 building n actual hx

theorem call_no_receiver (h : Heap) (raw : Val) :
    ∀ n, reach h raw n → (none : Option Nat) ≠ some n := by
  intro _ _ eq
  cases eq

theorem RootPath.call_frame {doc : Doc} {h h' : Heap} {roots : List LiveRoot}
    {index : Nat} {root : LiveRoot} {raw : Val}
    (path : RootPath doc h roots index root raw)
    (frame : HeapFrame h h' (reach h root.value)) : HeapFrame h h' (reach h raw) :=
  fun n hn => frame n (path.reached n hn)

theorem ResultOrigin.call_frame {doc : Doc} {m : Sem.Ir.Method} {entry : Entry}
    {before after : Heap} {raw : Val} (origin : ResultOrigin doc m entry before raw)
    (frame : HeapFrame before after (reach before raw)) : ResultOrigin doc m entry after raw :=
  origin.fp_back (fun n hn => (fp_of_frame doc before after raw frame n).mp hn)

theorem accepts_frame (doc : Doc) (h h' : Heap) (ty : Ty) (raw : Val)
    (frame : HeapFrame h h' (reach h raw)) : accepts doc h' ty raw = accepts doc h ty raw := by
  cases raw <;> cases ty <;> try rfl
  case ref.arr r elem =>
    cases r with
    | none => rfl
    | some n => simp only [accepts,frame n Reach.refl]
  case ref.cls r cls =>
    cases r with
    | none => rfl
    | some n => simp only [accepts,frame n Reach.refl]

theorem FieldFacts.call_frame (doc : Doc) (h h' : Heap) (n : Nat) (actual : String)
    (fields : List (InstanceKey × Val)) (cls name : String) (field : Field) (raw : Val)
    (view : FieldFacts doc h fields cls name field raw)
    (stored : h.get n = some (.obj actual fields))
    (frame : HeapFrame h h' (reach h (.ref (some n)))) :
    FieldFacts doc h' fields cls name field raw := by
  refine ⟨view.stored,?_⟩
  rw [accepts_frame doc h h' field.ty raw (fun x hx =>
    frame x (reach_field_sub h n actual fields (cls,name) raw stored view.stored x hx))]
  exact view.accepted

theorem call_retained_protected {doc : Doc} {caller : String} {outer : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (state : HeapState doc caller outer receiver h st roots)
    (id : String) (e : Entry) (r : LiveRoot) (member : r ∈ roots)
    (heap : e.heap = h) (statics : e.statics = st)
    (reads : ∀ key ∈ Sem.reads doc id, key ∈ Sem.reads doc caller)
    (apart : ∀ v ∈ e.args, ∀ n, fp doc h r.value n → ¬ fp doc h v n) :
    ∀ n, fp doc h r.value n → ProtectedScope doc id e n := by
  intro n hn
  refine ⟨?_,?_,?_⟩
  · rw [heap]; exact state.rootsLocated r member n hn.1
  · intro v hv hr
    rw [heap] at hr
    exact apart v hv n hn ⟨hr,hn.2⟩
  · rintro ⟨key,hkey,v,hv,hr⟩
    rw [heap] at hr
    rw [statics] at hv
    exact state.forest.slots r member n hn ⟨key,reads key hkey,v,hv,hr⟩

/-- Merge two independently justified inventories. Retained occurrences are
a sublist of the old forest. Changed occurrences use the callee's shape and
avoid the protected old identities by the actual executor transport. -/
theorem call_merge_roots {doc : Doc} {id : String} {outer : Entry}
    {receiver : Option Nat} {before after : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc id outer receiver before st roots)
    (callee : String) (input : Entry) (changed kept : List LiveRoot)
    (sublist : kept.Sublist roots)
    (changedShape : (∀ r ∈ changed, Tree doc after r.value) ∧ changed.Pairwise (RootsApart doc after))
    (frames : ∀ r ∈ kept, HeapFrame before after (reach before r.value))
    (scope : ∀ r ∈ kept, ∀ n, fp doc before r.value n → ProtectedScope doc callee input n)
    (safe : ∀ r ∈ changed, Avoids after (ProtectedScope doc callee input) r.value)
    (builtChanged : ∀ r ∈ changed, r.building = false)
    (builtKept : ∀ r ∈ kept, r.building = false) :
    (∀ r ∈ changed ++ kept, Tree doc after r.value) ∧
      (changed ++ kept).Pairwise (RootsApart doc after) := by
  refine ⟨?_,List.pairwise_append.mpr ⟨changedShape.2,?_,?_⟩⟩
  · intro r hr
    rcases List.mem_append.mp hr with hc | hk
    · exact changedShape.1 r hc
    · exact tree_of_frame doc before after r.value (frames r hk)
        (forest.trees r (sublist.subset hk))
  · exact (forest.apart.sublist sublist).imp_of_mem fun ha hb apart =>
      rootsApart_frame doc before after _ _ (frames _ ha) (frames _ hb) apart
  · intro c hc k hk
    refine ⟨?_,?_,?_⟩
    · intro n hcn hkn
      exact safe c hc n hcn.1 (scope k hk n ((fp_of_frame doc before after k.value (frames k hk) n).mp hkn))
    · simp only [builtChanged c hc,Bool.false_eq_true,false_implies]
    · simp only [builtKept k hk,Bool.false_eq_true,false_implies]

/-- An argument reached through another root's path does not reach a
building receiver: the receiver is isolated from every other root's reach. -/
theorem call_path_not_building {doc : Doc} {id : String} {outer : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc id outer receiver h st roots)
    (i j : Nat) (kept source : LiveRoot) (raw : Val)
    (atKept : roots[i]? = some kept) (path : RootPath doc h roots j source raw)
    (different : i ≠ j) (building : kept.building = true) (n : Nat)
    (actual : kept.value = .ref (some n)) : ¬ reach h raw n := fun hr =>
  (forest.apart_at i j kept source atKept path.occurrence different).2.1 building n actual
    (path.reached n hr)

theorem call_scalar_not_building (h : Heap) (raw : Val) (scalar : scalarValue raw = true) (n : Nat) :
    ¬ reach h raw n :=
  scalar_noReach h raw scalar n

/-- A building receiver that the call does not receive is in the callee's
protected scope: located, reached by no argument, and in no read slot. -/
theorem call_building_protected {doc : Doc} {caller : String} {outer : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (state : HeapState doc caller outer receiver h st roots)
    (id : String) (e : Entry) (r : LiveRoot) (member : r ∈ roots)
    (heap : e.heap = h) (statics : e.statics = st)
    (reads : ∀ key ∈ Sem.reads doc id, key ∈ Sem.reads doc caller)
    (building : r.building = true) (n : Nat) (actual : r.value = .ref (some n))
    (args : ∀ v ∈ e.args, ¬ reach h v n) : ProtectedScope doc id e n := by
  refine ⟨?_,?_,?_⟩
  · rw [heap]; exact state.rootsLocated r member n (by rw [actual]; exact Reach.refl)
  · intro v hv hr
    rw [heap] at hr
    exact args v hv hr
  · rintro ⟨key,hkey,v,hv,hr⟩
    rw [heap] at hr
    rw [statics] at hv
    exact state.forest.buildingSlots r member building n actual ⟨key,reads key hkey,v,hv,hr⟩

/-- `call_merge_roots` with retained building receivers: each one's identity
is protected from the callee, so no changed root reaches it after the call. -/
theorem call_merge_roots_building {doc : Doc} {id : String} {outer : Entry}
    {receiver : Option Nat} {before after : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc id outer receiver before st roots)
    (callee : String) (input : Entry) (changed kept : List LiveRoot)
    (sublist : kept.Sublist roots)
    (changedShape : (∀ r ∈ changed, Tree doc after r.value) ∧ changed.Pairwise (RootsApart doc after))
    (frames : ∀ r ∈ kept, HeapFrame before after (reach before r.value))
    (scope : ∀ r ∈ kept, ∀ n, fp doc before r.value n → ProtectedScope doc callee input n)
    (safe : ∀ r ∈ changed, Avoids after (ProtectedScope doc callee input) r.value)
    (builtChanged : ∀ r ∈ changed, r.building = false)
    (keptScope : ∀ r ∈ kept, r.building = true → ∀ n, r.value = .ref (some n) →
      ProtectedScope doc callee input n) :
    (∀ r ∈ changed ++ kept, Tree doc after r.value) ∧
      (changed ++ kept).Pairwise (RootsApart doc after) := by
  refine ⟨?_,List.pairwise_append.mpr ⟨changedShape.2,?_,?_⟩⟩
  · intro r hr
    rcases List.mem_append.mp hr with hc | hk
    · exact changedShape.1 r hc
    · exact tree_of_frame doc before after r.value (frames r hk)
        (forest.trees r (sublist.subset hk))
  · exact (forest.apart.sublist sublist).imp_of_mem fun ha hb apart =>
      rootsApart_frame doc before after _ _ (frames _ ha) (frames _ hb) apart
  · intro c hc k hk
    refine ⟨?_,?_,?_⟩
    · intro n hcn hkn
      exact safe c hc n hcn.1 (scope k hk n ((fp_of_frame doc before after k.value (frames k hk) n).mp hkn))
    · simp only [builtChanged c hc,Bool.false_eq_true,false_implies]
    · intro hb n hv hr
      exact safe c hc n hr (keptScope k hk hb n hv)

/-- With no caller read slots, no identity is slot-reachable. -/
theorem call_no_slot_at (doc : Doc) (id : String) (h : Heap) (st : Statics)
    (empty : reads doc id = []) (n : Nat) : ¬ slotReach doc id h st n := by
  rintro ⟨key,member,_⟩
  rw [empty] at member
  cases member

end Sem.Tv
