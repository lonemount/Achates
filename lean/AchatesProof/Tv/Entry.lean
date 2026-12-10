import AchatesProof.Tv.ReferenceInduction

/-! Descriptor decoding at a public reference entry. Scalar arguments of a
constructor use the same primitive row as ordinary methods; only its receiver
has a different abstraction. Binding consumes the retained raw values, never
the decoded model values. -/
namespace Sem.Tv
open Ir

theorem input_I_at {F : Type} [Fn F] (model : JInt → F) (doc : Doc)
    (m : Method) (e : Entry) (i : Nat) (p : Param) (r : JResult (Fn.Result F))
    (hp : (ordinaryParams m)[i]? = some p) (ht : p.ty = .I)
    (h : Fn.applyAt model doc m e i = some r) :
    ∃ x, e.args[i]? = some (.int x) ∧ Fn.applyAt (model x) doc m e (i+1) = some r := by
  cases hv : e.args[i]? with
  | none => simp [Fn.applyAt,hp,hv] at h
  | some v => cases v <;> simp_all [Fn.applyAt,abstract,accepts,Abs.abs,Abs.ctorAbs]

theorem input_J_at {F : Type} [Fn F] (model : JLong → F) (doc : Doc)
    (m : Method) (e : Entry) (i : Nat) (p : Param) (r : JResult (Fn.Result F))
    (hp : (ordinaryParams m)[i]? = some p) (ht : p.ty = .J)
    (h : Fn.applyAt model doc m e i = some r) :
    ∃ x, e.args[i]? = some (.long x) ∧ Fn.applyAt (model x) doc m e (i+1) = some r := by
  cases hv : e.args[i]? with
  | none => simp [Fn.applyAt,hp,hv] at h
  | some v => cases v <;> simp_all [Fn.applyAt,abstract,accepts,Abs.abs,Abs.ctorAbs]

theorem input_Z_at {F : Type} [Fn F] (model : Bool → F) (doc : Doc)
    (m : Method) (e : Entry) (i : Nat) (p : Param) (r : JResult (Fn.Result F))
    (hp : (ordinaryParams m)[i]? = some p) (ht : p.ty = .Z)
    (h : Fn.applyAt model doc m e i = some r) :
    ∃ x, e.args[i]? = some (.bool x) ∧ Fn.applyAt (model x) doc m e (i+1) = some r := by
  cases hv : e.args[i]? with
  | none => simp [Fn.applyAt,hp,hv] at h
  | some v => cases v <;> simp_all [Fn.applyAt,abstract,accepts,Abs.abs,Abs.ctorAbs]

theorem input_B_at {F : Type} [Fn F] (model : JByte → F) (doc : Doc)
    (m : Method) (e : Entry) (i : Nat) (p : Param) (r : JResult (Fn.Result F))
    (hp : (ordinaryParams m)[i]? = some p) (ht : p.ty = .B)
    (h : Fn.applyAt model doc m e i = some r) :
    ∃ x, e.args[i]? = some (.byte x) ∧ Fn.applyAt (model x) doc m e (i+1) = some r := by
  cases hv : e.args[i]? with
  | none => simp [Fn.applyAt,hp,hv] at h
  | some v => cases v <;> simp_all [Fn.applyAt,abstract,accepts,Abs.abs,Abs.ctorAbs]

theorem input_S_at {F : Type} [Fn F] (model : JShort → F) (doc : Doc)
    (m : Method) (e : Entry) (i : Nat) (p : Param) (r : JResult (Fn.Result F))
    (hp : (ordinaryParams m)[i]? = some p) (ht : p.ty = .S)
    (h : Fn.applyAt model doc m e i = some r) :
    ∃ x, e.args[i]? = some (.short x) ∧ Fn.applyAt (model x) doc m e (i+1) = some r := by
  cases hv : e.args[i]? with
  | none => simp [Fn.applyAt,hp,hv] at h
  | some v => cases v <;> simp_all [Fn.applyAt,abstract,accepts,Abs.abs,Abs.ctorAbs]

