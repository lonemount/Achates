import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.D2Shapes#boolDivisorLoop(II)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }, { name := "t1", ty := .I }, { name := "b", ty := .I }, { name := "s0", ty := .I }, { name := "s1", ty := .I }, { name := "s2", ty := .I }], body := [(.assign "r" (.load (.local "y")) false), (.loop 0 [(.ite (.cmp "icmple" (.load (.local "r")) (.const .I "0")) [(.brk 0)] []), (.assign "t1" (.call "review.D2Shapes#nonZero(I)Z" [(.binop "iadd" (.load (.local "p")) (.const .I "1000000"))] none)), (.assign "b" (.load (.local "t1")) false), (.assign "s0" (.binop "isub" (.load (.local "r")) (.const .I "1")) false), (.assign "s1" (.const .I "7") false), (.ite (.cmp "icmpeq" (.load (.local "b")) (.const .I "0")) [(.assign "s2" (.const .I "1") false)] [(.assign "s2" (.const .I "2") false)]), (.checkDivisor (.load (.local "s2"))), (.assign "r" (.binop "isub" (.load (.local "s0")) (.binop "irem" (.load (.local "s1")) (.load (.local "s2")))) false)]), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.D2Shapes#calleeDividesLoop(II)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "r" (.load (.local "y")) false), (.loop 0 [(.ite (.cmp "icmple" (.load (.local "r")) (.const .I "0")) [(.brk 0)] []), (.assign "t1" (.call "review.D2Shapes#divideBy(I)I" [(.binop "iadd" (.load (.local "p")) (.const .I "-1"))] none)), (.assign "r" (.binop "isub" (.binop "isub" (.load (.local "r")) (.const .I "1")) (.load (.local "t1"))) false)]), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.D2Shapes#callsALoop(II)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "r" (.load (.local "y")) false), (.loop 0 [(.ite (.cmp "icmple" (.load (.local "r")) (.const .I "0")) [(.brk 0)] []), (.assign "t1" (.call "review.D2Shapes#countTo(II)I" [(.binop "iadd" (.load (.local "p")) (.const .I "1000000")), (.binop "iadd" (.load (.local "p")) (.const .I "999990"))] none)), (.assign "r" (.binop "iadd" (.binop "isub" (.binop "isub" (.load (.local "r")) (.const .I "1")) (.load (.local "t1"))) (.const .I "10")) false)]), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.D2Shapes#convLoop(II)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.load (.local "y")) false), (.loop 0 [(.ite (.cmp "icmple" (.load (.local "r")) (.const .I "0")) [(.brk 0)] []), (.checkDivisor (.conv "l2i" (.binop "ladd" (.conv "i2l" (.load (.local "p"))) (.const .J "1000000000000")))), (.assign "r" (.binop "iadd" (.binop "isub" (.load (.local "r")) (.const .I "1")) (.binop "idiv" (.const .I "7") (.conv "l2i" (.binop "ladd" (.conv "i2l" (.load (.local "p"))) (.const .J "1000000000000"))))) false), (.ite (.cmp "icmpeq" (.binop "lcmp" (.binop "ladd" (.conv "i2l" (.load (.local "r"))) (.const .J "1000000000000")) (.const .J "5")) (.const .I "0")) [(.brk 0)] [])]), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.D2Shapes#countTo(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "acc", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.loop 0 [(.ite (.cmp "icmpge" (.load (.local "acc")) (.load (.local "x"))) [(.brk 0)] []), (.assign "acc" (.binop "iadd" (.load (.local "acc")) (.const .I "1")) false)]), (.ret (some (.load (.local "acc"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.D2Shapes#divideBy(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.binop "iadd" (.load (.local "x")) (.const .I "1000000"))), (.ret (some (.binop "idiv" (.const .I "7") (.binop "iadd" (.load (.local "x")) (.const .I "1000000")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.D2Shapes#hashSwitchLoop(II)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "acc", ty := .I }, { name := "i", ty := .I }], body := [(.assign "acc" (.load (.local "y")) false), (.assign "i" (.const .I "0") false), (.block 0 [(.loop 1 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "3")) [(.brk 1)] []), (.switch (.load (.local "p")) [(["-2147483648"], [(.checkDivisor (.binop "imul" (.load (.local "p")) (.const .I "1000000007"))), (.assign "acc" (.binop "irem" (.load (.local "acc")) (.binop "imul" (.load (.local "p")) (.const .I "1000000007"))) false)]), (["1000000007"], [(.checkDivisor (.binop "isub" (.load (.local "p")) (.const .I "1"))), (.assign "acc" (.binop "idiv" (.load (.local "acc")) (.binop "isub" (.load (.local "p")) (.const .I "1"))) false)]), (["2147483647"], [(.checkDivisor (.binop "isub" (.load (.local "p")) (.const .I "1000000007"))), (.assign "acc" (.binop "idiv" (.load (.local "acc")) (.binop "isub" (.load (.local "p")) (.const .I "1000000007"))) false)])] [(.assign "acc" (.binop "iadd" (.load (.local "acc")) (.binop "iadd" (.load (.local "p")) (.const .I "1000000"))) false)]), (.ite (.cmp "icmpeq" (.load (.local "acc")) (.const .I "7")) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "acc"))))]), (.ret (some (.load (.local "acc"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.D2Shapes#mulConstDivisorLoop(II)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.load (.local "y")) false), (.loop 0 [(.ite (.cmp "icmple" (.load (.local "r")) (.const .I "0")) [(.brk 0)] []), (.checkDivisor (.binop "iadd" (.binop "imul" (.load (.local "p")) (.const .I "1000000007")) (.const .I "1"))), (.assign "r" (.binop "iadd" (.binop "isub" (.load (.local "r")) (.const .I "1")) (.binop "idiv" (.const .I "7") (.binop "iadd" (.binop "imul" (.load (.local "p")) (.const .I "1000000007")) (.const .I "1")))) false)]), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.D2Shapes#mutualA(IJ)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "q", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }, { name := "t1", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "p")) (.const .I "0")) [(.ret (some (.load (.local "p"))))] []), (.checkDivisor (.binop "iadd" (.binop "iadd" (.load (.local "p")) (.const .I "-1")) (.const .I "2"))), (.assign "r" (.binop "idiv" (.const .I "7") (.binop "iadd" (.binop "iadd" (.load (.local "p")) (.const .I "-1")) (.const .I "2"))) false), (.assign "t1" (.call "review.D2Shapes#mutualB(IJ)I" [(.load (.local "r")), (.load (.local "q"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.D2Shapes#mutualB(IJ)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "q", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.ite (.cmp "icmpeq" (.binop "lcmp" (.load (.local "q")) (.const .J "-5")) (.const .I "0")) [(.ret (some (.load (.local "p"))))] []), (.assign "t1" (.call "review.D2Shapes#mutualC(IJ)I" [(.load (.local "p")), (.binop "lsub" (.load (.local "q")) (.const .J "1"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.D2Shapes#mutualC(IJ)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "q", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .J }, { name := "t1", ty := .I }], body := [(.checkDivisor (.binop "ladd" (.conv "i2l" (.binop "imul" (.load (.local "p")) (.const .I "1000000007"))) (.const .J "1000000000000"))), (.assign "r" (.binop "lrem" (.load (.local "q")) (.binop "ladd" (.conv "i2l" (.binop "imul" (.load (.local "p")) (.const .I "1000000007"))) (.const .J "1000000000000"))) false), (.assign "t1" (.call "review.D2Shapes#mutualD(IJ)I" [(.load (.local "p")), (.load (.local "r"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.D2Shapes#mutualD(IJ)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "q", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "t1", ty := .I }], body := [(.ite (.cmp "icmplt" (.conv "l2i" (.load (.local "q"))) (.load (.local "p"))) [(.ret (some (.load (.local "p"))))] []), (.checkDivisor (.binop "ior" (.conv "l2i" (.binop "ladd" (.load (.local "q")) (.const .J "1000000000000"))) (.const .I "1"))), (.assign "s" (.binop "irem" (.load (.local "p")) (.binop "ior" (.conv "l2i" (.binop "ladd" (.load (.local "q")) (.const .J "1000000000000"))) (.const .I "1"))) false), (.assign "t1" (.call "review.D2Shapes#mutualA(IJ)I" [(.binop "isub" (.load (.local "s")) (.const .I "1")), (.load (.local "q"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.D2Shapes#negLongShiftLoop(JI)J", params := [{ name := "q", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "s", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "acc", ty := .J }, { name := "i", ty := .I }], body := [(.assign "acc" (.load (.local "q")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "3")) [(.brk 0)] []), (.checkDivisor (.binop "lshl" (.const .J "-1") (.load (.local "s")))), (.assign "acc" (.binop "lsub" (.binop "ladd" (.binop "ldiv" (.load (.local "acc")) (.binop "lshl" (.const .J "-1") (.load (.local "s")))) (.binop "lushr" (.const .J "-5") (.load (.local "s")))) (.binop "lshr" (.const .J "-5") (.load (.local "s")))) false), (.ite (.cmp "icmpeq" (.binop "lcmp" (.load (.local "acc")) (.const .J "3")) (.const .I "0")) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "acc"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.D2Shapes#nonZero(I)Z", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpeq" (.load (.local "x")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "079c9e43dee56b0655b089c3d7bdab94774a5c70847d68591d7f054e10489960"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.D2Shapes#boolDivisorLoop(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.D2Shapes#calleeDividesLoop(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.D2Shapes#callsALoop(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.D2Shapes#convLoop(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.D2Shapes#countTo(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.D2Shapes#divideBy(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.D2Shapes#hashSwitchLoop(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.D2Shapes#mulConstDivisorLoop(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.D2Shapes#mutualA(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.D2Shapes#mutualB(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.D2Shapes#mutualC(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.D2Shapes#mutualD(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.D2Shapes#negLongShiftLoop(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.D2Shapes#nonZero(I)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
