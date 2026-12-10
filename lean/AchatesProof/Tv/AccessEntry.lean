import AchatesProof.Tv.Access
import AchatesProof.Tv.ScalarFrame

/-! Provenance at the actual call-entry boundary. Pure expression trees can
obtain a non-null reference only from a local; descriptor binding can narrow
scalar carriers, but cannot manufacture or change a reference identity. -/
namespace Sem.Tv
open Ir

private theorem evalUnop_not_ref (op : String) (v : Val) (r : Option Nat)
    (he : evalUnop op v = some (.ref r)) : False := by
  unfold evalUnop at he
  split at he <;> cases he

private theorem evalBinop_not_ref (op : String) (a b : Val) (r : Option Nat)
    (he : evalBinop op a b = some (.ref r)) : False := by
  unfold evalBinop at he
  split at he
  all_goals try cases he
  all_goals
    obtain ⟨v,_,hv⟩ := Option.map_eq_some_iff.mp he
    cases hv

private theorem evalConv_not_ref (op : String) (v : Val) (r : Option Nat)
    (he : evalConv op v = some (.ref r)) : False := by
  unfold evalConv at he
  split at he <;> cases he

theorem evalConst_reference (doc : Doc) (ty : Ty) (text : String) (r : Option Nat)
    (he : evalConst doc ty text = some (.ref r)) : r = none := by
  cases ty <;> simp only [evalConst,zero] at he
  all_goals try cases he
  all_goals try {
    obtain ⟨v,_,hv⟩ := Option.map_eq_some_iff.mp he
    cases hv }
  all_goals
    split at he
    · split at he <;> cases he
      rfl
    · cases he

/-- This is a provenance statement about the executable expression grammar,
not the emitter's path hints. Heap reads are whole-assignment operations. -/
theorem evalE_reference (doc : Doc) (s : St) (e : Ir.Expr) (r : Option Nat)
    (he : evalE doc s e = some (.ref r)) :
    r = none ∨ ∃ name, lookup s.locals name = some (.ref r) := by
  cases e with
  | const ty text =>
    cases ty <;> simp only [evalE] at he <;> try cases he
    all_goals exact Or.inl (evalConst_reference doc _ text r he)
  | load p =>
    cases p <;> simp only [evalE] at he <;> try cases he
    case «local» name => exact Or.inr ⟨name,he⟩
  | unop op e =>
    obtain ⟨v,_,hv⟩ := Option.bind_eq_some_iff.mp he
    exact False.elim (evalUnop_not_ref op v r hv)
  | binop op a b =>
    obtain ⟨x,_,he⟩ := Option.bind_eq_some_iff.mp he
    obtain ⟨y,_,he⟩ := Option.bind_eq_some_iff.mp he
    exact False.elim (evalBinop_not_ref op x y r he)
  | conv op e =>
    obtain ⟨v,_,hv⟩ := Option.bind_eq_some_iff.mp he
    exact False.elim (evalConv_not_ref op v r hv)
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
    | int _ => cases he
    | long _ => cases he
    | bool _ => cases he
    | byte _ => cases he
    | short _ => cases he
    | char _ => cases he
  | new cls => cases he
  | newarray ty e => cases he
  | multianewarray ty es => cases he
  | call id es dispatch => cases he

def LocalsAvoid (h : Heap) (scope : Nat → Prop) (locals : Locals) : Prop :=
  ∀ name v, lookup locals name = some v → Avoids h scope v

theorem localsAvoid_nil (h : Heap) (scope : Nat → Prop) : LocalsAvoid h scope [] := by
  intro name v hv
  cases hv

theorem localsAvoid_cons (h : Heap) (scope : Nat → Prop) (locals : Locals)
    (name : String) (v : Val) (head : Avoids h scope v) (tail : LocalsAvoid h scope locals) :
    LocalsAvoid h scope ((name,v)::locals) := by
  intro key value hv
  by_cases eq : name = key
  · rw [lookup_cons_eq name key v locals eq] at hv
    cases hv
    exact head
  · exact tail key value ((lookup_cons_ne name key v locals eq).symm.trans hv)

theorem localsAvoid_setLocal (h : Heap) (scope : Nat → Prop) (locals : Locals)
    (name : String) (v : Val) (head : Avoids h scope v) (tail : LocalsAvoid h scope locals) :
    LocalsAvoid h scope (setLocal name v locals) := by
  intro key value hv
  rw [lookup_setLocal] at hv
  exact localsAvoid_cons h scope locals name v head tail key value hv

theorem evalE_avoids (doc : Doc) (s : St) (scope : Nat → Prop)
    (locals : LocalsAvoid s.heap scope s.locals) (e : Ir.Expr) (v : Val)
    (he : evalE doc s e = some v) : Avoids s.heap scope v := by
  cases v <;> try { intro n hn; cases hn }
  case ref r =>
    rcases evalE_reference doc s e r he with null | ⟨name,hname⟩
    · subst r; intro n hn; cases hn
    · exact locals name (.ref r) hname

