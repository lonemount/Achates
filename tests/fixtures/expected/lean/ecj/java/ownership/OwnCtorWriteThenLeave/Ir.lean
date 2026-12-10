import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnCtorWriteThenLeave#<init>()V", params := [{ name := "this", ty := (.cls "ownership.OwnCtorWriteThenLeave"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.OwnCtorWriteThenLeave" "x") (.const .I "1")), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.OwnCtorWriteThenLeave" "y") (.const .I "2")), (.call "ownership.OwnCtorWriteThenLeave#tag(Lownership/OwnCtorWriteThenLeave;)I" [(.load (.local "this"))] none), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnCtorWriteThenLeave#tag(Lownership/OwnCtorWriteThenLeave;)I", params := [{ name := "p", ty := (.cls "ownership.OwnCtorWriteThenLeave"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "p")), (.assign "t1" (.load (.field (.local "p") "ownership.OwnCtorWriteThenLeave" "x")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := [{ name := "ownership.OwnCtorWriteThenLeave", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "y", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "5ffcd2a45cbadd8f181ee6af0864d37997407f48cf2ea7b99d4e28495cf1f93e"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnCtorWriteThenLeave#<init>()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnCtorWriteThenLeave#tag(Lownership/OwnCtorWriteThenLeave;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
