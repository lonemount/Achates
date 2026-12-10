import AchatesProof.Tv.AccessInvariant
import AchatesProof.Tv.Value
import AchatesProof.Tv.CallBoundary

/-! The value-object part of `keepsReads`. Readable immutable references may
be shared, so local provenance is required only for names used as writable
roots. This is a root-identity condition, not avoidance of their children.
The protected scope excludes exactly the original constructor receiver. -/
namespace Sem.Tv
open Ir

def ValueScope (doc : Doc) (id : String) (entry : Entry) (n : Nat) : Prop :=
  ∃ cls fs, entry.heap.get n = some (.obj cls fs) ∧ valueClass doc cls = true ∧
    ∀ m, method doc id = some m → isCtor m = true → entry.args[0]? ≠ some (.ref (some n))

def RootSafe (scope : Nat → Prop) (v : Val) : Prop :=
  ∀ n, v = .ref (some n) → ¬ scope n

def WritableLocals (scope : Nat → Prop) (names : List String) (locals : Locals) : Prop :=
  ∀ name ∈ names, ∀ v, lookup locals name = some v → RootSafe scope v

structure ValueState (original : Heap) (scope : Nat → Prop) (names : List String) (s : St) : Prop where
  frame : HeapFrame original s.heap scope
  locals : WritableLocals scope names s.locals

theorem RootSafe.widen {scope : Nat → Prop} {v : Val} (hv : RootSafe scope v) :
    RootSafe scope (widen v) := by
  cases v <;> first | exact hv | intro n hn; cases hn

theorem writableLocals_bind (scope : Nat → Prop) (names : List String) (locals : Locals)
    (before : WritableLocals scope names locals) (name : String) (v : Val)
    (value : name ∈ names → RootSafe scope v) :
    WritableLocals scope names ((name,v)::locals) := by
  intro key hk out ho
  by_cases eq : name = key
  · rw [lookup_cons_eq name key v locals eq] at ho
    cases ho
    exact value (eq.symm ▸ hk)
  · exact before key hk out ((lookup_cons_ne name key v locals eq).symm.trans ho)

theorem writableLocals_setLocal (scope : Nat → Prop) (names : List String)
    (locals : Locals) (tail : WritableLocals scope names locals) (name : String) (v : Val)
    (head : name ∈ names → RootSafe scope v) :
    WritableLocals scope names (setLocal name v locals) := by
  intro key member out looked
  rw [lookup_setLocal] at looked
  exact writableLocals_bind scope names locals tail name v head key member out looked

/-- Pure expressions can return a non-null identity only through a direct
local load. Operations never forward a reference from a nested operand. -/
theorem evalE_reference_source (doc : Doc) (s : St) (e : Ir.Expr) (n : Nat)
    (he : evalE doc s e = some (.ref (some n))) :
    ∃ name, e = .load (.local name) ∧ lookup s.locals name = some (.ref (some n)) := by
  cases e with
  | load p =>
    cases p <;> try cases he
    case «local» name => exact ⟨name,rfl,he⟩
  | const ty text =>
    cases ty <;> simp only [evalE] at he <;> try cases he
    all_goals cases evalConst_reference doc _ text (some n) he
  | unop op e =>
    obtain ⟨v,_,hv⟩ := Option.bind_eq_some_iff.mp he
    unfold evalUnop at hv
    split at hv <;> cases hv
  | binop op a b =>
    obtain ⟨x,_,he⟩ := Option.bind_eq_some_iff.mp he
    obtain ⟨y,_,he⟩ := Option.bind_eq_some_iff.mp he
    unfold evalBinop at he
    split at he
    all_goals try cases he
    all_goals
      obtain ⟨v,_,hv⟩ := Option.map_eq_some_iff.mp he
      cases hv
  | conv op e =>
    obtain ⟨v,_,hv⟩ := Option.bind_eq_some_iff.mp he
    unfold evalConv at hv
    split at hv <;> cases hv
  | alen p =>
    obtain ⟨triple,_,he⟩ := Option.bind_eq_some_iff.mp he
    obtain ⟨v,_,hv⟩ := Option.map_eq_some_iff.mp he
    cases hv
  | test cls e =>
    simp only [evalE] at he
    obtain ⟨c,_,he⟩ := Option.bind_eq_some_iff.mp he
    obtain ⟨v,_,he⟩ := Option.bind_eq_some_iff.mp he
    cases v with
    | ref reference =>
      cases reference with
      | none => cases he
      | some n =>
        obtain ⟨obj,_,he⟩ := Option.bind_eq_some_iff.mp he
        cases obj with
        | arr ty a => cases he
        | obj actual fields =>
          obtain ⟨yes,_,he⟩ := Option.bind_eq_some_iff.mp he
          cases he
    | int _ | long _ | bool _ | byte _ | short _ | char _ => cases he
  | new cls => cases he
  | newarray ty e => cases he
  | multianewarray ty es => cases he
  | call id es dispatch => cases he

