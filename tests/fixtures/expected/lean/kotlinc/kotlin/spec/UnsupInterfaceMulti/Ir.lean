import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Square#<init>(I)V", params := [{ name := "this", ty := (.cls "spec.Square"), nullable := false, unsigned := false, kind := .ordinary }, { name := "side", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Square" "side") (.load (.local "side"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Square#size()I", params := [{ name := "this", ty := (.cls "spec.Square"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Square" "side")) false), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "spec.Square" "side")) false), (.ret (some (.binop "imul" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Tri#<init>(II)V", params := [{ name := "this", ty := (.cls "spec.Tri"), nullable := false, unsigned := false, kind := .ordinary }, { name := "base", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "height", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Tri" "base") (.load (.local "base"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Tri" "height") (.load (.local "height"))), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Tri#size()I", params := [{ name := "this", ty := (.cls "spec.Tri"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Tri" "base")) false), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "spec.Tri" "height")) false), (.checkDivisor (.const .I "2")), (.ret (some (.binop "idiv" (.binop "imul" (.load (.local "t1")) (.load (.local "t2"))) (.const .I "2"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupInterfaceMultiKt#callSized(Lspec/Shape;)I" [{ code := "UNRESOLVED_DISPATCH", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := [{ name := "spec.Square", kind := "final", super := "java.lang.Object", fields := [{ name := "side", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Tri", kind := "final", super := "java.lang.Object", fields := [{ name := "base", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "height", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "044e3260ec13587f829ae062a24cc35d4aac8aefefb62cffc649b8e0652e3578"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.Square#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Square#size()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Tri#<init>(II)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Tri#size()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
