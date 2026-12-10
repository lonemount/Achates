import AchatesProof.Tv.Entry
import AchatesProof.Tv.CallEntry

/-! Read-only heap boundaries. A scalar result adds no heap root. The raw
entry values, rather than equal model values, continue to identify arguments.
Array inversion keeps the stored element tag and the complete pairwise row. -/
namespace Sem.Tv
open Ir

def scalarValue : Val → Bool
  | .ref _ => false
  | _ => true

theorem scalar_noReach (h : Heap) (v : Val) (scalar : scalarValue v = true) :
    ∀ n, ¬ reach h v n := by
  cases v <;> simp_all [scalarValue,reach]

/-- Insert a scalar argument at its original position without requiring a
reference-only manifest word for it or losing equal root occurrences. -/
theorem forest_insert_scalar (doc : Doc) (id : String) (e : Entry) (receiver : Option Nat)
    (h : Heap) (st : Statics) (frontRoots suffix : List LiveRoot) (v : Val) (nullable : Bool)
    (forest : Forest doc id e receiver h st (frontRoots ++ suffix))
    (scalar : scalarValue v = true) :
    Forest doc id e receiver h st (frontRoots ++ ⟨v,nullable,false⟩::suffix) := by
  have noReach := scalar_noReach h v scalar
  have empty : ∀ n, ¬ fp doc h v n := fun n hv => noReach n hv.1
  have notNull : v ≠ .ref none := by cases v <;> simp_all [scalarValue]
  have apart : ∀ q ∈ frontRoots ++ suffix, RootsApart doc h ⟨v,nullable,false⟩ q := by
    intro q _
    refine ⟨fun n hv => False.elim (empty n hv),by simp,?_⟩
    intro _ n _
    exact noReach n
  have result := forest.cons ⟨v,nullable,false⟩
    ⟨fun _ _ _ _ _ hv => False.elim (empty _ hv),
      fun _ _ _ _ hv => False.elim (empty _ hv)⟩ apart
    (fun n hv => False.elim (empty n hv))
    ⟨Or.inr notNull,fun n hn => False.elim (noReach n hn)⟩ (by simp) (by simp)
  exact result.perm List.perm_middle.symm

theorem shape_entry_scalar (doc : Doc) (m : Method) (e : Entry)
    (roots : List LiveRoot) (v : Val) (hc : isCtor m = false)
    (args : roots.map LiveRoot.value = e.args)
    (forest : Forest doc m.id e none e.heap e.statics roots)
    (scalar : ∀ n, ¬ reach e.heap v n) :
    shape doc m e e.heap e.statics (some v) := by
  have base := shape_entry_void doc m e none roots hc args forest
  simp only [shape,declaredArgs,hc,Bool.false_eq_true,ite_false,
    Option.toList_none,List.append_nil] at base
  simp only [shape,declaredArgs,hc,Bool.false_eq_true,ite_false,Option.toList_some]
  have empty : ∀ n, ¬ fp doc e.heap v n := fun n h => scalar n h.1
  refine ⟨?_,?_,?_,?_⟩
  · intro a ha
    rcases List.mem_append.mp ha with ha | ha
    · exact base.1 a ha
    · have he : a = v := by simpa using ha
      subst a
      exact ⟨fun _ _ _ _ _ h => False.elim (empty _ h),
        fun _ _ _ _ h => False.elim (empty _ h)⟩
  · apply List.pairwise_append.mpr
    exact ⟨base.2.1,by simp,fun _ _ b hb _ _ => by
      have he : b = v := by simpa using hb
      subst b
      exact empty _⟩
  · intro r hr n hn
    have he : r = v := by simpa using hr
    subst r
    exact False.elim (empty n hn)
  · intro _ _ _ _ hs
    exact hs

/-- A non-void scalar result at an unchanged heap. The row comparison and
parameter preservation remain explicit premises, checked against the record. -/
theorem resultRel_entry_scalar {F : Type} [Fn F] (doc : Doc) (m : Method) (e : Entry)
    (roots : List LiveRoot) (v : Val) (model : Fn.Result F)
    (hm : method doc m.id = some m) (hc : isCtor m = false)
    (args : roots.map LiveRoot.value = e.args)
    (forest : Forest doc m.id e none e.heap e.statics roots)
    (components : components m [] e (some v) = some [(m.ret.ty,m.ret.nullable,v)])
    (rows : AbsRes.agrees doc e.heap [(m.ret.ty,m.ret.nullable,v)] model)
    (unchanged : Fn.unchangedAt (F := F) doc m e e.heap [] 0)
    (scalar : ∀ n, ¬ reach e.heap v n) :
    Reference.ResultRel (F := F) doc m.id [] e (.fine (e.heap,e.statics,some v)) model := by
  refine ⟨⟨m,_,hm,components,rows,unchanged,?_⟩,?_⟩
  · simpa only [hc,Bool.false_eq_true,ite_false] using
      shape_entry_scalar doc m e roots v hc args forest scalar
  · exact forest.keepsReads (by intro _ h; cases h) none