theorem evalE_rootSafe (doc : Doc) (s : St) (scope : Nat → Prop) (names : List String)
    (locals : WritableLocals scope names s.locals) (e : Ir.Expr)
    (allowed : ∀ name, e = .load (.local name) → name ∈ names)
    (v : Val) (he : evalE doc s e = some v) : RootSafe scope v := by
  intro n hn
  subst v
  obtain ⟨name,eq,hv⟩ := evalE_reference_source doc s e n he
  exact locals name (allowed name eq) _ hv n rfl

/-- A finite check on dynamic classes, rather than an assumption that the
declaring owner and the object's actual class coincide. -/
def mutableOwner (doc : Doc) (owner : String) : Bool :=
  doc.classes.all fun c => !(subclass doc c.name owner).getD false || !valueClass doc c.name

theorem mutableOwner_actual (doc : Doc) (owner actual : String)
    (check : mutableOwner doc owner = true) (sub : subclass doc actual owner = some true) :
    valueClass doc actual = false := by
  obtain ⟨c,hc⟩ := subclass_actual_record doc actual owner sub
  obtain ⟨hm,hn⟩ := findClass_record doc actual c hc
  have row := List.all_eq_true.mp check c hm
  simp only [hn,sub,Option.getD_some,Bool.not_true,Bool.false_or] at row
  cases hv : valueClass doc actual <;> simp_all only [Bool.not_true,Bool.false_eq_true]

theorem objectField_subclass (doc : Doc) (s : St) (p : Place) (owner name : String)
    (n : Nat) (actual : String) (fields : List (InstanceKey × Val)) (f : Field) (old : Val)
    (he : objectField doc s p owner name = some (n,actual,fields,f,old)) :
    subclass doc actual owner = some true := by
  cases p <;> try cases he
  case «local» base =>
    simp only [objectField] at he
    obtain ⟨v,_,he⟩ := Option.bind_eq_some_iff.mp he
    cases v with
    | ref reference =>
      cases reference with
      | none => cases he
      | some id =>
        obtain ⟨obj,_,he⟩ := Option.bind_eq_some_iff.mp he
        cases obj with
        | arr ty a => cases he
        | obj c fs =>
          obtain ⟨sub,hs,he⟩ := Option.bind_eq_some_iff.mp he
          cases sub
          · cases he
          · obtain ⟨c',_,he⟩ := Option.bind_eq_some_iff.mp he
            obtain ⟨f',_,he⟩ := Option.bind_eq_some_iff.mp he
            obtain ⟨v',_,he⟩ := Option.bind_eq_some_iff.mp he
            split at he
            · cases he; exact hs
            · cases he
    | int _ | long _ | bool _ | byte _ | short _ | char _ => cases he

/-- Stores through an array cannot touch an entry object. An object store
either has a checked mutable dynamic class, or uses a proved writable root.
No requirement is imposed on the stored value's immutable children. -/
theorem value_store (doc : Doc) (id : String) (entry : Entry) (names : List String)
    (s after : St) (state : ValueState entry.heap (ValueScope doc id entry) names s)
    (p : Place) (v : Val)
    (allowed : ∀ base owner name, p = .field base owner name →
      mutableOwner doc owner = true ∨ ∃ key, base = .local key ∧ key ∈ names)
    (he : storePlace doc s p v = some after) :
    ValueState entry.heap (ValueScope doc id entry) names after := by
  have finish (target : Nat) (replacement : Obj) (hh : after.heap = s.heap.set target replacement)
      (hl : after.locals = s.locals) (safe : ¬ ValueScope doc id entry target) :
      ValueState entry.heap (ValueScope doc id entry) names after := by
    refine ⟨?_,hl ▸ state.locals⟩
    intro n hn
    rw [hh,heap_get_set]
    have different : n ≠ target := fun eq => safe (eq ▸ hn)
    simpa only [beq_iff_eq,different,↓reduceIte] using state.frame n hn
  cases p <;> try cases he
  case elem base index =>
    obtain ⟨⟨target,ty,a⟩,ha,he⟩ := Option.bind_eq_some_iff.mp he
    obtain ⟨iv,_,he⟩ := Option.bind_eq_some_iff.mp he
    cases iv with
    | int i =>
      obtain ⟨_,_,_,ho⟩ := arrayAt_inv s base target ty a ha
      have safe : ¬ ValueScope doc id entry target := by
        intro hn
        have frame := state.frame target hn
        obtain ⟨cls,fs,old,_,_⟩ := hn
        have eq := frame.trans old
        rw [ho] at eq
        cases eq
      have done : (do let out ← a.store i v
                      pure {s with heap := s.heap.set target (.arr ty out)}) = some after →
          ValueState entry.heap (ValueScope doc id entry) names after := by
        intro he
        obtain ⟨out,_,he⟩ := Option.bind_eq_some_iff.mp he
        cases he
        exact finish target (.arr ty out) rfl rfl safe
      cases ty with
      | arr elem =>
        dsimp only at he
        split at he
        · cases he
        · exact done he
      | _ => exact done he
    | long _ | bool _ | byte _ | short _ | char _ | ref _ => cases he
  case field base owner name =>
    obtain ⟨⟨target,actual,fields,f,old⟩,hf,he⟩ := Option.bind_eq_some_iff.mp he
    obtain ⟨value,_,he⟩ := Option.bind_eq_some_iff.mp he
    split at he
    · cases he
    · cases he
      obtain ⟨key,hbase,hlocal,ho,_⟩ := objectField_inv doc s base owner name target actual fields f old hf
      apply finish target (.obj actual (replaceField fields (owner,name) value)) rfl rfl
      rcases allowed base owner name rfl with mutable | ⟨key',eq,mem⟩
      · intro hn
        have frame := state.frame target hn
        obtain ⟨cls,fs,old,hvalue,_⟩ := hn
        have eq := frame.trans old
        rw [ho] at eq
        cases eq
        have hm := mutableOwner_actual doc owner actual mutable
          (objectField_subclass doc s base owner name target actual fields f _ hf)
        simp only [hm,Bool.false_eq_true] at hvalue
      · rw [hbase] at eq
        cases eq
        exact state.locals key mem _ hlocal target rfl

