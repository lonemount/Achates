import AchatesProof.Tv.ExecutorFrame
import AchatesProof.Tv.Relation

/-! The successful callee boundary retains the actual entry identities.
Neither a reassigned callee parameter nor an equal model row identifies the
object to read back. Constructor receivers occupy the result row. -/
namespace Sem.Tv
open Ir

/-- Descriptor values after call binding, in parameter order. Scalar loads
may have widened a narrow JVM value; the public entry uses its narrowed value.
The list retains duplicate names and excludes marker bindings. -/
def callInput (entry : St) : Entry :=
  {args := entry.locals.map Prod.snd,heap := entry.heap,statics := entry.statics}

/-- The call binder has already narrowed int expressions to descriptor
values. Re-entering on that ordered value list uses the ordinary entry rule;
it neither widens those values nor looks locals up by their names. -/
theorem bindParams_rebind (doc : Doc) (heap : Heap) (fromCall : Bool)
    (params : List Param) (args : List Val) (locals : Locals)
    (bound : bindParams doc heap fromCall params args = some locals) :
    bindParams doc heap false params (locals.map Prod.snd) = some locals := by
  induction params generalizing args locals with
  | nil =>
    cases args <;> simp only [bindParams] at bound <;> cases bound
    rfl
  | cons p ps ih =>
    simp only [bindParams] at bound ⊢
    split at bound
    · rename_i marker
      simp only [marker,ite_true]
      exact ih args locals bound
    · rename_i ordinary
      simp only [ordinary]
      cases args with
      | nil => cases bound
      | cons v vs =>
        cases fromCall with
        | false =>
          simp only [Bool.false_eq_true,ite_false,Bind.bind,Option.bind] at bound
          split at bound
          · cases bound
          · rename_i accepted
            obtain ⟨tail,htail,bound⟩ := Option.bind_eq_some_iff.mp bound
            cases bound
            simp only [List.map_cons,Bool.false_eq_true,ite_false,Bind.bind,Option.bind]
            simp only [accepted,ih vs tail htail]
            rfl
        | true =>
          simp only [ite_true] at bound
          obtain ⟨value,_,bound⟩ := Option.bind_eq_some_iff.mp bound
          split at bound
          · cases bound
          · rename_i accepted
            obtain ⟨tail,htail,bound⟩ := Option.bind_eq_some_iff.mp bound
            cases bound
            simp only [List.map_cons,Bool.false_eq_true,ite_false,Bind.bind,Option.bind]
            simp only [accepted,ih vs tail htail]
            rfl

/-- Extract the exact narrowed descriptor arguments from a successful call
binding. This handles markers and duplicate parameter names by list order. -/
theorem callEntry_rebind (doc : Doc) (s entry : St) (m : Method) (args : List Val)
    (bound : callEntry doc s m args = some entry) :
    bindParams doc entry.heap false m.params (entry.locals.map Prod.snd) = some entry.locals := by
  unfold callEntry at bound
  obtain ⟨instanceCall,_,bound⟩ := Option.bind_eq_some_iff.mp bound
  have finish (hb : (do
      let locals ← bindParams doc s.heap true m.params args
      some ({locals,heap := s.heap,statics := s.statics} : St)) = some entry) :
      bindParams doc entry.heap false m.params (entry.locals.map Prod.snd) = some entry.locals := by
    obtain ⟨locals,hlookup,eq⟩ := Option.bind_eq_some_iff.mp hb
    cases eq
    exact bindParams_rebind doc s.heap true m.params args locals hlookup
  cases instanceCall with
  | false => exact finish bound
  | true =>
    simp only [ite_true] at bound
    split at bound
    · exact finish bound
    · cases bound

/-- Connect the actual call state to the public boundary consumed by a
callee's theorem. Raw widened expression arguments are not that boundary. -/
theorem call_run_bound (doc : Doc) (target : String) (m : Method) (s entry : St)
    (args : List Val) (hm : findMethod doc target = some (.lifted m))
    (bound : callEntry doc s m args = some entry) :
    run doc target (entry.locals.map Prod.snd) entry.heap entry.statics = runMethod doc entry m := by
  rw [run_bound doc target m _ _ _ _ hm (callEntry_rebind doc s entry m args bound)]

