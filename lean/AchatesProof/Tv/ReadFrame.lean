import AchatesProof.Tv.ValueFrame
import AchatesProof.Tv.Static
import AchatesProof.Tv.ReadScalarArray

/-! Independent read-slot preservation, including inputs with no model
abstraction. Only locals needed for effects or a demanded return are safe.
Static readers may keep other locals without granting write access to them. -/
namespace Sem.Tv
open Ir

def ReadScope (entry : Entry) (n : Nat) : Prop :=
  (∃ obj, entry.heap.get n = some obj) ∧ ∀ v ∈ entry.args, ¬ reach entry.heap v n

theorem readScope_closed (entry : Entry) : ScopeClosed entry.heap (ReadScope entry) := by
  intro a b path scope
  refine ⟨reach_source_stored entry.heap a b path scope.1,?_⟩
  intro v member reached
  apply scope.2 v member
  cases v <;> try cases reached
  case ref r =>
    cases r with
    | none => cases reached
    | some root => exact reach_trans entry.heap root a b reached path

def ReadLocals (h : Heap) (scope : Nat → Prop) (names : List String) (ls : Locals) : Prop :=
  ∀ name ∈ names, ∀ v, lookup ls name = some v → Avoids h scope v

def ReadArrays (h : Heap) (scope : Nat → Prop) (names : List String) (ls : Locals) : Prop :=
  ∀ name ∈ names, ∀ v, lookup ls name = some v → ReadArray h scope v

structure ReadState (original : Heap) (scope : Nat → Prop) (names arrays : List String) (s : St) : Prop where
  frame : HeapFrame original s.heap scope
  locals : ReadLocals s.heap scope names s.locals
  transport : ∀ v, Avoids original scope v → Avoids s.heap scope v
  arrays : ReadArrays s.heap scope arrays s.locals

def ReadReturn (scope : Nat → Prop) (needed : Method → Bool)
    (m : Method) (h : Heap) (_ : Statics) (value : Option Val) : Prop :=
  needed m = true → ∀ v, value = some v → Avoids h scope v

theorem readLocals_bind (h : Heap) (scope : Nat → Prop) (names : List String)
    (ls : Locals) (locals : ReadLocals h scope names ls) (name : String) (v : Val)
    (safe : name ∈ names → Avoids h scope v) :
    ReadLocals h scope names ((name,v)::ls) := by
  intro key member out value
  by_cases eq : name = key
  · rw [lookup_cons_eq name key v ls eq] at value
    cases value
    exact safe (eq.symm ▸ member)
  · exact locals key member out ((lookup_cons_ne name key v ls eq).symm.trans value)

theorem readLocals_setLocal (h : Heap) (scope : Nat → Prop) (names : List String)
    (ls : Locals) (locals : ReadLocals h scope names ls) (name : String) (v : Val)
    (safe : name ∈ names → Avoids h scope v) :
    ReadLocals h scope names (setLocal name v ls) := by
  intro key member out value
  rw [lookup_setLocal] at value
  exact readLocals_bind h scope names ls locals name v safe key member out value

/-- A pure expression forwards a reference only at a direct local load. -/
def ReadExpr (names : List String) (e : Ir.Expr) : Prop :=
  ∀ name, e = .load (.local name) → name ∈ names

theorem readExpr_eval (doc : Doc) (s : St) (scope : Nat → Prop) (names : List String)
    (locals : ReadLocals s.heap scope names s.locals) (e : Ir.Expr) (allowed : ReadExpr names e)
    (v : Val) (he : evalE doc s e = some v) : Avoids s.heap scope v := by
  cases v <;> try { intro n reached; cases reached }
  case ref r =>
    cases r with
    | none => intro n reached; cases reached
    | some n =>
      obtain ⟨name,eq,value⟩ := evalE_reference_source doc s e n he
      exact locals name (allowed name eq) _ value

def ReadPlace (names : List String) : Place → Prop
  | .local name => name ∈ names
  | .elem (.local name) _ | .field (.local name) _ _ => name ∈ names
  | .static _ _ ty => match ty with
      | .I | .J | .Z | .B | .S | .C => True
      | _ => False
  | _ => False

def ReadRhs (names : List String) : Ir.Expr → Prop
  | .load p => ReadPlace names p
  | e => ReadExpr names e

/-- Read dependencies can use a checked scalar-array source. Write targets
continue to use the strictly safe `ReadPlace` predicate. -/
inductive ReadSource (names arrays : List String) : Ir.Expr → Prop
  | safe (e : Ir.Expr) (allowed : ReadRhs names e) : ReadSource names arrays e
  | element (name : String) (index : Ir.Expr) (member : name ∈ arrays) :
      ReadSource names arrays (.load (.elem (.local name) index))

inductive ReadArraySource (names arrays : List String) : Ir.Expr → Prop
  | safe (e : Ir.Expr) (allowed : ReadSource names arrays e) : ReadArraySource names arrays e
  | copy (name : String) (member : name ∈ arrays) :
      ReadArraySource names arrays (.load (.local name))
  | static (cls name : String) (elem : Ty) (scalar : elem.isRef = false) :
      ReadArraySource names arrays (.load (.static cls name (.arr elem)))

