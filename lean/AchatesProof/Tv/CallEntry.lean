import AchatesProof.Tv.CallBoundary

/-! Callee assumptions are consequences of the caller's actual heap forest.
Parameter positions and root occurrences are retained: equal model values
provide neither disjointness nor a constructor receiver identity. -/
namespace Sem.Tv
open Ir

/-- Calls may permute arguments, but preserve every root occurrence. The
symmetry proof covers both mutable footprints and building isolation. -/
theorem Forest.perm {doc : Doc} {id : String} {e : Entry} {receiver : Option Nat}
    {h : Heap} {st : Statics} {roots reordered : List LiveRoot}
    (forest : Forest doc id e receiver h st roots) (order : roots.Perm reordered) :
    Forest doc id e receiver h st reordered where
  trees r hr := forest.trees r (order.symm.subset hr)
  apart := forest.apart.perm order (fun apart => rootsApart_symm doc h _ _ apart)
  slots r hr := forest.slots r (order.symm.subset hr)
  ready r hr := forest.ready r (order.symm.subset hr)
  building r hr := forest.building r (order.symm.subset hr)
  buildingSlots r hr := forest.buildingSlots r (order.symm.subset hr)
  reads := forest.reads
  values := forest.values

theorem rootReady_nonnull (doc : Doc) (h : Heap) (r : LiveRoot)
    (ready : RootReady doc h r) (built : r.building = false) :
    nonnullReach doc h r.value := by
  intro n hn
  have hr := ready.2 n hn
  cases ho : h.get n with
  | none => trivial
  | some obj =>
    cases obj with
    | arr elem a => cases a <;> first | trivial | simpa only [ho] using hr
    | obj cls fs =>
      simp only [ho] at hr
      intro decls key field hd hf ht hnull
      exact hr decls key field hd hf ht hnull (Or.inl built)

/-- A callee may weaken a root's nullability but cannot use a building
receiver as an ordinary nonnull argument. -/
theorem callee_nonnull {doc : Doc} {caller : String} {outer : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc caller outer receiver h st roots)
    (id : String) (m : Method) (e : Entry) (i : Nat) (p : Param) (r : LiveRoot)
    (hm : method doc id = some m) (hp : (ordinaryParams m)[i]? = some p)
    (heap : e.heap = h) (arg : e.args[i]? = some r.value) (member : r ∈ roots)
    (nullable : r.nullable = true → p.nullable = true) (built : r.building = false) :
    read doc id (.nonnull i) e := by
  refine ⟨m,r.value,p,hm,arg,hp,?_,?_⟩
  · rcases (forest.ready r member).1 with hn | hn
    · exact Or.inl (nullable hn)
    · exact Or.inr hn
  · rw [heap]
    exact rootReady_nonnull doc h r (forest.ready r member) built

/-- Every non-nullable reference field of an object holds a reference. -/
def fieldsNonnull (doc : Doc) (cls : String) (fs : List (InstanceKey × Val)) : Bool :=
  match fieldsOf doc cls with
  | some decls => decls.all fun (k,f) => !(f.ty.isRef && !f.nullable) || lookup fs k != some (.ref none)
  | none => false

theorem fieldsNonnull_spec (doc : Doc) (cls : String) (fs : List (InstanceKey × Val))
    (h : fieldsNonnull doc cls fs = true) :
    ∀ decls k f, fieldsOf doc cls = some decls → (k,f) ∈ decls → f.ty.isRef = true →
      f.nullable = false → lookup fs k ≠ some (.ref none) := by
  intro decls k f hd hmem href hnull
  simp only [fieldsNonnull,hd,List.all_eq_true] at h
  have := h (k,f) hmem
  simp only [href,hnull,Bool.not_false,Bool.and_true,Bool.not_true,Bool.false_or] at this
  intro same
  rw [same] at this
  exact absurd this (by decide)

/-- A building constructor receiver is a nonnull argument once its own
non-nullable reference fields hold references: below it, the forest's
readiness applies as for any root. -/
theorem callee_nonnull_building {doc : Doc} {caller : String} {outer : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc caller outer receiver h st roots)
    (id : String) (m : Method) (e : Entry) (i : Nat) (p : Param) (r : LiveRoot)
    (hm : method doc id = some m) (hp : (ordinaryParams m)[i]? = some p)
    (heap : e.heap = h) (arg : e.args[i]? = some r.value) (member : r ∈ roots)
    (n : Nat) (cls : String) (fs : List (InstanceKey × Val))
    (raw : r.value = .ref (some n)) (stored : h.get n = some (.obj cls fs))
    (fields : fieldsNonnull doc cls fs = true) :
    read doc id (.nonnull i) e := by
  refine ⟨m,r.value,p,hm,arg,hp,Or.inr (by rw [raw]; intro same; cases same),?_⟩
  rw [heap]
  intro n' hn'
  by_cases same : n' = n
  · subst same
    rw [stored]
    exact fieldsNonnull_spec doc cls fs fields
  · have hr := (forest.ready r member).2 n' hn'
    cases ho : h.get n' with
    | none => trivial
    | some obj =>
      cases obj with
      | arr elem a => cases a <;> first | trivial | simpa only [ho] using hr
      | obj c fs' =>
        simp only [ho] at hr
        intro decls key field hd hf ht hnull
        exact hr decls key field hd hf ht hnull (Or.inr (by rw [raw]; intro eq; cases eq; exact same rfl))

