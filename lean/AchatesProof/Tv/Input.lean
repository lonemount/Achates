import AchatesProof.Tv.Boundary

namespace Sem.Tv
open Ir

/-- Decoder facts accumulate an argument front; no tactic cases on a `Val`.
The only value-constructor inversions are these fixed library lemmas. -/
theorem args_next (args front : List Val) (i : Nat) (v : Val)
    (hp : args.take i = front) (hv : args[i]? = some v) :
    args.take (i+1) = front ++ [v] := by
  rw [List.take_add_one,hp,hv]; rfl

theorem args_done (args front : List Val) (i : Nat)
    (hp : args.take i = front) (hl : args.length = i) : args = front := by
  simpa only [← hl, List.take_length] using hp

theorem input_result {R : Type} [AbsRes R] (model : JResult R) (doc : Doc)
    (m : Method) (e : Entry) (i : Nat) (r : JResult R)
    (h : Fn.applyAt model doc m e i = some r) : e.args.length = i ∧ model = r := by
  simp only [Fn.applyAt] at h
  split at h
  · rename_i hi
    simp only [Bool.and_eq_true, beq_iff_eq] at hi
    exact ⟨hi.1.symm, Option.some.inj h⟩
  · cases h

theorem input_I {F : Type} [Fn F] (model : JInt → F) (doc : Doc)
    (m : Method) (e : Entry) (i : Nat) (p : Param) (r : JResult (Fn.Result F))
    (hp : (ordinaryParams m)[i]? = some p) (ht : p.ty = .I) (hc : isCtor m = false)
    (h : Fn.applyAt model doc m e i = some r) :
    ∃ x, e.args[i]? = some (.int x) ∧ Fn.applyAt (model x) doc m e (i+1) = some r := by
  cases hv : e.args[i]? with
  | none => simp [Fn.applyAt,hp,hv] at h
  | some v =>
    cases v <;> simp_all [Fn.applyAt,abstract,accepts,Abs.abs]

theorem input_J {F : Type} [Fn F] (model : JLong → F) (doc : Doc)
    (m : Method) (e : Entry) (i : Nat) (p : Param) (r : JResult (Fn.Result F))
    (hp : (ordinaryParams m)[i]? = some p) (ht : p.ty = .J) (hc : isCtor m = false)
    (h : Fn.applyAt model doc m e i = some r) :
    ∃ x, e.args[i]? = some (.long x) ∧ Fn.applyAt (model x) doc m e (i+1) = some r := by
  cases hv : e.args[i]? with
  | none => simp [Fn.applyAt,hp,hv] at h
  | some v =>
    cases v <;> simp_all [Fn.applyAt,abstract,accepts,Abs.abs]

theorem input_Z {F : Type} [Fn F] (model : Bool → F) (doc : Doc)
    (m : Method) (e : Entry) (i : Nat) (p : Param) (r : JResult (Fn.Result F))
    (hp : (ordinaryParams m)[i]? = some p) (ht : p.ty = .Z) (hc : isCtor m = false)
    (h : Fn.applyAt model doc m e i = some r) :
    ∃ x, e.args[i]? = some (.bool x) ∧ Fn.applyAt (model x) doc m e (i+1) = some r := by
  cases hv : e.args[i]? with
  | none => simp [Fn.applyAt,hp,hv] at h
  | some v =>
    cases v <;> simp_all [Fn.applyAt,abstract,accepts,Abs.abs]

theorem input_B {F : Type} [Fn F] (model : JByte → F) (doc : Doc)
    (m : Method) (e : Entry) (i : Nat) (p : Param) (r : JResult (Fn.Result F))
    (hp : (ordinaryParams m)[i]? = some p) (ht : p.ty = .B) (hc : isCtor m = false)
    (h : Fn.applyAt model doc m e i = some r) :
    ∃ x, e.args[i]? = some (.byte x) ∧ Fn.applyAt (model x) doc m e (i+1) = some r := by
  cases hv : e.args[i]? with
  | none => simp [Fn.applyAt,hp,hv] at h
  | some v =>
    cases v <;> simp_all [Fn.applyAt,abstract,accepts,Abs.abs]

theorem input_S {F : Type} [Fn F] (model : JShort → F) (doc : Doc)
    (m : Method) (e : Entry) (i : Nat) (p : Param) (r : JResult (Fn.Result F))
    (hp : (ordinaryParams m)[i]? = some p) (ht : p.ty = .S) (hc : isCtor m = false)
    (h : Fn.applyAt model doc m e i = some r) :
    ∃ x, e.args[i]? = some (.short x) ∧ Fn.applyAt (model x) doc m e (i+1) = some r := by
  cases hv : e.args[i]? with
  | none => simp [Fn.applyAt,hp,hv] at h
  | some v =>
    cases v <;> simp_all [Fn.applyAt,abstract,accepts,Abs.abs]

theorem input_C {F : Type} [Fn F] (model : JChar → F) (doc : Doc)
    (m : Method) (e : Entry) (i : Nat) (p : Param) (r : JResult (Fn.Result F))
    (hp : (ordinaryParams m)[i]? = some p) (ht : p.ty = .C) (hc : isCtor m = false)
    (h : Fn.applyAt model doc m e i = some r) :
    ∃ x, e.args[i]? = some (.char x) ∧ Fn.applyAt (model x) doc m e (i+1) = some r := by
  cases hv : e.args[i]? with
  | none => simp [Fn.applyAt,hp,hv] at h
  | some v =>
    cases v <;> simp_all [Fn.applyAt,abstract,accepts,Abs.abs]

theorem run_bound (doc : Doc) (id : String) (m : Method) (args : List Val)
    (heap : Heap) (statics : Statics) (locals : Locals)
    (hm : findMethod doc id = some (.lifted m))
    (hb : bindParams doc heap false m.params args = some locals) :
    run doc id args heap statics = runMethod doc {locals, heap, statics} m := by
  simp only [run,hm,hb]

end Sem.Tv
