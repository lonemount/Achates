import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongCmp#bigConst(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpgt" (.binop "lcmp" (.load (.local "x")) (.const .J "5000000000")) (.const .I "0")) [(.ret (some (.const .I "1")))] []), (.ite (.cmp "icmpgt" (.binop "lcmp" (.load (.local "x")) (.const .J "-5000000000")) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.ret (some (.const .I "-1")))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongCmp#eq(JJ)I", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpne" (.binop "lcmp" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) [(.ret (some (.const .I "20")))] []), (.ret (some (.const .I "10")))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongCmp#ge(JJ)I", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmplt" (.binop "lcmp" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) [(.ret (some (.const .I "20")))] []), (.ret (some (.const .I "10")))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongCmp#gt(JJ)I", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmple" (.binop "lcmp" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) [(.ret (some (.const .I "20")))] []), (.ret (some (.const .I "10")))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongCmp#intLong(IJ)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmplt" (.binop "lcmp" (.conv "i2l" (.load (.local "a"))) (.load (.local "b"))) (.const .I "0")) [(.ret (some (.const .I "-1")))] []), (.ite (.cmp "icmple" (.binop "lcmp" (.conv "i2l" (.load (.local "a"))) (.load (.local "b"))) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.ret (some (.const .I "1")))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongCmp#le(JJ)I", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpgt" (.binop "lcmp" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) [(.ret (some (.const .I "20")))] []), (.ret (some (.const .I "10")))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongCmp#lt(JJ)I", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpge" (.binop "lcmp" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) [(.ret (some (.const .I "20")))] []), (.ret (some (.const .I "10")))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongCmp#ltBool(JJ)Z", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpge" (.binop "lcmp" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongCmp#maxLong(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "m", ty := .J }], body := [(.assign "m" (.load (.local "a")) false), (.ite (.cmp "icmpgt" (.binop "lcmp" (.load (.local "b")) (.load (.local "a"))) (.const .I "0")) [(.assign "m" (.load (.local "b")) false)] []), (.ret (some (.load (.local "m"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongCmp#ne(JJ)I", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpeq" (.binop "lcmp" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) [(.ret (some (.const .I "20")))] []), (.ret (some (.const .I "10")))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongCmp#viaInt(JJ)I", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpne" (.conv "l2i" (.load (.local "a"))) (.conv "l2i" (.load (.local "b")))) [(.ret (some (.const .I "0")))] []), (.ret (some (.const .I "1")))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongCmp#viaLong(JJ)I", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpne" (.binop "lcmp" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.ret (some (.const .I "1")))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongCmp#zeroRight(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmplt" (.binop "lcmp" (.load (.local "x")) (.const .J "0")) (.const .I "0")) [(.ret (some (.const .I "-1")))] []), (.ite (.cmp "icmpne" (.binop "lcmp" (.load (.local "x")) (.const .J "0")) (.const .I "0")) [(.ret (some (.const .I "1")))] []), (.ret (some (.const .I "0")))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "c9fcdb8e500e246aef52a004155594e9363344583885bf821e98f925f62ae821"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.LongCmp#bigConst(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongCmp#eq(JJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongCmp#ge(JJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongCmp#gt(JJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongCmp#intLong(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongCmp#le(JJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongCmp#lt(JJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongCmp#ltBool(JJ)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongCmp#maxLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongCmp#ne(JJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongCmp#viaInt(JJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongCmp#viaLong(JJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongCmp#zeroRight(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