inductive WritableRhs (names : List String) : Ir.Expr → Prop
  | pure (e : Ir.Expr) (shape : scalarAssignment e = true)
      (source : ∀ name, e = .load (.local name) → name ∈ names) : WritableRhs names e
  | new (cls : String) : WritableRhs names (.new cls)
  | newarray (ty : Ty) (e : Ir.Expr) : WritableRhs names (.newarray ty e)
  | multianewarray (ty : Ty) (es : List Ir.Expr) : WritableRhs names (.multianewarray ty es)

theorem valueScope_stored (doc : Doc) (id : String) (entry : Entry) :
    ScopeStored entry.heap (ValueScope doc id entry) := by
  intro n ⟨cls,fs,ho,_,_⟩
  exact ⟨.obj cls fs,ho⟩

theorem valueState_stored (doc : Doc) (id : String) (entry : Entry) (names : List String)
    (s : St) (state : ValueState entry.heap (ValueScope doc id entry) names s) :
    ScopeStored s.heap (ValueScope doc id entry) := by
  intro n hn
  obtain ⟨obj,ho⟩ := valueScope_stored doc id entry n hn
  exact ⟨obj,(state.frame n hn).trans ho⟩

theorem writableRhs_safe (doc : Doc) (scope : Nat → Prop) (names : List String)
    (s after : St) (locals : WritableLocals scope names s.locals) (stored : ScopeStored s.heap scope)
    (e : Ir.Expr) (shape : WritableRhs names e) (v : Val)
    (he : evalAssign doc s e = some (after,v)) : RootSafe scope v := by
  have freshSafe (fresh : Nat) (safe : Avoids after.heap scope (.ref (some fresh))) :
      RootSafe scope (.ref (some fresh)) := by
    intro n hn
    cases hn
    exact safe.root
  cases shape with
  | pure e shape allowed =>
    rw [scalar_assign_map doc s e shape] at he
    obtain ⟨value,hv,he⟩ := Option.map_eq_some_iff.mp he
    cases he
    exact evalE_rootSafe doc s scope names locals e allowed v hv
  | new cls =>
    obtain ⟨⟨heap,fresh⟩,ha,he⟩ := Option.bind_eq_some_iff.mp he
    cases he
    exact freshSafe fresh (allocObject_avoids doc cls s.heap heap scope fresh stored ha).2.2
  | newarray ty e =>
    obtain ⟨value,_,he⟩ := Option.bind_eq_some_iff.mp he
    cases value with
    | int n =>
      obtain ⟨⟨leaf,dims⟩,_,he⟩ := Option.bind_eq_some_iff.mp he
      dsimp only at he
      split at he
      · cases he
      · obtain ⟨⟨heap,fresh⟩,ha,he⟩ := Option.bind_eq_some_iff.mp he
        cases he
        exact freshSafe fresh (allocArray_avoids ty [n] s.heap heap scope fresh stored ha).2
    | long _ | bool _ | byte _ | short _ | char _ | ref _ => cases he
  | multianewarray ty es =>
    dsimp only [evalAssign] at he
    split at he
    · cases he
    · obtain ⟨values,_,he⟩ := Option.bind_eq_some_iff.mp he
      obtain ⟨ns,_,he⟩ := Option.bind_eq_some_iff.mp he
      obtain ⟨⟨heap,fresh⟩,ha,he⟩ := Option.bind_eq_some_iff.mp he
      cases he
      exact freshSafe fresh (allocArray_avoids ty ns s.heap heap scope fresh stored ha).2

