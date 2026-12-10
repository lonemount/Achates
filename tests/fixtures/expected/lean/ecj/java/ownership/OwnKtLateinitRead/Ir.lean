import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtLateinitRead#first()I", params := [{ name := "this", ty := (.cls "ownership.OwnKtLateinitRead"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.OwnKtLateinitRead" "w")) false), (.ite (.nullcmp "isnull" (.load (.local "t1"))) [(.throw "java.lang.IllegalArgumentException")] []), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "ownership.OwnKtLateinitRead" "w")) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.const .I "0")), (.assign "t3" (.load (.elem (.local "t2") (.const .I "0"))) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtLateinitRead#setUp(I)V", params := [{ name := "this", ty := (.cls "ownership.OwnKtLateinitRead"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNewsize (.binop "iadd" (.binop "iand" (.load (.local "n")) (.const .I "7")) (.const .I "1"))), (.assign "t1" (.newarray (.arr .I) (.binop "iadd" (.binop "iand" (.load (.local "n")) (.const .I "7")) (.const .I "1"))) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.OwnKtLateinitRead" "w") (.load (.local "t1"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := [{ name := "ownership.OwnKtLateinitRead", kind := "final", super := "java.lang.Object", fields := [{ name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "064cf3c004cc40266a4eb475f1f6d557e9697baca8cf047e9cf50493bb081884"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnKtLateinitRead#first()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnKtLateinitRead#setUp(I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
