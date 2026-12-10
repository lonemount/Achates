import AchatesProof.Tv.Step

/-! Heap framing for stage 3. Agreement is on identities, including the entire
stored object, rather than just its mutable footprint. Immutable objects may
be shared between otherwise disjoint roots (design m12-t1 §§7,9).

These lemmas do not presume that an arbitrary `Abs` instance respects a frame.
The array and generated class rows must establish that separately. -/
namespace Sem.Tv
open Ir

/-- A frame preserves every stored object selected in the original heap. -/
def HeapFrame (before after : Heap) (scope : Nat → Prop) : Prop :=
  ∀ n, scope n → after.get n = before.get n

theorem heapFrame_refl (h : Heap) (scope : Nat → Prop) : HeapFrame h h scope :=
  fun _ _ => rfl

theorem heapFrame_mono (h h' : Heap) (a b : Nat → Prop)
    (hab : ∀ n, a n → b n) (hf : HeapFrame h h' b) : HeapFrame h h' a :=
  fun n hn => hf n (hab n hn)

theorem heapFrame_trans (h h' h'' : Heap) (scope : Nat → Prop)
    (hf : HeapFrame h h' scope) (hg : HeapFrame h' h'' scope) :
    HeapFrame h h'' scope := fun n hn => (hg n hn).trans (hf n hn)

private theorem lookup_set (xs : List (Nat × Obj)) (target key : Nat) (obj : Obj) :
    lookup (xs.map fun kv => if kv.1 == target then (target, obj) else kv) key =
      if key == target then (lookup xs key).map (fun _ => obj) else lookup xs key := by
  induction xs with
  | nil => simp [lookup]
  | cons kv rest ih =>
    obtain ⟨k, v⟩ := kv
    by_cases hkt : k = target <;> by_cases hkk : k = key <;>
      by_cases hkey : key = target <;>
      simp_all [lookup]

theorem heap_get_set (h : Heap) (target key : Nat) (obj : Obj) :
    (h.set target obj).get key =
      if key == target then (h.get key).map (fun _ => obj) else h.get key :=
  lookup_set h.objs target key obj

theorem heap_get_set_same (h : Heap) (target : Nat) (old obj : Obj)
    (ho : h.get target = some old) : (h.set target obj).get target = some obj := by
  simp only [heap_get_set, BEq.rfl, ↓reduceIte, ho, Option.map_some]

theorem heap_set_frame (h : Heap) (target : Nat) (obj : Obj) (scope : Nat → Prop)
    (hs : ∀ n, scope n → n ≠ target) : HeapFrame h (h.set target obj) scope := by
  intro n hn
  simp only [heap_get_set, beq_iff_eq, hs n hn, ↓reduceIte]

theorem heap_alloc_frame (h h' : Heap) (obj : Obj) (fresh : Nat)
    (ha : h.alloc obj = some (h',fresh)) :
    HeapFrame h h' (fun n => n ≠ fresh) := by
  simp only [Heap.alloc] at ha
  split at ha
  · cases ha
  · cases ha
    intro n hn
    simp [Heap.get, lookup, Ne.symm hn]

theorem heap_alloc_get (h h' : Heap) (obj : Obj) (fresh : Nat)
    (ha : h.alloc obj = some (h',fresh)) : h'.get fresh = some obj := by
  simp only [Heap.alloc] at ha
  split at ha
  · cases ha
  · cases ha
    simp [Heap.get, lookup]

theorem heap_alloc_fresh (h h' : Heap) (obj : Obj) (fresh : Nat)
    (ha : h.alloc obj = some (h',fresh)) : h.get fresh = none := by
  simp only [Heap.alloc] at ha
  split at ha
  · cases ha
  · rename_i hf
    cases ha
    simpa using hf

/-- Edges inspect the source object only; the target need not be mutable. -/
theorem edge_of_get_eq (h h' : Heap) (a b : Nat) (slot : Slot)
    (hf : h'.get a = h.get a) : Edge h' a slot b ↔ Edge h a slot b := by
  simp only [Edge, hf]

theorem reach_trans (h : Heap) (root a b : Nat)
    (ha : Reach h root a) (hb : Reach h a b) : Reach h root b := by
  induction hb with
  | refl => exact ha
  | step prior slot edge ih => exact .step ih slot edge

theorem reach_field_sub (h : Heap) (n : Nat) (cls : String)
    (fs : List (InstanceKey × Val)) (key : InstanceKey) (v : Val)
    (ho : h.get n = some (.obj cls fs)) (hv : lookup fs key = some v) :
    ∀ x, reach h v x → reach h (.ref (some n)) x := by
  cases v <;> simp only [reach, forall_const, false_implies] <;> try trivial
  case ref r =>
    cases r with
    | none => simp
    | some child =>
      intro x hx
      have edge : Edge h n (.field key) child := by simp [Edge, ho, hv]
      exact reach_trans h n child x (.step .refl (.field key) edge) hx

theorem reach_elem_sub (h : Heap) (n : Nat) (elem : Ty)
    (xs : JArray (Option Nat)) (i : Nat) (v : Option Nat)
    (ho : h.get n = some (.arr elem (.refs xs))) (hv : xs.val[i]? = some v) :
    ∀ x, reach h (.ref v) x → reach h (.ref (some n)) x := by
  cases v with
  | none => simp [reach]
  | some child =>
    intro x hx
    have edge : Edge h n (.elem i) child := by simp [Edge, ho, hv]
    exact reach_trans h n child x (.step .refl (.elem i) edge) hx

/-- No traversal of a new heap can escape a frame on the old root's reach:
at each edge its source has already been shown to be in that old reach. -/
theorem reach_of_frame (h h' : Heap) (root : Nat)
    (hf : HeapFrame h h' (Reach h root)) (n : Nat) :
    Reach h' root n ↔ Reach h root n := by
  constructor
  · intro hn
    induction hn with
    | refl => exact .refl
    | @step a b prior slot edge ih =>
      exact .step ih slot ((edge_of_get_eq h h' a b slot (hf a ih)).mp edge)
  · intro hn
    induction hn with
    | refl => exact .refl
    | @step a b prior slot edge ih =>
      exact .step ih slot ((edge_of_get_eq h h' a b slot (hf a prior)).mpr edge)

theorem val_reach_of_frame (h h' : Heap) (v : Val)
    (hf : HeapFrame h h' (reach h v)) (n : Nat) :
    reach h' v n ↔ reach h v n := by
  cases v <;> try rfl
  case ref r =>
    cases r with
    | none => rfl
    | some root => exact reach_of_frame h h' root hf n

theorem fp_of_frame (doc : Doc) (h h' : Heap) (v : Val)
    (hf : HeapFrame h h' (reach h v)) (n : Nat) :
    fp doc h' v n ↔ fp doc h v n := by
  constructor
  · intro ⟨hr, hp⟩
    have old := (val_reach_of_frame h h' v hf n).mp hr
    exact ⟨old, by simpa only [hf n old] using hp⟩
  · intro ⟨hr, hp⟩
    exact ⟨(val_reach_of_frame h h' v hf n).mpr hr,
      by simpa only [hf n hr] using hp⟩

theorem tree_of_frame (doc : Doc) (h h' : Heap) (v : Val)
    (hf : HeapFrame h h' (reach h v)) (ht : Tree doc h v) : Tree doc h' v := by
  constructor
  · intro a b x s t ha hb hx has hbt
    have ha := (fp_of_frame doc h h' v hf a).mp ha
    have hb := (fp_of_frame doc h h' v hf b).mp hb
    have hx := (fp_of_frame doc h h' v hf x).mp hx
    exact ht.1 a b x s t ha hb hx
      ((edge_of_get_eq h h' a x s (hf a ha.1)).mp has)
      ((edge_of_get_eq h h' b x t (hf b hb.1)).mp hbt)
  · intro a s root hv ha he
    have ha := (fp_of_frame doc h h' v hf a).mp ha
    exact ht.2 a s root hv ha ((edge_of_get_eq h h' a root s (hf a ha.1)).mp he)

theorem nonnull_of_frame (doc : Doc) (h h' : Heap) (v : Val)
    (hf : HeapFrame h h' (reach h v)) (hn : nonnullReach doc h v) :
    nonnullReach doc h' v := by
  intro n hr
  have hr := (val_reach_of_frame h h' v hf n).mp hr
  simpa only [hf n hr] using hn n hr

/-- Disjointness of mutable footprints is preserved even if immutable
value-class objects belong to both roots' reach. -/
theorem disjoint_of_frames (doc : Doc) (h h' : Heap) (a b : Val)
    (ha : HeapFrame h h' (reach h a)) (hb : HeapFrame h h' (reach h b))
    (hd : ∀ n, fp doc h a n → ¬ fp doc h b n) :
    ∀ n, fp doc h' a n → ¬ fp doc h' b n := by
  intro n hna hnb
  exact hd n ((fp_of_frame doc h h' a ha n).mp hna)
    ((fp_of_frame doc h h' b hb n).mp hnb)

theorem heap_set_reach_frame (h : Heap) (target : Nat) (obj : Obj) (root : Val)
    (hn : ¬ reach h root target) : HeapFrame h (h.set target obj) (reach h root) := by
  apply heap_set_frame
  intro n hr he
  subst n
  exact hn hr

/-- A mutable target cannot be hidden in another root's shared value objects. -/
theorem array_not_reached (doc : Doc) (h : Heap) (target : Nat) (root : Val)
    (elem : Ty) (a : Arr) (ha : h.get target = some (.arr elem a))
    (hn : ¬ fp doc h root target) : ¬ reach h root target := by
  intro hr
  exact hn ⟨hr, by simp only [ha]⟩

theorem owned_not_reached (doc : Doc) (h : Heap) (target : Nat) (root : Val)
    (cls : String) (fs : List (InstanceKey × Val))
    (ho : h.get target = some (.obj cls fs)) (hc : valueClass doc cls = false)
    (hn : ¬ fp doc h root target) : ¬ reach h root target := by
  intro hr
  exact hn ⟨hr, by simp only [ho]; exact hc⟩

/-- An array store cannot change an old value-class object; a field store
must be into an owned object or the explicitly excepted building receiver. -/
def KeepsValues (doc : Doc) (entry : Heap) (receiver : Option Nat) (h : Heap) : Prop :=
  ∀ n cls fs, entry.get n = some (.obj cls fs) → valueClass doc cls = true →
    receiver ≠ some n → h.get n = entry.get n

theorem keepsValues_refl (doc : Doc) (h : Heap) (receiver : Option Nat) :
    KeepsValues doc h receiver h := fun _ _ _ _ _ _ => rfl

theorem keepsValues_frame (doc : Doc) (entry h h' : Heap) (receiver : Option Nat)
    (hv : KeepsValues doc entry receiver h)
    (hf : ∀ n cls fs, entry.get n = some (.obj cls fs) → valueClass doc cls = true →
      receiver ≠ some n → h'.get n = h.get n) :
    KeepsValues doc entry receiver h' := by
  intro n cls fs hn hc hr
  exact (hf n cls fs hn hc hr).trans (hv n cls fs hn hc hr)

theorem keepsValues_set_array (doc : Doc) (entry h : Heap) (receiver : Option Nat)
    (target : Nat) (elem : Ty) (old : Arr) (obj : Obj)
    (hv : KeepsValues doc entry receiver h) (ho : h.get target = some (.arr elem old)) :
    KeepsValues doc entry receiver (h.set target obj) := by
  apply keepsValues_frame doc entry h (h.set target obj) receiver hv
  intro n cls fs hn hc hr
  have hne : n ≠ target := by
    intro he
    subst n
    have hh := hv target cls fs hn hc hr
    rw [hn, ho] at hh
    cases hh
  exact heap_set_frame h target obj (fun k => k = n) (by intro k hk; subst k; exact hne) n rfl

theorem keepsValues_set_owned (doc : Doc) (entry h : Heap) (receiver : Option Nat)
    (target : Nat) (cls : String) (fields : List (InstanceKey × Val)) (obj : Obj)
    (hv : KeepsValues doc entry receiver h) (ho : h.get target = some (.obj cls fields))
    (hc : valueClass doc cls = false) :
    KeepsValues doc entry receiver (h.set target obj) := by
  apply keepsValues_frame doc entry h (h.set target obj) receiver hv
  intro n c fs hn hvc hr
  have hne : n ≠ target := by
    intro he
    subst n
    have hh := hv target c fs hn hvc hr
    rw [hn, ho] at hh
    cases hh
    simp_all
  exact heap_set_frame h target obj (fun k => k = n) (by intro k hk; subst k; exact hne) n rfl

theorem keepsValues_set_receiver (doc : Doc) (entry h : Heap) (receiver : Nat) (obj : Obj)
    (hv : KeepsValues doc entry (some receiver) h) :
    KeepsValues doc entry (some receiver) (h.set receiver obj) := by
  apply keepsValues_frame doc entry h (h.set receiver obj) (some receiver) hv
  intro n cls fs hn hc hr
  have hne : n ≠ receiver := fun he => hr (congrArg some he.symm)
  exact heap_set_frame h receiver obj (fun k => k = n) (by intro k hk; subst k; exact hne) n rfl

end Sem.Tv
