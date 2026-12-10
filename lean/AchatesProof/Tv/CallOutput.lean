import AchatesProof.Tv.CallRelation

/-! Read the callee's successful rows at the original descriptor entry.
The raw void return and the callee's current locals cannot replace a
constructor receiver or a written argument's entry identity. -/
namespace Sem.Tv
open Ir

theorem call_not_written (writes : List Nat) (index : Nat)
    (absent : writes.contains index = false) : index ∉ writes := by
  intro member
  have present := List.contains_iff_mem.mpr member
  rw [absent] at present
  cases present

/-- Unfold only the method boundary. A successful semantic return has
passed its exact descriptor check, even where abstraction erases a carrier
distinction (for example short and char arrays). -/
theorem call_return_ok (doc : Doc) (m : Method) (state : St) (heap : Heap)
    (statics : Statics) (value : Option Val)
    (execution : runMethod doc state m = .ok (.fine (heap,statics,value))) :
    returnOk doc {heap,statics,locals := []} m value = true := by
  rw [runMethod.eq_1] at execution
  obtain ⟨out,ran,complete⟩ := (JResult.bind_eq_ok_iff _ _ _).mp execution
  cases out with
  | stuck => cases complete
  | fine pair =>
    obtain ⟨middle,c⟩ := pair
    cases c <;> try cases complete
    case ret value =>
      change (if returnOk doc middle m value then .ok (.fine (middle.heap,middle.statics,value))
        else .ok .stuck : RunResult) = .ok (.fine (heap,statics,_)) at complete
      split at complete <;> cases complete
      assumption

theorem call_return_accepts (doc : Doc) (m : Method) (heap : Heap)
    (statics : Statics) (value : Option Val) (raw : Val)
    (nonvoid : m.ret.ty ≠ .V) (returned : value = some raw)
    (checked : returnOk doc {heap,statics,locals := []} m value = true) :
    accepts doc heap m.ret.ty raw = true := by
  cases ty : m.ret.ty <;> simp_all [returnOk]

/-- Successful reference descriptors exclude the scalar values widened
by JVM local assignment, including when the reference itself is nullable. -/
theorem widen_of_accepts_reference (doc : Doc) (h : Heap) (ty : Ty) (raw : Val)
    (reference : ty.isRef = true) (accepted : accepts doc h ty raw = true) : widen raw = raw := by
  cases ty <;> cases raw <;> simp_all [Ty.isRef,accepts,widen]

theorem call_finish_assigned (caller : St) (heap : Heap) (statics : Statics)
    (name : String) (value : Option Val) (raw wide : Val)
    (returned : value = some raw) (widened : widen raw = wide) :
    finishCall caller {caller with heap,statics} (some name) value =
      .fine (({caller with heap,statics} : St).bind name wide,.normal) := by
  simp only [returned,finishCall,widened]

/-- A nonvoid ordinary callee's successful component relation contains an
actual raw return. Its presence follows from the semantic descriptor, not
from a model value or a caller-side assumption. -/
theorem Reference.resultRel_return_present {F : Type} [Fn F] (doc : Doc) (id : String)
    (writes : List Nat) (e : Entry) (m : Method) (ty : Ty) (nullable : Bool)
    (heap : Heap) (statics : Statics) (value : Option Val) (model : Fn.Result F)
    (selected : method doc id = some m) (ordinary : isCtor m = false)
    (descriptor : resultTy m = some (ty,nullable))
    (related : ResultRel (F := F) doc id writes e (.fine (heap,statics,value)) model) :
    value.isSome = true := by
  obtain ⟨_,cs,components,_,_,_⟩ := resultRel_success doc id writes e m selected
    heap statics value model related
  cases value with
  | none => simp only [Sem.components,descriptor,ordinary,Bool.false_eq_true,ite_false,
      Bind.bind,Option.bind] at components; cases components
  | some _ => rfl

theorem components_ctor_rows (m : Method) (writes : List Nat) (e : Entry)
    (returned : Option Val) (receiver : Val) (post : List Component)
    (ctor : isCtor m = true) (original : e.args[0]? = some receiver)
    (written : writes.mapM (fun i => do
      let p : Param ← (ordinaryParams m)[i]?
      let v : Val ← e.args[i]?
      some (p.ty,p.nullable,v)) = some post) :
    components m writes e returned = some ((.cls (methodClass m),false,receiver)::post) := by
  simp only [components,resultTy,ctor,ite_true]
  rw [original]
  change (writes.mapM (fun (i : Nat) => do
    let p : Param ← (ordinaryParams m)[i]?
    let v : Val ← e.args[i]?
    some (p.ty,p.nullable,v))).bind
      (fun post => some ((Ty.cls (methodClass m),false,receiver)::post)) = _
  rw [written]
  rfl

theorem call_shape_return (doc : Doc) (m : Method) (e : Entry) (heap : Heap)
    (statics : Statics) (value : Option Val) (raw : Val)
    (ordinary : isCtor m = false) (returned : value = some raw)
    (shaped : shape doc m e heap statics (if isCtor m then e.args[0]? else value)) :
    shape doc m e heap statics (some raw) := by
  simpa only [ordinary,Bool.false_eq_true,ite_false,returned] using shaped

/-- Each row is checked against the semantic method and its ordered entry.
The post-heap, preservation and shape remain the callee's actual ones. -/
theorem Reference.resultRel_rows {F : Type} [Fn F] (doc : Doc) (id : String)
    (writes : List Nat) (e : Entry) (m : Method)
    (heap : Heap) (statics : Statics) (value : Option Val) (model : Fn.Result F)
    (cs : List Component) (method : Sem.method doc id = some m)
    (components : Sem.components m writes e value = some cs)
    (related : ResultRel (F := F) doc id writes e (.fine (heap,statics,value)) model) :
    AbsRes.agrees doc heap cs model ∧ Fn.unchangedAt (F := F) doc m e heap writes 0 ∧
      shape doc m e heap statics (if isCtor m then e.args[0]? else value) ∧
      keepsReads doc id e (.ok (.fine (heap,statics,value))) := by
  obtain ⟨keeps,actual,hactual,rows,unchanged,shaped⟩ := resultRel_success doc id writes e m method
    heap statics value model related
  have same : actual = cs := Option.some.inj (hactual.symm.trans components)
  subst actual
  exact ⟨rows,unchanged,shaped,keeps⟩

end Sem.Tv