theorem readArrays_bind (h : Heap) (scope : Nat → Prop) (names : List String)
    (ls : Locals) (locals : ReadArrays h scope names ls) (name : String) (v : Val)
    (readable : name ∈ names → ReadArray h scope v) :
    ReadArrays h scope names ((name,v)::ls) := by
  intro key member out value
  by_cases eq : name = key
  · rw [lookup_cons_eq name key v ls eq] at value
    cases value
    exact readable (eq.symm ▸ member)
  · exact locals key member out ((lookup_cons_ne name key v ls eq).symm.trans value)

theorem readArrays_setLocal (h : Heap) (scope : Nat → Prop) (names : List String)
    (ls : Locals) (locals : ReadArrays h scope names ls) (name : String) (v : Val)
    (safe : name ∈ names → ReadArray h scope v) :
    ReadArrays h scope names (setLocal name v ls) := by
  intro key member out value
  rw [lookup_setLocal] at value
  exact readArrays_bind h scope names ls locals name v safe key member out value

def readPure : Ir.Expr → Bool
  | .load (.local _) => false
  | _ => true

theorem readExpr_other (names : List String) (e : Ir.Expr) (check : readPure e = true) :
    ReadExpr names e := by
  intro name eq
  subst e
  cases check

theorem read_tracked_rhs (names : List String) (name : String) (e : Ir.Expr)
    (allowed : ReadRhs names e) : name ∈ names → ReadRhs names e := fun _ => allowed

theorem read_untracked_rhs (names : List String) (name : String) (e : Ir.Expr)
    (absent : name ∉ names) : name ∈ names → ReadRhs names e := fun member => False.elim (absent member)

theorem readSource_tracked (names arrays : List String) (name : String) (e : Ir.Expr)
    (allowed : ReadSource names arrays e) : name ∈ names → ReadSource names arrays e := fun _ => allowed

theorem readSource_untracked (names arrays : List String) (name : String) (e : Ir.Expr)
    (absent : name ∉ names) : name ∈ names → ReadSource names arrays e := fun h => False.elim (absent h)

theorem readArraySource_tracked (names arrays : List String) (name : String) (e : Ir.Expr)
    (allowed : ReadArraySource names arrays e) : name ∈ arrays → ReadArraySource names arrays e := fun _ => allowed

theorem readArraySource_untracked (names arrays : List String) (name : String) (e : Ir.Expr)
    (absent : name ∉ arrays) : name ∈ arrays → ReadArraySource names arrays e := fun h => False.elim (absent h)

theorem read_result_arrays_needed (names arrays : List String) (destination : Option String) :
    ∀ name, destination = some name → (name ∈ names ∨ name ∈ arrays) → true = true := by intros; rfl

theorem read_result_arrays_untracked (names arrays : List String) (name : String) (needed : Bool)
    (safe : name ∉ names) (readonly : name ∉ arrays) :
    ∀ key, some name = some key → (key ∈ names ∨ key ∈ arrays) → needed = true := by
  intro key eq member
  cases eq
  exact False.elim (member.elim safe readonly)

theorem read_result_arrays_none (names arrays : List String) (needed : Bool) :
    ∀ key, (none : Option String) = some key → (key ∈ names ∨ key ∈ arrays) → needed = true := by
  intro key eq
  cases eq

theorem read_ret_none (names : List String) (needed : Bool) :
    needed = true → ∀ e, (none : Option Ir.Expr) = some e → ReadExpr names e := by
  intro _ e eq
  cases eq

theorem read_ret_some (names : List String) (needed : Bool) (e : Ir.Expr) (allowed : ReadExpr names e) :
    needed = true → ∀ expr, some e = some expr → ReadExpr names expr := by
  intro _ expr eq
  cases eq
  exact allowed

theorem read_ret_unneeded (names : List String) (e : Option Ir.Expr) :
    false = true → ∀ expr, e = some expr → ReadExpr names expr := by
  intro eq
  cases eq

theorem read_result_needed (names : List String) (destination : Option String) :
    ∀ name, destination = some name → name ∈ names → true = true := by intros; rfl

theorem read_result_untracked (names : List String) (name : String) (needed : Bool)
    (absent : name ∉ names) :
    ∀ key, some name = some key → key ∈ names → needed = true := by
  intro key eq member
  cases eq
  exact False.elim (absent member)

theorem read_result_none (names : List String) (needed : Bool) :
    ∀ key, (none : Option String) = some key → key ∈ names → needed = true := by
  intro key eq
  cases eq

theorem avoids_of_not_ref (h : Heap) (scope : Nat → Prop) (v : Val)
    (nonref : ∀ n, v ≠ .ref (some n)) : Avoids h scope v := by
  cases v <;> try { intro n reached; cases reached }
  case ref r =>
    cases r with
    | none => intro n reached; cases reached
    | some n => exact False.elim (nonref n rfl)

