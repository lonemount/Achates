import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyIncDecKt#assignInc(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "r" (.load (.local "x")) false), (.assign "t1" (.load (.local "r")) false), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "1")) false), (.assign "r" (.load (.local "t1")) false), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyIncDecKt#chainedInc(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "y", ty := .I }], body := [(.assign "r" (.load (.local "x")) false), (.assign "t1" (.load (.local "r")) false), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "1")) false), (.assign "t2" (.load (.local "r")) false), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "1")) false), (.assign "t3" (.load (.local "r")) false), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "1")) false), (.assign "y" (.binop "iadd" (.binop "iadd" (.load (.local "t1")) (.load (.local "t2"))) (.load (.local "t3"))) false), (.ret (some (.binop "iadd" (.load (.local "y")) (.load (.local "r")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyIncDecKt#compoundValue(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }, { name := "y", ty := .I }, { name := "z", ty := .I }], body := [(.assign "r" (.load (.local "x")) false), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "3")) false), (.assign "y" (.binop "imul" (.load (.local "r")) (.const .I "2")) false), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "-1")) false), (.assign "z" (.binop "iadd" (.load (.local "r")) (.load (.local "y"))) false), (.ret (some (.load (.local "z"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyIncDecKt#longDec(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .J }, { name := "l6", ty := .J }, { name := "y", ty := .J }], body := [(.assign "r" (.load (.local "x")) false), (.assign "l6" (.load (.local "r")) false), (.assign "r" (.binop "ladd" (.load (.local "l6")) (.const .J "-1")) false), (.assign "r" (.binop "ladd" (.load (.local "r")) (.const .J "-1")) false), (.assign "y" (.binop "lsub" (.load (.local "l6")) (.load (.local "r"))) false), (.ret (some (.load (.local "y"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyIncDecKt#longInc(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .J }, { name := "l6", ty := .J }, { name := "y", ty := .J }], body := [(.assign "r" (.load (.local "x")) false), (.assign "l6" (.load (.local "r")) false), (.assign "r" (.binop "ladd" (.load (.local "l6")) (.const .J "1")) false), (.assign "y" (.load (.local "l6")) false), (.assign "r" (.binop "ladd" (.load (.local "r")) (.const .J "1")) false), (.assign "l6" (.load (.local "r")) false), (.ret (some (.binop "ladd" (.binop "lmul" (.load (.local "y")) (.conv "i2l" (.const .I "10"))) (.load (.local "l6")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyIncDecKt#mixed(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "r" (.load (.local "x")) false), (.assign "t1" (.load (.local "r")) false), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "1")) false), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "-1")) false), (.ret (some (.binop "iadd" (.binop "iadd" (.binop "imul" (.load (.local "t1")) (.const .I "2")) (.binop "imul" (.load (.local "r")) (.const .I "3"))) (.load (.local "r")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyIncDecKt#multiAssign(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }, { name := "t1", ty := .I }, { name := "b", ty := .I }, { name := "a", ty := .I }], body := [(.assign "r" (.load (.local "x")) false), (.assign "t1" (.load (.local "r")) false), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "1")) false), (.assign "b" (.load (.local "t1")) false), (.assign "a" (.load (.local "b")) false), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "a")) (.load (.local "b"))) (.load (.local "r")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyIncDecKt#namesLikeTemporaries(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "t1", ty := .I }, { name := "t1_1", ty := .I }], body := [(.assign "s0" (.load (.local "a")) false), (.assign "t1" (.load (.local "s0")) false), (.assign "s0" (.binop "iadd" (.load (.local "s0")) (.const .I "1")) false), (.assign "t1_1" (.binop "iadd" (.load (.local "t1")) (.load (.local "s0"))) false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "t1_1")) (.const .I "10")) (.load (.local "s0")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyIncDecKt#overflowInc(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.load (.local "x")) false), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "1")) false), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyIncDecKt#postAsValue(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }, { name := "t1", ty := .I }, { name := "y", ty := .I }], body := [(.assign "r" (.load (.local "x")) false), (.assign "t1" (.load (.local "r")) false), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "1")) false), (.assign "y" (.load (.local "t1")) false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "y")) (.const .I "1000")) (.load (.local "r")))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyIncDecKt#postDec(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }, { name := "t1", ty := .I }, { name := "y", ty := .I }], body := [(.assign "r" (.load (.local "x")) false), (.assign "t1" (.load (.local "r")) false), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "-1")) false), (.assign "y" (.load (.local "t1")) false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "y")) (.const .I "1000")) (.load (.local "r")))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyIncDecKt#preAsValue(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }, { name := "y", ty := .I }], body := [(.assign "r" (.load (.local "x")) false), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "1")) false), (.assign "y" (.load (.local "r")) false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "y")) (.const .I "1000")) (.load (.local "r")))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyIncDecKt#preDec(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }, { name := "y", ty := .I }], body := [(.assign "r" (.load (.local "x")) false), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "-1")) false), (.assign "y" (.load (.local "r")) false), (.ret (some (.binop "iadd" (.load (.local "y")) (.load (.local "r")))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyIncDecKt#selfInc(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "r" (.load (.local "x")) false), (.assign "t1" (.load (.local "r")) false), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "1")) false), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "1")) false), (.assign "r" (.binop "iadd" (.load (.local "t1")) (.load (.local "r"))) false), (.ret (some (.load (.local "r"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "3880d3307ae6ce77cedd05d0989b8193d54c46b03b990419c69c6d656b319f52"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.TrickyIncDecKt#assignInc(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyIncDecKt#chainedInc(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyIncDecKt#compoundValue(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyIncDecKt#longDec(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyIncDecKt#longInc(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyIncDecKt#mixed(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyIncDecKt#multiAssign(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyIncDecKt#namesLikeTemporaries(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyIncDecKt#overflowInc(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyIncDecKt#postAsValue(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyIncDecKt#postDec(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyIncDecKt#preAsValue(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyIncDecKt#preDec(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyIncDecKt#selfInc(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
