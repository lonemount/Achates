import AchatesProof.Tv.ExecutorInvariant
import AchatesProof.Tv.CallFrame
import AchatesProof.Tv.Access

namespace Sem.Tv
open Ir

/-- Read a protected original-heap region from the shared executor invariant.
All node obligations come from the finite graph certificate. This adds no
premise to `Sem.tv` and assumes no postcondition of the actual execution. -/
theorem executor_frame (doc : Doc) (covered : Method → Prop)
    (inv : Method → St → Prop)
    (returned : Method → Heap → Statics → Option Val → Prop)
    (closed : ∀ m, covered m → InvariantMethod doc covered inv returned m)
    (m : Method) (s : St) (hc : covered m) (hi : inv m s)
    (original : Heap) (scope : Nat → Prop)
    (extract : ∀ after, inv m after → HeapFrame original after.heap scope)
    (heap : Heap) (statics : Statics) (value : Option Val)
    (run : runMethod doc s m = .ok (.fine (heap,statics,value))) :
    HeapFrame original heap scope := by
  obtain ⟨⟨locals,hstate⟩,_⟩ :=
    executor_method_invariant doc covered inv returned closed m s hc hi heap statics value run
  exact extract ⟨locals,heap,statics⟩ hstate

/-- Retained roots use the executor frame for identities outside arguments
and read slots, and the callee's actual `keepsReads` for shared value objects.
Full reach is preserved, including the immutable portion of each root. -/
theorem call_root_frame_executor (doc : Doc) (id : String) (e : Entry)
    (covered : Method → Prop) (inv : Method → St → Prop)
    (returned : Method → Heap → Statics → Option Val → Prop)
    (closed : ∀ m, covered m → InvariantMethod doc covered inv returned m)
    (m : Method) (s : St) (hc : covered m) (hi : inv m s)
    (extract : ∀ after, inv m after → HeapFrame e.heap after.heap (fun n =>
      (∃ obj, e.heap.get n = some obj) ∧
      (∀ v ∈ e.args, ¬ reach e.heap v n) ∧ ¬ slotReach doc id e.heap e.statics n))
    (heap : Heap) (statics : Statics) (value : Option Val)
    (run : runMethod doc s m = .ok (.fine (heap,statics,value)))
    (receiver : Option Nat) (root : Val)
    (keeps : keepsReads doc id e (.ok (.fine (heap,statics,value))))
    (ctor : ∀ callee, method doc id = some callee → isCtor callee = true →
      ∃ n, receiver = some n ∧ e.args[0]? = some (.ref (some n)))
    (located : Located e.heap root)
    (apart : ∀ v ∈ e.args, ∀ n, fp doc e.heap root n → ¬ fp doc e.heap v n)
    (notReceiver : ∀ n, reach e.heap root n → receiver ≠ some n) :
    HeapFrame e.heap heap (reach e.heap root) :=
  call_root_frame doc id e heap statics value receiver root keeps ctor
    (executor_frame doc covered inv returned closed m s hc hi e.heap _ extract heap statics value run)
    located apart notReceiver

end Sem.Tv
