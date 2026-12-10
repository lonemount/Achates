import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.StackJoin#cmpReadsStackVar(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "s0" (.load (.local "p0")) false), (.loop 0 [(.assign "t1" (.load (.local "s0")) false), (.assign "s0" (.load (.local "p1")) false), (.ite (.cmp "icmple" (.load (.local "t1")) (.const .I "0")) [(.brk 0)] []), (.assign "p1" (.binop "iadd" (.load (.local "p1")) (.const .I "-1")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.StackJoin#dupJoin(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.assign "s0" (.load (.local "p0")) false), (.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.assign "s0" (.binop "isub" (.load (.local "s0")) (.const .I "2")) false)] [(.assign "s0" (.binop "iadd" (.load (.local "s0")) (.const .I "1")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.StackJoin#headerStack(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "s0" (.const .I "0") false), (.loop 0 [(.assign "t1" (.binop "iadd" (.load (.local "s0")) (.load (.local "p0"))) false), (.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "-1")) false), (.assign "s0" (.load (.local "t1")) false), (.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.brk 0)] [])]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.StackJoin#longUnder(JI)J", params := [{ name := "p0", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .J }], body := [(.assign "s0" (.load (.local "p0")) false), (.ite (.cmp "icmpgt" (.load (.local "p1")) (.const .I "0")) [(.assign "s0" (.binop "lmul" (.load (.local "s0")) (.load (.local "s0"))) false)] [(.assign "s0" (.binop "ladd" (.load (.local "s0")) (.const .J "5")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.StackJoin#permute(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "s1", ty := .I }, { name := "s2", ty := .I }], body := [(.assign "s0" (.load (.local "p1")) false), (.assign "s1" (.load (.local "p1")) false), (.assign "s2" (.load (.local "p0")) false), (.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.assign "p1" (.load (.local "s2")) false), (.assign "s0" (.binop "iadd" (.binop "isub" (.load (.local "s0")) (.load (.local "s1"))) (.load (.local "p1"))) false)] [(.assign "p0" (.load (.local "s2")) false), (.assign "s0" (.binop "iadd" (.load (.local "s0")) (.load (.local "s1"))) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.StackJoin#swapJoin(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "s1", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "s0" (.load (.local "p0")) false), (.assign "s1" (.load (.local "p1")) false), (.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.assign "t1" (.load (.local "s0")) false), (.assign "s0" (.load (.local "s1")) false), (.assign "s1" (.load (.local "t1")) false)] []), (.ret (some (.binop "isub" (.load (.local "s0")) (.load (.local "s1")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.StackJoin#twoDeep(III)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p2", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "s1", ty := .I }], body := [(.assign "s0" (.load (.local "p0")) false), (.assign "s1" (.load (.local "p1")) false), (.ite (.cmp "icmpgt" (.load (.local "p2")) (.const .I "0")) [(.assign "s0" (.binop "isub" (.load (.local "s1")) (.load (.local "s0"))) false)] [(.assign "s0" (.binop "iadd" (.load (.local "s0")) (.load (.local "s1"))) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "1af862d80d51a855b61910129fe2c074dd02371477213ccd786a12d29c0e3ef3"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.StackJoin#cmpReadsStackVar(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.StackJoin#dupJoin(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.StackJoin#headerStack(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.StackJoin#longUnder(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.StackJoin#permute(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.StackJoin#swapJoin(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.StackJoin#twoDeep(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
