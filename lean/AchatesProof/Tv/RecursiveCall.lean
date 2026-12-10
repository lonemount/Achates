import AchatesProof.Tv.ReferenceInduction
import AchatesProof.Tv.CallHeap
import AchatesProof.Tv.MethodInduction

/-! Recursive reference methods. The forward direction inducts on the method
interpreter's least fixed point: a callee of the recursive group is read from
the induction hypothesis at the current approximant, any other callee from
its own certificate at the interpreter, transported to the approximant below
it. The backward direction inducts on the model block's least fixed point.
At a call, the strong (heap-typed) relation of the hypothesis supplies the
callee's post-heap facts; no model value proves heap typing. -/
namespace Sem.Tv.Reference
open Ir Lean.Order

/-- Method induction whose step may use that the approximant is below the
interpreter: a non-recursive callee's certificate then transfers to it. -/
theorem method_induct_below (doc : Doc) (motive : WithCalls.Calls → Prop) (adm : admissible motive)
    (step : ∀ calls, calls ⊑ Sem.runMethod doc → motive calls → motive (WithCalls.method doc calls)) :
    motive (Sem.runMethod doc) := by
  have below : admissible (fun calls : WithCalls.Calls => calls ⊑ Sem.runMethod doc) :=
    fun _ hc h => csup_le hc h
  have unfolding : WithCalls.method doc (Sem.runMethod doc) = Sem.runMethod doc := by
    have := Lean.Order.fix_eq (WithCalls.method_mono doc)
    rw [← WithCalls.runMethod_fix doc] at this
    exact this.symm
  have both := WithCalls.method_induct doc (fun calls => calls ⊑ Sem.runMethod doc ∧ motive calls)
    (admissible_and _ _ below adm) (fun calls h => ⟨by
      have := WithCalls.method_mono doc calls (Sem.runMethod doc) h.1
      rw [unfolding] at this
      exact this,step calls h.1 h.2⟩)
  exact both.2

/-- An approximant below a result either diverges or is that result. -/
theorem simulates_forward_below {A B : Type} (rel : A → B → Prop) (x y : JResult A) (model : JResult B)
    (le : x ⊑ y) (h : Simulates .forward rel y model) : Simulates .forward rel x model := by
  cases le with
  | bot => exact converges_div rel model
  | refl => exact h

/-- A successful approximant run is the interpreter's run. -/
theorem below_ok {A : Type} (x y : JResult A) (a : A) (le : x ⊑ y) (h : x = .ok a) : y = .ok a := by
  cases le with
  | bot => cases h
  | refl => exact h

/-- The interpreter's call below its approximant, at one call state. -/
theorem call_below (doc : Doc) (calls : WithCalls.Calls) (le : calls ⊑ Sem.runMethod doc)
    (entry : St) (callee : Method) : calls entry callee ⊑ Sem.runMethod doc entry callee :=
  le entry callee

/-- A certificate's strong forward relation at a call, at an approximant
below the interpreter. -/
theorem entryHeapSimulations_call_below {F : Type} [Fn F] (doc : Doc) (id : String)
    (fn : F) (writes : List Nat) (ws : List Word) (calls : WithCalls.Calls)
    (le : calls ⊑ Sem.runMethod doc) (callee : Method) (s entry : St)
    (values : List Val) (result : JResult (Fn.Result F))
    (certificate : EntryHeapSimulations doc id fn writes ws)
    (selected : findMethod doc id = some (.lifted callee))
    (bound : callEntry doc s callee values = some entry)
    (assumed : A doc id ws (callInput entry)) (ctor : ctorEntry doc id (callInput entry))
    (typed : Heap.typed doc (callInput entry).heap)
    (applied : Fn.apply fn doc id (callInput entry) = some result) :
    Simulates .forward (HeapResultRel (F := F) doc id writes (callInput entry)) (calls entry callee) result := by
  have pair := certificate (callInput entry) assumed ctor typed result applied
  dsimp only [callInput] at pair
  rw [call_run_bound doc id callee s entry values selected bound] at pair
  exact simulates_forward_below _ _ _ _ (le entry callee) pair.1

