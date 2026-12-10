import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.BoolBranchKt#cmpInt(II)Z", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpge" (.load (.local "a")) (.load (.local "b"))) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.BoolBranchKt#cmpLong(JJ)Z", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmplt" (.binop "lcmp" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.BoolBranchKt#cmpMixed(IJ)Z", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpeq" (.binop "lcmp" (.conv "i2l" (.load (.local "a"))) (.load (.local "b"))) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.BoolBranchKt#cond(ZJ)I", params := [{ name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.block 0 [(.ite (.cmp "icmpne" (.load (.local "b_1")) (.const .I "0")) [(.ite (.cmp "icmpgt" (.binop "lcmp" (.load (.local "x")) (.const .J "0")) (.const .I "0")) [(.assign "s0" (.const .I "1") false), (.brk 0)] [])] []), (.assign "s0" (.const .I "2") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.BoolBranchKt#eitherNeg(II)Z", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.block 0 [(.ite (.cmp "icmpge" (.load (.local "a")) (.const .I "0")) [(.ite (.cmp "icmpge" (.load (.local "b")) (.const .I "0")) [(.assign "s0" (.const .I "0") false), (.brk 0)] [])] []), (.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.BoolBranchKt#loopWhile(ZI)I", params := [{ name := "up", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "up_1", ty := .I }, { name := "s", ty := .I }, { name := "s0", ty := .I }, { name := "go", ty := .I }, { name := "i", ty := .I }, { name := "s1", ty := .I }], body := [(.assign "up_1" (.conv "ofBool" (.load (.local "up"))) false), (.assign "s" (.const .I "0") false), (.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.assign "go" (.load (.local "s0")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpeq" (.load (.local "go")) (.const .I "0")) [(.brk 0)] []), (.assign "s0" (.load (.local "s")) false), (.ite (.cmp "icmpeq" (.load (.local "up_1")) (.const .I "0")) [(.assign "s1" (.unop "ineg" (.load (.local "i"))) false)] [(.assign "s1" (.load (.local "i")) false)]), (.assign "s" (.binop "iadd" (.load (.local "s0")) (.load (.local "s1"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.assign "go" (.load (.local "s0")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.BoolBranchKt#passThroughIf(Z)Z", params := [{ name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.ite (.cmp "icmpeq" (.load (.local "b_1")) (.const .I "0")) [(.ret (some (.conv "toBool" (.const .I "0"))))] []), (.ret (some (.conv "toBool" (.const .I "1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.BoolBranchKt#pick(ZII)I", params := [{ name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.ite (.cmp "icmpeq" (.load (.local "b_1")) (.const .I "0")) [(.ret (some (.load (.local "y"))))] []), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.BoolBranchKt#pickNot(ZII)I", params := [{ name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.ite (.cmp "icmpne" (.load (.local "b_1")) (.const .I "0")) [(.ret (some (.binop "iadd" (.load (.local "y")) (.const .I "1"))))] []), (.ret (some (.binop "isub" (.load (.local "x")) (.const .I "1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.BoolBranchKt#rangeCheck(III)Z", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "lo", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "hi", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.block 0 [(.ite (.cmp "icmpge" (.load (.local "x")) (.load (.local "lo"))) [(.ite (.cmp "icmplt" (.load (.local "x")) (.load (.local "hi"))) [(.assign "s0" (.const .I "1") false), (.brk 0)] [])] []), (.assign "s0" (.const .I "0") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.BoolBranchKt#two(ZZ)I", params := [{ name := "a", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }], body := [(.assign "a_1" (.conv "ofBool" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.ite (.cmp "icmpeq" (.load (.local "a_1")) (.const .I "0")) [(.ite (.cmp "icmpeq" (.load (.local "b_1")) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.ret (some (.const .I "1")))] []), (.ite (.cmp "icmpeq" (.load (.local "b_1")) (.const .I "0")) [(.ret (some (.const .I "10")))] []), (.ret (some (.const .I "11")))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "4d99ef3b006fc5a8661bee20f71605144d3ee8b2b32a913d51a1d7ab1da36617"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.BoolBranchKt#cmpInt(II)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.BoolBranchKt#cmpLong(JJ)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.BoolBranchKt#cmpMixed(IJ)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.BoolBranchKt#cond(ZJ)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.BoolBranchKt#eitherNeg(II)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.BoolBranchKt#loopWhile(ZI)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.BoolBranchKt#passThroughIf(Z)Z", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.BoolBranchKt#pick(ZII)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.BoolBranchKt#pickNot(ZII)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.BoolBranchKt#rangeCheck(III)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.BoolBranchKt#two(ZZ)I", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