theorem readPlace_selected (doc : Doc) (s : St) (scope : Nat → Prop)
    (names : List String) (locals : ReadLocals s.heap scope names s.locals)
    (p : Place) (allowed : ReadPlace names p) (v : Val)
    (hr : readPlace doc s p = some v) : Avoids s.heap scope v := by
  cases p with
  | «local» name => exact locals name allowed v hr
  | elem base index =>
    obtain ⟨⟨n,ty,a⟩,ha,hr⟩ := Option.bind_eq_some_iff.mp hr
    obtain ⟨iv,hiv,hr⟩ := Option.bind_eq_some_iff.mp hr
    cases iv with
    | int i =>
      obtain ⟨out,hload,hr⟩ := Option.bind_eq_some_iff.mp hr
      have eq : out = v := by
        cases ty with
        | arr elem =>
          dsimp only at hr
          split at hr
          · exact Option.some.inj hr
          · cases hr
        | _ => exact Option.some.inj hr
      subst out
      cases v with
      | ref r =>
        obtain ⟨xs,rfl,hvalue⟩ := arrLoad_reference a i r hload
        obtain ⟨name,eq,hv,ho⟩ := arrayAt_inv s base n ty (.refs xs) ha
        exact avoids_elem s.heap scope n ty xs i.toNat r ho hvalue (locals name (by simpa only [eq,ReadPlace] using allowed) _ hv)
      | _ => intro x hx; cases hx
    | long _ | bool _ | byte _ | short _ | char _ | ref _ => cases hr
  | field base cls name =>
    obtain ⟨⟨n,actual,fields,f,old⟩,ho,hr⟩ := Option.bind_eq_some_iff.mp hr
    obtain ⟨key,eq,hv,hobj,hkey⟩ := objectField_inv doc s base cls name n actual fields f old ho
    exact fieldRead_avoids s.heap scope old v
      (avoids_field s.heap scope n actual fields (cls,name) old hobj hkey (locals key (by simpa only [eq,ReadPlace] using allowed) _ hv)) hr
  | static cls name ty =>
    obtain ⟨raw,_,hr⟩ := Option.bind_eq_some_iff.mp hr
    split at hr
    · rename_i accepted
      have nonref : ∀ n, raw ≠ .ref (some n) := by
        intro n eq
        subst raw
        cases ty <;> simp_all only [ReadPlace,accepts,Bool.false_eq_true]
      rw [fieldRead_widen raw] at hr
      cases hr
      exact (avoids_of_not_ref s.heap scope raw nonref).widen
    · cases hr

theorem storePlace_selected_effect (doc : Doc) (s after : St) (scope : Nat → Prop)
    (names : List String) (locals : ReadLocals s.heap scope names s.locals)
    (p : Place) (allowed : ReadPlace names p) (v : Val)
    (hs : storePlace doc s p v = some after) :
    after.locals = s.locals ∧ after.statics = s.statics ∧ ∃ target obj,
      after.heap = s.heap.set target obj ∧ ¬ scope target ∧
      ∀ n slot b, Edge after.heap n slot b → Edge s.heap n slot b ∨ v = .ref (some b) := by
  cases p <;> try cases hs
  case elem base index =>
    obtain ⟨⟨n,ty,a⟩,ha,hs⟩ := Option.bind_eq_some_iff.mp hs
    obtain ⟨iv,hiv,hs⟩ := Option.bind_eq_some_iff.mp hs
    cases iv with
    | int i =>
      obtain ⟨name,eq,hv,ho⟩ := arrayAt_inv s base n ty a ha
      have finish : (do
          let out ← a.store i v
          pure {s with heap := s.heap.set n (.arr ty out)}) = some after →
          after.locals = s.locals ∧ after.statics = s.statics ∧ ∃ target obj,
            after.heap = s.heap.set target obj ∧ ¬ scope target ∧
            ∀ x slot b, Edge after.heap x slot b → Edge s.heap x slot b ∨ v = .ref (some b) := by
        intro h
        obtain ⟨out,hw,h⟩ := Option.bind_eq_some_iff.mp h
        cases h
        exact ⟨rfl,rfl,n,.arr ty out,rfl,(locals name (by simpa only [eq,ReadPlace] using allowed) _ hv).root,arrStore_edges s.heap n ty a out i v ho hw⟩
      cases ty with
      | arr elem =>
        dsimp only at hs
        split at hs
        · cases hs
        · exact finish hs
      | _ => exact finish hs
    | long _ | bool _ | byte _ | short _ | char _ | ref _ => cases hs
  case field base cls name =>
    obtain ⟨⟨n,actual,fields,f,old⟩,ho,hs⟩ := Option.bind_eq_some_iff.mp hs
    obtain ⟨value,hw,hs⟩ := Option.bind_eq_some_iff.mp hs
    split at hs
    · cases hs
    · cases hs
      obtain ⟨key,eq,hv,hobj,_⟩ := objectField_inv doc s base cls name n actual fields f old ho
      refine ⟨rfl,rfl,n,.obj actual (replaceField fields (cls,name) value),rfl,(locals key (by simpa only [eq,ReadPlace] using allowed) _ hv).root,?_⟩
      intro x slot b he
      rcases fieldStore_edges s.heap n actual fields (cls,name) value hobj x slot b he with prior | eq
      · exact Or.inl prior
      · subst value
        exact Or.inr (fieldWrite_reference f.ty old v (some b) hw)