/-- A certificate's strong backward relation at a call of the interpreter. -/
theorem entryHeapSimulations_call_backward {F : Type} [Fn F] (doc : Doc) (id : String)
    (fn : F) (writes : List Nat) (ws : List Word) (callee : Method) (s entry : St)
    (values : List Val) (result : JResult (Fn.Result F))
    (certificate : EntryHeapSimulations doc id fn writes ws)
    (selected : findMethod doc id = some (.lifted callee))
    (bound : callEntry doc s callee values = some entry)
    (assumed : A doc id ws (callInput entry)) (ctor : ctorEntry doc id (callInput entry))
    (typed : Heap.typed doc (callInput entry).heap)
    (applied : Fn.apply fn doc id (callInput entry) = some result) :
    Simulates .backward (HeapResultRel (F := F) doc id writes (callInput entry))
      (Sem.runMethod doc entry callee) result := by
  have pair := certificate (callInput entry) assumed ctor typed result applied
  dsimp only [callInput] at pair
  rw [call_run_bound doc id callee s entry values selected bound] at pair
  exact pair.2

/-- A backward hypothesis about the callee's `run` at a call's own entry. -/
theorem backward_call_run {F : Type} [Fn F] (doc : Doc) (target : String) (writes : List Nat)
    (callee : Method) (s entry : St) (values : List Val) (model : JResult (Fn.Result F))
    (selected : findMethod doc target = some (.lifted callee))
    (bound : callEntry doc s callee values = some entry)
    (h : Simulates .backward (HeapResultRel (F := F) doc target writes (callInput entry))
      (run doc target (callInput entry).args (callInput entry).heap (callInput entry).statics) model) :
    Simulates .backward (HeapResultRel (F := F) doc target writes (callInput entry))
      (Sem.runMethod doc entry callee) model := by
  dsimp only [callInput] at h
  rw [call_run_bound doc target callee s entry values selected bound] at h
  exact h

/-- A call whose callee relation also carries the callee's post-heap facts. -/
theorem call_frame_forward_heap {F A B : Type} [Fn F] (doc : Doc) (calls : WithCalls.Calls)
    (m callee : Method) (s entry : St)
    (stmt : Stmt) (destination : Option String) (target : String) (args : List Ir.Expr)
    (vs : List Val) (writes : List Nat) (calleeModel : JResult (Fn.Result F))
    (k : St → Compl → JResult (Out A)) (next : Fn.Result F → JResult B) (rel : Out A → B → Prop)
    (hn : callNode stmt = some (destination,target,args)) (ha : evalArgs doc s args = some vs)
    (hm : findMethod doc target = some (.lifted callee)) (he : callEntry doc s callee vs = some entry)
    (hc : Simulates .forward (HeapResultRel (F := F) doc target writes (callInput entry))
      (calls entry callee) calleeModel)
    (hk : ∀ heap statics value model,
      calls entry callee = .ok (.fine (heap,statics,value)) →
      ResultRel (F := F) doc target writes (callInput entry) (.fine (heap,statics,value)) model →
      heap.typed doc ∧ DomainExtends (callInput entry).heap heap →
      Simulates .forward rel (Sem.Tv.after
        (.ok (finishCall s {s with heap,statics} destination value)) k) (next model)) :
    Simulates .forward rel (Sem.Tv.after (WithCalls.runStmt doc calls m s stmt) k)
      (calleeModel >>= next) := by
  rw [WithCalls.Convergence.call_execution doc calls m callee s entry stmt destination target args vs k hn ha hm he]
  apply bind_forward
    (fun out model => HeapResultRel (F := F) doc target writes (callInput entry) out model ∧
      calls entry callee = .ok out) rel _ _ _ _
    (remember_success_forward _ _ _ hc)
  intro out model related
  cases out with
  | stuck => exact False.elim related.1.2
  | fine triple =>
    obtain ⟨heap,statics,value⟩ := triple
    exact hk heap statics value model related.2 related.1.1 related.1.2

