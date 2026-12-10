import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnCtorLeaveThenWrite#<init>()V", params := [{ name := "this", ty := (.cls "ownership.OwnCtorLeaveThenWrite"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.OwnCtorLeaveThenWrite" "x") (.const .I "1")), (.assign "t1" (.call "ownership.OwnCtorLeaveThenWrite#tag(Lownership/OwnCtorLeaveThenWrite;)I" [(.load (.local "this"))] none)), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.OwnCtorLeaveThenWrite" "y") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnCtorLeaveThenWrite#tag(Lownership/OwnCtorLeaveThenWrite;)I", params := [{ name := "p", ty := (.cls "ownership.OwnCtorLeaveThenWrite"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "p")), (.assign "t1" (.load (.field (.local "p") "ownership.OwnCtorLeaveThenWrite" "x")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := [{ name := "ownership.OwnCtorLeaveThenWrite", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "y", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "0487efcf4c0b24680151928ebbc3b9735b82e2636f2e1d645cdd12d80c706e30"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnCtorLeaveThenWrite#tag(Lownership/OwnCtorLeaveThenWrite;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
