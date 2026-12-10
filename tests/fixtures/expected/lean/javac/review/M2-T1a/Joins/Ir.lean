import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Joins#armAssign(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "s1", ty := .I }], body := [(.assign "s0" (.load (.local "a")) false), (.ite (.cmp "icmple" (.load (.local "a")) (.const .I "0")) [(.assign "s1" (.load (.local "b")) false)] [(.assign "a" (.load (.local "b")) false), (.assign "s1" (.load (.local "b")) false)]), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "s0")) (.load (.local "s1"))) (.load (.local "a")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Joins#asInt(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "s1", ty := .I }, { name := "r", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "a")) (.load (.local "b"))) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ite (.cmp "icmpne" (.load (.local "a")) (.load (.local "b"))) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "1") false)]), (.assign "r" (.binop "iadd" (.load (.local "s0")) (.load (.local "s1"))) false), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Joins#chain(III)Z", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.block 0 [(.block 1 [(.ite (.cmp "icmpgt" (.load (.local "a")) (.const .I "0")) [(.ite (.cmp "icmpgt" (.load (.local "b")) (.const .I "0")) [(.brk 1)] [])] []), (.ite (.cmp "icmple" (.load (.local "c")) (.const .I "0")) [(.assign "s0" (.const .I "0") false), (.brk 0)] [])]), (.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Joins#condDiv(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "s1", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "b")) (.const .I "1")) [(.assign "s0" (.load (.local "a")) false)] [(.checkDivisor (.load (.local "b"))), (.assign "s0" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) false)]), (.ite (.cmp "icmple" (.load (.local "a")) (.const .I "1")) [(.assign "s1" (.load (.local "b")) false)] [(.checkDivisor (.load (.local "a"))), (.assign "s1" (.binop "idiv" (.load (.local "b")) (.load (.local "a"))) false)]), (.ret (some (.binop "iadd" (.load (.local "s0")) (.load (.local "s1")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Joins#heldAcrossStore(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "a")) (.load (.local "b"))) [(.assign "s0" (.load (.local "b")) false)] [(.assign "s0" (.load (.local "a")) false)]), (.assign "a" (.const .I "7") false), (.ret (some (.binop "iadd" (.load (.local "s0")) (.const .I "7"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Joins#longUnder(JI)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .J }, { name := "s1", ty := .J }], body := [(.assign "s0" (.load (.local "x")) false), (.ite (.cmp "icmple" (.load (.local "k")) (.const .I "0")) [(.assign "s1" (.const .J "2") false)] [(.assign "s1" (.const .J "1") false)]), (.ret (some (.binop "ladd" (.load (.local "s0")) (.binop "lmul" (.load (.local "s1")) (.conv "i2l" (.load (.local "k")))))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Joins#nested(III)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "a")) (.const .I "0")) [(.ite (.cmp "icmple" (.load (.local "c")) (.const .I "0")) [(.assign "s0" (.unop "ineg" (.load (.local "c"))) false)] [(.assign "s0" (.load (.local "c")) false)])] [(.ite (.cmp "icmple" (.load (.local "b")) (.const .I "0")) [(.assign "s0" (.binop "isub" (.load (.local "a")) (.load (.local "b"))) false)] [(.assign "s0" (.binop "iadd" (.load (.local "a")) (.load (.local "b"))) false)])]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Joins#twoLevels(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }, { name := "s0", ty := .I }, { name := "s1", ty := .I }], body := [(.assign "r" (.load (.local "a")) false), (.assign "s0" (.load (.local "r")) false), (.ite (.cmp "icmple" (.load (.local "a")) (.load (.local "b"))) [(.assign "r" (.unop "ineg" (.load (.local "b"))) false), (.assign "s1" (.unop "ineg" (.load (.local "b"))) false)] [(.assign "r" (.load (.local "b")) false), (.assign "s1" (.load (.local "b")) false)]), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "s0")) (.load (.local "s1"))) (.load (.local "r")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "75c540551434b84c29122f1f35814bd409d8925da904820cb57ad71787bb0e66"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Joins#armAssign(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Joins#asInt(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Joins#chain(III)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Joins#condDiv(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Joins#heldAcrossStore(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Joins#longUnder(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Joins#nested(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Joins#twoLevels(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