/-- The backward call rule with the callee's strong relation. -/
theorem call_frame_backward_heap {F A B : Type} [Fn F] (doc : Doc) (calls : WithCalls.Calls)
    (m callee : Method) (s entry : St)
    (stmt : Stmt) (destination : Option String) (target : String) (args : List Ir.Expr)
    (vs : List Val) (writes : List Nat) (calleeModel : JResult (Fn.Result F))
    (k : St → Compl → JResult (Out A)) (next : Fn.Result F → JResult B) (rel : Out A → B → Prop)
    (hn : callNode stmt = some (destination,target,args)) (ha : evalArgs doc s args = some vs)
    (hm : findMethod doc target = some (.lifted callee)) (he : callEntry doc s callee vs = some entry)
    (hc : Simulates .backward (HeapResultRel (F := F) doc target writes (callInput entry))
      (calls entry callee) calleeModel)
    (hk : ∀ heap statics value model,
      calls entry callee = .ok (.fine (heap,statics,value)) →
      ResultRel (F := F) doc target writes (callInput entry) (.fine (heap,statics,value)) model →
      heap.typed doc ∧ DomainExtends (callInput entry).heap heap →
      Simulates .backward rel (Sem.Tv.after
        (.ok (finishCall s {s with heap,statics} destination value)) k) (next model)) :
    Simulates .backward rel (Sem.Tv.after (WithCalls.runStmt doc calls m s stmt) k)
      (calleeModel >>= next) := by
  rw [WithCalls.Convergence.call_execution doc calls m callee s entry stmt destination target args vs k hn ha hm he]
  apply bind_backward
    (fun out model => HeapResultRel (F := F) doc target writes (callInput entry) out model ∧
      calls entry callee = .ok out) rel _ _ _ _
    (remember_success_backward _ _ _ hc)
  intro out model related
  cases out with
  | stuck => exact False.elim related.1.2
  | fine triple =>
    obtain ⟨heap,statics,value⟩ := triple
    exact hk heap statics value model related.2 related.1.1 related.1.2