theorem value_assign (doc : Doc) (id : String) (entry : Entry) (names : List String)
    (s after : St) (state : ValueState entry.heap (ValueScope doc id entry) names s)
    (name : String) (e : Ir.Expr) (allowed : name ∈ names → WritableRhs names e)
    (v : Val) (he : evalAssign doc s e = some (after,v)) :
    ValueState entry.heap (ValueScope doc id entry) names (after.bind name v) := by
  obtain ⟨hl,_,extension,_,_⟩ := evalAssign_avoids doc s after (fun _ => False)
    (by intro key val hv n hn hs; exact hs) (by intro n hn; exact False.elim hn) e v
    (by intro cls field ty eq value hv n hn hs; exact hs) he
  refine ⟨?_,?_⟩
  · intro n hn
    obtain ⟨obj,ho⟩ := valueState_stored doc id entry names s state n hn
    exact (extension n obj ho).trans (ho.symm.trans (state.frame n hn))
  · apply writableLocals_setLocal (ValueScope doc id entry) names after.locals (hl ▸ state.locals) name v
    intro mem
    exact writableRhs_safe doc (ValueScope doc id entry) names s after state.locals
      (valueState_stored doc id entry names s state) e (allowed mem) v he

theorem value_assign_stmt (doc : Doc) (id : String) (entry : Entry) (covered : Method → Prop)
    (names : Method → List String) (m : Method) (name : String) (e : Ir.Expr) (narrow : Bool)
    (hn : callNode (.assign name e narrow) = none)
    (allowed : name ∈ names m → WritableRhs (names m) e) :
    InvariantStmt doc covered (fun m => ValueState entry.heap (ValueScope doc id entry) (names m))
      (fun _ _ _ _ => True) m (.assign name e narrow) :=
  .assign name e narrow hn (fun s state after v he => value_assign doc id entry (names m)
    s after state name e allowed v he)

theorem value_store_stmt (doc : Doc) (id : String) (entry : Entry) (covered : Method → Prop)
    (names : Method → List String) (m : Method) (p : Place) (e : Ir.Expr)
    (allowed : ∀ base owner name, p = .field base owner name →
      mutableOwner doc owner = true ∨ ∃ key, base = .local key ∧ key ∈ names m) :
    InvariantStmt doc covered (fun m => ValueState entry.heap (ValueScope doc id entry) (names m))
      (fun _ _ _ _ => True) m (.store p e) :=
  .store p e (fun s state v after _ he => value_store doc id entry (names m) s after state p v allowed he)

theorem value_ret_stmt (doc : Doc) (covered : Method → Prop)
    (inv : Method → St → Prop) (m : Method) (e : Option Ir.Expr) :
    InvariantStmt doc covered inv (fun _ _ _ _ => True) m (.ret e) :=
  .ret e (fun _ _ _ _ => True.intro)

theorem bindParams_absent (doc : Doc) (h : Heap) (ps : List Param) (args : List Val)
    (locals : Locals) (name : String) (absent : ∀ p ∈ ps, p.name ≠ name)
    (hb : bindParams doc h false ps args = some locals) : lookup locals name = none := by
  induction ps generalizing args locals with
  | nil => cases args <;> cases hb; rfl
  | cons p rest ih =>
    simp only [bindParams] at hb
    split at hb
    · exact ih args locals (fun q hq => absent q (List.mem_cons_of_mem p hq)) hb
    · cases args with
      | nil => cases hb
      | cons v vs =>
        simp only [Bool.false_eq_true,ite_false,Bind.bind,Option.bind] at hb
        split at hb
        · cases hb
        · obtain ⟨tail,ht,hb⟩ := Option.bind_eq_some_iff.mp hb
          cases hb
          rw [lookup_cons_ne p.name name v tail (absent p List.mem_cons_self)]
          exact ih vs tail (fun q hq => absent q (List.mem_cons_of_mem p hq)) ht

theorem bindParams_head (doc : Doc) (h : Heap) (p : Param) (rest : List Param)
    (args : List Val) (locals : Locals) (ordinary : p.kind ≠ .marker)
    (hb : bindParams doc h false (p::rest) args = some locals) (n : Nat)
    (hv : lookup locals p.name = some (.ref (some n))) : args[0]? = some (.ref (some n)) := by
  have nonmarker : (p.kind == .marker) = false := by
    cases hk : p.kind with
    | ordinary => rfl
    | marker => exact False.elim (ordinary hk)
  simp only [bindParams,nonmarker,Bool.false_eq_true,ite_false] at hb
  cases args with
  | nil => cases hb
  | cons v vs =>
    simp only [Bind.bind,Option.bind] at hb
    split at hb
    · cases hb
    · obtain ⟨tail,_,hb⟩ := Option.bind_eq_some_iff.mp hb
      cases hb
      rw [lookup_cons_eq p.name p.name v tail rfl] at hv
      cases hv
      rfl

