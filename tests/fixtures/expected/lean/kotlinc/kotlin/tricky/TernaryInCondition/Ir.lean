import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryInConditionKt#booleanArms(ZII)I", params := [{ name := "f", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "f_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "f_1" (.conv "ofBool" (.load (.local "f"))) false), (.ite (.cmp "icmpeq" (.load (.local "f_1")) (.const .I "0")) [(.ite (.cmp "icmple" (.load (.local "b")) (.load (.local "a"))) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)])] [(.ite (.cmp "icmple" (.load (.local "a")) (.load (.local "b"))) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)])]), (.ite (.cmp "icmpeq" (.load (.local "s0")) (.const .I "0")) [(.ret (some (.load (.local "b"))))] []), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryInConditionKt#bothSides(IIII)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "s1", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "a")) (.load (.local "b"))) [(.assign "s0" (.load (.local "b")) false)] [(.assign "s0" (.load (.local "a")) false)]), (.ite (.cmp "icmple" (.load (.local "c")) (.load (.local "d"))) [(.assign "s1" (.load (.local "d")) false)] [(.assign "s1" (.load (.local "c")) false)]), (.ite (.cmp "icmpne" (.load (.local "s0")) (.load (.local "s1"))) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryInConditionKt#insideLoopTest(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "10")) [(.brk 0)] []), (.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.assign "s0" (.const .I "5") false)] [(.assign "s0" (.load (.local "n")) false)]), (.ite (.cmp "icmpgt" (.load (.local "s0")) (.load (.local "i"))) [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "1")) false)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryInConditionKt#minNegative(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpge" (.load (.local "a")) (.load (.local "b"))) [(.assign "s0" (.load (.local "b")) false)] [(.assign "s0" (.load (.local "a")) false)]), (.ite (.cmp "icmpge" (.load (.local "s0")) (.const .I "0")) [(.assign "s0" (.const .I "2") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryInConditionKt#operandOfIf(III)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "a")) (.const .I "0")) [(.assign "s0" (.load (.local "c")) false)] [(.assign "s0" (.load (.local "b")) false)]), (.ite (.cmp "icmple" (.load (.local "s0")) (.const .I "10")) [(.ret (some (.const .I "0")))] []), (.ret (some (.const .I "1")))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TernaryInConditionKt#whileTest(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmple" (.load (.local "a")) (.const .I "20")) [(.assign "s0" (.const .I "7") false)] [(.assign "s0" (.const .I "20") false)]), (.ite (.cmp "icmple" (.load (.local "s0")) (.load (.local "i"))) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "i"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "5da9b0eb417ab9371f0777d7c89fe87e0b884977cd6992a2f5703f95b73533e6"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.TernaryInConditionKt#booleanArms(ZII)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryInConditionKt#bothSides(IIII)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryInConditionKt#insideLoopTest(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryInConditionKt#minNegative(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryInConditionKt#operandOfIf(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TernaryInConditionKt#whileTest(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
