import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallPrivate#<init>(I)V", params := [{ name := "this", ty := (.cls "spec.CallPrivate"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.CallPrivate" "n") (.load (.local "n"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallPrivate#addBumped(I)V", params := [{ name := "this", ty := (.cls "spec.CallPrivate"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.call "spec.CallPrivate#bump(I)V" [(.load (.local "this")), (.load (.local "d"))] (some "exact")), (.checkNonnull (.local "this")), (.call "spec.CallPrivate#bump(I)V" [(.load (.local "this")), (.binop "iadd" (.load (.local "d")) (.const .I "1"))] (some "exact")), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallPrivate#bump(I)V", params := [{ name := "this", ty := (.cls "spec.CallPrivate"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.CallPrivate" "n")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.CallPrivate" "n") (.binop "iadd" (.load (.local "t1")) (.load (.local "d")))), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallPrivate#callSq(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "spec.CallPrivate#sq(I)I" [(.load (.local "x"))] none)), (.assign "t2" (.call "spec.CallPrivate#sq(I)I" [(.binop "iadd" (.load (.local "x")) (.const .I "1"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.CallPrivate#peekInner(Lspec/CallPrivate$Inner;)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "spec.CallPrivate$Inner#secret()I") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallPrivate#sq(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "x")) (.load (.local "x")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallPrivate#staticCaller(Lspec/CallPrivate;)I", params := [{ name := "p", ty := (.cls "spec.CallPrivate"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "p")), (.assign "t1" (.call "spec.CallPrivate#twice()I" [(.load (.local "p"))] (some "exact"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallPrivate#twice()I", params := [{ name := "this", ty := (.cls "spec.CallPrivate"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.CallPrivate" "n")) false), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "spec.CallPrivate" "n")) false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallPrivate#viaTwice()I", params := [{ name := "this", ty := (.cls "spec.CallPrivate"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.call "spec.CallPrivate#twice()I" [(.load (.local "this"))] (some "exact"))), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallPrivate$Inner#<init>(I)V", params := [{ name := "this", ty := (.cls "spec.CallPrivate$Inner"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.CallPrivate$Inner" "v") (.load (.local "v"))), (.ret none)], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallPrivate$Inner#open()I", params := [{ name := "this", ty := (.cls "spec.CallPrivate$Inner"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.call "spec.CallPrivate$Inner#secret()I" [(.load (.local "this"))] (some "exact"))), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "1"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallPrivate$Inner#secret()I", params := [{ name := "this", ty := (.cls "spec.CallPrivate$Inner"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.CallPrivate$Inner" "v")) false), (.ret (some (.binop "imul" (.load (.local "t1")) (.const .I "2"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11»]
  classes := [{ name := "spec.CallPrivate", kind := "final", super := "java.lang.Object", fields := [{ name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.CallPrivate$Inner", kind := "final", super := "java.lang.Object", fields := [{ name := "v", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "cb8b914ce5f0cfa559e36ca48aea76a25ad45a938cf7bbce2eccc44397b5e2c3"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.CallPrivate#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallPrivate#addBumped(I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallPrivate#bump(I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallPrivate#callSq(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallPrivate#sq(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallPrivate#staticCaller(Lspec/CallPrivate;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallPrivate#twice()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallPrivate#viaTwice()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallPrivate$Inner#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallPrivate$Inner#open()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallPrivate$Inner#secret()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
