import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtValNonNull#<init>(I)V", params := [{ name := "this", ty := (.cls "ownership.OwnKtValNonNull"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNewsize (.binop "iadd" (.binop "iand" (.load (.local "n")) (.const .I "7")) (.const .I "1"))), (.assign "t1" (.newarray (.arr .I) (.binop "iadd" (.binop "iand" (.load (.local "n")) (.const .I "7")) (.const .I "1"))) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.OwnKtValNonNull" "w") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtValNonNull#first()I", params := [{ name := "this", ty := (.cls "ownership.OwnKtValNonNull"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.OwnKtValNonNull" "w")) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtValNonNull#len()I", params := [{ name := "this", ty := (.cls "ownership.OwnKtValNonNull"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.OwnKtValNonNull" "w")) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := [{ name := "ownership.OwnKtValNonNull", kind := "final", super := "java.lang.Object", fields := [{ name := "w", ty := (.arr .I), isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "7f54d575e73906e1c063b6ca6afc14dbed1a5a4b2e135c9cf66105968901554e"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnKtValNonNull#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnKtValNonNull#first()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnKtValNonNull#len()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
