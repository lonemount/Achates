import AchatesProof.Tv.CallEntry
import AchatesProof.Tv.ReadBoundary
import AchatesProof.Tv.ResultBoundary
import AchatesProof.Tv.StoreFrame

/-! Call inputs are descriptor values produced by the actual call binder.
The constructor premise uses a building root occurrence, even when the
callee's model receiver is equal to another model value. -/
namespace Sem.Tv
open Ir

theorem call_bind_nil (doc : Doc) (heap : Heap) :
    bindParams doc heap true [] [] = some [] := rfl

theorem call_bind_cons (doc : Doc) (heap : Heap) (p : Param) (ps : List Param)
    (raw value : Val) (vs : List Val) (locals : Locals)
    (ordinary : p.kind = .ordinary) (narrowed : narrow p.ty raw = some value)
    (accepted : accepts doc heap p.ty value = true)
    (tail : bindParams doc heap true ps vs = some locals) :
    bindParams doc heap true (p::ps) (raw::vs) = some ((p.name,value)::locals) := by
  have hm : (p.kind == .marker) = false := by rw [ordinary]; rfl
  simp [bindParams,hm,narrowed,accepted,tail]

theorem call_bind_marker (doc : Doc) (heap : Heap) (p : Param) (ps : List Param)
    (vs : List Val) (locals : Locals) (marker : p.kind = .marker)
    (tail : bindParams doc heap true ps vs = some locals) :
    bindParams doc heap true (p::ps) vs = some locals := by
  have hm : (p.kind == .marker) = true := by rw [marker]; rfl
  simpa only [bindParams,hm,ite_true] using tail

theorem call_entry_bound (doc : Doc) (s : St) (m : Method) (vs : List Val)
    (locals : Locals) (instanceCall : Bool) (instanceOk : isInstance m = some instanceCall)
    (receiver : instanceCall = true → ∃ n, vs.head? = some (.ref (some n)))
    (bound : bindParams doc s.heap true m.params vs = some locals) :
    callEntry doc s m vs = some {locals,heap := s.heap,statics := s.statics} := by
  simp only [callEntry,instanceOk]
  cases instanceCall
  · simp [bound]
  · obtain ⟨n,hn⟩ := receiver rfl
    simp only [hn,bound]
    rfl

theorem call_narrow_reference (ty : Ty) (raw : Val) (n : Nat)
    (reference : ty.isRef = true) (identity : raw = .ref (some n)) :
    narrow ty raw = some raw := by
  cases ty <;> simp_all [Ty.isRef,narrow]

theorem call_narrow_ref (ty : Ty) (raw : Val) (identity : Option Nat)
    (reference : ty.isRef = true) (same : raw = .ref identity) :
    narrow ty raw = some raw := by
  cases ty <;> simp_all [Ty.isRef,narrow]

/-- Descriptor acceptance supplies the raw reference shape even when a
previous call's semantic return value is opaque. No model value is used to
select an identity. -/
theorem call_narrow_accepted_reference (doc : Doc) (heap : Heap) (ty : Ty) (raw : Val)
    (reference : ty.isRef = true) (accepted : accepts doc heap ty raw = true) :
    narrow ty raw = some raw := by
  cases raw <;> cases ty <;> simp_all [Ty.isRef,accepts,narrow]

theorem call_apply_parameter {α F : Type} [Abs α] [Fn F] (fn : α → F)
    (doc : Doc) (m : Method) (e : Entry) (i : Nat) (p : Param) (raw : Val) (a : α)
    (result : JResult (Fn.Result F)) (param : (ordinaryParams m)[i]? = some p)
    (argument : e.args[i]? = some raw) (accepted : accepts doc e.heap p.ty raw = true)
    (row : abstract doc e.heap p.nullable raw (isCtor m && i == 0) = some a)
    (tail : Fn.applyAt (fn a) doc m e (i+1) = some result) :
    Fn.applyAt fn doc m e i = some result := by
  simp [Fn.applyAt,param,argument,accepted,row,tail]

theorem call_apply_result {R : Type} [AbsRes R] (result : JResult R)
    (doc : Doc) (m : Method) (e : Entry) (i : Nat)
    (args : e.args.length = i) (params : (ordinaryParams m).length = i) :
    Fn.applyAt result doc m e i = some result := by
  simp only [Fn.applyAt,args,params,BEq.rfl,Bool.and_self,ite_true]

theorem call_apply_bound {F : Type} [Fn F] (fn : F) (doc : Doc) (id : String)
    (m : Method) (e : Entry) (result : JResult (Fn.Result F))
    (selected : method doc id = some m)
    (applied : Fn.applyAt fn doc m e 0 = some result) :
    Fn.apply fn doc id e = some result := by
  simpa [Fn.apply,selected] using applied

theorem callee_ordinary_entry (doc : Doc) (id : String) (m : Method) (e : Entry)
    (selected : method doc id = some m) (ordinary : isCtor m = false) : ctorEntry doc id e := by
  simp only [ctorEntry,selected,ordinary,Bool.not_false,ite_true]

theorem call_all_nil {α : Type} (predicate : α → Prop) :
    ∀ x ∈ ([] : List α), predicate x := by intro _ h; cases h

