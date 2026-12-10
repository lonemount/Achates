import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongCmpKt#bigConst(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpgt" (.binop "lcmp" (.load (.local "x")) (.const .J "5000000000")) (.const .I "0")) [(.ret (some (.const .I "1")))] []), (.ite (.cmp "icmpgt" (.binop "lcmp" (.load (.local "x")) (.const .J "-5000000000")) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.ret (some (.const .I "-1")))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongCmpKt#eq(JJ)I", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpne" (.binop "lcmp" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) [(.ret (some (.const .I "20")))] []), (.ret (some (.const .I "10")))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongCmpKt#ge(JJ)I", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmplt" (.binop "lcmp" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) [(.ret (some (.const .I "20")))] []), (.ret (some (.const .I "10")))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongCmpKt#gt(JJ)I", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmple" (.binop "lcmp" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) [(.ret (some (.const .I "20")))] []), (.ret (some (.const .I "10")))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongCmpKt#intLong(IJ)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmplt" (.binop "lcmp" (.conv "i2l" (.load (.local "a"))) (.load (.local "b"))) (.const .I "0")) [(.ret (some (.const .I "-1")))] []), (.ite (.cmp "icmple" (.binop "lcmp" (.conv "i2l" (.load (.local "a"))) (.load (.local "b"))) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.ret (some (.const .I "1")))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongCmpKt#le(JJ)I", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpgt" (.binop "lcmp" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) [(.ret (some (.const .I "20")))] []), (.ret (some (.const .I "10")))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongCmpKt#lt(JJ)I", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpge" (.binop "lcmp" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) [(.ret (some (.const .I "20")))] []), (.ret (some (.const .I "10")))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongCmpKt#ltBool(JJ)Z", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpge" (.binop "lcmp" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongCmpKt#maxLong(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "m", ty := .J }], body := [(.assign "m" (.load (.local "a")) false), (.ite (.cmp "icmpgt" (.binop "lcmp" (.load (.local "b")) (.load (.local "a"))) (.const .I "0")) [(.assign "m" (.load (.local "b")) false)] []), (.ret (some (.load (.local "m"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongCmpKt#ne(JJ)I", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpeq" (.binop "lcmp" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) [(.ret (some (.const .I "20")))] []), (.ret (some (.const .I "10")))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongCmpKt#viaInt(JJ)I", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpne" (.conv "l2i" (.load (.local "a"))) (.conv "l2i" (.load (.local "b")))) [(.ret (some (.const .I "0")))] []), (.ret (some (.const .I "1")))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongCmpKt#viaLong(JJ)I", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpne" (.binop "lcmp" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.ret (some (.const .I "1")))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LongCmpKt#zeroRight(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmplt" (.binop "lcmp" (.load (.local "x")) (.const .J "0")) (.const .I "0")) [(.ret (some (.const .I "-1")))] []), (.ite (.cmp "icmpne" (.binop "lcmp" (.load (.local "x")) (.const .J "0")) (.const .I "0")) [(.ret (some (.const .I "1")))] []), (.ret (some (.const .I "0")))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "d4a4144067a2f6983e51c78ec508022d28756c4e6a140abccf9b6d4f00641a99"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.LongCmpKt#bigConst(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongCmpKt#eq(JJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongCmpKt#ge(JJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongCmpKt#gt(JJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongCmpKt#intLong(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongCmpKt#le(JJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongCmpKt#lt(JJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongCmpKt#ltBool(JJ)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongCmpKt#maxLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongCmpKt#ne(JJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongCmpKt#viaInt(JJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongCmpKt#viaLong(JJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LongCmpKt#zeroRight(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