theorem evalAssign_selected (doc : Doc) (s after : St) (scope : Nat → Prop)
    (names : List String) (locals : ReadLocals s.heap scope names s.locals)
    (stored : ScopeStored s.heap scope) (e : Ir.Expr) (v : Val)
    (he : evalAssign doc s e = some (after,v)) :
    after.locals = s.locals ∧ after.statics = s.statics ∧ HeapExtension s.heap after.heap ∧
      (∀ value, Avoids s.heap scope value → Avoids after.heap scope value) ∧
      (ReadRhs names e → Avoids after.heap scope v) := by
  cases e with
  | load p =>
    obtain ⟨value,hv,he⟩ := Option.bind_eq_some_iff.mp he
    cases he
    exact ⟨rfl,rfl,heapExtension_refl s.heap,fun _ hv => hv,
      fun allowed => readPlace_selected doc s scope names locals p allowed v hv⟩
  | new cls =>
    obtain ⟨⟨heap,fresh⟩,ha,he⟩ := Option.bind_eq_some_iff.mp he
    cases he
    obtain ⟨ext,transport,safe⟩ := allocObject_avoids doc cls s.heap heap scope fresh stored ha
    exact ⟨rfl,rfl,ext,transport,fun _ => safe⟩
  | newarray ty count =>
    obtain ⟨value,_,he⟩ := Option.bind_eq_some_iff.mp he
    cases value with
    | int n =>
      obtain ⟨⟨leaf,dims⟩,_,he⟩ := Option.bind_eq_some_iff.mp he
      dsimp only at he
      split at he
      · cases he
      · obtain ⟨⟨heap,fresh⟩,ha,he⟩ := Option.bind_eq_some_iff.mp he
        cases he
        exact ⟨rfl,rfl,allocArray_extension ty [n] s.heap heap fresh ha,
          (allocArray_avoids ty [n] s.heap heap scope fresh stored ha).1,
          fun _ => (allocArray_avoids ty [n] s.heap heap scope fresh stored ha).2⟩
    | _ => cases he
  | multianewarray ty es =>
    dsimp only [evalAssign] at he
    split at he
    · cases he
    · obtain ⟨values,_,he⟩ := Option.bind_eq_some_iff.mp he
      obtain ⟨ns,_,he⟩ := Option.bind_eq_some_iff.mp he
      obtain ⟨⟨heap,fresh⟩,ha,he⟩ := Option.bind_eq_some_iff.mp he
      cases he
      exact ⟨rfl,rfl,allocArray_extension ty ns s.heap heap fresh ha,
        (allocArray_avoids ty ns s.heap heap scope fresh stored ha).1,
        fun _ => (allocArray_avoids ty ns s.heap heap scope fresh stored ha).2⟩
  | call _ _ _ => cases he
  | _ =>
    obtain ⟨value,hv,he⟩ := Option.bind_eq_some_iff.mp he
    cases he
    exact ⟨rfl,rfl,heapExtension_refl s.heap,fun _ hv => hv,
      fun allowed => readExpr_eval doc s scope names locals _ allowed v hv⟩

theorem readSource_evalAssign (doc : Doc) (s after : St) (scope : Nat → Prop)
    (names arrays : List String) (locals : ReadLocals s.heap scope names s.locals)
    (readable : ReadArrays s.heap scope arrays s.locals) (stored : ScopeStored s.heap scope)
    (e : Ir.Expr) (allowed : ReadSource names arrays e) (v : Val)
    (he : evalAssign doc s e = some (after,v)) : Avoids after.heap scope v := by
  cases allowed with
  | safe e allowed => exact (evalAssign_selected doc s after scope names locals stored e v he).2.2.2.2 allowed
  | element name index member =>
    obtain ⟨out,read,he⟩ := Option.bind_eq_some_iff.mp he
    cases he
    obtain ⟨⟨n,ty,a⟩,array,_⟩ := Option.bind_eq_some_iff.mp read
    obtain ⟨key,eq,source,_⟩ := arrayAt_inv s (.local name) n ty a array
    cases eq
    exact ReadArray.element doc s scope name _ v index source (readable name member _ source) read