/-- Read sets are checked on the actual document. A root separated from the
caller activation's slots is separated from any callee subset of those slots. -/
theorem callee_unshared {doc : Doc} {caller : String} {outer : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc caller outer receiver h st roots)
    (id : String) (e : Entry) (i : Nat) (r : LiveRoot)
    (heap : e.heap = h) (statics : e.statics = st) (arg : e.args[i]? = some r.value)
    (member : r ∈ roots) (reads : ∀ key ∈ Sem.reads doc id, key ∈ Sem.reads doc caller) :
    read doc id (.unshared i) e := by
  refine ⟨r.value,arg,?_,?_⟩
  · rw [heap]; exact forest.trees r member
  · rw [heap,statics]
    intro n hn ⟨key,hkey,v,hv,hr⟩
    exact forest.slots r member n hn ⟨key,reads key hkey,v,hv,hr⟩

/-- The positional premise distinguishes occurrences even when their values
compare equal. Swapped call arguments use the symmetric footprint relation. -/
theorem callee_disjoint {doc : Doc} {caller : String} {outer : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc caller outer receiver h st roots)
    (id : String) (e : Entry) (i j a b : Nat) (ra rb : LiveRoot)
    (heap : e.heap = h) (argA : e.args[i]? = some ra.value) (argB : e.args[j]? = some rb.value)
    (rootA : roots[a]? = some ra) (rootB : roots[b]? = some rb) (different : a ≠ b) :
    read doc id (.disjoint i j) e := by
  refine ⟨ra.value,rb.value,argA,argB,?_⟩
  rw [heap]
  have ha : a < roots.length := List.getElem?_eq_some_iff.mp rootA |>.1
  have hb : b < roots.length := List.getElem?_eq_some_iff.mp rootB |>.1
  have ea : roots[a] = ra := List.getElem?_eq_some_iff.mp rootA |>.2
  have eb : roots[b] = rb := List.getElem?_eq_some_iff.mp rootB |>.2
  rcases Nat.lt_or_gt_of_ne different with hab | hba
  · have apart := forest.apart.rel_getElem_of_lt ha hb hab
    rw [ea,eb] at apart
    exact apart.1
  · have apart := forest.apart.rel_getElem_of_lt hb ha hba
    rw [ea,eb] at apart
    exact (rootsApart_symm doc h rb ra apart).1

/-- Restrict by a sublist before calling: it cannot duplicate the building
receiver. Ordinary arguments may include scalars and shared immutable roots. -/
theorem callee_ctorEntry {doc : Doc} {caller : String} {outer : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc caller outer receiver h st roots)
    (id : String) (m : Method) (e : Entry) (r : LiveRoot) (args : List LiveRoot)
    (hm : method doc id = some m) (ctor : isCtor m = true)
    (heap : e.heap = h) (statics : e.statics = st)
    (selected : (r :: args).Sublist roots) (actualArgs : e.args = (r :: args).map LiveRoot.value)
    (building : r.building = true) (n : Nat) (actual : String) (fs : List (InstanceKey × Val))
    (identity : r.value = .ref (some n)) (object : h.get n = some (.obj actual fs))
    (cls : subclass doc actual (methodClass m) = some true)
    (reads : ∀ key ∈ Sem.reads doc id, key ∈ Sem.reads doc caller) : ctorEntry doc id e := by
  have kept := forest.restrict selected
  have head : r ∈ r :: args := List.mem_cons_self
  refine (show ctorEntry doc id e from ?_)
  simp only [ctorEntry,hm,ctor,Bool.not_true,Bool.false_eq_true,↓reduceIte]
  refine ⟨n,actual,fs,?_,?_,cls,?_,?_,?_,?_,?_⟩
  · rw [actualArgs]; simp only [List.map_cons,List.getElem?_cons_zero,identity]
  · rw [heap]; exact object
  · rw [heap,actualArgs,List.map_cons,List.drop_succ_cons,List.drop_zero]
    intro v hv hn
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hv
    exact (List.pairwise_cons.mp kept.apart).1 q hq |>.2.1 building n identity hn
  · rw [heap,statics]
    intro ⟨key,hkey,v,hv,hr⟩
    exact kept.buildingSlots r head building n identity ⟨key,reads key hkey,v,hv,hr⟩
  · rw [heap,← identity]; exact kept.trees r head
  · rw [heap,actualArgs,List.map_cons,List.drop_succ_cons,List.drop_zero,← identity]
    intro v hv x hx
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hv
    exact (List.pairwise_cons.mp kept.apart).1 q hq |>.1 x hx
  · rw [heap,statics,← identity]
    intro x hx ⟨key,hkey,v,hv,hr⟩
    exact kept.slots r head x hx ⟨key,reads key hkey,v,hv,hr⟩

/-- A literal null needs no live heap-root occurrence. Its nullable
parameter declaration licenses the first nonnull clause; reach is empty. -/
theorem callee_null_nonnull (doc : Doc) (id : String) (m : Method) (e : Entry)
    (i : Nat) (p : Param) (selected : method doc id = some m)
    (param : (ordinaryParams m)[i]? = some p) (arg : e.args[i]? = some (.ref none))
    (nullable : p.nullable = true) : read doc id (.nonnull i) e := by
  refine ⟨m,.ref none,p,selected,arg,param,Or.inl nullable,?_⟩
  intro n reached
  cases reached

theorem callee_null_unshared (doc : Doc) (id : String) (e : Entry) (i : Nat)
    (arg : e.args[i]? = some (.ref none)) : read doc id (.unshared i) e := by
  refine ⟨.ref none,arg,?_,?_⟩
  · simp [Tree,fp,reach]
  · intro n reached
    cases reached.1

theorem callee_null_disjoint (doc : Doc) (id : String) (e : Entry) (i j : Nat) (other : Val)
    (arg : e.args[i]? = some (.ref none)) (otherArg : e.args[j]? = some other) :
    read doc id (.disjoint i j) e := by
  refine ⟨.ref none,other,arg,otherArg,?_⟩
  intro n reached
  cases reached.1

end Sem.Tv
