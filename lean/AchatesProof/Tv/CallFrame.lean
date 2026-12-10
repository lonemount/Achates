import AchatesProof.Tv.Value

/-! Call-frame transport for retained roots, including their shared immutable
descendants. The executable call frame and the callee's `keepsReads` are
separate inputs: agreement on returned model components cannot replace them. -/
namespace Sem.Tv
open Ir

/-- Extract the value-object clause with the receiver determined by the
actual method and entry row. An ordinary callee has no receiver exception. -/
theorem call_keepsValues (doc : Doc) (id : String) (e : Entry) (after : Heap)
    (st : Statics) (result : Option Val) (receiver : Option Nat)
    (keeps : keepsReads doc id e (.ok (.fine (after,st,result))))
    (hc : ∀ m, method doc id = some m → isCtor m = true →
      ∃ n, receiver = some n ∧ e.args[0]? = some (.ref (some n))) :
    KeepsValues doc e.heap receiver after := by
  intro n cls fs ho hv hr
  apply keeps.2 n cls fs ho hv
  intro m hm ctor eq
  obtain ⟨actual,hreceiver,harg⟩ := hc m hm ctor
  have hn : actual = n := Option.some.inj (Val.ref.inj (Option.some.inj (harg.symm.trans eq)))
  subst actual
  exact hr hreceiver

/-- A located identity outside the callee's arguments is preserved by its
read-slot clause when read, and by the executor's frame otherwise. -/
theorem call_outside_arguments (doc : Doc) (id : String) (e : Entry) (after : Heap)
    (st : Statics) (result : Option Val)
    (keeps : keepsReads doc id e (.ok (.fine (after,st,result))))
    (outside : HeapFrame e.heap after (fun n =>
      (∃ obj, e.heap.get n = some obj) ∧
      (∀ v ∈ e.args, ¬ reach e.heap v n) ∧ ¬ slotReach doc id e.heap e.statics n))
    (n : Nat) (stored : ∃ obj, e.heap.get n = some obj)
    (hn : ∀ v ∈ e.args, ¬ reach e.heap v n) : after.get n = e.heap.get n := by
  by_cases hs : slotReach doc id e.heap e.statics n
  · exact keeps.1 n hs hn
  · exact outside n ⟨stored,hn,hs⟩

/-- Full object equality on a retained root, even where it and an argument
share value objects. The excepted constructor receiver must be unreachable
from that retained root, just as the building-root relation requires. -/
theorem call_root_frame (doc : Doc) (id : String) (e : Entry) (after : Heap)
    (st : Statics) (result : Option Val) (receiver : Option Nat) (root : Val)
    (keeps : keepsReads doc id e (.ok (.fine (after,st,result))))
    (hc : ∀ m, method doc id = some m → isCtor m = true →
      ∃ n, receiver = some n ∧ e.args[0]? = some (.ref (some n)))
    (outside : HeapFrame e.heap after (fun n =>
      (∃ obj, e.heap.get n = some obj) ∧
      (∀ v ∈ e.args, ¬ reach e.heap v n) ∧ ¬ slotReach doc id e.heap e.statics n))
    (located : Located e.heap root)
    (apart : ∀ v ∈ e.args, ∀ n, fp doc e.heap root n → ¬ fp doc e.heap v n)
    (notReceiver : ∀ n, reach e.heap root n → receiver ≠ some n) :
    HeapFrame e.heap after (reach e.heap root) := by
  intro n hn
  by_cases args : ∃ v ∈ e.args, reach e.heap v n
  · obtain ⟨v,hv,reach⟩ := args
    obtain ⟨obj,ho⟩ := located n hn
    have nonmutable : ¬ MutableAt doc e.heap n := fun hm => apart v hv n ⟨hn,hm⟩ ⟨reach,hm⟩
    cases obj with
    | arr elem a => exact False.elim (nonmutable (by simp only [MutableAt,ho]))
    | obj cls fs =>
      have value : valueClass doc cls = true := by
        cases he : valueClass doc cls
        · exact False.elim (nonmutable (by simp only [MutableAt,ho,he]))
        · rfl
      exact call_keepsValues doc id e after st result receiver keeps hc n cls fs ho value (notReceiver n hn)
  · apply call_outside_arguments doc id e after st result keeps outside n (located n hn)
    intro v hv hr
    exact args ⟨v,hv,hr⟩

/-- A constructor called by the current activation writes only a fresh value
object or the activation's own excepted receiver. This transports its existing
entry-value preservation clause without treating a model row as an identity. -/
theorem keepsValues_call (doc : Doc) (entry before after : Heap)
    (outerReceiver receiver : Option Nat)
    (prior : KeepsValues doc entry outerReceiver before)
    (callee : KeepsValues doc before receiver after)
    (freshOrOwn : ∀ n, receiver = some n → entry.get n = none ∨ outerReceiver = some n) :
    KeepsValues doc entry outerReceiver after := by
  intro n cls fs ho hv hr
  have old := prior n cls fs ho hv hr
  have except : receiver ≠ some n := by
    intro he
    rcases freshOrOwn n he with fresh | own
    · rw [ho] at fresh; cases fresh
    · exact hr own
  exact (callee n cls fs (old.trans ho) hv except).trans old

end Sem.Tv
