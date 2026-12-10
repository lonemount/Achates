import AchatesProof.Tv.Reference

/-! The heap-shape part of the simulation (design m12-t1 §9). Roots are
occurrences, not a set of identities: two immutable arguments may share, but
two occurrences of a building receiver must still be separated. Abstraction
of model values belongs to the boundary/path rules, not to this relation. -/
namespace Sem.Tv
open Ir

structure LiveRoot where
  value : Val
  nullable : Bool := false
  building : Bool := false
  deriving DecidableEq

/-- Only the building root's own immediate fields have placeholders. Neither
array elements nor fields of objects reached below that root are exempt. -/
def RootReady (doc : Doc) (h : Heap) (r : LiveRoot) : Prop :=
  (r.nullable = true ∨ r.value ≠ .ref none) ∧
  ∀ n, reach h r.value n → match h.get n with
  | some (.arr _ (.refs xs)) => ∀ x ∈ xs.val, x ≠ none
  | some (.obj c fs) => ∀ decls k f, fieldsOf doc c = some decls → (k,f) ∈ decls →
      f.ty.isRef = true → f.nullable = false →
      (r.building = false ∨ r.value ≠ .ref (some n)) → lookup fs k ≠ some (.ref none)
  | _ => True

/-- Disjointness is about mutable footprints, while isolation of a building
receiver is about full reach, including shared immutable objects. -/
def RootsApart (doc : Doc) (h : Heap) (a b : LiveRoot) : Prop :=
  (∀ n, fp doc h a.value n → ¬ fp doc h b.value n) ∧
  (a.building = true → ∀ n, a.value = .ref (some n) → ¬ reach h b.value n) ∧
  (b.building = true → ∀ n, b.value = .ref (some n) → ¬ reach h a.value n)

theorem rootReady_of_nonnull (doc : Doc) (h : Heap) (r : LiveRoot)
    (hn : r.nullable = true ∨ r.value ≠ .ref none)
    (hr : nonnullReach doc h r.value) : RootReady doc h r := by
  refine ⟨hn, ?_⟩
  intro n hreach
  have hp := hr n hreach
  cases ho : h.get n with
  | none => trivial
  | some obj =>
    cases obj with
    | arr elem a =>
      cases a <;> try trivial
      simpa only [ho] using hp
    | obj cls fs =>
      simp only [ho] at hp
      intro decls k f hd hf ht hn _
      exact hp decls k f hd hf ht hn

