import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyIncDec#assignInc(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.load (.local "x")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "x" (.load (.local "t1")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyIncDec#chainedInc(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "y", ty := .I }], body := [(.assign "t1" (.load (.local "x")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "t2" (.load (.local "x")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "t3" (.load (.local "x")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "y" (.binop "iadd" (.binop "iadd" (.load (.local "t1")) (.load (.local "t2"))) (.load (.local "t3"))) false), (.ret (some (.binop "iadd" (.load (.local "y")) (.load (.local "x")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyIncDec#compoundValue(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "y", ty := .I }, { name := "z", ty := .I }], body := [(.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "3")) false), (.assign "y" (.binop "imul" (.load (.local "x")) (.const .I "2")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "-1")) false), (.assign "z" (.binop "iadd" (.load (.local "x")) (.load (.local "y"))) false), (.ret (some (.load (.local "z"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyIncDec#longDec(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }, { name := "y", ty := .J }], body := [(.assign "t1" (.load (.local "x")) false), (.assign "x" (.binop "lsub" (.load (.local "x")) (.const .J "1")) false), (.assign "t2" (.binop "lsub" (.load (.local "x")) (.const .J "1")) false), (.assign "x" (.binop "lsub" (.load (.local "x")) (.const .J "1")) false), (.assign "y" (.binop "lsub" (.load (.local "t1")) (.load (.local "t2"))) false), (.ret (some (.load (.local "y"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyIncDec#longInc(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "y", ty := .J }, { name := "t2", ty := .J }, { name := "z", ty := .J }], body := [(.assign "t1" (.load (.local "x")) false), (.assign "x" (.binop "ladd" (.load (.local "x")) (.const .J "1")) false), (.assign "y" (.load (.local "t1")) false), (.assign "t2" (.binop "ladd" (.load (.local "x")) (.const .J "1")) false), (.assign "x" (.binop "ladd" (.load (.local "x")) (.const .J "1")) false), (.assign "z" (.load (.local "t2")) false), (.ret (some (.binop "ladd" (.binop "lmul" (.load (.local "y")) (.const .J "10")) (.load (.local "z")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyIncDec#mixed(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.load (.local "x")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "-1")) false), (.ret (some (.binop "iadd" (.binop "iadd" (.binop "imul" (.load (.local "t1")) (.const .I "2")) (.binop "imul" (.load (.local "x")) (.const .I "3"))) (.load (.local "x")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyIncDec#multiAssign(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "b", ty := .I }, { name := "a", ty := .I }], body := [(.assign "t1" (.load (.local "x")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "b" (.load (.local "t1")) false), (.assign "a" (.load (.local "t1")) false), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "a")) (.load (.local "b"))) (.load (.local "x")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyIncDec#namesLikeTemporaries(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "t1", ty := .I }, { name := "t1_1", ty := .I }], body := [(.assign "s0" (.load (.local "a")) false), (.assign "t1" (.load (.local "s0")) false), (.assign "s0" (.binop "iadd" (.load (.local "s0")) (.const .I "1")) false), (.assign "t1_1" (.binop "iadd" (.load (.local "t1")) (.load (.local "s0"))) false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "t1_1")) (.const .I "10")) (.load (.local "s0")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyIncDec#overflowInc(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyIncDec#postAsValue(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "y", ty := .I }], body := [(.assign "t1" (.load (.local "x")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "y" (.load (.local "t1")) false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "y")) (.const .I "1000")) (.load (.local "x")))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyIncDec#postDec(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "y", ty := .I }], body := [(.assign "t1" (.load (.local "x")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "-1")) false), (.assign "y" (.load (.local "t1")) false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "y")) (.const .I "1000")) (.load (.local "x")))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyIncDec#preAsValue(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "y", ty := .I }], body := [(.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "y" (.load (.local "x")) false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "y")) (.const .I "1000")) (.load (.local "x")))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyIncDec#preDec(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "y", ty := .I }], body := [(.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "-1")) false), (.assign "y" (.load (.local "x")) false), (.ret (some (.binop "iadd" (.load (.local "y")) (.load (.local "x")))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyIncDec#selfInc(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.load (.local "x")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "x" (.binop "iadd" (.load (.local "x")) (.const .I "1")) false), (.assign "x" (.binop "iadd" (.load (.local "t1")) (.load (.local "x"))) false), (.ret (some (.load (.local "x"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "2550a44495e00066e059ec4f7969a99cfba87b1443e1c083000739e156b6d7a1"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.TrickyIncDec#assignInc(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyIncDec#chainedInc(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyIncDec#compoundValue(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyIncDec#longDec(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyIncDec#longInc(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyIncDec#mixed(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyIncDec#multiAssign(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyIncDec#namesLikeTemporaries(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyIncDec#overflowInc(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyIncDec#postAsValue(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyIncDec#postDec(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyIncDec#preAsValue(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyIncDec#preDec(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyIncDec#selfInc(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
