import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionMutualParity#cycle0(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.assign "t1" (.call "tricky.RecursionMutualParity#cycle1(I)I" [(.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.ret (some (.binop "iadd" (.const .I "1") (.load (.local "t1")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionMutualParity#cycle1(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.ret (some (.const .I "10")))] []), (.assign "t1" (.call "tricky.RecursionMutualParity#cycle2(I)I" [(.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.ret (some (.binop "iadd" (.const .I "20") (.load (.local "t1")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionMutualParity#cycle2(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.ret (some (.const .I "100")))] []), (.assign "t1" (.call "tricky.RecursionMutualParity#cycle0(I)I" [(.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.ret (some (.binop "iadd" (.const .I "300") (.load (.local "t1")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionMutualParity#isEven(I)Z", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmpeq" (.load (.local "n")) (.const .I "0")) [(.ret (some (.conv "toBool" (.const .I "1"))))] []), (.assign "t1" (.call "tricky.RecursionMutualParity#isOdd(I)Z" [(.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.ret (some (.conv "toBool" (.load (.local "t1")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.RecursionMutualParity#isOdd(I)Z", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmpeq" (.load (.local "n")) (.const .I "0")) [(.ret (some (.conv "toBool" (.const .I "0"))))] []), (.assign "t1" (.call "tricky.RecursionMutualParity#isEven(I)Z" [(.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.ret (some (.conv "toBool" (.load (.local "t1")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "b2d909792b63f092b3c0e7dd986616c4aa06046b91edb87c23dc6a548363f72e"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.RecursionMutualParity#cycle0(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.RecursionMutualParity#cycle1(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.RecursionMutualParity#cycle2(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.RecursionMutualParity#isEven(I)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.RecursionMutualParity#isOdd(I)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
