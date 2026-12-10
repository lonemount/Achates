import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CallOrder#boolArith(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.CallOrder#isPos(I)Z" [(.load (.local "p0"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "p0")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CallOrder#callInCall(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "t1" (.call "review.CallOrder#g(I)I" [(.load (.local "p0"))] none)), (.assign "t2" (.call "review.CallOrder#g(I)I" [(.load (.local "p0"))] none)), (.assign "t3" (.call "review.CallOrder#g(I)I" [(.load (.local "t2"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t3")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CallOrder#deepArg(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.load (.local "p0"))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))) false), (.assign "t2" (.call "review.CallOrder#g(I)I" [(.load (.local "t1"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CallOrder#divThenSpin(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkDivisor (.load (.local "p1"))), (.assign "t1" (.call "review.CallOrder#spin(I)I" [(.load (.local "p0"))] none)), (.ret (some (.binop "iadd" (.binop "idiv" (.load (.local "p0")) (.load (.local "p1"))) (.load (.local "t1")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CallOrder#dup2Long(J)J", params := [{ name := "p0", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "review.CallOrder#lg(J)J" [(.load (.local "p0"))] none)), (.ret (some (.binop "ladd" (.load (.local "t1")) (.load (.local "t1")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CallOrder#dupX1Result(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.CallOrder#g(I)I" [(.load (.local "p0"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.binop "iadd" (.load (.local "p0")) (.load (.local "t1"))))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CallOrder#flushResult(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "t1" (.call "review.CallOrder#g(I)I" [(.load (.local "p0"))] none)), (.assign "s0" (.load (.local "t1")) false), (.ite (.cmp "icmpgt" (.load (.local "p0")) (.const .I "0")) [(.assign "s0" (.binop "iadd" (.load (.local "s0")) (.const .I "1")) false)] []), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CallOrder#g(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "p0")) (.const .I "1"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CallOrder#iincBetween(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.local "p0")) false), (.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "1")) false), (.assign "t2" (.call "review.CallOrder#g(I)I" [(.load (.local "t1"))] none)), (.ret (some (.binop "iadd" (.load (.local "t2")) (.load (.local "p0")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CallOrder#isPos(I)Z", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.ret (some (.conv "toBool" (.const .I "0"))))] []), (.ret (some (.conv "toBool" (.const .I "1"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CallOrder#lg(J)J", params := [{ name := "p0", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lmul" (.load (.local "p0")) (.const .J "3"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CallOrder#mix(JI)J", params := [{ name := "p0", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lsub" (.load (.local "p0")) (.conv "i2l" (.load (.local "p1"))))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CallOrder#mixed(JI)J", params := [{ name := "p0", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "review.CallOrder#mix(JI)J" [(.load (.local "p0")), (.load (.local "p1"))] none)), (.ret (some (.binop "ladd" (.load (.local "t1")) (.load (.local "p0")))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CallOrder#pop2TwoResults(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "review.CallOrder#g(I)I" [(.load (.local "p0"))] none)), (.assign "t2" (.call "review.CallOrder#g(I)I" [(.load (.local "p0"))] none)), (.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CallOrder#resultDivisor(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.CallOrder#g(I)I" [(.load (.local "p1"))] none)), (.checkDivisor (.load (.local "t1"))), (.ret (some (.binop "idiv" (.load (.local "p0")) (.load (.local "t1")))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CallOrder#shallowArg(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.CallOrder#g(I)I" [(.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.load (.local "p0"))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CallOrder#spin(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.loop 0 [(.ite (.cmp "icmpeq" (.load (.local "p0")) (.const .I "0")) [(.brk 0)] []), (.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "-1")) false)]), (.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CallOrder#storeAcross(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "review.CallOrder#g(I)I" [(.load (.local "p0"))] none)), (.assign "t2" (.load (.local "p0")) false), (.assign "p0" (.load (.local "t1")) false), (.ret (some (.binop "isub" (.load (.local "t2")) (.load (.local "p0")))))], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CallOrder#swapResult(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.CallOrder#g(I)I" [(.load (.local "p0"))] none)), (.ret (some (.binop "isub" (.load (.local "t1")) (.load (.local "p0")))))], outlines := [] })

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CallOrder#switchArms(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "s0" (.load (.local "p0")) false), (.switch (.load (.local "p1")) [(["0"], [(.assign "t1" (.call "review.CallOrder#g(I)I" [(.load (.local "s0"))] none)), (.ret (some (.load (.local "t1"))))]), (["1"], [(.assign "t2" (.call "review.CallOrder#g(I)I" [(.load (.local "p1"))] none)), (.ret (some (.binop "iadd" (.load (.local "s0")) (.load (.local "t2")))))])] [(.ret (some (.load (.local "p1"))))])], outlines := [] })

def «#method20» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CallOrder#two(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "isub" (.load (.local "p0")) (.load (.local "p1")))))], outlines := [] })

def «#method21» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CallOrder#twoDeepArgs(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "t1" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.load (.local "p0"))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))) false), (.assign "t2" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.unop "ineg" (.load (.local "p1"))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))) false), (.assign "t3" (.call "review.CallOrder#two(II)I" [(.load (.local "t1")), (.load (.local "t2"))] none)), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method22» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CallOrder#wideSlots(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "l300", ty := .I }, { name := "t1", ty := .I }, { name := "l301", ty := .I }], body := [(.assign "l300" (.load (.local "p0")) false), (.assign "t1" (.call "review.CallOrder#g(I)I" [(.load (.local "l300"))] none)), (.assign "l301" (.load (.local "t1")) false), (.ret (some (.binop "iadd" (.load (.local "l301")) (.load (.local "l300")))))], outlines := [] })

def «#method23» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CallOrder#zChain(I)Z", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.CallOrder#isPos(I)Z" [(.load (.local "p0"))] none)), (.ret (some (.conv "toBool" (.load (.local "t1")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19», «#method20», «#method21», «#method22», «#method23»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "0f69b241877adf3d5c26bf5d2b30117818bd59dd4f7525143c68554bdbe56a45"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.CallOrder#boolArith(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.CallOrder#callInCall(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.CallOrder#deepArg(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.CallOrder#divThenSpin(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.CallOrder#dup2Long(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.CallOrder#dupX1Result(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.CallOrder#flushResult(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.CallOrder#g(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.CallOrder#iincBetween(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.CallOrder#isPos(I)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.CallOrder#lg(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.CallOrder#mix(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.CallOrder#mixed(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.CallOrder#pop2TwoResults(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.CallOrder#resultDivisor(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.CallOrder#shallowArg(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.CallOrder#spin(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.CallOrder#storeAcross(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.CallOrder#swapResult(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.CallOrder#switchArms(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.CallOrder#two(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.CallOrder#twoDeepArgs(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.CallOrder#wideSlots(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.CallOrder#zChain(I)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
