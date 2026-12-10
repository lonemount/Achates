import AchatesProof.Tv.Entry
import AchatesProof.Tv.Allocation

/-! Successful heap facts exported by the checked directional callee walk.
These are internal certificates, with the same public agreement relation.
Neither a model row nor a successful model result proves heap typing. -/
namespace Sem.Tv.Reference
open Ir

def HeapResultRel {F : Type} [Fn F] (doc : Doc) (id : String) (writes : List Nat)
    (entry : Entry) (out : Out (Heap × Statics × Option Val)) (model : Fn.Result F) : Prop :=
  ResultRel (F := F) doc id writes entry out model ∧ match out with
    | .fine (heap,_,_) => heap.typed doc ∧ DomainExtends entry.heap heap
    | .stuck => False

def EntryHeapSimulations {F : Type} [Fn F] (doc : Doc) (id : String) (fn : F)
    (writes : List Nat) (ws : List Word) : Prop :=
  ∀ e, A doc id ws e → ctorEntry doc id e → Heap.typed doc e.heap →
    ∀ result, Fn.apply fn doc id e = some result →
    Simulates .forward (HeapResultRel (F := F) doc id writes e)
      (run doc id e.args e.heap e.statics) result ∧
    Simulates .backward (HeapResultRel (F := F) doc id writes e)
      (run doc id e.args e.heap e.statics) result

def EntryHeapSimulation {F : Type} [Fn F] (direction : Direction)
    (doc : Doc) (id : String) (fn : F) (writes : List Nat) (ws : List Word) : Prop :=
  ∀ e, A doc id ws e → ctorEntry doc id e → Heap.typed doc e.heap →
    ∀ result, Fn.apply fn doc id e = some result →
    Simulates direction (HeapResultRel (F := F) doc id writes e)
      (run doc id e.args e.heap e.statics) result

theorem entryHeapSimulations_of_directions {F : Type} [Fn F]
    (doc : Doc) (id : String) (fn : F) (writes : List Nat) (ws : List Word)
    (forward : EntryHeapSimulation .forward doc id fn writes ws)
    (backward : EntryHeapSimulation .backward doc id fn writes ws) :
    EntryHeapSimulations doc id fn writes ws :=
  fun entry assumed ready typed result applied =>
    ⟨forward entry assumed ready typed result applied,
      backward entry assumed ready typed result applied⟩

theorem simulates_weaken {A B : Type} (direction : Direction) (strong weak : A → B → Prop)
    (sem : JResult A) (model : JResult B) (imp : ∀ a b, strong a b → weak a b)
    (proof : Simulates direction strong sem model) : Simulates direction weak sem model := by
  cases direction with
  | forward =>
    refine ⟨?_,proof.2⟩
    intro a ha
    obtain ⟨b,hb,related⟩ := proof.1 a ha
    exact ⟨b,hb,imp a b related⟩
  | backward =>
    refine ⟨?_,proof.2⟩
    intro b hb
    obtain ⟨a,ha,related⟩ := proof.1 b hb
    exact ⟨a,ha,imp a b related⟩

/-- The strong certificate exports ordinary agreement and facts about the
actual successful execution, independently of its returned model value. -/
theorem entryHeapSimulations_call {F : Type} [Fn F] (doc : Doc) (id : String)
    (fn : F) (writes : List Nat) (ws : List Word) (callee : Method) (s entry : St)
    (values : List Val) (result : JResult (Fn.Result F))
    (certificate : EntryHeapSimulations doc id fn writes ws)
    (selected : findMethod doc id = some (.lifted callee))
    (bound : callEntry doc s callee values = some entry)
    (assumed : A doc id ws (callInput entry)) (ctor : ctorEntry doc id (callInput entry))
    (typed : Heap.typed doc (callInput entry).heap)
    (applied : Fn.apply fn doc id (callInput entry) = some result) :
    (Simulates .forward (ResultRel (F := F) doc id writes (callInput entry))
        (runMethod doc entry callee) result ∧
      Simulates .backward (ResultRel (F := F) doc id writes (callInput entry))
        (runMethod doc entry callee) result) ∧
    (∀ heap statics value, runMethod doc entry callee = .ok (.fine (heap,statics,value)) →
      heap.typed doc ∧ DomainExtends (callInput entry).heap heap) := by
  have pair := certificate (callInput entry) assumed ctor typed result applied
  dsimp only [callInput] at pair
  rw [call_run_bound doc id callee s entry values selected bound] at pair
  refine ⟨⟨simulates_weaken .forward _ _ _ _ (fun _ _ related => related.1) pair.1,
    simulates_weaken .backward _ _ _ _ (fun _ _ related => related.1) pair.2⟩,?_⟩
  intro heap statics value execution
  obtain ⟨_,_,related⟩ := pair.1.1 _ execution
  exact related.2

end Sem.Tv.Reference