theorem rootReady_frame (doc : Doc) (h h' : Heap) (r : LiveRoot)
    (hf : HeapFrame h h' (reach h r.value)) (hr : RootReady doc h r) :
    RootReady doc h' r := by
  refine ⟨hr.1, ?_⟩
  intro n hn
  have old := (val_reach_of_frame h h' r.value hf n).mp hn
  simpa only [hf n old] using hr.2 n old

theorem rootsApart_symm (doc : Doc) (h : Heap) (a b : LiveRoot)
    (ha : RootsApart doc h a b) : RootsApart doc h b a :=
  ⟨fun n hb haa => ha.1 n haa hb, ha.2.2, ha.2.1⟩

theorem rootsApart_frame (doc : Doc) (h h' : Heap) (a b : LiveRoot)
    (ha : HeapFrame h h' (reach h a.value)) (hb : HeapFrame h h' (reach h b.value))
    (hs : RootsApart doc h a b) : RootsApart doc h' a b := by
  refine ⟨disjoint_of_frames doc h h' a.value b.value ha hb hs.1, ?_, ?_⟩
  · intro hbuild n hv hn
    exact hs.2.1 hbuild n hv ((val_reach_of_frame h h' b.value hb n).mp hn)
  · intro hbuild n hv hn
    exact hs.2.2 hbuild n hv ((val_reach_of_frame h h' a.value ha n).mp hn)

theorem slotReach_frame (doc : Doc) (id : String) (h h' : Heap) (st : Statics)
    (hf : HeapFrame h h' (slotReach doc id h st)) (n : Nat) :
    slotReach doc id h' st n ↔ slotReach doc id h st n := by
  constructor
  · rintro ⟨k,hk,v,hv,hn⟩
    have hf' : HeapFrame h h' (reach h v) := fun x hx => hf x ⟨k,hk,v,hv,hx⟩
    exact ⟨k,hk,v,hv,(val_reach_of_frame h h' v hf' n).mp hn⟩
  · rintro ⟨k,hk,v,hv,hn⟩
    have hf' : HeapFrame h h' (reach h v) := fun x hx => hf x ⟨k,hk,v,hv,hx⟩
    exact ⟨k,hk,v,hv,(val_reach_of_frame h h' v hf' n).mpr hn⟩

/-- Establish a reference root from the actual entry position and the words.
Neither the untrusted path hint nor the model signature supplies these facts. -/
theorem entry_root (doc : Doc) (id : String) (m : Method) (ws : List Word)
    (e : Entry) (i : Nat) (p : Param) (r : LiveRoot)
    (hm : method doc id = some m) (hp : (ordinaryParams m)[i]? = some p)
    (hv : e.args[i]? = some r.value) (hn : r.nullable = p.nullable)
    (ha : A doc id ws e) (hw : Word.nonnull i ∈ ws) (hu : Word.unshared i ∈ ws) :
    Tree doc e.heap r.value ∧ RootReady doc e.heap r ∧
      ∀ n, fp doc e.heap r.value n → ¬ slotReach doc id e.heap e.statics n := by
  obtain ⟨v,hv',ht,hs⟩ := entry_unshared doc id ws e i hu ha
  have he : v = r.value := Option.some.inj (hv'.symm.trans hv)
  subst v
  obtain ⟨m',v, p', hm',hv',hp',hn',hr⟩ := entry_nonnull doc id ws e i hw ha
  have he : m' = m := Option.some.inj (hm'.symm.trans hm)
  subst m'
  have he : v = r.value := Option.some.inj (hv'.symm.trans hv)
  subst v
  have he : p' = p := Option.some.inj (hp'.symm.trans hp)
  subst p'
  exact ⟨ht,rootReady_of_nonnull doc e.heap r (by simpa only [hn] using hn') hr,hs⟩

theorem entry_rootsApart (doc : Doc) (id : String) (ws : List Word) (e : Entry)
    (i j : Nat) (a b : LiveRoot) (ha : e.args[i]? = some a.value)
    (hb : e.args[j]? = some b.value) (hab : a.building = false) (hbb : b.building = false)
    (hw : Word.disjoint i j ∈ ws) (hA : A doc id ws e) : RootsApart doc e.heap a b := by
  obtain ⟨x,y,hx,hy,hd⟩ := entry_disjoint doc id ws e i j hw hA
  have he : x = a.value := Option.some.inj (hx.symm.trans ha)
  subst x
  have he : y = b.value := Option.some.inj (hy.symm.trans hb)
  subst y
  exact ⟨hd,by simp only [hab, Bool.false_eq_true, false_implies],
    by simp only [hbb, Bool.false_eq_true, false_implies]⟩

/-- Shape at a program point, together with the two entry-heap preservation
clauses needed at return. The caller supplies the actual constructor receiver
identity, or none for an ordinary method; a model value is never an identity. -/
structure Forest (doc : Doc) (id : String) (entry : Entry) (receiver : Option Nat)
    (h : Heap) (st : Statics) (roots : List LiveRoot) : Prop where
  trees : ∀ r ∈ roots, Tree doc h r.value
  apart : roots.Pairwise (RootsApart doc h)
  slots : ∀ r ∈ roots, ∀ n, fp doc h r.value n → ¬ slotReach doc id h st n
  ready : ∀ r ∈ roots, RootReady doc h r
  building : ∀ r ∈ roots, r.building = true → ∃ n, r.value = .ref (some n)
  buildingSlots : ∀ r ∈ roots, r.building = true → ∀ n,
    r.value = .ref (some n) → ¬ slotReach doc id h st n
  reads : HeapFrame entry.heap h (fun n => slotReach doc id entry.heap entry.statics n ∧
    ∀ v ∈ entry.args, ¬ reach entry.heap v n)
  values : KeepsValues doc entry.heap receiver h

/-- Read the simulation's two preservation clauses at the existing method
boundary. The excepted identity must really be this constructor's receiver;
choosing an arbitrary identity cannot hide a changed value-class object. -/
theorem Forest.keepsReads {doc : Doc} {id : String} {entry : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc id entry receiver h st roots)
    (hc : ∀ n, receiver = some n → ∃ m, method doc id = some m ∧
      isCtor m = true ∧ entry.args[0]? = some (.ref (some n))) (result : Option Val) :
    keepsReads doc id entry (.ok (.fine (h,st,result))) := by
  constructor
  · intro n hs ha
    exact forest.reads n ⟨hs,ha⟩
  · intro n cls fs ho hv he
    apply forest.values n cls fs ho hv
    intro hr
    obtain ⟨m,hm,hctor,harg⟩ := hc n hr
    exact he m hm hctor harg

/-- Entry roots retain parameter positions, so equal-valued arguments are
never identified while proving their pairwise manifest facts. A constructor
adds its separately justified receiver with `Forest.cons`. -/
theorem forest_entry (doc : Doc) (id : String) (m : Method) (ws : List Word)
    (e : Entry) (receiver : Option Nat) (seeds : List (Nat × LiveRoot))
    (hm : method doc id = some m) (ha : A doc id ws e)
    (hp : ∀ seed ∈ seeds, ∃ p, (ordinaryParams m)[seed.1]? = some p ∧
      e.args[seed.1]? = some seed.2.value ∧ seed.2.nullable = p.nullable ∧
      seed.2.building = false ∧ Word.nonnull seed.1 ∈ ws ∧ Word.unshared seed.1 ∈ ws)
    (hd : seeds.Pairwise (fun a b => Word.disjoint a.1 b.1 ∈ ws)) :
    Forest doc id e receiver e.heap e.statics (seeds.map Prod.snd) := by
  have hf : ∀ seed ∈ seeds, Tree doc e.heap seed.2.value ∧ RootReady doc e.heap seed.2 ∧
      ∀ n, fp doc e.heap seed.2.value n → ¬ slotReach doc id e.heap e.statics n := by
    intro seed hs
    obtain ⟨p,hparam,hvalue,hnull,_,hwn,hwu⟩ := hp seed hs
    exact entry_root doc id m ws e seed.1 p seed.2 hm hparam hvalue hnull ha hwn hwu
  refine ⟨?_,?_,?_,?_,?_,?_,heapFrame_refl _ _,keepsValues_refl _ _ _⟩
  · intro r hr
    obtain ⟨seed,hs,rfl⟩ := List.mem_map.mp hr
    exact (hf seed hs).1
  · apply List.pairwise_map.mpr
    exact hd.imp_of_mem fun hma hmb hw => by
      obtain ⟨pa,_,hva,_,hba,_⟩ := hp _ hma
      obtain ⟨pb,_,hvb,_,hbb,_⟩ := hp _ hmb
      exact entry_rootsApart doc id ws e _ _ _ _ hva hvb hba hbb hw ha
  · intro r hr
    obtain ⟨seed,hs,rfl⟩ := List.mem_map.mp hr
    exact (hf seed hs).2.2
  · intro r hr
    obtain ⟨seed,hs,rfl⟩ := List.mem_map.mp hr
    exact (hf seed hs).2.1
  · intro r hr hb
    obtain ⟨seed,hs,rfl⟩ := List.mem_map.mp hr
    obtain ⟨_,_,_,_,hbuild,_⟩ := hp seed hs
    simp only [hbuild, Bool.false_eq_true] at hb
  · intro r hr hb
    obtain ⟨seed,hs,rfl⟩ := List.mem_map.mp hr
    obtain ⟨_,_,_,_,hbuild,_⟩ := hp seed hs
    simp only [hbuild, Bool.false_eq_true] at hb

/-- Forget roots only by a sublist. This preserves occurrence separation;
an arbitrary membership-only map could duplicate a building receiver. -/
theorem Forest.restrict {doc : Doc} {id : String} {entry : Entry} {receiver : Option Nat}
    {h : Heap} {st : Statics} {roots kept : List LiveRoot}
    (hf : Forest doc id entry receiver h st roots) (hk : kept.Sublist roots) :
    Forest doc id entry receiver h st kept where
  trees r hr := hf.trees r (hk.subset hr)
  apart := hf.apart.sublist hk
  slots r hr := hf.slots r (hk.subset hr)
  ready r hr := hf.ready r (hk.subset hr)
  building r hr := hf.building r (hk.subset hr)
  buildingSlots r hr := hf.buildingSlots r (hk.subset hr)
  reads := hf.reads
  values := hf.values

/-- Frame the kept roots, slots and entry preservation scopes separately.
At a call the shared value objects require the callee's value-class clause;
mutable-footprint separation alone cannot supply these frames. -/
theorem Forest.frame {doc : Doc} {id : String} {entry : Entry} {receiver : Option Nat}
    {h h' : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc id entry receiver h st roots)
    (hr : ∀ r ∈ roots, HeapFrame h h' (reach h r.value))
    (hs : HeapFrame h h' (slotReach doc id h st))
    (he : HeapFrame h h' (fun n => slotReach doc id entry.heap entry.statics n ∧
      ∀ v ∈ entry.args, ¬ reach entry.heap v n))
    (hv : ∀ n cls fs, entry.heap.get n = some (.obj cls fs) → valueClass doc cls = true →
      receiver ≠ some n → h'.get n = h.get n) :
    Forest doc id entry receiver h' st roots where
  trees r hmem := tree_of_frame doc h h' r.value (hr r hmem) (forest.trees r hmem)
  apart := forest.apart.imp_of_mem fun ha hb hab =>
    rootsApart_frame doc h h' _ _ (hr _ ha) (hr _ hb) hab
  slots r hmem n hfp hn := forest.slots r hmem n
    ((fp_of_frame doc h h' r.value (hr r hmem) n).mp hfp)
    ((slotReach_frame doc id h h' st hs n).mp hn)
  ready r hmem := rootReady_frame doc h h' r (hr r hmem) (forest.ready r hmem)
  building := forest.building
  buildingSlots r hmem hb n hv hn := forest.buildingSlots r hmem hb n hv
    ((slotReach_frame doc id h h' st hs n).mp hn)
  reads := heapFrame_trans entry.heap h h' _ forest.reads he
  values := keepsValues_frame doc entry.heap h h' receiver forest.values hv

/-- Insert a newly established root after an allocation, move or call. Each
new separation fact is an explicit obligation, never a checker hypothesis. -/
theorem Forest.cons {doc : Doc} {id : String} {entry : Entry} {receiver : Option Nat}
    {h : Heap} {st : Statics} {roots : List LiveRoot} (r : LiveRoot)
    (forest : Forest doc id entry receiver h st roots)
    (ht : Tree doc h r.value) (ha : ∀ q ∈ roots, RootsApart doc h r q)
    (hs : ∀ n, fp doc h r.value n → ¬ slotReach doc id h st n)
    (hn : RootReady doc h r)
    (hb : r.building = true → ∃ n, r.value = .ref (some n))
    (hbs : r.building = true → ∀ n, r.value = .ref (some n) → ¬ slotReach doc id h st n) :
    Forest doc id entry receiver h st (r :: roots) where
  trees q hq := by rcases List.mem_cons.mp hq with rfl | hq; exact ht; exact forest.trees q hq
  apart := .cons ha forest.apart
  slots q hq := by rcases List.mem_cons.mp hq with rfl | hq; exact hs; exact forest.slots q hq
  ready q hq := by rcases List.mem_cons.mp hq with rfl | hq; exact hn; exact forest.ready q hq
  building q hq := by rcases List.mem_cons.mp hq with rfl | hq; exact hb; exact forest.building q hq
  buildingSlots q hq := by rcases List.mem_cons.mp hq with rfl | hq; exact hbs; exact forest.buildingSlots q hq
  reads := forest.reads
  values := forest.values

end Sem.Tv