/-- Use the callee theorem on the actual call state. Its descriptor entry
is derived from the binder, so this adds neither an entry-state invariant
nor a caller-side narrowing hypothesis to translation validation. -/
theorem call_tv_bound {F : Type} [Fn F] (doc : Doc) (target : String) (fn : F)
    (writes : List Nat) (ws : List Word) (valid : tv doc target fn writes ws)
    (m : Method) (s entry : St) (args : List Val)
    (hm : findMethod doc target = some (.lifted m)) (bound : callEntry doc s m args = some entry)
    (ha : A doc target ws (callInput entry)) (ctor : ctorEntry doc target (callInput entry))
    (typed : entry.heap.typed doc) (arguments : argsTyped doc target (callInput entry)) :
    keepsReads doc target (callInput entry) (runMethod doc entry m) ∧
      ∀ r, Fn.apply fn doc target (callInput entry) = some r →
        Agree (F := F) doc target writes (callInput entry) (runMethod doc entry m) r := by
  have facts := valid.2 (callInput entry) ha ctor typed arguments
  rw [show run doc target (callInput entry).args (callInput entry).heap (callInput entry).statics =
    runMethod doc entry m from call_run_bound doc target m s entry args hm bound] at facts
  exact ⟨facts.1,facts.2.2⟩

/-- Consume a single component using the library instance's actual row.
This is the last result or write-back, not a search by model equality. -/
theorem agrees_single_row {α : Type} [Abs α] (doc : Doc) (heap : Heap)
    (ty : Ty) (nullable : Bool) (v : Val) (a : α)
    (agrees : AbsRes.agrees doc heap [(ty,nullable,v)] a) :
    carrierMatches ty (Abs.descr (α := α)).ty = true ∧
      abstract doc heap nullable v = some a := by
  obtain ⟨actual,flag,value,eq,matched,abstracted⟩ := agrees
  have eq := List.cons.inj eq |>.1
  cases eq
  exact ⟨matched,abstracted⟩

/-- Peel a right-nested product in binder order, preserving its concrete
identity and the remaining rows for the next per-row application. -/
theorem agrees_product_row {α R : Type} [Abs α] [AbsRes R] (doc : Doc) (heap : Heap)
    (ty : Ty) (nullable : Bool) (v : Val) (rest : List Component) (a : α) (r : R)
    (agrees : AbsRes.agrees doc heap ((ty,nullable,v) :: rest) (a,r)) :
    carrierMatches ty (Abs.descr (α := α)).ty = true ∧
      abstract doc heap nullable v = some a ∧ AbsRes.agrees doc heap rest r := by
  obtain ⟨actual,flag,value,tail,eq,matched,abstracted,remaining⟩ := agrees
  obtain ⟨eq,eqtail⟩ := List.cons.inj eq
  cases eq
  cases eqtail
  exact ⟨matched,abstracted,remaining⟩

theorem mapM_some_get {A B : Type} (f : A → Option B) (xs : List A) (ys : List B)
    (hm : xs.mapM f = some ys) (i : Nat) (x : A) (hx : xs[i]? = some x) :
    ∃ y, ys[i]? = some y ∧ f x = some y := by
  induction xs generalizing ys i with
  | nil => simp at hx
  | cons a rest ih =>
    rw [List.mapM_cons] at hm
    obtain ⟨b,hb,hm⟩ := Option.bind_eq_some_iff.mp hm
    obtain ⟨tail,ht,he⟩ := Option.bind_eq_some_iff.mp hm
    cases he
    cases i with
    | zero =>
      have eq : a = x := Option.some.inj hx
      subst x
      exact ⟨b,rfl,hb⟩
    | succ i =>
      obtain ⟨y,hy,hf⟩ := ih tail ht i hx
      exact ⟨y,hy,hf⟩