theorem readArraySource_evalAssign (doc : Doc) (s after : St) (scope : Nat → Prop)
    (names arrays : List String) (locals : ReadLocals s.heap scope names s.locals)
    (readable : ReadArrays s.heap scope arrays s.locals) (stored : ScopeStored s.heap scope)
    (e : Ir.Expr) (allowed : ReadArraySource names arrays e) (v : Val)
    (he : evalAssign doc s e = some (after,v)) : ReadArray after.heap scope v := by
  cases allowed with
  | safe e allowed => exact Or.inl (readSource_evalAssign doc s after scope names arrays locals readable stored e allowed v he)
  | copy name member =>
    obtain ⟨out,read,he⟩ := Option.bind_eq_some_iff.mp he
    cases he
    exact readable name member v read
  | static cls name elem scalar =>
    obtain ⟨out,read,he⟩ := Option.bind_eq_some_iff.mp he
    cases he
    obtain ⟨raw,_,read⟩ := Option.bind_eq_some_iff.mp read
    split at read
    · rename_i accepted
      rw [fieldRead_widen] at read
      cases read
      exact (ReadArray.of_accepts doc s.heap scope elem raw scalar accepted).widen
    · cases read

theorem ReadState.stored {original : Heap} {scope : Nat → Prop} {names arrays : List String} {s : St}
    (state : ReadState original scope names arrays s) (stored : ScopeStored original scope) :
    ScopeStored s.heap scope := by
  intro n hn
  obtain ⟨obj,ho⟩ := stored n hn
  exact ⟨obj,(state.frame n hn).trans ho⟩

theorem read_assignment (doc : Doc) (original : Heap) (scope : Nat → Prop)
    (stored : ScopeStored original scope) (names arrays : List String) (s after : St)
    (state : ReadState original scope names arrays s) (name : String) (e : Ir.Expr)
    (allowed : name ∈ names → ReadSource names arrays e)
    (readable : name ∈ arrays → ReadArraySource names arrays e) (v : Val)
    (he : evalAssign doc s e = some (after,v)) :
    ReadState original scope names arrays (after.bind name v) := by
  obtain ⟨hl,_,extension,transport,_⟩ := evalAssign_selected doc s after scope names
    state.locals (state.stored stored) e v he
  have frame : HeapFrame s.heap after.heap scope := by
    intro n hn
    obtain ⟨obj,ho⟩ := state.stored stored n hn
    exact (extension n obj ho).trans ho.symm
  refine ⟨heapFrame_trans original s.heap after.heap scope state.frame frame,?_,
    fun value hv => transport value (state.transport value hv),?_⟩
  · apply readLocals_setLocal after.heap scope names after.locals
      (hl ▸ fun key member value hv => transport value (state.locals key member value hv)) name v
    exact fun member => readSource_evalAssign doc s after scope names arrays state.locals state.arrays
      (state.stored stored) e (allowed member) v he
  · apply readArrays_setLocal after.heap scope arrays after.locals
      (hl ▸ fun key member value hv => (state.arrays key member value hv).transport frame transport) name v
    exact fun member => readArraySource_evalAssign doc s after scope names arrays state.locals state.arrays
      (state.stored stored) e (readable member) v he

theorem read_store (doc : Doc) (original : Heap) (scope : Nat → Prop)
    (names arrays : List String) (s after : St) (state : ReadState original scope names arrays s)
    (p : Place) (allowed : ReadPlace names p) (e : Ir.Expr) (source : ReadExpr names e)
    (v : Val) (he : evalE doc s e = some v) (hs : storePlace doc s p v = some after) :
    ReadState original scope names arrays after := by
  obtain ⟨hl,_,target,obj,hh,safe,edges⟩ :=
    storePlace_selected_effect doc s after scope names state.locals p allowed v hs
  have transport : ∀ value, Avoids s.heap scope value → Avoids after.heap scope value := by
    apply avoids_update s.heap after.heap scope
    intro n slot b hn edge
    rcases edges n slot b edge with prior | eq
    · exact hn.descendant (.step .refl slot prior)
    · exact eq ▸ readExpr_eval doc s scope names state.locals e source v he
  have frame : HeapFrame s.heap after.heap scope := by
    rw [hh]
    exact heap_set_frame s.heap target obj scope (by intro n hn eq; subst n; exact safe hn)
  exact ⟨heapFrame_trans original s.heap after.heap scope state.frame frame,
    hl ▸ fun key member value hv => transport value (state.locals key member value hv),
    fun value hv => transport value (state.transport value hv),
    hl ▸ fun key member value hv => (state.arrays key member value hv).transport frame transport⟩

theorem readExpr_of_writable (names : List String) (e : Ir.Expr)
    (allowed : WritableRhs names e) : ReadExpr names e := by
  cases allowed with
  | pure _ _ source => exact source
  | _ => intro name eq; cases eq

/-- Only parameters used for effects or a demanded reference result need
safe arguments. Scalar operations in a pure argument cannot forward a reference. -/
inductive ReadCallArgs (callerNames calleeNames : List String) : List Param → List Ir.Expr → Prop
  | nil : ReadCallArgs callerNames calleeNames [] []
  | marker (p : Param) (ps : List Param) (es : List Ir.Expr) (marker : p.kind = .marker)
      (rest : ReadCallArgs callerNames calleeNames ps es) :
      ReadCallArgs callerNames calleeNames (p::ps) es
  | cons (p : Param) (ps : List Param) (e : Ir.Expr) (es : List Ir.Expr) (ordinary : p.kind ≠ .marker)
      (allowed : p.name ∈ calleeNames → ReadExpr callerNames e)
      (rest : ReadCallArgs callerNames calleeNames ps es) :
      ReadCallArgs callerNames calleeNames (p::ps) (e::es)

