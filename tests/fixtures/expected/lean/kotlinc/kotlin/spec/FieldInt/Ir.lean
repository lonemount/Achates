import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldIntKt#addTo(Lspec/IntBox;I)V", params := [{ name := "b", ty := (.cls "spec.IntBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "b")), (.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.IntBox" "v")) false), (.checkNonnull (.local "b")), (.store (.field (.local "b") "spec.IntBox" "v") (.binop "iadd" (.load (.local "t1")) (.load (.local "d")))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V", params := [{ name := "dst", ty := (.cls "spec.IntBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "src", ty := (.cls "spec.IntBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "dst")), (.checkNonnull (.local "src")), (.checkNonnull (.local "src")), (.assign "t1" (.load (.field (.local "src") "spec.IntBox" "v")) false), (.checkNonnull (.local "dst")), (.store (.field (.local "dst") "spec.IntBox" "v") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldIntKt#get(Lspec/IntBox;)I", params := [{ name := "b", ty := (.cls "spec.IntBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "b")), (.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.IntBox" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldIntKt#inc(Lspec/IntBox;)V", params := [{ name := "b", ty := (.cls "spec.IntBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "l1", ty := .I }], body := [(.checkNonnull (.local "b")), (.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.IntBox" "v")) false), (.assign "l1" (.load (.local "t1")) false), (.checkNonnull (.local "b")), (.store (.field (.local "b") "spec.IntBox" "v") (.binop "iadd" (.load (.local "l1")) (.const .I "1"))), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldIntKt#set(Lspec/IntBox;I)V", params := [{ name := "b", ty := (.cls "spec.IntBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "b")), (.checkNonnull (.local "b")), (.store (.field (.local "b") "spec.IntBox" "v") (.load (.local "v"))), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldIntKt#setGet(Lspec/IntBox;I)I", params := [{ name := "b", ty := (.cls "spec.IntBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "b")), (.checkNonnull (.local "b")), (.store (.field (.local "b") "spec.IntBox" "v") (.load (.local "v"))), (.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.IntBox" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I", params := [{ name := "a", ty := (.cls "spec.IntBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "spec.IntBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.checkNonnull (.local "a")), (.assign "t1" (.load (.field (.local "a") "spec.IntBox" "v")) false), (.checkNonnull (.local "b")), (.assign "t2" (.load (.field (.local "b") "spec.IntBox" "v")) false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V", params := [{ name := "a", ty := (.cls "spec.IntBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "spec.IntBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.checkNonnull (.local "a")), (.assign "t1" (.load (.field (.local "a") "spec.IntBox" "v")) false), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "b")), (.assign "t2" (.load (.field (.local "b") "spec.IntBox" "v")) false), (.checkNonnull (.local "a")), (.store (.field (.local "a") "spec.IntBox" "v") (.load (.local "t2"))), (.checkNonnull (.local "b")), (.store (.field (.local "b") "spec.IntBox" "v") (.load (.local "t"))), (.ret none)], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldIntKt#wrap(Lspec/IntBox;I)I", params := [{ name := "b", ty := (.cls "spec.IntBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "b")), (.checkNonnull (.local "b")), (.store (.field (.local "b") "spec.IntBox" "v") (.const .I "2147483647")), (.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.IntBox" "v")) false), (.checkNonnull (.local "b")), (.store (.field (.local "b") "spec.IntBox" "v") (.binop "iadd" (.load (.local "t1")) (.load (.local "d")))), (.checkNonnull (.local "b")), (.assign "t2" (.load (.field (.local "b") "spec.IntBox" "v")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IntBox#addGet(I)I", params := [{ name := "this", ty := (.cls "spec.IntBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.IntBox" "v")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.IntBox" "v") (.binop "iadd" (.load (.local "t1")) (.load (.local "d")))), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "spec.IntBox" "v")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IntBox#reset()V", params := [{ name := "this", ty := (.cls "spec.IntBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.IntBox" "v") (.const .I "0")), (.ret none)], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IntBox#twice()I", params := [{ name := "this", ty := (.cls "spec.IntBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.IntBox" "v")) false), (.ret (some (.binop "imul" (.load (.local "t1")) (.const .I "2"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11»]
  classes := [{ name := "spec.IntBox", kind := "final", super := "java.lang.Object", fields := [{ name := "v", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "f328cb4fcee337a6844667017660a6890052b1fb287f47f18ced261e68dc6bef"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.FieldIntKt#addTo(Lspec/IntBox;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldIntKt#copy(Lspec/IntBox;Lspec/IntBox;)V", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldIntKt#get(Lspec/IntBox;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldIntKt#inc(Lspec/IntBox;)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldIntKt#set(Lspec/IntBox;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldIntKt#setGet(Lspec/IntBox;I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldIntKt#sum(Lspec/IntBox;Lspec/IntBox;)I", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldIntKt#swap(Lspec/IntBox;Lspec/IntBox;)V", [0, 1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldIntKt#wrap(Lspec/IntBox;I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IntBox#addGet(I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IntBox#reset()V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IntBox#twice()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
