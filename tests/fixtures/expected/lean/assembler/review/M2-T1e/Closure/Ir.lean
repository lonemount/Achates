import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Clo#callsAbsent(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "review.Nowhere#f(I)I") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Clo#callsCycle(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "review.CloB#cyc1(I)I") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Clo#callsF(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "review.CloB#f(I)I") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Clo#callsH(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.CloB#h(I)I" [(.load (.local "p0"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Clo#callsSelfAndH(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.assign "t1" (.call "review.Clo#callsSelfAndH(I)I" [(.binop "isub" (.load (.local "p0")) (.const .I "1"))] none)), (.assign "t2" (.call "review.CloB#h(I)I" [(.load (.local "t1"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Clo#callsVoid(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.call "review.CloB#nothing()V" [] none), (.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Clo#chain3(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.CloB#b(I)I" [(.load (.local "p0"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Clo#goodCycle(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.CloB#even(I)Z" [(.load (.local "p0"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CloB#b(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.CloC#c(I)I" [(.load (.local "p0"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.CloB#cyc1(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "review.CloB#cyc2(I)I") }])

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.CloB#cyc2(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "review.CloB#cyc1(I)I") }, { code := "UNKNOWN_EXTERNAL", detail := (some "review.CloC#g(I)I") }])

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CloB#even(I)Z", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.ret (some (.conv "toBool" (.const .I "1"))))] []), (.assign "t1" (.call "review.CloB#odd(I)Z" [(.binop "isub" (.load (.local "p0")) (.const .I "1"))] none)), (.ret (some (.conv "toBool" (.load (.local "t1")))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.CloB#f(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "review.CloC#g(I)I") }])

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CloB#h(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "p0")) (.const .I "2"))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CloB#nothing()V", params := [], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CloB#odd(I)Z", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.ret (some (.conv "toBool" (.const .I "0"))))] []), (.assign "t1" (.call "review.CloB#even(I)Z" [(.binop "isub" (.load (.local "p0")) (.const .I "1"))] none)), (.ret (some (.conv "toBool" (.load (.local "t1")))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CloC#c(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "p0")) (.const .I "3"))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.CloC#g(I)I" [{ code := "FLOAT", detail := (some "i2f") }, { code := "FLOAT", detail := (some "f2i") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "8ac73fe2fbe15589b872d56e782343a6e1d3df4def9d95bd06c50b07a235f204"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Clo#callsH(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Clo#callsSelfAndH(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Clo#callsVoid(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Clo#chain3(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Clo#goodCycle(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.CloB#b(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.CloB#even(I)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.CloB#h(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.CloB#nothing()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.CloB#odd(I)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.CloC#c(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