theorem readCallArg_tracked (callerNames calleeNames : List String) (name : String)
    (e : Ir.Expr) (allowed : ReadExpr callerNames e) :
    name ∈ calleeNames → ReadExpr callerNames e := fun _ => allowed

theorem readCallArg_untracked (callerNames calleeNames : List String) (name : String)
    (e : Ir.Expr) (absent : name ∉ calleeNames) :
    name ∈ calleeNames → ReadExpr callerNames e := fun member => False.elim (absent member)

theorem bindParams_read_call (doc : Doc) (s : St) (scope : Nat → Prop)
    (callerNames calleeNames : List String) (locals : ReadLocals s.heap scope callerNames s.locals)
    (ps : List Param) (es : List Ir.Expr) (policy : ReadCallArgs callerNames calleeNames ps es)
    (vs : List Val) (bound : Locals) (evaluated : evalArgs doc s es = some vs)
    (binding : bindParams doc s.heap true ps vs = some bound) :
    ReadLocals s.heap scope calleeNames bound := by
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
      exact readLocals_bind s.heap scope calleeNames tailLocals (ih tail tailLocals ht hbinding)
        p.name value (fun mem => (readExpr_eval doc s scope callerNames locals e
          (allowed mem) v hv).narrow hvalue)

def ReadArrayParams (arrays : List String) (ps : List Param) : Prop :=
  ∀ p ∈ ps, p.name ∈ arrays → ∃ elem, p.ty = .arr elem ∧ elem.isRef = false

theorem read_array_params_nil (arrays : List String) : ReadArrayParams arrays [] := by
  intro p member
  cases member

theorem read_array_params_cons (arrays : List String) (p : Param) (ps : List Param)
    (head : p.name ∈ arrays → ∃ elem, p.ty = .arr elem ∧ elem.isRef = false)
    (tail : ReadArrayParams arrays ps) : ReadArrayParams arrays (p::ps) := by
  intro param member tracked
  rcases List.mem_cons.mp member with eq | member
  · subst param; exact head tracked
  · exact tail param member tracked

theorem read_array_param_scalar (arrays : List String) (p : Param) (elem : Ty)
    (type : p.ty = .arr elem) (scalar : elem.isRef = false) :
    p.name ∈ arrays → ∃ elem, p.ty = .arr elem ∧ elem.isRef = false := by
  intro _
  exact ⟨elem,type,scalar⟩

theorem read_array_param_untracked (arrays : List String) (p : Param) (absent : p.name ∉ arrays) :
    p.name ∈ arrays → ∃ elem, p.ty = .arr elem ∧ elem.isRef = false := by
  intro member
  exact False.elim (absent member)

theorem bindParams_read_arrays (doc : Doc) (h : Heap) (scope : Nat → Prop)
    (arrays : List String) (ps : List Param) (policy : ReadArrayParams arrays ps)
    (vs : List Val) (bound : Locals) (binding : bindParams doc h true ps vs = some bound) :
    ReadArrays h scope arrays bound := by
  induction ps generalizing vs bound with
  | nil =>
    cases vs <;> cases binding
    intro name _ v hv
    cases hv
  | cons p ps ih =>
    have tail : ReadArrayParams arrays ps := fun param member => policy param (List.mem_cons_of_mem p member)
    cases kind : p.kind with
    | marker =>
      simp only [bindParams,kind,ite_true] at binding
      exact ih tail vs bound binding
    | ordinary =>
      cases vs with
      | nil => simp only [bindParams,kind] at binding; cases binding
      | cons v vs =>
        simp only [bindParams,kind,ite_true] at binding
        obtain ⟨value,_,binding⟩ := Option.bind_eq_some_iff.mp binding
        split at binding
        · cases binding
        · rename_i accepted
          obtain ⟨rest,hr,binding⟩ := Option.bind_eq_some_iff.mp binding
          cases binding
          apply readArrays_bind h scope arrays rest (ih tail vs rest hr) p.name value
          intro member
          obtain ⟨elem,ty,scalar⟩ := policy p (List.mem_cons_self) member
          apply ReadArray.of_accepts doc h scope elem value scalar
          rw [← ty]
          cases eq : accepts doc h p.ty value with
          | false => exact False.elim (accepted (by rw [eq]; rfl))
          | true => rfl

