import AchatesProof.Tv.AccessInvariant
import AchatesProof.Tv.JdkArrayRead

/-! Protected access through a primitive bulk row. Its write positions are
actual evaluated arguments; a new result is a fresh leaf. -/
namespace Sem.Tv
open Ir

theorem JdkArrayEffect.access (original : Heap) (statics : Statics) (scope : Nat → Prop)
    (s post : St) (writes : List Val) (value : Option Val)
    (state : AccessState original statics scope s) (stored : ScopeStored original scope)
    (safe : ∀ v ∈ writes, Avoids s.heap scope v) (effect : JdkArrayEffect s writes post value) :
    AccessState original statics scope post ∧ ∀ v, value = some v → Avoids post.heap scope v := by
  have finish (h : Heap) (frame : HeapFrame s.heap h scope)
      (transport : ∀ v, Avoids s.heap scope v → Avoids h scope v) (origin : HeapOrigin s.heap h) :
      AccessState original statics scope {s with heap := h} :=
    ⟨heapFrame_trans original s.heap h scope state.frame frame,state.statics,
      fun name v hv => transport v (state.locals name v hv),
      fun v hv => transport v (state.transport v hv),state.origin.trans origin⟩
  cases effect with
  | write n obj member prior leaf =>
    have frame := heap_set_frame s.heap n obj scope
      (by intro x hx eq; subst x; exact (safe _ member).root hx)
    have transport : ∀ v, Avoids s.heap scope v → Avoids (s.heap.set n obj) scope v := by
      apply avoids_set s.heap scope n obj
      intro slot b edge
      obtain ⟨elem,a,present⟩ := prior
      exact False.elim (leaf_no_edge _ n b obj slot (by
        simp only [heap_get_set,present,beq_self_eq_true,↓reduceIte,Option.map_some]) leaf edge)
    exact ⟨finish _ frame transport (heapOrigin_set s.heap n obj),by intro v eq; cases eq⟩
  | alloc h n obj leaf allocated =>
    obtain ⟨frame,transport,result⟩ := heap_alloc_leaf_avoids s.heap h scope obj n
      (state.stored stored) allocated leaf
    exact ⟨finish h frame transport (heapOrigin_alloc s.heap h obj n allocated),
      by intro v eq; cases eq; exact result⟩

theorem access_jdk_array_stmt (doc : Doc) (id : String) (entry : Entry) (covered : Method → Prop)
    (m : Method) (stmt : Stmt) (destination : Option String) (target : String) (args : List Ir.Expr)
    (positions : List Nat) (node : callNode stmt = some (destination,target,args))
    (absent : findMethod doc target = none) (row : JdkArrayRow target positions) :
    InvariantStmt doc covered
      (fun _ => AccessState entry.heap entry.statics (ProtectedScope doc id entry))
      (AccessReturn (ProtectedScope doc id entry)) m stmt := by
  apply InvariantStmt.external stmt destination target args node absent
  intro s state values post value evaluated run
  have safe : ∀ v ∈ jdkWriteValues positions values, Avoids s.heap (ProtectedScope doc id entry) v := by
    intro v member
    obtain ⟨i,_,selected⟩ := List.mem_filterMap.mp member
    exact evalArgs_avoids doc s _ state.locals args values evaluated v (List.mem_of_getElem? selected)
  obtain ⟨after,result⟩ := (row s values post value run).access entry.heap entry.statics
    (ProtectedScope doc id entry) s post _ value state (fun _ hn => hn.1) safe
  exact access_call_exit entry.heap entry.statics (ProtectedScope doc id entry)
    (protectedScope_closed doc id entry) s state m post.locals post.heap post.statics value
    after result destination m

end Sem.Tv