theorem input_C_at {F : Type} [Fn F] (model : JChar → F) (doc : Doc)
    (m : Method) (e : Entry) (i : Nat) (p : Param) (r : JResult (Fn.Result F))
    (hp : (ordinaryParams m)[i]? = some p) (ht : p.ty = .C)
    (h : Fn.applyAt model doc m e i = some r) :
    ∃ x, e.args[i]? = some (.char x) ∧ Fn.applyAt (model x) doc m e (i+1) = some r := by
  cases hv : e.args[i]? with
  | none => simp [Fn.applyAt,hp,hv] at h
  | some v => cases v <;> simp_all [Fn.applyAt,abstract,accepts,Abs.abs,Abs.ctorAbs]

theorem entry_bind_nil (doc : Doc) (heap : Heap) :
    bindParams doc heap false [] [] = some [] := rfl

theorem entry_bind_cons (doc : Doc) (heap : Heap) (p : Param) (ps : List Param)
    (v : Val) (vs : List Val) (locals : Locals)
    (ordinary : p.kind = .ordinary) (accepted : accepts doc heap p.ty v = true)
    (tail : bindParams doc heap false ps vs = some locals) :
    bindParams doc heap false (p::ps) (v::vs) = some ((p.name,v)::locals) := by
  have hm : (p.kind == .marker) = false := by rw [ordinary]; rfl
  simp [bindParams,hm,accepted,tail]

theorem entry_bind_marker (doc : Doc) (heap : Heap) (p : Param) (ps : List Param)
    (vs : List Val) (locals : Locals) (marker : p.kind = .marker)
    (tail : bindParams doc heap false ps vs = some locals) :
    bindParams doc heap false (p::ps) vs = some locals := by
  have hm : (p.kind == .marker) = true := by rw [marker]; rfl
  simpa only [bindParams,hm,ite_true] using tail

theorem entry_seed (m : Method) (ws : List Word) (e : Entry) (i : Nat) (p : Param) (v : Val)
    (hp : (ordinaryParams m)[i]? = some p) (hv : e.args[i]? = some v)
    (hn : Word.nonnull i ∈ ws) (hu : Word.unshared i ∈ ws) :
    ∃ q, (ordinaryParams m)[i]? = some q ∧ e.args[i]? = some v ∧
      p.nullable = q.nullable ∧ false = false ∧ Word.nonnull i ∈ ws ∧ Word.unshared i ∈ ws :=
  ⟨p,hp,hv,rfl,rfl,hn,hu⟩

theorem entry_disjoint_nil (ws : List Word) :
    ([] : List (Nat × LiveRoot)).Pairwise (fun a b => Word.disjoint a.1 b.1 ∈ ws) := .nil

theorem entry_disjoint_cons (ws : List Word) (a : Nat × LiveRoot) (rest : List (Nat × LiveRoot))
    (head : ∀ b ∈ rest, Word.disjoint a.1 b.1 ∈ ws)
    (tail : rest.Pairwise (fun a b => Word.disjoint a.1 b.1 ∈ ws)) :
    (a::rest).Pairwise (fun a b => Word.disjoint a.1 b.1 ∈ ws) := .cons head tail

/-- At an unchanged ordinary entry, a void return adds no new root. The
forest includes every argument occurrence, including equal immutable values. -/
theorem shape_entry_void (doc : Doc) (m : Method) (e : Entry) (receiver : Option Nat)
    (roots : List LiveRoot) (hc : isCtor m = false)
    (args : roots.map LiveRoot.value = e.args)
    (forest : Forest doc m.id e receiver e.heap e.statics roots) :
    shape doc m e e.heap e.statics none := by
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
  · intro _ _ _ _ hs; exact hs