theorem read_call_entry (doc : Doc) (original : Heap) (scope : Nat → Prop)
    (callerNames callerArrays calleeNames calleeArrays : List String) (callee : Method) (es : List Ir.Expr)
    (policy : ReadCallArgs callerNames calleeNames callee.params es)
    (arrayParams : ReadArrayParams calleeArrays callee.params)
    (s start : St) (state : ReadState original scope callerNames callerArrays s)
    (args : List Val) (ha : evalArgs doc s es = some args)
    (he : callEntry doc s callee args = some start) : ReadState original scope calleeNames calleeArrays start := by
  have heap := (callEntry_heap doc s start callee args he).1
  refine ⟨heap ▸ state.frame,?_,heap ▸ state.transport,?_⟩
  · rw [heap]
    exact bindParams_read_call doc s scope callerNames calleeNames state.locals callee.params es
      policy args start.locals ha (callEntry_binding doc s start callee args he)
  · rw [heap]
    exact bindParams_read_arrays doc s.heap scope calleeArrays callee.params arrayParams args start.locals
      (callEntry_binding doc s start callee args he)

theorem read_call_exit (original : Heap) (scope : Nat → Prop) (closed : ScopeClosed original scope)
    (callerNames callerArrays calleeNames calleeArrays : List String) (caller : St) (before : ReadState original scope callerNames callerArrays caller)
    (locals : Locals) (heap : Heap) (statics : Statics)
    (after : ReadState original scope calleeNames calleeArrays ⟨locals,heap,statics⟩)
    (destination : Option String) (value : Option Val)
    (result : ∀ name, destination = some name → (name ∈ callerNames ∨ name ∈ callerArrays) →
      ∀ v, value = some v → Avoids heap scope v) (m : Method) (returned : Method → Heap → Statics → Option Val → Prop) :
    ExecInv (fun _ => ReadState original scope callerNames callerArrays) returned m
      (.ok (finishCall caller {caller with heap,statics} destination value)) := by
  intro next completion hr
  have hf : finishCall caller {caller with heap,statics} destination value = .fine (next,completion) :=
    JResult.ok.inj hr
  have saved : ReadLocals heap scope callerNames caller.locals := by
    intro key member v hv
    exact after.transport v (avoids_original original caller.heap scope closed v (before.locals key member v hv))
  have savedArrays : ReadArrays heap scope callerArrays caller.locals := by
    intro key member v hv
    exact ((before.arrays key member v hv).original closed before.frame).transport after.frame after.transport
  cases destination with
  | none => cases hf; exact ⟨⟨after.frame,saved,after.transport,savedArrays⟩,True.intro⟩
  | some name =>
    cases value with
    | none => cases hf
    | some v =>
      cases hf
      exact ⟨⟨after.frame,readLocals_setLocal heap scope callerNames caller.locals saved name (widen v)
        (fun member => (result name rfl (Or.inl member) v rfl).widen),after.transport,
        readArrays_setLocal heap scope callerArrays caller.locals savedArrays name (widen v)
          (fun member => Or.inl (result name rfl (Or.inr member) v rfl).widen)⟩,True.intro⟩

theorem read_assign_stmt (doc : Doc) (entry : Entry) (covered : Method → Prop)
    (names arrays : Method → List String) (needed : Method → Bool) (m : Method)
    (name : String) (e : Ir.Expr) (narrow : Bool)
    (hn : callNode (.assign name e narrow) = none)
    (allowed : name ∈ names m → ReadSource (names m) (arrays m) e)
    (readable : name ∈ arrays m → ReadArraySource (names m) (arrays m) e) :
    InvariantStmt doc covered (fun m => ReadState entry.heap (ReadScope entry) (names m) (arrays m))
      (ReadReturn (ReadScope entry) needed) m (.assign name e narrow) :=
  .assign name e narrow hn (fun s state after v he => read_assignment doc entry.heap
    (ReadScope entry) (fun _ scope => scope.1) (names m) (arrays m) s after state name e allowed readable v he)

theorem read_store_stmt (doc : Doc) (entry : Entry) (covered : Method → Prop)
    (names arrays : Method → List String) (needed : Method → Bool) (m : Method) (p : Place) (e : Ir.Expr)
    (allowed : ReadPlace (names m) p) (source : ReadExpr (names m) e) :
    InvariantStmt doc covered (fun m => ReadState entry.heap (ReadScope entry) (names m) (arrays m))
      (ReadReturn (ReadScope entry) needed) m (.store p e) :=
  .store p e (fun s state v after he hs => read_store doc entry.heap (ReadScope entry)
    (names m) (arrays m) s after state p allowed e source v he hs)

theorem read_ret_stmt (doc : Doc) (entry : Entry) (covered : Method → Prop)
    (names arrays : Method → List String) (needed : Method → Bool) (m : Method) (e : Option Ir.Expr)
    (allowed : needed m = true → ∀ expr, e = some expr → ReadExpr (names m) expr) :
    InvariantStmt doc covered (fun m => ReadState entry.heap (ReadScope entry) (names m) (arrays m))
      (ReadReturn (ReadScope entry) needed) m (.ret e) := by
  apply InvariantStmt.ret
  intro s state value he demand v hv
  cases e with
  | none => cases he; cases hv
  | some e =>
    obtain ⟨out,ho,he⟩ := Option.map_eq_some_iff.mp he
    cases he
    cases hv
    exact readExpr_eval doc s (ReadScope entry) (names m) state.locals e (allowed demand e rfl) v ho

