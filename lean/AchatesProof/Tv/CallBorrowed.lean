import AchatesProof.Tv.CallInput
import AchatesProof.Tv.ArrayParent

/-! A call may borrow a descendant of a live caller root. Its argument
assumptions follow the actual reach inclusion and typed immutable layout;
neither a model snapshot nor a new root occurrence supplies them. -/
namespace Sem.Tv
open Ir

theorem tree_of_subreach (doc : Doc) (h : Heap) (root raw : Val)
    (typed : h.typed doc) (layout : valueLayout doc = true)
    (tree : Tree doc h root) (sub : ∀ n, reach h raw n → reach h root n) :
    Tree doc h raw := by
  have footprint : ∀ n, fp doc h raw n → fp doc h root n :=
    fun n hn => ⟨sub n hn.1,hn.2⟩
  refine ⟨fun a b x s t ha hb hx =>
    tree.1 a b x s t (footprint a ha) (footprint b hb) (footprint x hx),?_⟩
  intro a slot child identity ha edge
  subst raw
  cases root <;> try exact False.elim (sub a ha.1)
  case ref address =>
    cases address with
    | none => exact False.elim (sub a ha.1)
    | some parent =>
      obtain ⟨tail,fromChild⟩ := mutablePath_of_reach doc h child a typed layout ha.1 ha.2
      obtain ⟨initial,toChild⟩ := mutablePath_of_reach doc h parent child typed layout
        (sub child Reach.refl) fromChild.mutableRoot
      have cycle := (toChild.trans fromChild).step slot edge fromChild.mutableRoot
      have lengths := congrArg List.length (Tree.path_unique tree toChild cycle)
      simp only [List.length_append,List.length_singleton] at lengths
      omega

theorem call_reference_nonnull (raw : Val) (n : Nat) (identity : raw = .ref (some n)) :
    raw ≠ .ref none := by
  rw [identity]
  intro impossible
  cases impossible

theorem callee_path_nonnull {doc : Doc} {caller : String} {outer : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc caller outer receiver h st roots)
    {index : Nat} {root : LiveRoot} {raw : Val}
    (path : RootPath doc h roots index root raw)
    (id : String) (m : Method) (e : Entry) (i : Nat) (p : Param)
    (selected : method doc id = some m) (param : (ordinaryParams m)[i]? = some p)
    (heap : e.heap = h) (argument : e.args[i]? = some raw)
    (nonnull : raw ≠ .ref none) (built : root.building = false) :
    read doc id (.nonnull i) e := by
  refine ⟨m,raw,p,selected,argument,param,Or.inr nonnull,?_⟩
  rw [heap]
  exact fun n hn => rootReady_nonnull doc h root
    (forest.ready root (List.mem_of_getElem? path.occurrence)) built n (path.reached n hn)

theorem callee_path_unshared {doc : Doc} {caller : String} {outer : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc caller outer receiver h st roots)
    {index : Nat} {root : LiveRoot} {raw : Val}
    (path : RootPath doc h roots index root raw)
    (id : String) (e : Entry) (i : Nat)
    (heap : e.heap = h) (statics : e.statics = st) (argument : e.args[i]? = some raw)
    (typed : h.typed doc) (layout : valueLayout doc = true)
    (reads : ∀ key ∈ Sem.reads doc id, key ∈ Sem.reads doc caller) :
    read doc id (.unshared i) e := by
  have member := List.mem_of_getElem? path.occurrence
  refine ⟨raw,argument,?_,?_⟩
  · rw [heap]
    exact tree_of_subreach doc h root.value raw typed layout (forest.trees root member) path.reached
  · rw [heap,statics]
    intro n hn ⟨key,hkey,v,hv,hr⟩
    exact forest.slots root member n ⟨path.reached n hn.1,hn.2⟩
      ⟨key,reads key hkey,v,hv,hr⟩

theorem callee_path_disjoint {doc : Doc} {caller : String} {outer : Entry}
    {receiver : Option Nat} {h : Heap} {st : Statics} {roots : List LiveRoot}
    (forest : Forest doc caller outer receiver h st roots)
    {a b : Nat} {ra rb : LiveRoot} {va vb : Val}
    (left : RootPath doc h roots a ra va) (right : RootPath doc h roots b rb vb)
    (id : String) (e : Entry) (i j : Nat)
    (heap : e.heap = h) (argA : e.args[i]? = some va) (argB : e.args[j]? = some vb)
    (different : a ≠ b) : read doc id (.disjoint i j) e := by
  refine ⟨va,vb,argA,argB,?_⟩
  rw [heap]
  intro n hn hm
  exact (forest.apart_at a b ra rb left.occurrence right.occurrence different).1 n
    ⟨left.reached n hn.1,hn.2⟩ ⟨right.reached n hm.1,hm.2⟩

/-- Two arguments are disjoint when either reaches only immutable value
objects: such a value has no footprint. -/
theorem callee_disjoint_immutable {doc : Doc} {h : Heap} (id : String) (e : Entry) (i j : Nat)
    (va vb : Val) (heap : e.heap = h) (argA : e.args[i]? = some va) (argB : e.args[j]? = some vb)
    (immutable : ImmutableReach doc h va ∨ ImmutableReach doc h vb) : read doc id (.disjoint i j) e := by
  refine ⟨va,vb,argA,argB,?_⟩
  rw [heap]
  intro n hn hm
  rcases immutable with hi | hi
  · exact hi.no_fp n hn
  · exact hi.no_fp n hm

end Sem.Tv
