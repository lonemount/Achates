import AchatesExec.Sem
namespace Sem.Tv.DomainTests
open Sem Sem.Ir
-- An interface parameter can contain an implementing class; the IR has no
-- implements list and section 1 expressly does not require a superclass test.
def doc : Doc := {
  classes := [{ name := "review.InterfaceInputs$I", kind := "interface" }, { name := "review.InterfaceInputs$C", kind := "final" }]
  methods := [.lifted {
    id := "review.InterfaceInputs#f(Lreview/InterfaceInputs$I;)I",
    params := [{name := "x", ty := .cls "review.InterfaceInputs$I"}], ret := {ty := .I},
    body := [.ret (some (.const .I "0"))] }] }
def heap : Heap := {next := 1, objs := [(0, .obj "review.InterfaceInputs$C" [])]}
def id : String := "review.InterfaceInputs#f(Lreview/InterfaceInputs$I;)I"

def interfaceTy : Ty := .cls "review.InterfaceInputs$I"

example : accepts doc heap interfaceTy (.ref (some 0)) = true := by decide
example : accepts doc heap interfaceTy (.ref none) = true := by decide
example : accepts doc heap interfaceTy (.ref (some 1)) = false := by decide
example : accepts doc {next := 1, objs := [(0, .arr .I (.i ⟨[], by decide⟩))]}
    interfaceTy (.ref (some 0)) = false := by decide
example : accepts doc heap (.cls "review.InterfaceInputs$C") (.ref (some 0)) = true := by decide
example : bindParams doc heap false [{name := "x", ty := interfaceTy}] [.ref (some 0)] =
    some [("x", .ref (some 0))] := by decide
example : returnOk doc {heap} {id := "return", ret := {ty := interfaceTy}} (some (.ref (some 0))) =
    true := by decide

-- The same value check is shared by interface fields, stores and returns.
def fieldDoc : Doc := {doc with classes := doc.classes ++
  [{name := "review.Holder", kind := "final", fields := [{name := "x", ty := interfaceTy}]}]}
def fieldHeap : Heap := {next := 2, objs :=
  [(1, .obj "review.Holder" [(("review.Holder", "x"), .ref none)]),
   (0, .obj "review.InterfaceInputs$C" [])]}
def fieldState : St := {heap := fieldHeap, locals := [("box", .ref (some 1))]}
def fieldPlace : Place := .field (.local "box") "review.Holder" "x"
#guard readPlace fieldDoc fieldState fieldPlace == some (.ref none)
#guard ((storePlace fieldDoc fieldState fieldPlace (.ref (some 0))).bind
    (fun s => readPlace fieldDoc s fieldPlace)) == some (.ref (some 0))
#guard (storePlace fieldDoc fieldState fieldPlace (.ref (some 2))).isNone

-- Heap typing uses the same interface-value rule, even when the stored
-- object's superclass chain does not mention the interface.
def nonnullFieldHeap : Heap := {fieldHeap with objs :=
  [(1,.obj "review.Holder" [(("review.Holder","x"),.ref (some 0))]),
   (0,.obj "review.InterfaceInputs$C" [])]}
example : nonnullFieldHeap.typed fieldDoc := by
  refine ⟨by decide,?_⟩
  intro n obj member
  change (n,obj) ∈ [(1,Obj.obj "review.Holder" [(("review.Holder","x"),.ref (some 0))]),
    (0,Obj.obj "review.InterfaceInputs$C" [])] at member
  simp only [List.mem_cons,List.not_mem_nil,or_false,Prod.mk.injEq] at member
  rcases member with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · refine ⟨by decide,Or.inl ⟨[(("review.Holder","x"),{name := "x",ty := interfaceTy})],rfl,rfl,?_⟩⟩
    intro k f member
    simp only [List.mem_singleton,Prod.mk.injEq] at member
    obtain ⟨rfl,rfl⟩ := member
    exact ⟨.ref (some 0),rfl,by decide⟩
  · refine ⟨by decide,Or.inl ⟨[],rfl,rfl,?_⟩⟩
    intro _ _ member
    cases member

example : expectedWords doc id = [.nonnull 0, .unshared 0, .clinitOk, .noStackOverflow, .noOom] := by decide

def scalarDoc : Doc := { methods := [.lifted {
  id := "review.W#f()I", ret := {ty := .I},
  body := [.ret (some (.const .I "0"))]}] }
example : sigOk scalarDoc "review.W#f()I" [] [.clinitOk, .noStackOverflow, .noOom]
    (sigOfFn (Unit → JResult JInt)) = true := by decide
example : sigOk scalarDoc "review.W#f()I" [] [] (sigOfFn (Unit → JResult JInt)) = false := by decide

-- Compare this executable result with the unchanged review Java driver.
def result : IO Unit := do
  match run doc id [.ref (some 0)] heap with
  | .ok (.fine (_, _, some (.int value))) => IO.println value.toNat
  | _ => throw (IO.userError "interface argument did not return an int")
end Sem.Tv.DomainTests