theorem read_call_stmt (doc : Doc) (entry : Entry) (covered : Method → Prop)
    (names arrays : Method → List String) (needed : Method → Bool) (m : Method) (stmt : Stmt)
    (destination : Option String) (target : String) (args : List Ir.Expr) (callee : Method)
    (hn : callNode stmt = some (destination,target,args))
    (hm : findMethod doc target = some (.lifted callee)) (hc : covered callee)
    (policy : ReadCallArgs (names m) (names callee) callee.params args)
    (arrayParams : ReadArrayParams (arrays callee) callee.params)
    (result : ∀ name, destination = some name → (name ∈ names m ∨ name ∈ arrays m) → needed callee = true) :
    InvariantStmt doc covered (fun m => ReadState entry.heap (ReadScope entry) (names m) (arrays m))
      (ReadReturn (ReadScope entry) needed) m stmt :=
  .call stmt destination target args callee hn hm hc
    (fun s state vs start ha he => read_call_entry doc entry.heap (ReadScope entry)
      (names m) (arrays m) (names callee) (arrays callee) callee args policy arrayParams s start state vs ha he)
    (fun s state locals heap statics value after returned => read_call_exit entry.heap (ReadScope entry)
      (readScope_closed entry) (names m) (arrays m) (names callee) (arrays callee) s state locals heap statics after destination value
      (fun name eq member => returned (result name eq member)) m (ReadReturn (ReadScope entry) needed))

theorem read_run_access (doc : Doc) (id : String) (entry : Entry) (covered : Method → Prop)
    (names arrays : Method → List String) (needed : Method → Bool)
    (cert : ∀ m, covered m → InvariantMethod doc covered
      (fun m => ReadState entry.heap (ReadScope entry) (names m) (arrays m)) (ReadReturn (ReadScope entry) needed) m)
    (m : Method) (hm : findMethod doc id = some (.lifted m)) (hc : covered m)
    (heap : Heap) (statics : Statics) (value : Option Val)
    (run : Sem.run doc id entry.args entry.heap entry.statics = .ok (.fine (heap,statics,value))) :
    HeapFrame entry.heap heap (ReadScope entry) ∧
      (∀ v, Avoids entry.heap (ReadScope entry) v → Avoids heap (ReadScope entry) v) ∧
      ReadReturn (ReadScope entry) needed m heap statics value := by
  simp only [Sem.run,hm] at run
  cases hb : bindParams doc entry.heap false m.params entry.args with
  | none => simp only [hb] at run; cases run
  | some locals =>
    simp only [hb] at run
    have initial : ReadState entry.heap (ReadScope entry) (names m) (arrays m) ⟨locals,entry.heap,entry.statics⟩ := by
      have safe : ∀ name v, lookup locals name = some v → Avoids entry.heap (ReadScope entry) v := by
        intro name v hv
        exact bindParams_avoids doc entry.heap (ReadScope entry) false m.params entry.args locals
          (fun v member n reached scope => scope.2 v member reached) hb name v hv
      exact ⟨heapFrame_refl _ _,fun name _ v hv => safe name v hv,fun _ hv => hv,
        fun name _ v hv => Or.inl (safe name v hv)⟩
    obtain ⟨⟨_,state⟩,returned⟩ := executor_method_invariant doc covered
      (fun m => ReadState entry.heap (ReadScope entry) (names m) (arrays m)) (ReadReturn (ReadScope entry) needed)
      cert m ⟨locals,entry.heap,entry.statics⟩ hc initial heap statics value run
    exact ⟨state.frame,state.transport,returned⟩

theorem read_run_frame (doc : Doc) (id : String) (entry : Entry) (covered : Method → Prop)
    (names arrays : Method → List String) (needed : Method → Bool)
    (cert : ∀ m, covered m → InvariantMethod doc covered
      (fun m => ReadState entry.heap (ReadScope entry) (names m) (arrays m)) (ReadReturn (ReadScope entry) needed) m)
    (m : Method) (hm : findMethod doc id = some (.lifted m)) (hc : covered m)
    (heap : Heap) (statics : Statics) (value : Option Val)
    (run : Sem.run doc id entry.args entry.heap entry.statics = .ok (.fine (heap,statics,value))) :
    HeapFrame entry.heap heap (ReadScope entry) :=
  (read_run_access doc id entry covered names arrays needed cert m hm hc heap statics value run).1

theorem keepsReads_of_frames (doc : Doc) (id : String) (entry : Entry)
    (located : SlotsLocated doc id entry.heap entry.statics)
    (reads : ∀ heap statics value,
      Sem.run doc id entry.args entry.heap entry.statics = .ok (.fine (heap,statics,value)) →
      HeapFrame entry.heap heap (ReadScope entry))
    (values : ∀ heap statics value,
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
      exact ⟨fun n slot apart => reads heap statics value hr n ⟨located n slot,apart⟩,
        fun n cls fs stored immutable except => values heap statics value hr n ⟨cls,fs,stored,immutable,except⟩⟩

end Sem.Tv

