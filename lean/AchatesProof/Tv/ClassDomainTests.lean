import AchatesExec.Sem
import AchatesProof.Tv.ClassFacts

namespace Sem.Tv.ClassDomainTests
open Ir

def base : String := "probe.UnknownParentInputs"
def child : String := "probe.UnknownParentInputs$Child"
def holder : String := "probe.Holder"
def ignoreId : String := "probe.UnknownParentInputs#f(Lprobe/UnknownParentInputs;)I"
def readId : String := "probe.UnknownParentInputs#read(Lprobe/UnknownParentInputs;)I"
def doc : Doc := {
  classes := [
    {name := base, kind := "class", super := "java.util.ArrayList", fields := [{name := "value", ty := .I}]},
    {name := child, kind := "final", super := base},
    {name := holder, kind := "final", fields := [{name := "child", ty := .cls base}]},
    {name := "probe.Other", kind := "final"}],
  methods := [.lifted {
    id := ignoreId, params := [{name := "x", ty := .cls base}], ret := {ty := .I},
    body := [.ret (some (.const .I "0"))]}, .lifted {
    id := readId, params := [{name := "x", ty := .cls base}], ret := {ty := .I},
    locals := [{name := "v", ty := .I}], body := [
      .checkNonnull (.local "x"),
      .assign "v" (.load (.field (.local "x") base "value")),
      .ret (some (.load (.local "v")))]}] }

def heap : Heap := {next := 2, objs := [
  (0,.obj child [((base,"value"),.int 7#32)]),
  (1,.obj holder [((holder,"child"),.ref none)])]}
def state : St := {heap, locals := [("x",.ref (some 0)),("holder",.ref (some 1))]}

-- A null value/default needs the known type, not its ancestor layout.
example : accepts doc {} (.cls base) (.ref none) = true := by decide
example : zero doc (.cls base) = some (.ref none) := by decide
example : evalConst doc (.cls base) "null" = some (.ref none) := by decide
example : bindParams doc {} false [{name := "x", ty := .cls base}] [.ref none] =
    some [("x",.ref none)] := by decide
example : returnOk doc {} {id := "return", ret := {ty := .cls base}} (some (.ref none)) = true := by decide

-- The known prefix suffices; uncertainty before the target stays unknown.
example : subclass doc base base = some true := by decide
example : subclass doc child base = some true := by decide
example : subclass doc child "probe.Other" = none := by decide
example : accepts doc heap (.cls base) (.ref (some 0)) = true := by decide
example : accepts doc heap (.cls "probe.Other") (.ref (some 0)) = false := by decide

#guard readPlace doc state (.field (.local "x") base "value") == some (.int 7#32)
#guard (storePlace doc state (.field (.local "holder") holder "child") (.ref none)).isSome
#guard (allocObject doc holder {}).isSome

-- Missing ancestor records retain the real known-prefix heap in the
-- theorem's domain. No declaration is invented for the missing ancestor.
example : fieldsOf doc child = none := by decide
theorem prefix_heap_typed : heap.typed doc := by
  refine ⟨by decide,?_⟩
  intro n obj member
  simp only [heap,List.mem_cons,List.not_mem_nil,or_false,Prod.mk.injEq] at member
  rcases member with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · refine ⟨by decide,Or.inr ⟨rfl,?_⟩⟩
    intro k n impossible
    simp [lookup] at impossible
  · refine ⟨by decide,Or.inl ⟨[((holder,"child"),{name := "child",ty := .cls base})],rfl,rfl,?_⟩⟩
    intro k f member
    simp only [List.mem_singleton,Prod.mk.injEq] at member
    obtain ⟨rfl,rfl⟩ := member
    exact ⟨.ref none,rfl,by decide⟩

-- An interface may contain an object whose own class has no record.
-- Its reference fields retain provenance; an unknown layout never licenses
-- a dangling identity or suppresses a stored reference edge.
def foreignHeap : Heap := {next := 2,objs := [
  (0,.obj "outside.Foreign" [(("outside.Foreign","a"),.ref (some 1))]),
  (1,.arr .I (.i ⟨[],by decide⟩))]}

theorem foreign_heap_typed : foreignHeap.typed doc := by
  refine ⟨by decide,?_⟩
  intro n obj member
  simp only [foreignHeap,List.mem_cons,List.not_mem_nil,or_false,Prod.mk.injEq] at member
  rcases member with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · refine ⟨by decide,Or.inr ⟨rfl,?_⟩⟩
    intro key n slot
    have same : n = 1 := by
      have row : ("outside.Foreign","a") = key ∧ 1 = n := by
        simpa [lookup] using slot
      exact row.2.symm
    subst n
    exact ⟨_,rfl⟩
  · exact ⟨by decide,rfl,by simp [Arr.values]⟩

example : ¬({next := 1,objs := [(0,.obj "outside.Foreign"
    [(("outside.Foreign","a"),.ref (some 1))])]} : Heap).typed doc := by
  intro typed
  have row := (typed.2 0 (.obj "outside.Foreign" [(("outside.Foreign","a"),.ref (some 1))])
    (List.mem_cons_self)).2
  rcases row with ⟨decls,selected,_⟩ | ⟨_,located⟩
  · change (none : Option (List (InstanceKey × Field))) = some decls at selected
    cases selected
  · obtain ⟨obj,stored⟩ := located ("outside.Foreign","a") 1 rfl
    change none = some obj at stored
    cases stored

def holderHeap : Heap := {next := 1, objs := [(0,.obj holder [((holder,"child"),.ref none)])]}
example : holderHeap.typed doc := by
  refine ⟨by decide,?_⟩
  intro n obj member
  change (n,obj) ∈ [(0,Obj.obj holder [((holder,"child"),.ref none)])] at member
  simp only [List.mem_singleton,Prod.mk.injEq] at member
  obtain ⟨rfl,rfl⟩ := member
  refine ⟨by decide,Or.inl ⟨[((holder,"child"),{name := "child",ty := .cls base})],rfl,rfl,?_⟩⟩
  intro k f member
  simp only [List.mem_singleton,Prod.mk.injEq] at member
  obtain ⟨rfl,rfl⟩ := member
  exact ⟨.ref none,rfl,by decide⟩

-- The proof-side cached equation uses the same partial-chain semantics.
open Lean Meta Elab Tactic in
example : subclass doc child base = some true := by
  run_tac
    let goal ← getMainGoal
    let args := (← goal.getType).getAppArgs
    let (value,proof) ← AchatesProof.Tv.ClassFacts.equation args[1]!
    unless ← isDefEq value args[2]! do throwError "cached subclass value differs"
    goal.assign proof
    replaceMainGoal []

-- Executable comparison with the JVM driver: f(null) and read(new Child()).
def results : IO Unit := do
  for (id,args,h) in [(ignoreId,[Val.ref none],({} : Heap)), (readId,[.ref (some 0)],heap)] do
    match run doc id args h with
    | .ok (.fine (_,_,some (.int n))) => IO.println n.toNat
    | _ => throw (IO.userError "class-domain run did not return an int")
end Sem.Tv.ClassDomainTests
