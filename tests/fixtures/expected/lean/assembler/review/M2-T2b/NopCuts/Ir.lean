import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopCuts#boolParamNopHeader(ZI)I", params := [{ name := "p0", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "p0_1", ty := .I }], body := [(.assign "p0_1" (.conv "ofBool" (.load (.local "p0"))) false), (.loop 0 [(.assign "p1" (.binop "iadd" (.load (.local "p1")) (.const .I "-1")) false), (.ite (.cmp "icmple" (.load (.local "p1")) (.const .I "0")) [(.brk 0)] [])]), (.ret (some (.load (.local "p0_1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopCuts#callThenNopThenPop(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.NopCuts#g(I)I" [(.load (.local "p0"))] none)), (.call "review.NopCuts#g(I)I" [(.load (.local "p0"))] none), (.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopCuts#dupAcrossNop(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "p0")) (.load (.local "p0")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopCuts#flushAfterNop(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "s1", ty := .I }], body := [(.assign "s0" (.load (.local "p1")) false), (.ite (.cmp "icmpeq" (.load (.local "p0")) (.const .I "0")) [(.assign "s1" (.const .I "7") false)] [(.assign "s1" (.const .I "5") false)]), (.ret (some (.binop "iadd" (.load (.local "s0")) (.load (.local "s1")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopCuts#g(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "imul" (.load (.local "p0")) (.const .I "2"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopCuts#h(J)J", params := [{ name := "p0", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ladd" (.load (.local "p0")) (.const .J "1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopCuts#headerIsBlock0Nop(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.loop 0 [(.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "-1")) false), (.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.brk 0)] [])]), (.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopCuts#lcmpAcrossNops(JJ)I", params := [{ name := "p0", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmple" (.binop "lcmp" (.load (.local "p0")) (.load (.local "p1"))) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.ret (some (.const .I "1")))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopCuts#longCallThenNopThenPop2(J)J", params := [{ name := "p0", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "review.NopCuts#h(J)J" [(.load (.local "p0"))] none)), (.call "review.NopCuts#h(J)J" [(.load (.local "p0"))] none), (.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopCuts#nopAfterReturnTargeted(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpeq" (.load (.local "p0")) (.const .I "0")) [(.ret (some (.const .I "2")))] []), (.ret (some (.const .I "1")))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopCuts#nopBlock0BeforeHeader(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.loop 0 [(.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "-1")) false), (.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.ite (.cmp "icmpne" (.load (.local "p0")) (.const .I "0")) [(.brk 0)] [])] [])]), (.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopCuts#nopGotoSelfLoop(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmplt" (.load (.local "p0")) (.const .I "0")) [(.loop 0 [])] []), (.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopCuts#nopHeadsCountedLoop(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "l1", ty := .I }], body := [(.assign "l1" (.const .I "0") false), (.loop 0 [(.assign "l1" (.binop "iadd" (.load (.local "l1")) (.const .I "1")) false), (.ite (.cmp "icmpge" (.load (.local "l1")) (.load (.local "p0"))) [(.brk 0)] [])]), (.ret (some (.load (.local "l1"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopCuts#nopOnlyBlockFallsThrough(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpgt" (.load (.local "p0")) (.const .I "0")) [(.ite (.cmp "icmpne" (.load (.local "p0")) (.const .I "0")) [(.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "1")) false)] [])] []), (.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopCuts#nopsThenSwitchPadding(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "p0")) [(["1"], [(.ret (some (.const .I "10")))]), (["2"], [(.ret (some (.const .I "20")))])] [(.ret (some (.load (.local "p0"))))])], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopCuts#operandsAcrossNops(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpge" (.load (.local "p0")) (.load (.local "p1"))) [(.ret (some (.binop "isub" (.load (.local "p1")) (.load (.local "p0")))))] []), (.ret (some (.binop "iadd" (.load (.local "p0")) (.load (.local "p1")))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NopCuts#switchArmsStartWithNops(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "p0")) [(["0", "2"], [(.ret (some (.const .I "1")))]), (["1"], [(.ret (some (.const .I "2")))])] [(.ret (some (.load (.local "p0"))))])], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "2c2810c1ddcf96c0721ab9e47b266425e6d848e48fcc3484b4ad251d8b4b77cd"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.NopCuts#boolParamNopHeader(ZI)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopCuts#callThenNopThenPop(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopCuts#dupAcrossNop(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopCuts#flushAfterNop(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopCuts#g(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopCuts#h(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopCuts#headerIsBlock0Nop(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopCuts#lcmpAcrossNops(JJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopCuts#longCallThenNopThenPop2(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopCuts#nopAfterReturnTargeted(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopCuts#nopBlock0BeforeHeader(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopCuts#nopGotoSelfLoop(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopCuts#nopHeadsCountedLoop(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopCuts#nopOnlyBlockFallsThrough(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopCuts#nopsThenSwitchPadding(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopCuts#operandsAcrossNops(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NopCuts#switchArmsStartWithNops(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
