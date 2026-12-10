import AchatesProof.Tv.Allocation

/-! Identity provenance for the complete bottom-up multidimensional allocator.
Each successful allocation preserves every previously stored object. Result
forest shape and pairwise abstraction are separate obligations, not consequences
of this frame or of the raw allocator's success alone. -/
namespace Sem.Tv
open Ir

def HeapExtension (before after : Heap) : Prop :=
  ∀ n obj, before.get n = some obj → after.get n = some obj

theorem heapExtension_refl (h : Heap) : HeapExtension h h := fun _ _ ho => ho

theorem HeapExtension.trans {a b c : Heap} (hab : HeapExtension a b) (hbc : HeapExtension b c) :
    HeapExtension a c := fun n obj ho => hbc n obj (hab n obj ho)

theorem HeapExtension.domain {h h' : Heap} (ext : HeapExtension h h') : DomainExtends h h' :=
  fun n obj ho => ⟨obj,ext n obj ho,sameTag_refl obj⟩

theorem HeapExtension.tags {h h' : Heap} (ext : HeapExtension h h') : TagsPreserved h h' :=
  fun n obj ho => ⟨obj,ext n obj ho,sameTag_refl obj⟩

theorem heapExtension_alloc (h h' : Heap) (obj : Obj) (fresh : Nat)
    (ha : h.alloc obj = some (h',fresh)) : HeapExtension h h' := by
  intro n old ho
  have hn : n ≠ fresh := by
    intro eq
    subst n
    rw [heap_alloc_fresh h h' obj fresh ha] at ho
    cases ho
  exact (heap_alloc_frame h h' obj fresh ha n hn).trans ho

theorem HeapExtension.located_frame {h h' : Heap} (ext : HeapExtension h h')
    (v : Val) (hl : Located h v) : HeapFrame h h' (reach h v) := by
  intro n hn
  obtain ⟨obj,ho⟩ := hl n hn
  exact (ext n obj ho).trans ho.symm

theorem foldlM_heapExtension {α β : Type} (xs : List α)
    (f : Heap × β → α → Option (Heap × β))
    (step : ∀ before a after, f before a = some after → HeapExtension before.1 after.1)
    (before after : Heap × β) (hr : xs.foldlM f before = some after) :
    HeapExtension before.1 after.1 := by
  induction xs generalizing before with
  | nil =>
    have he : before = after := Option.some.inj hr
    subst after
    exact heapExtension_refl _
  | cons a rest ih =>
    rw [List.foldlM_cons] at hr
    cases hs : f before a with
    | none => simp [hs] at hr
    | some mid =>
      have tail : rest.foldlM f mid = some after := by simpa only [hs,Bind.bind,Option.bind] using hr
      exact (step before a mid hs).trans (ih mid tail)

/-- The returned identity is allocated last, after every child. This proof
also covers a zero outer dimension; it does not skip the caller's required
size checks below that dimension. -/
theorem allocDims_last (ty : Ty) (ns : List JInt) (h h' : Heap) (fresh : Nat)
    (ha : allocDims ty ns h = some (h',fresh)) :
    ∃ prior elem a, HeapExtension h prior ∧ prior.alloc (.arr elem a) = some (h',fresh) := by
  induction ns generalizing ty h h' fresh with
  | nil => cases ty <;> simp [allocDims] at ha
  | cons n rest ih =>
    cases ty <;> try { simp only [allocDims] at ha; cases ha }
    case arr elem =>
      cases rest with
      | nil =>
        change (do let a ← primitiveArray elem n; h.alloc (.arr elem a)) = some (h',fresh) at ha
        cases hp : primitiveArray elem n with
        | none => simp [hp] at ha
        | some a =>
          exact ⟨h,elem,a,heapExtension_refl h,by simpa only [hp,Bind.bind,Option.bind] using ha⟩
      | cons next tail =>
        let step : Heap × List (Option Nat) → Unit → Option (Heap × List (Option Nat)) :=
          fun acc _ => do
            let (heap,id) ← allocDims elem (next :: tail) acc.1
            return (heap,some id :: acc.2)
        change (do
          let (heap,refs) ← (List.replicate n.toNat ()).foldlM step (h,[])
          let refs := refs.reverse
          if bound : refs.length ≤ 2147483647 then heap.alloc (.arr elem (.refs ⟨refs,bound⟩)) else none) =
            some (h',fresh) at ha
        cases folded : (List.replicate n.toNat ()).foldlM step (h,[]) with
        | none => simp only [folded,Bind.bind,Option.bind] at ha; cases ha
        | some pair =>
          obtain ⟨mid,refs⟩ := pair
          simp only [folded,Bind.bind,Option.bind] at ha
          split at ha
          · rename_i bound
            refine ⟨mid,elem,.refs ⟨refs.reverse,bound⟩,?_,ha⟩
            apply foldlM_heapExtension (List.replicate n.toNat ()) step _ (h,[]) (mid,refs) folded
            intro before u after hr
            cases child : allocDims elem (next :: tail) before.1 with
            | none => simp only [step,child,Bind.bind,Option.bind] at hr; cases hr
            | some childPair =>
              obtain ⟨childHeap,childId⟩ := childPair
              have eq : (childHeap,some childId :: before.2) = after := by
                simpa only [step,child,Bind.bind,Option.bind,Pure.pure,Option.some.injEq] using hr
              subst after
              obtain ⟨prior,childElem,a,ext,last⟩ := ih elem before.1 childHeap childId child
              exact ext.trans (heapExtension_alloc prior childHeap (.arr childElem a) childId last)
          · cases ha

theorem allocDims_extension (ty : Ty) (ns : List JInt) (h h' : Heap) (fresh : Nat)
    (ha : allocDims ty ns h = some (h',fresh)) : HeapExtension h h' := by
  obtain ⟨prior,elem,a,ext,last⟩ := allocDims_last ty ns h h' fresh ha
  exact ext.trans (heapExtension_alloc prior h' (.arr elem a) fresh last)

theorem allocDims_result (ty : Ty) (ns : List JInt) (h h' : Heap) (fresh : Nat)
    (ha : allocDims ty ns h = some (h',fresh)) :
    h.get fresh = none ∧ ∃ elem a, h'.get fresh = some (.arr elem a) := by
  obtain ⟨prior,elem,a,ext,last⟩ := allocDims_last ty ns h h' fresh ha
  refine ⟨?_,elem,a,heap_alloc_get prior h' (.arr elem a) fresh last⟩
  cases ho : h.get fresh with
  | none => rfl
  | some old =>
    have stored := ext fresh old ho
    rw [heap_alloc_fresh prior h' (.arr elem a) fresh last] at stored
    cases stored

theorem allocArray_dims (ty : Ty) (ns : List JInt) (h h' : Heap) (fresh : Nat)
    (ha : allocArray ty ns h = some (h',fresh)) : allocDims ty ns h = some (h',fresh) := by
  simp only [allocArray] at ha
  cases shape : ty.arrayShape with
  | none => simp only [shape,Bind.bind,Option.bind] at ha; cases ha
  | some pair =>
    obtain ⟨leaf,dims⟩ := pair
    simp only [shape,Bind.bind,Option.bind] at ha
    split at ha
    · cases ha
    · exact ha

/-- Success of the public allocator retains the descriptor/dimension and
all-size checks, including dimensions below a zero count. Raw allocDims
success does not imply either check. -/
theorem allocArray_checks (ty : Ty) (ns : List JInt) (h h' : Heap) (fresh : Nat)
    (ha : allocArray ty ns h = some (h',fresh)) :
    ∃ leaf dims, ty.arrayShape = some (leaf,dims) ∧ dims = ns.length ∧
      (ns.all fun n => (pureValue (Java.checkNewsize n)).isSome) = true := by
  simp only [allocArray] at ha
  cases shape : ty.arrayShape with
  | none => simp only [shape,Bind.bind,Option.bind] at ha; cases ha
  | some pair =>
    obtain ⟨leaf,dims⟩ := pair
    simp only [shape,Bind.bind,Option.bind] at ha
    split at ha
    · cases ha
    · rename_i checks
      refine ⟨leaf,dims,rfl,?_,?_⟩
      · by_cases eq : dims = ns.length
        · exact eq
        · simp [eq] at checks
      · cases passed : (ns.all fun n => (pureValue (Java.checkNewsize n)).isSome) <;> simp_all

theorem allocArray_extension (ty : Ty) (ns : List JInt) (h h' : Heap) (fresh : Nat)
    (ha : allocArray ty ns h = some (h',fresh)) : HeapExtension h h' :=
  allocDims_extension ty ns h h' fresh (allocArray_dims ty ns h h' fresh ha)

theorem allocArray_result (ty : Ty) (ns : List JInt) (h h' : Heap) (fresh : Nat)
    (ha : allocArray ty ns h = some (h',fresh)) :
    h.get fresh = none ∧ ∃ elem a, h'.get fresh = some (.arr elem a) :=
  allocDims_result ty ns h h' fresh (allocArray_dims ty ns h h' fresh ha)

/-- The old live context survives an entire nested allocation. The new
result subtree is not inserted by this frame law. Its typing and forest
proof must be derived before using it as a new root. -/
theorem HeapState.extend {doc : Doc} {id : String} {entry : Entry} {receiver : Option Nat}
    {h h' : Heap} {st : Statics} {roots : List LiveRoot}
    (state : HeapState doc id entry receiver h st roots) (ext : HeapExtension h h')
    (typed : h'.typed doc) : HeapState doc id entry receiver h' st roots := by
  have slots : HeapFrame h h' (slotReach doc id h st) := by
    intro n hn
    obtain ⟨obj,ho⟩ := state.slotsLocated n hn
    exact (ext n obj ho).trans ho.symm
  have rootFrame : ∀ r ∈ roots, HeapFrame h h' (reach h r.value) :=
    fun r hr => ext.located_frame r.value (state.rootsLocated r hr)
  refine ⟨state.forest.frame rootFrame slots ?_ ?_,typed,
    domainExtends_trans entry.heap h h' state.domain ext.domain,?_,
    slotsLocated_frame doc id h h' st state.slotsLocated slots,state.entrySlotsLocated⟩
  · intro n hn
    obtain ⟨old,ho⟩ := state.entrySlotsLocated n hn.1
    obtain ⟨obj,ho',_⟩ := state.domain n old ho
    exact (ext n obj ho').trans ho'.symm
  · intro n cls fs ho _ _
    obtain ⟨obj,ho',_⟩ := state.domain n _ ho
    exact (ext n obj ho').trans ho'.symm
  · intro r hr
    exact located_frame h h' r.value (state.rootsLocated r hr) (rootFrame r hr)

end Sem.Tv