theorem evalArgs_avoids (doc : Doc) (s : St) (scope : Nat → Prop)
    (locals : LocalsAvoid s.heap scope s.locals) (es : List Ir.Expr) (vs : List Val)
    (he : evalArgs doc s es = some vs) : ∀ v ∈ vs, Avoids s.heap scope v := by
  induction es generalizing vs with
  | nil => cases he; intro v hv; cases hv
  | cons e rest ih =>
    obtain ⟨v,hv,he⟩ := Option.bind_eq_some_iff.mp he
    obtain ⟨tail,ht,he⟩ := Option.bind_eq_some_iff.mp he
    cases he
    intro value hm
    rcases List.mem_cons.mp hm with eq | mem
    · subst value; exact evalE_avoids doc s scope locals e v hv
    · exact ih tail ht value mem

theorem bindParams_avoids (doc : Doc) (h : Heap) (scope : Nat → Prop) (fromCall : Bool)
    (ps : List Param) (args : List Val) (locals : Locals)
    (ha : ∀ v ∈ args, Avoids h scope v)
    (hb : bindParams doc h fromCall ps args = some locals) : LocalsAvoid h scope locals := by
  induction ps generalizing args locals with
  | nil =>
    cases args <;> simp only [bindParams] at hb <;> cases hb
    exact localsAvoid_nil h scope
  | cons p rest ih =>
    simp only [bindParams] at hb
    split at hb
    · exact ih args locals ha hb
    · cases args with
      | nil => cases hb
      | cons v vs =>
        have head := ha v (List.mem_cons_self)
        have tail : ∀ w ∈ vs, Avoids h scope w := fun w hw => ha w (List.mem_cons_of_mem v hw)
        cases fromCall with
        | false =>
          simp only [Bool.false_eq_true,ite_false,Bind.bind,Option.bind] at hb
          split at hb
          · cases hb
          · obtain ⟨ls,hls,hb⟩ := Option.bind_eq_some_iff.mp hb
            cases hb
            exact localsAvoid_cons h scope ls p.name v head (ih vs ls tail hls)
        | true =>
          simp only [ite_true] at hb
          obtain ⟨value,hvalue,hb⟩ := Option.bind_eq_some_iff.mp hb
          split at hb
          · cases hb
          · obtain ⟨ls,hls,hb⟩ := Option.bind_eq_some_iff.mp hb
            cases hb
            exact localsAvoid_cons h scope ls p.name value (head.narrow hvalue) (ih vs ls tail hls)

theorem callEntry_avoids (doc : Doc) (s start : St) (scope : Nat → Prop) (m : Method)
    (args : List Val) (ha : ∀ v ∈ args, Avoids s.heap scope v)
    (he : callEntry doc s m args = some start) :
    start.heap = s.heap ∧ start.statics = s.statics ∧ LocalsAvoid start.heap scope start.locals := by
  have heap := callEntry_heap doc s start m args he
  unfold callEntry at he
  obtain ⟨instanceCall,_,he⟩ := Option.bind_eq_some_iff.mp he
  have finish : (do
      let locals ← bindParams doc s.heap true m.params args
      pure (St.mk locals s.heap s.statics)) = some start →
      LocalsAvoid start.heap scope start.locals := by
    intro h
    obtain ⟨locals,hl,h⟩ := Option.bind_eq_some_iff.mp h
    cases h
    exact bindParams_avoids doc s.heap scope true m.params args locals ha hl
  refine ⟨heap.1,heap.2,?_⟩
  cases instanceCall with
  | false => exact finish he
  | true =>
    dsimp only at he
    simp only [ite_true] at he
    split at he
    · exact finish he
    · cases he

/-- `finishCall` restores the caller's locals, even if a callee's private
locals point into the protected region. A returned reference must itself
avoid that region in the returned heap. Narrow scalar returns are widened
at this boundary without changing reference identity. -/
theorem finishCall_avoids (caller after next : St) (scope : Nat → Prop)
    (destination : Option String) (value : Option Val) (completion : Compl)
    (locals : LocalsAvoid after.heap scope caller.locals)
    (result : ∀ v, value = some v → Avoids after.heap scope v)
    (hf : finishCall caller after destination value = .fine (next,completion)) :
    next.heap = after.heap ∧ next.statics = after.statics ∧ completion = .normal ∧
      LocalsAvoid next.heap scope next.locals := by
  cases destination with
  | none => cases hf; exact ⟨rfl,rfl,rfl,locals⟩
  | some name =>
    cases value with
    | none => cases hf
    | some v =>
      cases hf
      exact ⟨rfl,rfl,rfl,localsAvoid_setLocal after.heap scope caller.locals name (widen v)
        (result v rfl).widen locals⟩

theorem fieldRead_widen (v : Val) : fieldRead v = some (widen v) := by
  cases v <;> simp only [fieldRead,Java.getfield_def,Java.getfieldZ_def,Java.getfieldB_def,
    Java.getfieldS_def,Java.getfieldC_def,JField.loadField,pureValue,Sem.widen,
    Java.ofBool_def,Java.ofByte_def,Java.ofShort_def,Java.ofChar_def] <;> rfl

theorem fieldRead_avoids (h : Heap) (scope : Nat → Prop) (v out : Val)
    (hv : Avoids h scope v) (hr : fieldRead v = some out) : Avoids h scope out := by
  rw [fieldRead_widen] at hr
  cases hr
  exact hv.widen

end Sem.Tv
