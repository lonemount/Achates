import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LoopShapes#exitsAreReturns(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.block 0 [(.loop 1 [(.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "-1")) false), (.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.brk 1)] []), (.loop 2 [(.assign "p1" (.binop "iadd" (.load (.local "p1")) (.const .I "-1")) false), (.ite (.cmp "icmple" (.load (.local "p1")) (.const .I "0")) [(.cont 1)] []), (.ite (.cmp "icmpeq" (.load (.local "p1")) (.load (.local "p0"))) [(.brk 0)] [])])]), (.ret (some (.load (.local "p0"))))]), (.ret (some (.load (.local "p1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LoopShapes#guardThenLoop(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.ret (some (.load (.local "p0"))))] []), (.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "-1")) false), (.loop 0 [(.assign "p1" (.binop "iadd" (.load (.local "p1")) (.const .I "-1")) false), (.ite (.cmp "icmpeq" (.load (.local "p1")) (.load (.local "p0"))) [(.brk 0)] [])]), (.ret (some (.load (.local "p1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LoopShapes#headerBlock0(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.loop 0 [(.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "-1")) false), (.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.brk 0)] [])]), (.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LoopShapes#headerIsJoin(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpne" (.load (.local "p0")) (.const .I "0")) [(.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "5")) false)] []), (.loop 0 [(.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "-1")) false), (.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.brk 0)] [])]), (.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LoopShapes#loopThenSameExitAsBranch(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.block 0 [(.ite (.cmp "icmpne" (.load (.local "p1")) (.const .I "0")) [(.loop 1 [(.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.brk 0)] []), (.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "-1")) false), (.assign "p1" (.binop "iadd" (.load (.local "p1")) (.const .I "1")) false)])] [])]), (.ret (some (.binop "iadd" (.load (.local "p0")) (.load (.local "p1")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LoopShapes#nestedSameExit(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.loop 0 [(.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.brk 0)] []), (.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "-1")) false), (.loop 1 [(.ite (.cmp "icmple" (.load (.local "p1")) (.const .I "0")) [(.cont 0)] []), (.assign "p1" (.binop "iadd" (.load (.local "p1")) (.const .I "-1")) false), (.ite (.cmp "icmpeq" (.load (.local "p1")) (.load (.local "p0"))) [(.brk 0)] [])])]), (.ret (some (.binop "iadd" (.load (.local "p0")) (.load (.local "p1")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LoopShapes#siblingsShareExit(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.block 0 [(.loop 1 [(.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.brk 1)] []), (.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "-1")) false), (.ite (.cmp "icmpeq" (.load (.local "p0")) (.load (.local "p1"))) [(.brk 0)] [])]), (.loop 2 [(.ite (.cmp "icmple" (.load (.local "p1")) (.const .I "0")) [(.brk 0)] []), (.assign "p1" (.binop "iadd" (.load (.local "p1")) (.const .I "-1")) false), (.ite (.cmp "icmpeq" (.load (.local "p1")) (.const .I "5")) [(.brk 0)] [])])]), (.ret (some (.binop "iadd" (.load (.local "p0")) (.load (.local "p1")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LoopShapes#trivialBlock0Loop(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.loop 0 [(.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.brk 0)] []), (.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "-1")) false)]), (.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.LoopShapes#twoBackEdges(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.loop 0 [(.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.brk 0)] []), (.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "-1")) false), (.checkDivisor (.const .I "2")), (.ite (.cmp "icmpne" (.binop "irem" (.load (.local "p0")) (.const .I "2")) (.const .I "0")) [(.assign "p1" (.binop "iadd" (.load (.local "p1")) (.const .I "1")) false), (.checkDivisor (.const .I "4")), (.ite (.cmp "icmpeq" (.binop "irem" (.load (.local "p1")) (.const .I "4")) (.const .I "0")) [(.assign "p1" (.binop "iadd" (.load (.local "p1")) (.const .I "100")) false)] [])] [])]), (.ret (some (.load (.local "p1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "0bdba9db3d56df923606339b6fd73169da1ee444c543ab8ac0ea22b4dc5e1959"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.LoopShapes#exitsAreReturns(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.LoopShapes#guardThenLoop(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.LoopShapes#headerBlock0(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.LoopShapes#headerIsJoin(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.LoopShapes#loopThenSameExitAsBranch(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.LoopShapes#nestedSameExit(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.LoopShapes#siblingsShareExit(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.LoopShapes#trivialBlock0Loop(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.LoopShapes#twoBackEdges(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
