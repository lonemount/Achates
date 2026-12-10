import AchatesProof.Tv.CallEntry
import AchatesProof.Tv.CallFrame

/-! Reconstruct the callee's and caller's forests from the actual successful
boundary. Shape supplies occurrence separation; readiness and read-slot
separation remain explicit heap obligations of the walk. -/
namespace Sem.Tv
open Ir

/-- Read slots may share immutable objects with arguments. Their full stored
objects are still preserved: the read-slot clause handles identities outside
arguments, and the value clause handles any shared identity. -/
theorem call_read_slots_frame (doc : Doc) (id : String) (e : Entry)
    (heap : Heap) (statics : Statics) (value : Option Val) (receiver : Option Nat)
    (keeps : keepsReads doc id e (.ok (.fine (heap,statics,value))))
    (ctor : ∀ m, method doc id = some m → isCtor m = true →
      ∃ n, receiver = some n ∧ e.args[0]? = some (.ref (some n)))
    (located : SlotsLocated doc id e.heap e.statics)
    (apart : ∀ v ∈ e.args, ∀ n, fp doc e.heap v n → ¬ slotReach doc id e.heap e.statics n)
    (receiverApart : ∀ n, receiver = some n → ¬ slotReach doc id e.heap e.statics n) :
    HeapFrame e.heap heap (slotReach doc id e.heap e.statics) := by
  intro n hn
  by_cases args : ∃ v ∈ e.args, reach e.heap v n
  · obtain ⟨v,hv,hr⟩ := args
    obtain ⟨key,hkey,root,hroot,hreach⟩ := hn
    obtain ⟨obj,ho⟩ := located n ⟨key,hkey,root,hroot,hreach⟩
    have slot : slotReach doc id e.heap e.statics n := ⟨key,hkey,root,hroot,hreach⟩
    have nonmutable : ¬ MutableAt doc e.heap n := fun hm => apart v hv n ⟨hr,hm⟩ slot
    cases obj with
    | arr elem a => exact False.elim (nonmutable (by simp only [MutableAt,ho]))
    | obj cls fs =>
      have immutable : valueClass doc cls = true := by
        cases hc : valueClass doc cls
        · exact False.elim (nonmutable (by simp only [MutableAt,ho,hc]))
        · rfl
      exact call_keepsValues doc id e heap statics value receiver keeps ctor n cls fs ho immutable
        (fun eq => receiverApart n eq slot)
  · exact keeps.1 n hn (by intro v hv hr; exact args ⟨v,hv,hr⟩)

/-- The completed constructor receiver is an ordinary result root. Its
placeholder exemption is removed, and the raw void return is ignored. -/
theorem forest_call_exit (doc : Doc) (id : String) (m : Method) (e : Entry)
    (heap : Heap) (statics : Statics) (value : Option Val) (receiver : Option Nat)
    (roots : List LiveRoot) (_hm : method doc id = some m)
    (keeps : keepsReads doc id e (.ok (.fine (heap,statics,value))))
    (ctor : ∀ callee, method doc id = some callee → isCtor callee = true →
      ∃ n, receiver = some n ∧ e.args[0]? = some (.ref (some n)))
    (shaped : shape doc m e heap statics (if isCtor m then e.args[0]? else value))
    (rows : roots.map LiveRoot.value = declaredArgs m e ++
      (if isCtor m then e.args[0]? else value).toList)
    (built : ∀ r ∈ roots, r.building = false)
    (ready : ∀ r ∈ roots, RootReady doc heap r)
    (slots : ∀ r ∈ roots, ∀ n, fp doc heap r.value n → ¬ slotReach doc id heap statics n) :
    Forest doc id e receiver heap statics roots := by
  have trees : ∀ r ∈ roots, Tree doc heap r.value := by
    intro r hr
    exact shaped.1 r.value (rows ▸ List.mem_map.mpr ⟨r,hr,rfl⟩)
  have pair : roots.Pairwise (fun a b => ∀ n, fp doc heap a.value n → ¬ fp doc heap b.value n) := by
    exact (List.pairwise_map (f := LiveRoot.value)).mp (rows.symm ▸ shaped.2.1)
  refine ⟨trees,?_,slots,ready,?_,?_,?_,call_keepsValues doc id e heap statics value receiver keeps ctor⟩
  · exact pair.imp_of_mem fun ha hb apart => ⟨apart,
      by simp only [built _ ha,Bool.false_eq_true,false_implies],
      by simp only [built _ hb,Bool.false_eq_true,false_implies]⟩
  · intro r hr hb; simp only [built r hr,Bool.false_eq_true] at hb
  · intro r hr hb; simp only [built r hr,Bool.false_eq_true] at hb
  · intro n hn; exact keeps.1 n hn.1 hn.2

/-- Compose the caller's entry-value clause with the callee's actual receiver
exception. The protected reads and retained roots are framed independently;
agreement of the model rows cannot justify those object equalities. -/
theorem Forest.call_retained {doc : Doc} {id : String} {outer : Entry}
    {outerReceiver : Option Nat} {before after : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc id outer outerReceiver before st roots)
    (callee : String) (e : Entry) (value : Option Val) (receiver : Option Nat)
    (entryHeap : e.heap = before)
    (keeps : Sem.keepsReads doc callee e (.ok (.fine (after,st,value))))
    (ctor : ∀ m, method doc callee = some m → isCtor m = true →
      ∃ n, receiver = some n ∧ e.args[0]? = some (.ref (some n)))
    (rootFrames : ∀ r ∈ roots, HeapFrame before after (reach before r.value))
    (slotFrame : HeapFrame before after (slotReach doc id before st))
    (readFrame : HeapFrame before after (fun n => slotReach doc id outer.heap outer.statics n ∧
      ∀ v ∈ outer.args, ¬ reach outer.heap v n))
    (freshOrOwn : ∀ n, receiver = some n → outer.heap.get n = none ∨ outerReceiver = some n) :
    Forest doc id outer outerReceiver after st roots := by
  have calleeValues := call_keepsValues doc callee e after st value receiver keeps ctor
  rw [entryHeap] at calleeValues
  have composed := keepsValues_call doc outer.heap before after outerReceiver receiver
    forest.values calleeValues freshOrOwn
  apply forest.frame rootFrames slotFrame readFrame
  intro n cls fs ho hv hr
  exact (composed n cls fs ho hv hr).trans (forest.values n cls fs ho hv hr).symm

end Sem.Tv
