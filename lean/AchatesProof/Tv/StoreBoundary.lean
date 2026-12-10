import AchatesProof.Tv.ReadBoundary
import AchatesProof.Tv.StoreView
import AchatesProof.Tv.Value

/-! Successful boundaries after scalar heap updates. The original argument
occurrences identify written results. The current forest supplies shape;
slot provenance and each descriptor row remain explicit checked premises. -/
namespace Sem.Tv
open Ir

theorem shape_forest_void (doc : Doc) (m : Method) (e : Entry)
    (receiver : Option Nat) (h : Heap) (st : Statics) (roots : List LiveRoot)
    (hc : isCtor m = false) (args : roots.map LiveRoot.value = e.args)
    (forest : Forest doc m.id e receiver h st roots)
    (slots : ∀ n, slotReach doc m.id h st n → slotReach doc m.id e.heap e.statics n) :
    shape doc m e h st none := by
  simp only [shape,declaredArgs,hc,Bool.false_eq_true,ite_false,
    Option.toList_none,List.append_nil]
  refine ⟨?_,?_,?_,?_⟩
  · rw [← args]
    intro v hv
    obtain ⟨r,hr,rfl⟩ := List.mem_map.mp hv
    exact forest.trees r hr
  · rw [← args]
    exact List.pairwise_map.mpr (forest.apart.imp fun h => h.1)
  · intro r hr; cases hr
  · intro _ _ n _ hs; exact slots n hs

/-- A result with an empty footprint (a scalar, or an immutable object graph)
needs no root of its own: tree, separation and provenance hold vacuously. -/
theorem shape_forest_empty (doc : Doc) (m : Method) (e : Entry)
    (receiver : Option Nat) (h : Heap) (st : Statics) (roots : List LiveRoot) (v : Val)
    (hc : isCtor m = false) (args : roots.map LiveRoot.value = e.args)
    (forest : Forest doc m.id e receiver h st roots)
    (slots : ∀ n, slotReach doc m.id h st n → slotReach doc m.id e.heap e.statics n)
    (empty : ∀ n, ¬ fp doc h v n) : shape doc m e h st (some v) := by
  have base := shape_forest_void doc m e receiver h st roots hc args forest slots
  simp only [shape,declaredArgs,hc,Bool.false_eq_true,ite_false,
    Option.toList_none,List.append_nil] at base
  simp only [shape,declaredArgs,hc,Bool.false_eq_true,ite_false,Option.toList_some]
  refine ⟨?_,?_,?_,?_⟩
  · intro a ha
    rcases List.mem_append.mp ha with ha | ha
    · exact base.1 a ha
    · have he : a = v := by simpa using ha
      subst a
      exact ⟨fun _ _ _ _ _ hv => False.elim (empty _ hv),
        fun _ _ _ _ hv => False.elim (empty _ hv)⟩
  · apply List.pairwise_append.mpr
    exact ⟨base.2.1,by simp,fun _ _ b hb _ _ => by
      have he : b = v := by simpa using hb
      subst b
      exact empty _⟩
  · intro r hr n hn
    have he : r = v := by simpa using hr
    subst r
    exact False.elim (empty n hn)
  · intro _ _ n _ hs; exact slots n hs

theorem shape_forest_scalar (doc : Doc) (m : Method) (e : Entry)
    (receiver : Option Nat) (h : Heap) (st : Statics) (roots : List LiveRoot) (v : Val)
    (hc : isCtor m = false) (args : roots.map LiveRoot.value = e.args)
    (forest : Forest doc m.id e receiver h st roots)
    (slots : ∀ n, slotReach doc m.id h st n → slotReach doc m.id e.heap e.statics n)
    (scalar : ∀ n, ¬ reach h v n) : shape doc m e h st (some v) :=
  shape_forest_empty doc m e receiver h st roots v hc args forest slots fun n hv => scalar n hv.1

