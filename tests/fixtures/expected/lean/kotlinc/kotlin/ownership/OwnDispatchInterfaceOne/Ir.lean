import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnDispatchInterfaceOneKt#run(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.Sq") }, { name := "s", ty := (.cls "ownership.Sq") }, { name := "sh", ty := (.cls "ownership.Sq") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "ownership.Sq") false), (.call "ownership.Sq#<init>(I)V" [(.load (.local "t1")), (.load (.local "n"))] (some "exact")), (.assign "s" (.load (.local "t1")) false), (.assign "sh" (.load (.local "s")) false), (.checkNonnull (.local "sh")), (.assign "t2" (.call "ownership.Sq#area()I" [(.load (.local "sh"))] (some "cha"))), (.ret (some (.binop "iadd" (.load (.local "t2")) (.const .I "1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Sq#<init>(I)V", params := [{ name := "this", ty := (.cls "ownership.Sq"), nullable := false, unsigned := false, kind := .ordinary }, { name := "side", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Sq" "side") (.load (.local "side"))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Sq#area()I", params := [{ name := "this", ty := (.cls "ownership.Sq"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.Sq" "side")) false), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "ownership.Sq" "side")) false), (.ret (some (.binop "imul" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := [{ name := "ownership.Sq", kind := "final", super := "java.lang.Object", fields := [{ name := "side", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "b1d8328359d5de7935a46174385ef67aafd3bd149cda4a67204992488b419837"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnDispatchInterfaceOneKt#run(I)I", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("ownership.Sq#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.Sq#area()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
