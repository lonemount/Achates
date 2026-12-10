import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Names#flips(ZI)I", params := [{ name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }, { name := "acc", ty := .I }, { name := "s0", ty := .I }, { name := "s1", ty := .I }], body := [(.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.assign "acc" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.brk 0)] []), (.ite (.cmp "icmpne" (.load (.local "b_1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.assign "b_1" (.load (.local "s0")) false), (.assign "s0" (.load (.local "acc")) false), (.ite (.cmp "icmpeq" (.load (.local "b_1")) (.const .I "0")) [(.assign "s1" (.unop "ineg" (.load (.local "n"))) false)] [(.assign "s1" (.load (.local "n")) false)]), (.assign "acc" (.binop "iadd" (.load (.local "s0")) (.load (.local "s1"))) false), (.assign "n" (.binop "iadd" (.load (.local "n")) (.const .I "-1")) false)]), (.ret (some (.load (.local "acc"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Names#longTernary(JI)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .J }], body := [(.ite (.cmp "icmple" (.load (.local "b")) (.const .I "0")) [(.assign "s0" (.binop "lmul" (.load (.local "a")) (.const .J "2")) false)] [(.assign "s0" (.binop "ladd" (.load (.local "a")) (.const .J "1")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Names#nestedTernary(III)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "a")) (.load (.local "b"))) [(.ite (.cmp "icmple" (.load (.local "a")) (.load (.local "c"))) [(.assign "s0" (.load (.local "c")) false)] [(.assign "s0" (.load (.local "a")) false)])] [(.ite (.cmp "icmple" (.load (.local "b")) (.load (.local "c"))) [(.assign "s0" (.load (.local "c")) false)] [(.assign "s0" (.load (.local "b")) false)])]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Names#shortCircuit(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.block 0 [(.block 1 [(.ite (.cmp "icmpgt" (.load (.local "a")) (.const .I "0")) [(.ite (.cmp "icmpgt" (.load (.local "b")) (.const .I "0")) [(.brk 1)] [])] []), (.ite (.cmp "icmpne" (.load (.local "a")) (.load (.local "b"))) [(.assign "s0" (.const .I "0") false), (.brk 0)] [])]), (.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Names#stackName(II)I", params := [{ name := "s0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "s0_1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0_2", ty := .I }, { name := "t1", ty := .I }, { name := "t1_1", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "s0")) (.load (.local "s0_1"))) [(.assign "s0_2" (.binop "isub" (.load (.local "s0_1")) (.load (.local "s0"))) false)] [(.assign "s0_2" (.binop "isub" (.load (.local "s0")) (.load (.local "s0_1"))) false)]), (.assign "t1" (.load (.local "s0_2")) false), (.assign "t1_1" (.load (.local "t1")) false), (.assign "t1" (.binop "iadd" (.load (.local "t1")) (.const .I "1")) false), (.ret (some (.binop "iadd" (.load (.local "t1_1")) (.load (.local "t1")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "284c0e963afab8c7801d8ceb6d869464df4536f37781a64b1b9bdc6f5f674d45"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Names#flips(ZI)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Names#longTernary(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Names#nestedTernary(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Names#shortCircuit(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Names#stackName(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