/-- Array constructors have the ordinary array row, including rejection of a
null array. Only a class receiver's immediate fields have placeholders. -/
theorem abstract_array_inv {α : Type} [Abs α] (doc : Doc) (h : Heap)
    (v : Val) (model : JArrayRef α) (ctor : Bool)
    (ha : abstract doc h false v ctor = some model) :
    ∃ n elem a xs, v = .ref (some n) ∧ h.get n = some (.arr elem a) ∧
      carrierMatches elem (Abs.descr (α := α)).ty = true ∧ a.typeOk elem = true ∧
      a.values.mapM (Abs.abs (α := α) doc h) = some xs.val ∧ model = some xs := by
  apply abs_array_inv doc h v model
  cases ctor <;> cases v <;> try exact ha
  all_goals rename_i r; cases r <;> exact ha

theorem mapM_length {α β : Type} (f : α → Option β) (xs : List α) (ys : List β)
    (hm : xs.mapM f = some ys) : xs.length = ys.length := by
  induction xs generalizing ys with
  | nil =>
    have he : ys = [] := by simpa using hm.symm
    subst ys
    rfl
  | cons a rest ih =>
    rw [List.mapM_cons] at hm
    cases ha : f a with
    | none => simp [ha] at hm
    | some b =>
      cases hr : rest.mapM f with
      | none => simp [ha,hr] at hm
      | some bs =>
        have he : b::bs = ys := by simpa [ha,hr] using hm
        subst ys
        simpa using ih bs hr

/-- All seven stored array carriers expose the same length as their pairwise
abstraction. No element's model value is used as its heap identity. -/
theorem array_length_abs {α : Type} [Abs α] (doc : Doc) (h : Heap)
    (a : Arr) (xs : JArray α)
    (hm : a.values.mapM (Abs.abs (α := α) doc h) = some xs.val) :
    a.length = .ok (BitVec.ofNat 32 xs.val.length) := by
  have length := mapM_length _ _ _ hm
  cases a <;> simp only [Arr.values,List.length_map] at length
  all_goals simpa only [Arr.length,Java.arraylength_def,JArray.nElems] using
    congrArg (fun n => JResult.ok (BitVec.ofNat 32 n)) length

/-- An indexed array view preserves both the raw reference and the model
equation. Equal arrays at different identities therefore remain distinct. -/
structure ArrayFacts {α : Type} [Abs α] (doc : Doc) (h : Heap)
    (v : Val) (model : JArrayRef α) (n : Nat) (elem : Ty) (a : Arr) (xs : JArray α) : Prop where
  raw : v = .ref (some n)
  stored : h.get n = some (.arr elem a)
  carrier : carrierMatches elem (Abs.descr (α := α)).ty = true
  typeOk : a.typeOk elem = true
  pairwise : a.values.mapM (Abs.abs (α := α) doc h) = some xs.val
  modelEq : model = some xs

/-- A view names its model by its contents. A loop's root view is stated
this way when the loop's model call passes the root as those contents. -/
theorem ArrayFacts.canonical {α : Type} [Abs α] {doc : Doc} {h : Heap} {v : Val}
    {model : JArrayRef α} {n : Nat} {elem : Ty} {a : Arr} {xs : JArray α}
    (view : ArrayFacts doc h v model n elem a xs) : ArrayFacts doc h v (some xs) n elem a xs :=
  {view with modelEq := rfl}

