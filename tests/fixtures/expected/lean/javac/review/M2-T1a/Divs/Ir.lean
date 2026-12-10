import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Divs#bothArms(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "b")) (.const .I "0")) [(.ite (.cmp "icmpeq" (.load (.local "a")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.checkDivisor (.load (.local "a"))), (.assign "s0" (.binop "idiv" (.load (.local "b")) (.load (.local "a"))) false)])] [(.checkDivisor (.load (.local "b"))), (.assign "s0" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Divs#divInLoopCond(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.loop 0 [(.checkDivisor (.load (.local "b"))), (.ite (.cmp "icmple" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) (.load (.local "i"))) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "i"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Divs#guardedAnd(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.block 0 [(.ite (.cmp "icmpne" (.load (.local "b")) (.const .I "0")) [(.checkDivisor (.load (.local "b"))), (.ite (.cmp "icmpgt" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) (.const .I "1")) [(.checkDivisor (.load (.local "b"))), (.assign "s0" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) false), (.brk 0)] [])] []), (.assign "s0" (.const .I "-1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Divs#id(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.load (.local "x"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Divs#inArgs(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkDivisor (.load (.local "b"))), (.assign "t1" (.call "review.Divs#id(I)I" [(.binop "idiv" (.load (.local "a")) (.load (.local "b")))] none)), (.checkDivisor (.load (.local "a"))), (.assign "t2" (.call "review.Divs#id(I)I" [(.binop "idiv" (.load (.local "b")) (.load (.local "a")))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Divs#inCond(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ite (.cmp "icmple" (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) (.const .I "2")) [(.ret (some (.const .I "0")))] []), (.ret (some (.const .I "1")))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Divs#inSelector(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.switch (.binop "irem" (.load (.local "a")) (.load (.local "b"))) [(["0"], [(.ret (some (.const .I "0")))])] [(.ret (some (.const .I "1")))])], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Divs#longDiv(JJI)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .J }], body := [(.ite (.cmp "icmple" (.load (.local "c")) (.const .I "0")) [(.checkDivisor (.load (.local "b"))), (.assign "s0" (.binop "lrem" (.load (.local "a")) (.load (.local "b"))) false)] [(.checkDivisor (.load (.local "b"))), (.assign "s0" (.binop "ldiv" (.load (.local "a")) (.load (.local "b"))) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Divs#loopDivisorChanges(III)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.checkDivisor (.load (.local "b"))), (.assign "s" (.binop "iadd" (.load (.local "s")) (.binop "idiv" (.load (.local "a")) (.load (.local "b")))) false), (.assign "b" (.binop "isub" (.load (.local "b")) (.const .I "1")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Divs#remAfterBreak(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "d", ty := .I }, { name := "i", ty := .I }], body := [(.assign "d" (.load (.local "b")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "3")) [(.brk 0)] []), (.ite (.cmp "icmpgt" (.load (.local "d")) (.const .I "2")) [(.brk 0)] []), (.assign "d" (.binop "iadd" (.load (.local "d")) (.const .I "1")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.checkDivisor (.load (.local "d"))), (.ret (some (.binop "irem" (.load (.local "a")) (.load (.local "d")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "000d061e08c54f60e9429dfdbc0dac1eaf5fba12fa23fa2dc4f702a3237c8cd9"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Divs#bothArms(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Divs#divInLoopCond(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Divs#guardedAnd(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Divs#id(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Divs#inArgs(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Divs#inCond(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Divs#inSelector(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Divs#longDiv(JJI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Divs#loopDivisorChanges(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Divs#remAfterBreak(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
