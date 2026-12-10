import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldLong#addTo(Lspec/LongBox;J)V", params := [{ name := "b", ty := (.cls "spec.LongBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.LongBox" "v")) false), (.checkNonnull (.local "b")), (.store (.field (.local "b") "spec.LongBox" "v") (.binop "ladd" (.load (.local "t1")) (.load (.local "d")))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldLong#copy(Lspec/LongBox;Lspec/LongBox;)V", params := [{ name := "dst", ty := (.cls "spec.LongBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "src", ty := (.cls "spec.LongBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.checkNonnull (.local "src")), (.assign "t1" (.load (.field (.local "src") "spec.LongBox" "v")) false), (.checkNonnull (.local "dst")), (.store (.field (.local "dst") "spec.LongBox" "v") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldLong#fromInt(Lspec/LongBox;I)V", params := [{ name := "b", ty := (.cls "spec.LongBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "b")), (.store (.field (.local "b") "spec.LongBox" "v") (.conv "i2l" (.load (.local "x")))), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldLong#get(Lspec/LongBox;)J", params := [{ name := "b", ty := (.cls "spec.LongBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.LongBox" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldLong#high(Lspec/LongBox;)I", params := [{ name := "b", ty := (.cls "spec.LongBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.LongBox" "v")) false), (.ret (some (.conv "l2i" (.binop "lushr" (.load (.local "t1")) (.const .I "32")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldLong#inc(Lspec/LongBox;)V", params := [{ name := "b", ty := (.cls "spec.LongBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.LongBox" "v")) false), (.checkNonnull (.local "b")), (.store (.field (.local "b") "spec.LongBox" "v") (.binop "ladd" (.load (.local "t1")) (.const .J "1"))), (.ret none)], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldLong#scale(Lspec/LongBox;I)V", params := [{ name := "b", ty := (.cls "spec.LongBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.LongBox" "v")) false), (.checkNonnull (.local "b")), (.store (.field (.local "b") "spec.LongBox" "v") (.binop "lmul" (.load (.local "t1")) (.conv "i2l" (.load (.local "k"))))), (.ret none)], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldLong#set(Lspec/LongBox;J)V", params := [{ name := "b", ty := (.cls "spec.LongBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "b")), (.store (.field (.local "b") "spec.LongBox" "v") (.load (.local "v"))), (.ret none)], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldLong#setGet(Lspec/LongBox;J)J", params := [{ name := "b", ty := (.cls "spec.LongBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.checkNonnull (.local "b")), (.store (.field (.local "b") "spec.LongBox" "v") (.load (.local "v"))), (.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.LongBox" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldLong#shiftIn(Lspec/LongBox;IJ)V", params := [{ name := "b", ty := (.cls "spec.LongBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "s", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }, { name := "t3", ty := .J }], body := [(.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.LongBox" "v")) false), (.checkNonnull (.local "b")), (.store (.field (.local "b") "spec.LongBox" "v") (.binop "lor" (.binop "lshl" (.load (.local "t1")) (.load (.local "s"))) (.load (.local "x")))), (.checkNonnull (.local "b")), (.assign "t2" (.load (.field (.local "b") "spec.LongBox" "v")) false), (.checkNonnull (.local "b")), (.assign "t3" (.load (.field (.local "b") "spec.LongBox" "v")) false), (.checkNonnull (.local "b")), (.store (.field (.local "b") "spec.LongBox" "v") (.binop "lxor" (.load (.local "t2")) (.binop "lshr" (.load (.local "t3")) (.const .I "7")))), (.ret none)], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongBox#reset()V", params := [{ name := "this", ty := (.cls "spec.LongBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.LongBox" "v") (.const .J "0")), (.ret none)], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongBox#twice()J", params := [{ name := "this", ty := (.cls "spec.LongBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.LongBox" "v")) false), (.ret (some (.binop "lmul" (.load (.local "t1")) (.const .J "2"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11»]
  classes := [{ name := "spec.LongBox", kind := "final", super := "java.lang.Object", fields := [{ name := "v", ty := .J, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "b5c67afbe1f11aaddcb8dd29ae970a119a7deb843a023569d36605c70135c787"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.FieldLong#addTo(Lspec/LongBox;J)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldLong#copy(Lspec/LongBox;Lspec/LongBox;)V", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldLong#fromInt(Lspec/LongBox;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldLong#get(Lspec/LongBox;)J", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldLong#high(Lspec/LongBox;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldLong#inc(Lspec/LongBox;)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldLong#scale(Lspec/LongBox;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldLong#set(Lspec/LongBox;J)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldLong#setGet(Lspec/LongBox;J)J", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldLong#shiftIn(Lspec/LongBox;IJ)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongBox#reset()V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongBox#twice()J", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
