import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Pop2AfterIntCall#f(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.Pop2AfterIntCall#g(I)I" [(.load (.local "p0"))] none)), (.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Pop2AfterIntCall#g(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "p0")) (.const .I "1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Pop2AfterIntCall#jumpTarget(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "t1" (.call "review.Pop2AfterIntCall#g(I)I" [(.load (.local "p0"))] none)), (.assign "s0" (.load (.local "t1")) false), (.ite (.cmp "icmpgt" (.load (.local "p0")) (.const .I "0")) [(.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "5")) false)] []), (.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Pop2AfterIntCall#lg(J)J", params := [{ name := "p0", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lmul" (.load (.local "p0")) (.const .J "3"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Pop2AfterIntCall#popAfterLong(J)I", params := [{ name := "p0", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.call "review.Pop2AfterIntCall#lg(J)J" [(.load (.local "p0"))] none), (.ret (some (.conv "l2i" (.load (.local "p0")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Pop2AfterIntCall#popNotNext(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.Pop2AfterIntCall#g(I)I" [(.load (.local "p0"))] none)), (.ret (some (.load (.local "p0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "bc2e7ebb43827881f8555005201c65bfe0454d7035777e3954bf0cdc9fd75a33"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Pop2AfterIntCall#f(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Pop2AfterIntCall#g(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Pop2AfterIntCall#jumpTarget(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Pop2AfterIntCall#lg(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Pop2AfterIntCall#popAfterLong(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Pop2AfterIntCall#popNotNext(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