/-- The components may contain written parameters; their values are selected
by `components` from the original entry, independently of current locals.
An immutable object result is read from the arguments' graph or a slot; its
footprint is empty, so only the arguments' forest is needed. -/
theorem resultRel_forest_empty {F : Type} [Fn F] (doc : Doc) (m : Method) (e : Entry)
    (writes : List Nat) (h : Heap) (st : Statics) (returned : Option Val)
    (roots : List LiveRoot) (cs : List Component) (model : Fn.Result F)
    (hm : method doc m.id = some m) (hc : isCtor m = false)
    (args : roots.map LiveRoot.value = e.args) (forest : Forest doc m.id e none h st roots)
    (slots : ∀ n, slotReach doc m.id h st n → slotReach doc m.id e.heap e.statics n)
    (empty : ∀ v ∈ returned.toList, ∀ n, ¬ fp doc h v n)
    (components : Sem.components m writes e returned = some cs)
    (rows : AbsRes.agrees doc h cs model)
    (unchanged : Fn.unchangedAt (F := F) doc m e h writes 0) :
    Reference.ResultRel (F := F) doc m.id writes e (.fine (h,st,returned)) model := by
  refine ⟨⟨m,cs,hm,components,rows,unchanged,?_⟩,
    forest.keepsReads (by intro _ he; cases he) returned⟩
  simp only [hc,Bool.false_eq_true,ite_false]
  cases returned with
  | none => exact shape_forest_void doc m e none h st roots hc args forest slots
  | some v =>
    exact shape_forest_empty doc m e none h st roots v hc args forest slots (empty v (by simp))

/-- The scalar case of `resultRel_forest_empty`. -/
theorem resultRel_forest {F : Type} [Fn F] (doc : Doc) (m : Method) (e : Entry)
    (writes : List Nat) (h : Heap) (st : Statics) (returned : Option Val)
    (roots : List LiveRoot) (cs : List Component) (model : Fn.Result F)
    (hm : method doc m.id = some m) (hc : isCtor m = false)
    (args : roots.map LiveRoot.value = e.args) (forest : Forest doc m.id e none h st roots)
    (slots : ∀ n, slotReach doc m.id h st n → slotReach doc m.id e.heap e.statics n)
    (scalar : ∀ v ∈ returned.toList, ∀ n, ¬ reach h v n)
    (components : Sem.components m writes e returned = some cs)
    (rows : AbsRes.agrees doc h cs model)
    (unchanged : Fn.unchangedAt (F := F) doc m e h writes 0) :
    Reference.ResultRel (F := F) doc m.id writes e (.fine (h,st,returned)) model :=
  resultRel_forest_empty doc m e writes h st returned roots cs model hm hc args forest slots
    (fun v hv n hf => scalar v hv n hf.1) components rows unchanged

theorem immutable_return_some {doc : Doc} {h : Heap} {v : Val} (immutable : ImmutableReach doc h v) :
    ∀ value ∈ (some v).toList, ∀ n, ¬ fp doc h value n := by
  intro value member
  have same : value = v := by simpa using member
  subst value
  exact immutable.no_fp

theorem scalar_return_none (h : Heap) :
    ∀ v ∈ (none : Option Val).toList, ∀ n, ¬ reach h v n := by
  intro _ member; cases member

theorem scalar_return_some (h : Heap) (v : Val) (scalar : scalarValue v = true) :
    ∀ value ∈ (some v).toList, ∀ n, ¬ reach h value n := by
  intro value member
  have same : value = v := by simpa using member
  subst value
  exact scalar_noReach h v scalar

theorem entry_argument_at (e : Entry) (values : List Val) (i : Nat) (raw : Val)
    (args : e.args = values) (selected : values[i]? = some raw) : e.args[i]? = some raw := by
  rw [args]
  exact selected

/-- A retained row proves equality at the original argument occurrence.
No current local name or equality of model values selects that occurrence. -/
theorem unchanged_parameter_value {α : Type} [Abs α] (doc : Doc) (m : Method)
    (e : Entry) (h : Heap) (writes : List Nat) (i : Nat) (p : Param) (raw : Val)
    (param : (ordinaryParams m)[i]? = some p) (arg : e.args[i]? = some raw)
    (same : abstract (α := α) doc h p.nullable raw = abstract doc e.heap p.nullable raw) :
    ∀ q v, (ordinaryParams m)[i]? = some q → e.args[i]? = some v →
      q.ty.isRef = true → i ∉ writes → (isCtor m = false ∨ i ≠ 0) →
      abstract (α := α) doc h q.nullable v = abstract doc e.heap q.nullable v := by
  intro q v hq hv _ _ _
  have hp := Option.some.inj (hq.symm.trans param)
  have ha := Option.some.inj (hv.symm.trans arg)
  subst q
  subst v
  exact same

/-- An object of an immutable value class reaches only immutable objects in a
typed heap whose value classes have closed layouts. -/
theorem ObjectFacts.immutableReach {doc : Doc} {h : Heap} {raw : Val} {cls : String} {n : Nat}
    {fields : List (InstanceKey × Val)} (view : ObjectFacts h raw cls n fields)
    (typed : h.typed doc) (layout : valueLayout doc = true) (value : valueClass doc cls = true) :
    ImmutableReach doc h raw := by
  rw [view.raw]
  exact immutableReach_of_typed doc h n cls fields typed layout view.stored value

end Sem.Tv