/-- A forward step's method, at its decoded binding. -/
theorem method_reference_bound (doc : Doc) (calls : WithCalls.Calls) (m : Method) (e : Entry)
    (args : List Val) (locals bound : Locals)
    (ha : e.args = args) (hb : bindParams doc e.heap false m.params e.args = some locals)
    (hb' : bindParams doc e.heap false m.params args = some bound) :
    WithCalls.method doc calls {locals,heap := e.heap,statics := e.statics} m =
      WithCalls.exec doc calls m {locals := bound,heap := e.heap,statics := e.statics} m.body (finish doc m) := by
  subst ha
  obtain rfl := Option.some.inj (hb.symm.trans hb')
  exact WithCalls.method_exec doc calls m _

/-- The forward certificate of an entry, from the interpreter's run at its binding. -/
theorem forward_of_bound {F : Type} [Fn F] (doc : Doc) (id : String) (m : Method) (writes : List Nat)
    (e : Entry) (locals : Locals) (model result : JResult (Fn.Result F))
    (hm : findMethod doc id = some (.lifted m))
    (hb : bindParams doc e.heap false m.params e.args = some locals) (hmodel : model = result)
    (h : Simulates .forward (HeapResultRel (F := F) doc id writes e)
      (Sem.runMethod doc {locals,heap := e.heap,statics := e.statics} m) model) :
    Simulates .forward (HeapResultRel (F := F) doc id writes e) (run doc id e.args e.heap e.statics) result := by
  rw [run_bound doc id m e.args e.heap e.statics locals hm hb,← hmodel]
  exact h

/-- A binding of an entry's decoded argument list, at the entry's arguments. -/
theorem bindParams_args (doc : Doc) (e : Entry) (ps : List Param) (args : List Val) (locals : Locals)
    (ha : e.args = args) (hb : bindParams doc e.heap false ps args = some locals) :
    bindParams doc e.heap false ps e.args = some locals := ha ▸ hb

/-- A simulation restated at an equal model computation. -/
theorem simulates_model_eq {A B : Type} (d : Direction) (rel : A → B → Prop) (sem : JResult A)
    (model result : JResult B) (h : Simulates d rel sem model) (eq : model = result) :
    Simulates d rel sem result := eq ▸ h

/-- The public entry simulations, from the strong certificate. -/
theorem entrySimulations_of_heap {F : Type} [Fn F] (doc : Doc) (id : String) (fn : F)
    (writes : List Nat) (ws : List Word) (certificate : EntryHeapSimulations doc id fn writes ws) :
    ∀ e, A doc id ws e → ctorEntry doc id e → Heap.typed doc e.heap →
      ∀ result, Fn.apply fn doc id e = some result →
      Simulates .forward (ResultRel (F := F) doc id writes e) (run doc id e.args e.heap e.statics) result ∧
      Simulates .backward (ResultRel (F := F) doc id writes e) (run doc id e.args e.heap e.statics) result := by
  intro e ha hc ht result application
  have pair := certificate e ha hc ht result application
  exact ⟨simulates_weaken .forward _ _ _ _ (fun _ _ related => related.1) pair.1,
    simulates_weaken .backward _ _ _ _ (fun _ _ related => related.1) pair.2⟩

/-! A scalar argument's raw value, from its accepted descriptor and its row. -/

theorem entry_value_I (doc : Doc) (h : Heap) (nullable ctor : Bool) (v : Val) (x : JInt)
    (accepted : accepts doc h .I v = true) (row : abstract (α := JInt) doc h nullable v ctor = some x) :
    v = .int x := by
  cases v <;> simp_all [accepts,abstract,Abs.abs,Abs.ctorAbs]

theorem entry_value_J (doc : Doc) (h : Heap) (nullable ctor : Bool) (v : Val) (x : JLong)
    (accepted : accepts doc h .J v = true) (row : abstract (α := JLong) doc h nullable v ctor = some x) :
    v = .long x := by
  cases v <;> simp_all [accepts,abstract,Abs.abs,Abs.ctorAbs]

theorem entry_value_Z (doc : Doc) (h : Heap) (nullable ctor : Bool) (v : Val) (x : Bool)
    (accepted : accepts doc h .Z v = true) (row : abstract (α := Bool) doc h nullable v ctor = some x) :
    v = .bool x := by
  cases v <;> simp_all [accepts,abstract,Abs.abs,Abs.ctorAbs]

theorem entry_value_B (doc : Doc) (h : Heap) (nullable ctor : Bool) (v : Val) (x : JByte)
    (accepted : accepts doc h .B v = true) (row : abstract (α := JByte) doc h nullable v ctor = some x) :
    v = .byte x := by
  cases v <;> simp_all [accepts,abstract,Abs.abs,Abs.ctorAbs]

theorem entry_value_S (doc : Doc) (h : Heap) (nullable ctor : Bool) (v : Val) (x : BitVec 16)
    (accepted : accepts doc h .S v = true) (row : abstract (α := BitVec 16) doc h nullable v ctor = some x) :
    v = .short x := by
  cases v <;> simp_all [accepts,abstract,Abs.abs,Abs.ctorAbs]

theorem entry_value_C (doc : Doc) (h : Heap) (nullable ctor : Bool) (v : Val) (x : BitVec 16)
    (accepted : accepts doc h .C v = true) (row : abstract (α := BitVec 16) doc h nullable v ctor = some x) :
    v = .char x := by
  cases v <;> simp_all [accepts,abstract,Abs.abs,Abs.ctorAbs]

end Sem.Tv.Reference
