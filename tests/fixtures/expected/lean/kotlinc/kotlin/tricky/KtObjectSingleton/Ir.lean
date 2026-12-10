import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.Counters#bump(I)I", params := [{ name := "this", ty := (.cls "tricky.Counters"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "x")) (.const .I "2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.Counters#twice(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "x")) (.const .I "2"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.Counters#withBase(I)I" [{ code := "CLINIT_SIDE_EFFECT", detail := none }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtObjectSingletonKt#viaBase(I)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ltricky/Counters;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "tricky.Counters#withBase(I)I") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "tricky.KtObjectSingletonKt#viaBump(I)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ltricky/Counters;") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtObjectSingletonKt#viaStep(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "x")) (.const .I "2"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtObjectSingletonKt#viaTwice(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "tricky.Counters#twice(I)I" [(.load (.local "x"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := [{ name := "tricky.Counters", kind := "final", super := "java.lang.Object", fields := [], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "8404eed519ec2a585c12f4e8397bd3e941ec6e67fd583839a6cd523cfe5546f4"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.Counters#bump(I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.Counters#twice(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtObjectSingletonKt#viaStep(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtObjectSingletonKt#viaTwice(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
