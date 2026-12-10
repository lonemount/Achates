import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtWhenNoSubjectKt#asStatement(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.const .I "0") false), (.ite (.cmp "icmple" (.load (.local "x")) (.const .I "10")) [(.ite (.cmp "icmpgt" (.load (.local "x")) (.const .I "5")) [(.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "10")) false)] [])] [(.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "1")) false)]), (.checkDivisor (.const .I "2")), (.ite (.cmp "icmpeq" (.binop "irem" (.load (.local "x")) (.const .I "2")) (.const .I "0")) [(.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "100")) false)] []), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtWhenNoSubjectKt#classify(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.block 0 [(.ite (.cmp "icmpne" (.load (.local "a")) (.load (.local "b"))) [(.ite (.cmp "icmplt" (.load (.local "a")) (.const .I "0")) [(.ite (.cmp "icmplt" (.load (.local "b")) (.const .I "0")) [(.assign "s0" (.const .I "1") false), (.brk 0)] [])] []), (.ite (.cmp "icmpge" (.load (.local "a")) (.const .I "0")) [(.ite (.cmp "icmpge" (.load (.local "b")) (.const .I "0")) [(.ite (.cmp "icmple" (.load (.local "a")) (.load (.local "b"))) [(.assign "s0" (.const .I "4") false), (.brk 0)] []), (.assign "s0" (.const .I "3") false), (.brk 0)] [])] []), (.assign "s0" (.const .I "2") false)] [(.assign "s0" (.const .I "0") false)])]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtWhenNoSubjectKt#firstTrue(ZZZ)I", params := [{ name := "a", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "c_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "a_1" (.conv "ofBool" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.ite (.cmp "icmpeq" (.load (.local "a_1")) (.const .I "0")) [(.ite (.cmp "icmpeq" (.load (.local "b_1")) (.const .I "0")) [(.ite (.cmp "icmpeq" (.load (.local "c_1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "3") false)])] [(.assign "s0" (.const .I "2") false)])] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtWhenNoSubjectKt#sideConditions(JI)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .J }], body := [(.ite (.cmp "icmple" (.binop "lcmp" (.load (.local "x")) (.const .J "100")) (.const .I "0")) [(.ite (.cmp "icmple" (.load (.local "y")) (.const .I "10")) [(.ite (.cmp "icmpge" (.binop "lcmp" (.load (.local "x")) (.const .J "-100")) (.const .I "0")) [(.assign "s0" (.const .J "0") false)] [(.assign "s0" (.unop "lneg" (.load (.local "x"))) false)])] [(.assign "s0" (.binop "ladd" (.load (.local "x")) (.conv "i2l" (.load (.local "y")))) false)])] [(.assign "s0" (.load (.local "x")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtWhenNoSubjectKt#sign(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "x")) (.const .I "0")) [(.ite (.cmp "icmpge" (.load (.local "x")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "-1") false)])] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtWhenNoSubjectKt#signOwnLines(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "x")) (.const .I "0")) [(.ite (.cmp "icmpge" (.load (.local "x")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "-1") false)])] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "95057cf5e8cae16dc379a23a6b4ffca35bb9356ae41b83e77585f35937be4ccd"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.KtWhenNoSubjectKt#asStatement(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtWhenNoSubjectKt#classify(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtWhenNoSubjectKt#firstTrue(ZZZ)I", [], [(.inRange 0), (.inRange 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtWhenNoSubjectKt#sideConditions(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtWhenNoSubjectKt#sign(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtWhenNoSubjectKt#signOwnLines(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