def entryRootNames (m : Method) (names : List String) : Bool :=
  names.all fun name => m.params.all (fun p => p.name != name) ||
    (isCtor m && m.params.head?.any (fun p => p.name == name && !(p.kind == .marker)))

theorem value_initial (doc : Doc) (id : String) (entry : Entry) (m : Method)
    (hm : method doc id = some m) (names : List String) (check : entryRootNames m names = true)
    (locals : Locals) (hb : bindParams doc entry.heap false m.params entry.args = some locals) :
    ValueState entry.heap (ValueScope doc id entry) names ⟨locals,entry.heap,entry.statics⟩ := by
  refine ⟨heapFrame_refl _ _,?_⟩
  intro name mem v hv n hn scope
  subst v
  rcases Bool.or_eq_true_iff.mp (List.all_eq_true.mp check name mem) with absent | receiver
  · have absent' : ∀ p ∈ m.params, p.name ≠ name := by
      intro p hp
      simpa only [bne_iff_ne] using List.all_eq_true.mp absent p hp
    rw [bindParams_absent doc entry.heap m.params entry.args locals name absent' hb] at hv
    cases hv
  · obtain ⟨ctor,receiver⟩ := Bool.and_eq_true_iff.mp receiver
    cases params : m.params with
    | nil => simp only [params,List.head?_nil,Option.any_none,Bool.false_eq_true] at receiver
    | cons p rest =>
      simp only [params,List.head?_cons,Option.any_some] at receiver
      obtain ⟨hname,ordinary⟩ := Bool.and_eq_true_iff.mp receiver
      have hname : p.name = name := beq_iff_eq.mp hname
      have ordinary : p.kind ≠ .marker := by
        cases hk : p.kind with
        | ordinary => intro he; cases he
        | marker => rw [hk] at ordinary; cases ordinary
      rw [params] at hb
      rw [← hname] at hv
      have raw := bindParams_head doc entry.heap p rest entry.args locals ordinary hb n hv
      obtain ⟨_,_,_,_,except⟩ := scope
      exact except m hm ctor raw

/-- A callee's writable locals may be allocation names, while ordinary
reference arguments remain freely readable, including shared value objects. -/
def localRootNames (m : Method) (names : List String) : Bool :=
  names.all fun name => m.params.all fun p => p.name != name

/-- A writable callee parameter must receive a caller identity already
proved outside the protected value scope. Markers consume no argument. -/
inductive WritableCallArgs (callerNames calleeNames : List String) : List Param → List Ir.Expr → Prop
  | nil : WritableCallArgs callerNames calleeNames [] []
  | marker (p : Param) (ps : List Param) (es : List Ir.Expr) (marker : p.kind = .marker)
      (rest : WritableCallArgs callerNames calleeNames ps es) :
      WritableCallArgs callerNames calleeNames (p::ps) es
  | cons (p : Param) (ps : List Param) (e : Ir.Expr) (es : List Ir.Expr) (ordinary : p.kind ≠ .marker)
      (allowed : p.name ∈ calleeNames → WritableRhs callerNames e)
      (rest : WritableCallArgs callerNames calleeNames ps es) :
      WritableCallArgs callerNames calleeNames (p::ps) (e::es)

theorem RootSafe.narrow {scope : Nat → Prop} {v w : Val} (safe : RootSafe scope v)
    (ty : Ty) (hn : narrow ty v = some w) : RootSafe scope w := by
  intro n hn'
  subst w
  have original : v = .ref (some n) := by
    cases ty <;> cases v <;> simp_all [Sem.narrow]
  exact safe n original

theorem writableRhs_eval (doc : Doc) (s : St) (scope : Nat → Prop) (names : List String)
    (locals : WritableLocals scope names s.locals) (e : Ir.Expr)
    (allowed : WritableRhs names e) (v : Val) (he : evalE doc s e = some v) : RootSafe scope v := by
  cases allowed with
  | pure _ _ source => exact evalE_rootSafe doc s scope names locals e source v he
  | new cls => cases he
  | newarray ty e => cases he
  | multianewarray ty es => cases he

theorem bindParams_writable_call (doc : Doc) (s : St) (scope : Nat → Prop)
    (callerNames calleeNames : List String) (locals : WritableLocals scope callerNames s.locals)
    (ps : List Param) (es : List Ir.Expr) (policy : WritableCallArgs callerNames calleeNames ps es)
    (vs : List Val) (bound : Locals) (evaluated : evalArgs doc s es = some vs)
    (binding : bindParams doc s.heap true ps vs = some bound) :
    WritableLocals scope calleeNames bound := by
  induction policy generalizing vs bound with
  | nil =>
    cases evaluated
    cases binding
    intro name _ v hv
    cases hv
  | marker p ps es marker rest ih =>
    simp only [bindParams,marker,ite_true] at binding
    exact ih vs bound evaluated binding
  | cons p ps e es ordinary allowed rest ih =>
    obtain ⟨v,hv,evaluated⟩ := Option.bind_eq_some_iff.mp evaluated
    obtain ⟨tail,ht,evaluated⟩ := Option.bind_eq_some_iff.mp evaluated
    cases evaluated
    have nonmarker : (p.kind == .marker) = false := by
      cases kind : p.kind with
      | ordinary => rfl
      | marker => exact False.elim (ordinary kind)
    simp only [bindParams,nonmarker,Bool.false_eq_true,ite_false,ite_true] at binding
    obtain ⟨value,hvalue,binding⟩ := Option.bind_eq_some_iff.mp binding
    split at binding
    · cases binding
    · obtain ⟨tailLocals,hbinding,binding⟩ := Option.bind_eq_some_iff.mp binding
      cases binding
      exact writableLocals_bind scope calleeNames tailLocals (ih tail tailLocals ht hbinding)
        p.name value (fun mem => (writableRhs_eval doc s scope callerNames locals e (allowed mem) v hv).narrow p.ty hvalue)

theorem callEntry_binding (doc : Doc) (s start : St) (callee : Method) (args : List Val)
    (he : callEntry doc s callee args = some start) :
    bindParams doc s.heap true callee.params args = some start.locals := by
  unfold callEntry at he
  obtain ⟨instanceCall,_,he⟩ := Option.bind_eq_some_iff.mp he
  have finish : (do
      let locals ← bindParams doc s.heap true callee.params args
      pure (St.mk locals s.heap s.statics)) = some start →
      bindParams doc s.heap true callee.params args = some start.locals := by
    intro h
    obtain ⟨locals,binding,h⟩ := Option.bind_eq_some_iff.mp h
    cases h
    exact binding
  cases instanceCall with
  | false => exact finish he
  | true =>
    dsimp only at he
    simp only [ite_true] at he
    split at he
    · exact finish he
    · cases he

theorem value_call_writable_entry (doc : Doc) (original : Heap) (scope : Nat → Prop)
    (callerNames calleeNames : List String) (callee : Method)
    (es : List Ir.Expr) (policy : WritableCallArgs callerNames calleeNames callee.params es)
    (s start : St) (state : ValueState original scope callerNames s)
    (args : List Val) (evaluated : evalArgs doc s es = some args)
    (he : callEntry doc s callee args = some start) : ValueState original scope calleeNames start := by
  have heap := (callEntry_heap doc s start callee args he).1
  refine ⟨heap ▸ state.frame,?_⟩
  exact bindParams_writable_call doc s scope callerNames calleeNames state.locals
    callee.params es policy args start.locals evaluated (callEntry_binding doc s start callee args he)

theorem writableCallArg_tracked (callerNames calleeNames : List String) (name : String)
    (e : Ir.Expr) (allowed : WritableRhs callerNames e) :
    name ∈ calleeNames → WritableRhs callerNames e := fun _ => allowed

theorem writableCallArg_untracked (callerNames calleeNames : List String) (name : String)
    (e : Ir.Expr) (absent : name ∉ calleeNames) :
    name ∈ calleeNames → WritableRhs callerNames e := fun mem => False.elim (absent mem)

theorem call_ordinary_kind (kind : ParamKind) (ordinary : kind = .ordinary) : kind ≠ .marker := by
  rw [ordinary]
  intro eq
  cases eq

theorem value_call_entry (doc : Doc) (original : Heap) (scope : Nat → Prop)
    (callerNames calleeNames : List String) (callee : Method)
    (check : localRootNames callee calleeNames = true)
    (s start : St) (state : ValueState original scope callerNames s)
    (args : List Val) (he : callEntry doc s callee args = some start) :
    ValueState original scope calleeNames start := by
  refine ⟨?_,?_⟩
  · rw [(callEntry_heap doc s start callee args he).1]
    exact state.frame
  · intro name mem v hv
    have absent : ∀ p ∈ callee.params, p.name ≠ name := by
      intro p hp
      simpa only [bne_iff_ne] using List.all_eq_true.mp (List.all_eq_true.mp check name mem) p hp
    have no := bindParams_absent doc start.heap callee.params (start.locals.map Prod.snd) start.locals
      name absent (callEntry_rebind doc s start callee args he)
    rw [no] at hv
    cases hv

theorem value_call_exit (original : Heap) (scope : Nat → Prop)
    (callerNames calleeNames : List String) (caller : St)
    (before : ValueState original scope callerNames caller)
    (locals : Locals) (heap : Heap) (statics : Statics)
    (after : ValueState original scope calleeNames ⟨locals,heap,statics⟩)
    (destination : Option String) (allowed : ∀ name, destination = some name → name ∉ callerNames)
    (value : Option Val) (m : Method) :
    ExecInv (fun _ => ValueState original scope callerNames) (fun _ _ _ _ => True) m
      (.ok (finishCall caller {caller with heap,statics} destination value)) := by
  intro next completion hr
  have hf : finishCall caller {caller with heap,statics} destination value = .fine (next,completion) :=
    JResult.ok.inj hr
  cases destination with
  | none => cases hf; exact ⟨⟨after.frame,before.locals⟩,True.intro⟩
  | some name =>
    cases value with
    | none => cases hf
    | some value =>
      cases hf
      refine ⟨⟨after.frame,?_⟩,True.intro⟩
      exact writableLocals_setLocal scope callerNames caller.locals before.locals name (widen value)
        (fun mem => False.elim (allowed name rfl mem))

theorem value_call_stmt (doc : Doc) (id : String) (entry : Entry) (covered : Method → Prop)
    (names : Method → List String) (m : Method) (stmt : Stmt)
    (destination : Option String) (target : String) (args : List Ir.Expr) (callee : Method)
    (hn : callNode stmt = some (destination,target,args))
    (hm : findMethod doc target = some (.lifted callee)) (hc : covered callee)
    (check : localRootNames callee (names callee) = true)
    (allowed : ∀ name, destination = some name → name ∉ names m) :
    InvariantStmt doc covered (fun m => ValueState entry.heap (ValueScope doc id entry) (names m))
      (fun _ _ _ _ => True) m stmt :=
  .call stmt destination target args callee hn hm hc
    (fun s state vs start _ he => value_call_entry doc entry.heap (ValueScope doc id entry)
      (names m) (names callee) callee check s start state vs he)
    (fun s state locals heap statics value after _ => value_call_exit entry.heap (ValueScope doc id entry)
      (names m) (names callee) s state locals heap statics after destination allowed value m)

theorem value_call_writable_stmt (doc : Doc) (id : String) (entry : Entry) (covered : Method → Prop)
    (names : Method → List String) (m : Method) (stmt : Stmt)
    (destination : Option String) (target : String) (args : List Ir.Expr) (callee : Method)
    (hn : callNode stmt = some (destination,target,args))
    (hm : findMethod doc target = some (.lifted callee)) (hc : covered callee)
    (policy : WritableCallArgs (names m) (names callee) callee.params args)
    (allowed : ∀ name, destination = some name → name ∉ names m) :
    InvariantStmt doc covered (fun m => ValueState entry.heap (ValueScope doc id entry) (names m))
      (fun _ _ _ _ => True) m stmt :=
  .call stmt destination target args callee hn hm hc
    (fun s state vs start ha he => value_call_writable_entry doc entry.heap (ValueScope doc id entry)
      (names m) (names callee) callee args policy s start state vs ha he)
    (fun s state locals heap statics value after _ => value_call_exit entry.heap (ValueScope doc id entry)
      (names m) (names callee) s state locals heap statics after destination allowed value m)

theorem value_no_destination (names : List String) :
    ∀ name, (none : Option String) = some name → name ∉ names := by
  intro name eq; cases eq

theorem value_untracked_destination (names : List String) (name : String) (absent : name ∉ names) :
    ∀ key, some name = some key → key ∉ names := by
  intro key eq; cases eq; exact absent

theorem value_run_frame (doc : Doc) (id : String) (entry : Entry) (covered : Method → Prop)
    (names : Method → List String)
    (cert : ∀ m, covered m → InvariantMethod doc covered
      (fun m => ValueState entry.heap (ValueScope doc id entry) (names m)) (fun _ _ _ _ => True) m)
    (m : Method) (hm : findMethod doc id = some (.lifted m)) (hc : covered m)
    (check : entryRootNames m (names m) = true)
    (heap : Heap) (statics : Statics) (value : Option Val)
    (run : Sem.run doc id entry.args entry.heap entry.statics = .ok (.fine (heap,statics,value))) :
    HeapFrame entry.heap heap (ValueScope doc id entry) := by
  simp only [Sem.run,hm] at run
  cases hb : bindParams doc entry.heap false m.params entry.args with
  | none => simp only [hb] at run; cases run
  | some locals =>
    simp only [hb] at run
    obtain ⟨⟨ls,state⟩,_⟩ := executor_method_invariant doc covered
      (fun m => ValueState entry.heap (ValueScope doc id entry) (names m)) (fun _ _ _ _ => True)
      cert m ⟨locals,entry.heap,entry.statics⟩ hc
      (value_initial doc id entry m (by simp only [method,hm]) (names m) check locals hb)
      heap statics value run
    exact state.frame

/-- Stage 3 has no static places or calls to uncovered static readers. The
empty read set is checked on the whole reachable document, independently of
the manifest. The value-object clause still applies before model decoding. -/
theorem keepsReads_of_values (doc : Doc) (id : String) (entry : Entry)
    (readsNil : reads doc id = [])
    (frame : ∀ heap statics value,
      Sem.run doc id entry.args entry.heap entry.statics = .ok (.fine (heap,statics,value)) →
      HeapFrame entry.heap heap (ValueScope doc id entry)) :
    keepsReads doc id entry (Sem.run doc id entry.args entry.heap entry.statics) := by
  cases hr : Sem.run doc id entry.args entry.heap entry.statics with
  | div => trivial
  | throw exn => trivial
  | ok out =>
    cases out with
    | stuck => trivial
    | fine pair =>
      obtain ⟨heap,statics,value⟩ := pair
      refine ⟨?_,?_⟩
      · intro n ⟨key,hkey,_⟩
        rw [readsNil] at hkey
        cases hkey
      · intro n cls fs ho hv except
        exact frame heap statics value hr n ⟨cls,fs,ho,hv,except⟩

/-- A document none of whose classes is a value class makes no name one. -/
theorem valueClass_false_of_all (doc : Doc) (name : String)
    (none : doc.classes.all (fun c => !valueClass doc c.name) = true) : valueClass doc name = false := by
  cases hv : valueClass doc name with
  | false => rfl
  | true =>
    have hany := (Bool.and_eq_true_iff.mp (by simpa only [valueClass] using hv)).2
    cases hf : findClass doc name with
    | none => simp only [hf, Option.any_none, Bool.false_eq_true] at hany
    | some c =>
      have hfind : doc.classes.find? (fun c => c.name == name) = some c := by
        simpa only [findClass] using hf
      have hmem := List.mem_of_find?_eq_some hfind
      have hname := List.find?_some hfind
      have hall := List.all_eq_true.mp none c hmem
      rw [beq_iff_eq.mp hname, hv] at hall
      cases hall

/-- Without value classes the value-object clause is empty: the empty read
set alone keeps the reads, whatever the method writes. -/
theorem keepsReads_of_no_values (doc : Doc) (id : String) (entry : Entry)
    (readsNil : reads doc id = [])
    (none : doc.classes.all (fun c => !valueClass doc c.name) = true) :
    keepsReads doc id entry (Sem.run doc id entry.args entry.heap entry.statics) := by
  apply keepsReads_of_values doc id entry readsNil
  intro _ _ _ _ n scope
  obtain ⟨cls,_,_,hv,_⟩ := scope
  rw [valueClass_false_of_all doc cls none] at hv
  cases hv

theorem writableRhs_copy (names : List String) (name : String) (member : name ∈ names) :
    WritableRhs names (.load (.local name)) :=
  .pure _ rfl (fun key eq => by cases eq; exact member)

theorem writableRhs_scalar (names : List String) (e : Ir.Expr)
    (shape : scalarAssignment e = true)
    (notLocal : match e with | .load (.local _) => False | _ => True) : WritableRhs names e :=
  .pure e shape (fun name eq => by subst e; exact False.elim notLocal)

theorem value_untracked_rhs (names : List String) (name : String) (e : Ir.Expr)
    (absent : name ∉ names) : name ∈ names → WritableRhs names e := fun mem => False.elim (absent mem)

theorem value_tracked_rhs (names : List String) (name : String) (e : Ir.Expr)
    (shape : WritableRhs names e) : name ∈ names → WritableRhs names e := fun _ => shape

theorem value_array_allowed (doc : Doc) (names : List String) (p : Place) (index : Ir.Expr) :
    ∀ base owner name, Place.elem p index = .field base owner name →
      mutableOwner doc owner = true ∨ ∃ key, base = .local key ∧ key ∈ names := by
  intro base owner name eq; cases eq

theorem value_mutable_allowed (doc : Doc) (names : List String) (p : Place) (owner name : String)
    (check : mutableOwner doc owner = true) :
    ∀ base c field, Place.field p owner name = .field base c field →
      mutableOwner doc c = true ∨ ∃ key, base = .local key ∧ key ∈ names := by
  intro base c field eq; cases eq; exact Or.inl check

theorem value_root_allowed (doc : Doc) (names : List String) (key owner name : String)
    (member : key ∈ names) :
    ∀ base c field, Place.field (.local key) owner name = .field base c field →
      mutableOwner doc c = true ∨ ∃ key, base = .local key ∧ key ∈ names := by
  intro base c field eq; cases eq; exact Or.inr ⟨key,rfl,member⟩

end Sem.Tv