/-- A view restated at another spelling of its raw identity. -/
theorem ArrayFacts.reraw {α : Type} [Abs α] {doc : Doc} {h : Heap} {v v' : Val}
    {model : JArrayRef α} {n : Nat} {elem : Ty} {a : Arr} {xs : JArray α}
    (view : ArrayFacts doc h v' model n elem a xs) (same : v = .ref (some n)) :
    ArrayFacts doc h v model n elem a xs :=
  {view with raw := same}

/-- A view states its element tag as its decoded tag equation gives it. -/
theorem ArrayFacts.retag {α : Type} [Abs α] {doc : Doc} {h : Heap} {v : Val}
    {model : JArrayRef α} {n : Nat} {elem elem' : Ty} {a : Arr} {xs : JArray α}
    (view : ArrayFacts doc h v model n elem a xs) (same : elem = elem') :
    ArrayFacts doc h v model n elem' a xs :=
  same ▸ view

/-- A view decoded at a known address keeps that address, rather than the
fresh one its inversion introduced. -/
theorem ArrayFacts.at_address {α : Type} [Abs α] {doc : Doc} {h : Heap}
    {model : JArrayRef α} {m n : Nat} {elem : Ty} {a : Arr} {xs : JArray α}
    (view : ArrayFacts doc h (.ref (some m)) model n elem a xs) :
    ArrayFacts doc h (.ref (some m)) model m elem a xs := by
  have same : m = n := Option.some.inj (Val.ref.inj view.raw)
  subst same
  exact view

theorem ty_beq_eq (a b : Ty) (h : (a == b) = true) : a = b := by
  induction a generalizing b with
  | arr a ih =>
    cases b <;> try cases h
    exact congrArg Ty.arr (ih _ h)
  | cls name =>
    cases b <;> try cases h
    exact congrArg Ty.cls (beq_iff_eq.mp h)
  | other name =>
    cases b <;> try cases h
    exact congrArg Ty.other (beq_iff_eq.mp h)
  | _ => cases b <;> first | rfl | cases h

theorem accepted_array_shape (doc : Doc) (h : Heap) (expected elem : Ty)
    (v : Val) (n : Nat) (a : Arr) (raw : v = .ref (some n))
    (stored : h.get n = some (.arr elem a))
    (accepted : accepts doc h (.arr expected) v = true) :
    (Ty.arr elem).arrayShape.isSome = true := by
  subst v
  simp only [accepts,stored] at accepted
  split at accepted
  · cases accepted
  · rename_i hs
    have both : (elem == expected) = true ∧ a.typeOk expected = true := by
      simpa only [Bool.and_eq_true] using accepted
    have same := ty_beq_eq elem expected both.1
    subst elem
    cases hx : (Ty.arr expected).arrayShape <;> simp_all

theorem abstract_array_facts {α : Type} [Abs α] (doc : Doc) (h : Heap)
    (v : Val) (model : JArrayRef α) (ctor : Bool)
    (ha : abstract doc h false v ctor = some model) :
    ∃ n elem a xs, ArrayFacts doc h v model n elem a xs := by
  obtain ⟨n,elem,a,xs,raw,stored,carrier,typeOk,pairwise,modelEq⟩ :=
    abstract_array_inv doc h v model ctor ha
  exact ⟨n,elem,a,xs,⟨raw,stored,carrier,typeOk,pairwise,modelEq⟩⟩

/-- Changing the heap alone does not change the name simulation. -/
theorem sim_locals_eq (doc : Doc) (s after : St) (names : Locals)
    (hs : Sim doc s names) (hl : after.locals = s.locals) : Sim doc after names := by
  intro name v hv
  rw [hl]
  exact hs name v hv

/-- Give the next node an explicit finite name spine. The equality is
checked by the kernel once; subsequent reads need not normalize a history of
name replacements to infer their simulation premise. -/
theorem sim_bind_names (doc : Doc) (s : St) (names current : Locals)
    (name : String) (value : Val) (hs : Sim doc s names)
    (hn : replaceName name value names = current) : Sim doc (s.bind name value) current := by
  rw [← hn]
  exact sim_replace doc (s.bind name value) names name value (sim_assign doc s names hs name value)

theorem alen_assign (doc : Doc) (s : St) (p : Place) (v : Val)
    (he : evalE doc s (.alen p) = some v) :
    evalAssign doc s (.alen p) = some (s,v) := by
  simp only [evalAssign,he]
  rfl

/-- Carrier aliases preserve supported array shape, without identifying a
char array with a short array or asserting its exact stored element tag. -/
theorem arrayShape_nested (ty : Ty) :
    (Ty.arr (Ty.arr ty)).arrayShape.isSome = (Ty.arr ty).arrayShape.isSome := by
  change ((Ty.arr ty).arrayShape.bind (fun pair => some (pair.1,pair.2 + 1))).isSome = _
  cases (Ty.arr ty).arrayShape <;> rfl

theorem carrierTy_arrayShape (ty : Ty) :
    (Ty.arr (carrierTy ty)).arrayShape.isSome = (Ty.arr ty).arrayShape.isSome := by
  induction ty with
  | arr ty ih =>
    change (Ty.arr (Ty.arr (carrierTy ty))).arrayShape.isSome = (Ty.arr (Ty.arr ty)).arrayShape.isSome
    rw [arrayShape_nested,arrayShape_nested]
    exact ih
  | _ => rfl
theorem carrier_arrayShape (actual expected : Ty)
    (carrier : carrierMatches actual expected = true)
    (shape : (Ty.arr expected).arrayShape.isSome = true) :
    (Ty.arr actual).arrayShape.isSome = true := by
  have same := ty_beq_eq _ _ carrier
  rw [← carrierTy_arrayShape actual,same,carrierTy_arrayShape expected]
  exact shape

end Sem.Tv
