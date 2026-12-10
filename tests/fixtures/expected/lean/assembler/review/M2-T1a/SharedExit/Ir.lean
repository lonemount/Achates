import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SharedExit#allToDefault(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "p0")) [] [(.ret (some (.binop "iadd" (.load (.local "p0")) (.const .I "1"))))])], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SharedExit#defaultIsCase(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "l1", ty := .I }], body := [(.assign "l1" (.const .I "0") false), (.switch (.load (.local "p0")) [(["1"], [(.assign "l1" (.binop "iadd" (.load (.local "l1")) (.const .I "10")) false)]), (["3"], [])] [(.assign "l1" (.binop "iadd" (.load (.local "l1")) (.const .I "100")) false)]), (.ret (some (.load (.local "l1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SharedExit#exitsToTwoLevels(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "l2", ty := .I }, { name := "l3", ty := .I }], body := [(.assign "l2" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.brk 0)] []), (.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "-1")) false), (.assign "l3" (.load (.local "p1")) false), (.loop 1 [(.ite (.cmp "icmple" (.load (.local "l3")) (.const .I "0")) [(.cont 0)] []), (.assign "l3" (.binop "iadd" (.load (.local "l3")) (.const .I "-1")) false), (.ite (.cmp "icmpeq" (.load (.local "l3")) (.load (.local "p0"))) [(.brk 1)] []), (.ite (.cmp "icmpgt" (.load (.local "l2")) (.const .I "40")) [(.brk 0)] []), (.assign "l2" (.binop "iadd" (.load (.local "l2")) (.const .I "1")) false)]), (.assign "l2" (.binop "iadd" (.load (.local "l2")) (.const .I "100")) false)]), (.ret (some (.load (.local "l2"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SharedExit#loopInSwitchArm(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "l2", ty := .I }], body := [(.block 0 [(.assign "l2" (.const .I "0") false), (.switch (.load (.local "p0")) [(["0"], [(.assign "l2" (.binop "iadd" (.load (.local "l2")) (.const .I "1")) false)]), (["1"], [(.loop 1 [(.ite (.cmp "icmple" (.load (.local "p1")) (.const .I "0")) [(.brk 0)] []), (.assign "p1" (.binop "iadd" (.load (.local "p1")) (.const .I "-1")) false), (.assign "l2" (.binop "iadd" (.load (.local "l2")) (.const .I "2")) false)])])] [(.assign "l2" (.binop "iadd" (.load (.local "l2")) (.const .I "-1")) false)])]), (.ret (some (.load (.local "l2"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SharedExit#twoLoopsOneExit(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "l2", ty := .I }], body := [(.assign "l2" (.const .I "0") false), (.block 0 [(.loop 1 [(.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.brk 1)] []), (.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "-1")) false), (.assign "l2" (.binop "iadd" (.load (.local "l2")) (.const .I "1")) false), (.ite (.cmp "icmpgt" (.load (.local "l2")) (.const .I "50")) [(.brk 0)] [])]), (.loop 2 [(.ite (.cmp "icmple" (.load (.local "p1")) (.const .I "0")) [(.brk 0)] []), (.assign "p1" (.binop "iadd" (.load (.local "p1")) (.const .I "-1")) false), (.assign "l2" (.binop "iadd" (.load (.local "l2")) (.const .I "3")) false)])]), (.ret (some (.load (.local "l2"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "6328d6a005b25f5cd0f12ce97591b3b320f31cb60509330f08404bcb808da531"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.SharedExit#allToDefault(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.SharedExit#defaultIsCase(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.SharedExit#exitsToTwoLevels(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.SharedExit#loopInSwitchArm(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.SharedExit#twoLoopsOneExit(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
