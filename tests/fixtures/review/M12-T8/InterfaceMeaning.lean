import AchatesExec.Sem
namespace InterfaceMeaning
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
#eval run doc "review.InterfaceInputs#f(Lreview/InterfaceInputs$I;)I" [.ref (some 0)] heap
end InterfaceMeaning