theorem call_all_cons {α : Type} (predicate : α → Prop) (x : α) (xs : List α)
    (head : predicate x) (tail : ∀ y ∈ xs, predicate y) :
    ∀ y ∈ x::xs, predicate y := by
  intro y hy
  rcases List.mem_cons.mp hy with he | ht
  · exact he ▸ head
  · exact tail y ht

def CallInputValid {F : Type} [Fn F] (doc : Doc) (state : St) (callee : Method)
    (values : List Val) (fn : F) (op : JResult (Fn.Result F)) (words : List Word := []) : Prop :=
  ∃ entry, callEntry doc state callee values = some entry ∧
    ctorEntry doc callee.id (callInput entry) ∧ A doc callee.id words (callInput entry) ∧
    Fn.apply fn doc callee.id (callInput entry) = some op

theorem callee_inRange (doc : Doc) (id : String) (m : Method) (e : Entry)
    (i : Nat) (p : Param) (value : Val) (selected : method doc id = some m)
    (param : (ordinaryParams m)[i]? = some p)
    (range : match p.ty,value with
      | .Z,.bool _ | .B,.byte _ | .S,.short _ | .C,.char _ => True
      | _,_ => False) (arg : e.args[i]? = some value) : read doc id (.inRange i) e := ⟨m,value,p,selected,arg,param,range⟩

/-- A scalar may have been narrowed at the call. It need not be an
unchanged member of the caller's root list to be separated from a receiver. -/
def CtorArgSafe (doc : Doc) (heap : Heap) (receiver : Val) (n : Nat) (arg : Val) : Prop :=
  ¬ reach heap arg n ∧ ∀ x, fp doc heap receiver x → ¬ fp doc heap arg x

theorem ctorArg_scalar (doc : Doc) (heap : Heap) (receiver : Val) (n : Nat) (arg : Val)
    (scalar : scalarValue arg = true) : CtorArgSafe doc heap receiver n arg := by
  have noReach := scalar_noReach heap arg scalar
  exact ⟨noReach n,fun x _ other => noReach x other.1⟩

theorem ctorArg_root {doc : Doc} {caller : String} {outer : Entry}
    {receiver : Option Nat} {heap : Heap} {statics : Statics} {roots : List LiveRoot}
    (forest : Forest doc caller outer receiver heap statics roots)
    (i j : Nat) (r q : LiveRoot) (n : Nat)
    (left : roots[i]? = some r) (right : roots[j]? = some q) (different : i ≠ j)
    (building : r.building = true) (identity : r.value = .ref (some n)) :
    CtorArgSafe doc heap r.value n q.value := by
  have apart := forest.apart_at i j r q left right different
  exact ⟨apart.2.1 building n identity,apart.1⟩

/-- A value below an argument root is as separate from the receiver as the root. -/
theorem ctorArg_reached {doc : Doc} {heap : Heap} {receiver : Val} {n : Nat} {root arg : Val}
    (safe : CtorArgSafe doc heap receiver n root) (reached : ∀ x, reach heap arg x → reach heap root x) :
    CtorArgSafe doc heap receiver n arg :=
  ⟨fun h => safe.1 (reached n h),fun x hx other => safe.2 x hx ⟨reached x other.1,other.2⟩⟩

/-- Select the receiver by its occurrence. Ordinary argument certificates
may refer to roots in any order and include freshly narrowed scalars. -/
theorem callee_ctorEntry_at {doc : Doc} {caller : String} {outer : Entry}
    {receiver : Option Nat} {heap : Heap} {statics : Statics} {roots : List LiveRoot}
    (forest : Forest doc caller outer receiver heap statics roots)
    (id : String) (m : Method) (e : Entry) (r : LiveRoot) (n : Nat)
    (actual : String) (fs : List (InstanceKey × Val))
    (method : Sem.method doc id = some m) (ctor : isCtor m = true)
    (entryHeap : e.heap = heap) (entryStatics : e.statics = statics)
    (member : r ∈ roots) (argument : e.args[0]? = some r.value)
    (building : r.building = true) (identity : r.value = .ref (some n))
    (stored : heap.get n = some (.obj actual fs))
    (cls : subclass doc actual (methodClass m) = some true)
    (others : ∀ v ∈ e.args.drop 1, CtorArgSafe doc heap r.value n v)
    (reads : ∀ key ∈ Sem.reads doc id, key ∈ Sem.reads doc caller) : ctorEntry doc id e := by
  simp only [ctorEntry,method,ctor,Bool.not_true,Bool.false_eq_true,ite_false]
  refine ⟨n,actual,fs,argument.trans (congrArg some identity),?_,cls,?_,?_,?_,?_,?_⟩
  · rw [entryHeap]; exact stored
  · rw [entryHeap]; exact fun v hv => (others v hv).1
  · rw [entryHeap,entryStatics]
    intro ⟨key,hkey,v,hv,hr⟩
    exact forest.buildingSlots r member building n identity ⟨key,reads key hkey,v,hv,hr⟩
  · rw [entryHeap,← identity]; exact forest.trees r member
  · rw [entryHeap,← identity]; exact fun v hv => (others v hv).2
  · rw [entryHeap,entryStatics,← identity]
    intro x hx ⟨key,hkey,v,hv,hr⟩
    exact forest.slots r member x hx ⟨key,reads key hkey,v,hv,hr⟩

end Sem.Tv
