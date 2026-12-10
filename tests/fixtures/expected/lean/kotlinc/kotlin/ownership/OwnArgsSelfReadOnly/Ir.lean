import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnArgsSelfReadOnly#dot(Lownership/OwnArgsSelfReadOnly;I)I", params := [{ name := "this", ty := (.cls "ownership.OwnArgsSelfReadOnly"), nullable := false, unsigned := false, kind := .ordinary }, { name := "o", ty := (.cls "ownership.OwnArgsSelfReadOnly"), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }, { name := "t3", ty := (.arr .I) }, { name := "t4", ty := .I }], body := [(.checkNonnull (.local "o")), (.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.OwnArgsSelfReadOnly" "w")) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.checkNonnull (.local "o")), (.assign "t3" (.load (.field (.local "o") "ownership.OwnArgsSelfReadOnly" "w")) false), (.checkNonnull (.local "t3")), (.checkIndex (.local "t3") (.load (.local "i"))), (.assign "t4" (.load (.elem (.local "t3") (.load (.local "i")))) false), (.ret (some (.binop "imul" (.load (.local "t2")) (.load (.local "t4")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnArgsSelfReadOnly#twice(I)I", params := [{ name := "this", ty := (.cls "ownership.OwnArgsSelfReadOnly"), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.call "ownership.OwnArgsSelfReadOnly#dot(Lownership/OwnArgsSelfReadOnly;I)I" [(.load (.local "this")), (.load (.local "this")), (.load (.local "i"))] (some "exact"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnArgsSelfReadOnlyKt#sq(Lownership/OwnArgsSelfReadOnly;I)I", params := [{ name := "x", ty := (.cls "ownership.OwnArgsSelfReadOnly"), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "x")), (.checkNonnull (.local "x")), (.assign "t1" (.call "ownership.OwnArgsSelfReadOnly#dot(Lownership/OwnArgsSelfReadOnly;I)I" [(.load (.local "x")), (.load (.local "x")), (.load (.local "i"))] (some "exact"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := [{ name := "ownership.OwnArgsSelfReadOnly", kind := "final", super := "java.lang.Object", fields := [{ name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "1d22d1a64d1a99788150199d97b8c6cb86ddbfbac7221f962988abd14352e496"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnArgsSelfReadOnly#dot(Lownership/OwnArgsSelfReadOnly;I)I", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnArgsSelfReadOnly#twice(I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnArgsSelfReadOnlyKt#sq(Lownership/OwnArgsSelfReadOnly;I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