theorem resultRel_entry_void {F : Type} [Fn F] (doc : Doc) (m : Method) (e : Entry)
    (roots : List LiveRoot) (model : Fn.Result F) (hm : method doc m.id = some m)
    (hc : isCtor m = false) (ret : m.ret.ty = .V)
    (args : roots.map LiveRoot.value = e.args)
    (forest : Forest doc m.id e none e.heap e.statics roots)
    (rows : AbsRes.agrees doc e.heap [] model)
    (unchanged : Fn.unchangedAt (F := F) doc m e e.heap [] 0) :
    Reference.ResultRel (F := F) doc m.id [] e (.fine (e.heap,e.statics,none)) model := by
  refine ⟨⟨m,[],hm,?_,rows,unchanged,?_⟩,?_⟩
  · simp only [components,resultTy,hc,ret]; rfl
  · simpa only [hc,Bool.false_eq_true,ite_false] using
      shape_entry_void doc m e none roots hc args forest
  · exact forest.keepsReads (by intro _ h; cases h) none

/-- Constructor isolation supplies its tree and separation independently of
the words on declared arguments. Readiness is proved from the actual decoded
receiver's fields, and is never inferred from its tree alone. -/
theorem forest_entry_ctor (doc : Doc) (id : String) (m : Method) (e : Entry) (n : Nat)
    (roots : List LiveRoot) (hm : method doc id = some m) (hc : isCtor m = true)
    (he : ctorEntry doc id e) (hv : e.args[0]? = some (.ref (some n)))
    (forest : Forest doc id e (some n) e.heap e.statics roots)
    (positions : ∀ r ∈ roots, r.building = false ∧
      ∃ i, i ≠ 0 ∧ e.args[i]? = some r.value)
    (ready : RootReady doc e.heap ⟨.ref (some n),false,true⟩) :
    Forest doc id e (some n) e.heap e.statics (⟨.ref (some n),false,true⟩::roots) := by
  obtain ⟨root,actual,fields,harg,_,_,isolated,slots,tree,apart,fpSlots⟩ :=
    ctor_receiver doc id e m hm hc he
  have eq : Val.ref (some root) = .ref (some n) := Option.some.inj (harg.symm.trans hv)
  cases eq
  have member (r : LiveRoot) (hr : r ∈ roots) : r.value ∈ e.args.drop 1 := by
    obtain ⟨_,i,hi,hget⟩ := positions r hr
    cases i with
    | zero => exact False.elim (hi rfl)
    | succ i => exact List.mem_of_getElem? (by simpa only [List.getElem?_drop,Nat.add_comm] using hget)
  apply Forest.cons _ forest tree _ fpSlots ready (by intro _; exact ⟨n,rfl⟩)
    (by intro _ q hq; cases hq; exact slots)
  intro r hr
  refine ⟨apart r.value (member r hr),?_,?_⟩
  · intro _ q hq; cases hq; exact isolated r.value (member r hr)
  · rw [(positions r hr).1]; intro h; cases h

/-- Completing the decoder checks argument count as well as parameter count.
The body equation is one unfolding of the actual least fixed point. -/
theorem run_reference_bound (doc : Doc) (id : String) (m : Method) (e : Entry)
    (args : List Val) (locals : Locals)
    (hm : findMethod doc id = some (.lifted m)) (ha : e.args = args)
    (hb : bindParams doc e.heap false m.params args = some locals) :
    run doc id e.args e.heap e.statics =
      WithCalls.exec doc (Sem.runMethod doc) m {locals,heap := e.heap,statics := e.statics}
        m.body (finish doc m) := by
  have unfolding : Sem.runMethod doc = WithCalls.method doc (Sem.runMethod doc) := by
    simpa only [← WithCalls.runMethod_fix doc] using Lean.Order.fix_eq (WithCalls.method_mono doc)
  rw [ha,run_bound doc id m args e.heap e.statics locals hm hb]
  exact (congrFun (congrFun unfolding _) m).trans (WithCalls.method_exec doc _ m _)

