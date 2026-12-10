import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ShortCircuitAnd#both(ZZ)Z", params := [{ name := "a", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "a_1" (.conv "ofBool" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.block 0 [(.ite (.cmp "icmpne" (.load (.local "a_1")) (.const .I "0")) [(.ite (.cmp "icmpne" (.load (.local "b_1")) (.const .I "0")) [(.assign "s0" (.const .I "1") false), (.brk 0)] [])] []), (.assign "s0" (.const .I "0") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ShortCircuitAnd#conditionAnd(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpgt" (.load (.local "a")) (.const .I "0")) [(.ite (.cmp "icmpgt" (.load (.local "b")) (.const .I "0")) [(.ret (some (.const .I "1")))] [])] []), (.ret (some (.const .I "0")))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ShortCircuitAnd#inRange(III)Z", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "lo", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "hi", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.block 0 [(.ite (.cmp "icmpge" (.load (.local "x")) (.load (.local "lo"))) [(.ite (.cmp "icmple" (.load (.local "x")) (.load (.local "hi"))) [(.assign "s0" (.const .I "1") false), (.brk 0)] [])] []), (.assign "s0" (.const .I "0") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ShortCircuitAnd#longAnd(JJ)Z", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.block 0 [(.ite (.cmp "icmpgt" (.binop "lcmp" (.load (.local "a")) (.const .J "0")) (.const .I "0")) [(.ite (.cmp "icmplt" (.binop "lcmp" (.load (.local "b")) (.const .J "0")) (.const .I "0")) [(.assign "s0" (.const .I "1") false), (.brk 0)] [])] []), (.assign "s0" (.const .I "0") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ShortCircuitAnd#loopCondition(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "20")) [(.brk 0)] []), (.ite (.cmp "icmpge" (.binop "imul" (.load (.local "i")) (.load (.local "i"))) (.load (.local "a"))) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "i"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ShortCircuitAnd#negatedOperand(ZZ)I", params := [{ name := "a", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "a_1" (.conv "ofBool" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.block 0 [(.ite (.cmp "icmpne" (.load (.local "a_1")) (.const .I "0")) [(.ite (.cmp "icmpeq" (.load (.local "b_1")) (.const .I "0")) [(.assign "s0" (.const .I "7") false), (.brk 0)] [])] []), (.assign "s0" (.const .I "9") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ShortCircuitAnd#threeAnd(III)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpne" (.load (.local "a")) (.const .I "0")) [(.ite (.cmp "icmpne" (.load (.local "b")) (.const .I "0")) [(.ite (.cmp "icmpne" (.load (.local "c")) (.const .I "0")) [(.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "a")) (.load (.local "b"))) (.load (.local "c")))))] [])] [])] []), (.ret (some (.const .I "-1")))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ShortCircuitAnd#viaLocal(II)Z", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "r", ty := .I }], body := [(.block 0 [(.ite (.cmp "icmpeq" (.load (.local "a")) (.load (.local "b"))) [(.ite (.cmp "icmpne" (.load (.local "a")) (.const .I "0")) [(.assign "s0" (.const .I "1") false), (.brk 0)] [])] []), (.assign "s0" (.const .I "0") false)]), (.assign "r" (.load (.local "s0")) false), (.ret (some (.conv "toBool" (.load (.local "r")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "1c5e639662ef388e822e0a5ced9a16082ad84d56f2b018af0aa6c3bc6d5710a2"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.ShortCircuitAnd#both(ZZ)Z", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ShortCircuitAnd#conditionAnd(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ShortCircuitAnd#inRange(III)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ShortCircuitAnd#longAnd(JJ)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ShortCircuitAnd#loopCondition(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ShortCircuitAnd#negatedOperand(ZZ)I", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ShortCircuitAnd#threeAnd(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ShortCircuitAnd#viaLocal(II)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
