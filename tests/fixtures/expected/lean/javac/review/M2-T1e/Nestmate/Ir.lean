import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Base#base(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "isub" (.load (.local "x")) (.const .I "1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Nestmate#ownPrivate(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.Nestmate#secret(I)I" [(.load (.local "x"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Nestmate#secret(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "x")) (.const .I "7"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Nestmate#viaBase(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.Base#base(I)I" [(.load (.local "x"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Nestmate#viaInner(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "review.Nestmate$Inner#hidden(I)I") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Nestmate#viaInnerOpen(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.Nestmate$Inner#open(I)I" [(.load (.local "x"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Nestmate#viaSub(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "review.Sub#base(I)I") }])

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Nestmate$Inner#hidden(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "x")) (.const .I "1"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Nestmate$Inner#open(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "x")) (.const .I "2"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Nestmate$Inner#viaOuter(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "review.Nestmate#secret(I)I") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "cc2086790bf6a61d6a6443e5f58257544c644c7e58fa15f7fc23594d2a89c333"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Base#base(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Nestmate#ownPrivate(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Nestmate#secret(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Nestmate#viaBase(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Nestmate#viaInnerOpen(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Nestmate$Inner#hidden(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Nestmate$Inner#open(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
