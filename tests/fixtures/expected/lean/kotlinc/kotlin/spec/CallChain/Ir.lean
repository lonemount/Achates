import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallChainKt#argOrder(III)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "z", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }, { name := "t5", ty := .I }], body := [(.assign "t1" (.call "spec.CallChainKt#step(I)I" [(.load (.local "x"))] none)), (.assign "t2" (.call "spec.CallChainKt#step(I)I" [(.load (.local "y"))] none)), (.assign "t3" (.call "spec.CallChainKt#step(I)I" [(.load (.local "z"))] none)), (.assign "t4" (.call "spec.CallChainKt#e1(I)I" [(.load (.local "z"))] none)), (.assign "t5" (.call "spec.CallChainKt#weigh(III)I" [(.load (.local "t1")), (.binop "isub" (.load (.local "t2")) (.const .I "1")), (.binop "iadd" (.load (.local "t3")) (.load (.local "t4")))] none)), (.ret (some (.load (.local "t5"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallChainKt#chain(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.CallChainKt#e1(I)I" [(.load (.local "x"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallChainKt#divArgs(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "t1" (.call "spec.CallChainKt#e1(I)I" [(.load (.local "a"))] none)), (.assign "t2" (.call "spec.CallChainKt#shrink(I)I" [(.load (.local "b"))] none)), (.assign "t3" (.call "spec.CallChainKt#quot(II)I" [(.load (.local "t1")), (.load (.local "t2"))] none)), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallChainKt#e1(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.CallChainKt#e2(I)I" [(.load (.local "x"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallChainKt#e2(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.CallChainKt#e3(I)I" [(.binop "iadd" (.load (.local "x")) (.const .I "2"))] none)), (.ret (some (.binop "imul" (.load (.local "t1")) (.const .I "2"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallChainKt#e3(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.CallChainKt#e4(I)I" [(.load (.local "x"))] none)), (.ret (some (.binop "isub" (.load (.local "t1")) (.load (.local "x")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallChainKt#e4(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.CallChainKt#e5(I)I" [(.binop "ixor" (.load (.local "x")) (.const .I "3"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "x")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallChainKt#e5(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "x")) (.const .I "7"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallChainKt#leftOperand(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "spec.CallChainKt#e1(I)I" [(.load (.local "y"))] none)), (.assign "t2" (.call "spec.CallChainKt#e1(I)I" [(.load (.local "x"))] none)), (.ret (some (.binop "isub" (.binop "isub" (.load (.local "x")) (.load (.local "t1"))) (.load (.local "t2")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallChainKt#m2(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "spec.CallChainKt#m3(I)J" [(.conv "l2i" (.load (.local "x")))] none)), (.ret (some (.conv "l2i" (.binop "lshr" (.load (.local "t1")) (.const .I "1")))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallChainKt#m3(I)J", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.CallChainKt#m4(J)I" [(.binop "lmul" (.conv "i2l" (.load (.local "x"))) (.const .J "2"))] none)), (.ret (some (.binop "lsub" (.conv "i2l" (.load (.local "t1"))) (.const .J "3"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallChainKt#m4(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.conv "l2i" (.load (.local "x"))) (.const .I "1"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallChainKt#m5(I)J", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lmul" (.conv "i2l" (.load (.local "x"))) (.const .J "5"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallChainKt#mixedChain(I)J", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "spec.CallChainKt#m5(I)J" [(.load (.local "x"))] none)), (.assign "t2" (.call "spec.CallChainKt#m2(J)I" [(.binop "ladd" (.load (.local "t1")) (.const .J "1"))] none)), (.ret (some (.conv "i2l" (.load (.local "t2")))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallChainKt#quot(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "idiv" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallChainKt#shrink(I)I", params := [{ name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.const .I "4")), (.ret (some (.binop "isub" (.load (.local "b")) (.binop "imul" (.binop "idiv" (.load (.local "b")) (.const .I "4")) (.const .I "4")))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallChainKt#step(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.binop "imul" (.load (.local "x")) (.const .I "3")) (.const .I "1"))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallChainKt#weigh(III)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.binop "iadd" (.binop "imul" (.load (.local "a")) (.const .I "100")) (.binop "imul" (.load (.local "b")) (.const .I "10"))) (.load (.local "c")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "3adf2cb4f37c32fb09a0d0b2d1fc3ad9c1e01b19d885e40a9f472999626d34c0"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.CallChainKt#argOrder(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallChainKt#chain(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallChainKt#divArgs(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallChainKt#e1(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallChainKt#e2(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallChainKt#e3(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallChainKt#e4(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallChainKt#e5(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallChainKt#leftOperand(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallChainKt#m2(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallChainKt#m3(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallChainKt#m4(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallChainKt#m5(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallChainKt#mixedChain(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallChainKt#quot(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallChainKt#shrink(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallChainKt#step(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallChainKt#weigh(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