/-- Decode one actual entry before splitting the two directions. Preservation
still ranges over every typed entry, including undefined model decoding. -/
def Reference.EntrySimulations {F : Type} [Fn F] (doc : Doc) (id : String) (fn : F)
    (writes : List Nat) (ws : List Word) : Prop :=
  ∀ e, A doc id ws e → ctorEntry doc id e → Heap.typed doc e.heap →
    ∀ result, Fn.apply fn doc id e = some result →
    Reference.Simulates .forward (Reference.ResultRel (F := F) doc id writes e)
      (run doc id e.args e.heap e.statics) result ∧
    Reference.Simulates .backward (Reference.ResultRel (F := F) doc id writes e)
      (run doc id e.args e.heap e.statics) result

theorem method_of_findMethod {doc : Doc} {id : String} {m : Method}
    (selected : findMethod doc id = some (.lifted m)) : method doc id = some m := by
  simp only [method,selected]

/-- Use the selected method without reducing a closed document lookup
again through the model application's Option bind. -/
theorem application_selected {F : Type} [Fn F] (doc : Doc) (id : String)
    (m : Method) (fn : F) (e : Entry) (result : JResult (Fn.Result F))
    (selected : method doc id = some m) (applied : Fn.apply fn doc id e = some result) :
    Fn.applyAt fn doc m e 0 = some result := by
  unfold Fn.apply at applied
  rw [selected] at applied
  exact applied

theorem Reference.entrySimulations_call {F : Type} [Fn F] (doc : Doc) (id : String)
    (fn : F) (writes : List Nat) (ws : List Word) (callee : Method) (s entry : St)
    (values : List Val) (result : JResult (Fn.Result F))
    (certificate : EntrySimulations doc id fn writes ws)
    (selected : findMethod doc id = some (.lifted callee))
    (bound : callEntry doc s callee values = some entry)
    (assumed : A doc id ws (callInput entry)) (ctor : ctorEntry doc id (callInput entry))
    (typed : Heap.typed doc (callInput entry).heap)
    (applied : Fn.apply fn doc id (callInput entry) = some result) :
    Simulates .forward (ResultRel (F := F) doc id writes (callInput entry))
      (runMethod doc entry callee) result ∧
    Simulates .backward (ResultRel (F := F) doc id writes (callInput entry))
      (runMethod doc entry callee) result := by
  have pair := certificate (callInput entry) assumed ctor typed result applied
  dsimp only [callInput] at pair
  rw [call_run_bound doc id callee s entry values selected bound] at pair
  exact pair

theorem Reference.tv_of_entry_simulations {F : Type} [Fn F] (doc : Doc) (id : String) (fn : F)
    (writes : List Nat) (ws : List Word)
    (signature : sigOk doc id writes ws (sigOfFn F) = true)
    (total : ∀ e, A doc id ws e → ctorEntry doc id e → Heap.typed doc e.heap →
      argsTyped doc id e → ∃ r, Fn.apply fn doc id e = some r)
    (preserve : ∀ e, A doc id ws e → ctorEntry doc id e → Heap.typed doc e.heap →
      keepsReads doc id e (run doc id e.args e.heap e.statics))
    (simulations : ∀ e, A doc id ws e → ctorEntry doc id e → Heap.typed doc e.heap →
      ∀ result, Fn.apply fn doc id e = some result →
      Reference.Simulates .forward (Reference.ResultRel (F := F) doc id writes e)
        (run doc id e.args e.heap e.statics) result ∧
      Reference.Simulates .backward (Reference.ResultRel (F := F) doc id writes e)
        (run doc id e.args e.heap e.statics) result) : tv doc id fn writes ws := by
  refine ⟨signature,fun e ha hc ht hargs => ⟨preserve e ha hc ht,total e ha hc ht hargs,?_⟩⟩
  intro result application
  obtain ⟨forward,backward⟩ := simulations e ha hc ht result application
  exact Reference.agree_of_simulations doc id writes e _ result forward backward

end Sem.Tv