/-- Split the actual component list into result rows and write-back rows.
The latter are indexed in `writes` order and read the entry argument row. -/
theorem components_writebacks (m : Method) (writes : List Nat) (e : Entry)
    (returned : Option Val) (cs : List Component)
    (hc : components m writes e returned = some cs) :
    ∃ initial post, cs = initial ++ post ∧
      ∀ (i position : Nat), writes[i]? = some position →
        ∃ (p : Param) (v : Val), (ordinaryParams m)[position]? = some p ∧ e.args[position]? = some v ∧
          post[i]? = some (p.ty,p.nullable,v) := by
  let rows := writes.mapM fun i => do
    let p ← (ordinaryParams m)[i]?
    let v ← e.args[i]?
    some (p.ty,p.nullable,v)
  have splitRows : ∃ initial post, cs = initial ++ post ∧ rows = some post := by
    have finish (initial : List Component)
        (h : (rows >>= fun post => some (initial ++ post)) = some cs) :
        ∃ initial post, cs = initial ++ post ∧ rows = some post := by
      obtain ⟨post,hpost,he⟩ := Option.bind_eq_some_iff.mp h
      exact ⟨initial,post,(Option.some.inj he).symm,hpost⟩
    cases ht : resultTy m with
    | none =>
      simp only [components,ht] at hc
      exact finish [] hc
    | some row =>
      obtain ⟨ty,nullable⟩ := row
      simp only [components,ht] at hc
      split at hc
      all_goals
        obtain ⟨v,_,hc⟩ := Option.bind_eq_some_iff.mp hc
        exact finish [(ty,nullable,v)] hc
  obtain ⟨initial,post,eq,hpost⟩ := splitRows
  refine ⟨initial,post,eq,?_⟩
  intro i position hi
  obtain ⟨row,hrow,hcomponent⟩ := mapM_some_get _ writes post hpost i position hi
  obtain ⟨p,hp,hcomponent⟩ := Option.bind_eq_some_iff.mp hcomponent
  obtain ⟨v,hv,he⟩ := Option.bind_eq_some_iff.mp hcomponent
  have eq : (p.ty,p.nullable,v) = row := Option.some.inj he
  subst row
  exact ⟨p,v,hp,hv,hrow⟩

/-- A constructor's only result identity is its original receiver, even if
the raw return is void or local `this` was rebound. -/
theorem components_ctor (m : Method) (writes : List Nat) (e : Entry)
    (returned : Option Val) (cs : List Component)
    (ctor : isCtor m = true) (hc : components m writes e returned = some cs) :
    ∃ receiver post, e.args[0]? = some receiver ∧
      cs = (.cls (methodClass m),false,receiver) :: post := by
  simp only [components,resultTy,ctor,ite_true] at hc
  change (do
    let receiver ← e.args[0]?
    let post ← writes.mapM fun i => do
      let p ← (ordinaryParams m)[i]?
      let v ← e.args[i]?
      some (p.ty,p.nullable,v)
    some ((.cls (methodClass m),false,receiver) :: post)) = some cs at hc
  obtain ⟨receiver,hreceiver,hc⟩ := Option.bind_eq_some_iff.mp hc
  obtain ⟨post,_,he⟩ := Option.bind_eq_some_iff.mp hc
  have eq := Option.some.inj he
  exact ⟨receiver,post,hreceiver,eq.symm⟩

/-- Consume the callee's theorem on its actual entry, rather than deriving
identity/shape facts from the model tuple. Signature and manifest checks stay
in the theorem; the caller still proves the existing entry hypotheses. -/
theorem call_tv_success {F : Type} [Fn F] (doc : Doc) (id : String) (fn : F)
    (writes : List Nat) (ws : List Word) (valid : tv doc id fn writes ws)
    (m : Method) (hm : method doc id = some m) (e : Entry)
    (ha : A doc id ws e) (ctor : ctorEntry doc id e) (typed : e.heap.typed doc)
    (arguments : argsTyped doc id e)
    (heap : Heap) (statics : Statics) (value : Option Val) (model : Fn.Result F)
    (run : run doc id e.args e.heap e.statics = .ok (.fine (heap,statics,value)))
    (apply : Fn.apply fn doc id e = some (.ok model)) :
    keepsReads doc id e (.ok (.fine (heap,statics,value))) ∧
      ∃ cs, components m writes e value = some cs ∧ AbsRes.agrees doc heap cs model ∧
        Fn.unchangedAt (F := F) doc m e heap writes 0 ∧
        shape doc m e heap statics (if isCtor m then e.args[0]? else value) := by
  obtain ⟨keeps,_,agrees⟩ := valid.2 e ha ctor typed arguments
  rw [run] at keeps agrees
  obtain ⟨actual,cs,hactual,hcs,habstract,hunchanged,hshape⟩ := agrees (.ok model) apply
  have eq : actual = m := Option.some.inj (hactual.symm.trans hm)
  subst actual
  exact ⟨keeps,cs,hcs,habstract,hunchanged,hshape⟩

end Sem.Tv
