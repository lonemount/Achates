import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.IfRule#armsMeetInsideLoop(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.loop 0 [(.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.brk 0)] []), (.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "-1")) false), (.checkDivisor (.const .I "2")), (.ite (.cmp "icmpne" (.binop "irem" (.load (.local "p0")) (.const .I "2")) (.const .I "0")) [(.assign "p1" (.binop "iadd" (.load (.local "p1")) (.const .I "1")) false)] []), (.assign "p1" (.binop "iadd" (.load (.local "p1")) (.const .I "2")) false)]), (.ret (some (.load (.local "p1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.IfRule#bothArmsBreak(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.block 0 [(.switch (.load (.local "p0")) [(["0"], [(.ite (.cmp "icmpeq" (.load (.local "p1")) (.const .I "0")) [(.brk 0)] []), (.brk 0)]), (["1"], [])] [(.assign "p1" (.binop "iadd" (.load (.local "p1")) (.const .I "7")) false)]), (.assign "p1" (.binop "iadd" (.load (.local "p1")) (.const .I "5")) false)]), (.ret (some (.binop "iadd" (.load (.local "p0")) (.load (.local "p1")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.IfRule#bothArmsToLabeled(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpne" (.load (.local "p0")) (.const .I "0")) [(.assign "p1" (.binop "iadd" (.load (.local "p1")) (.const .I "1")) false), (.ite (.cmp "icmpeq" (.load (.local "p1")) (.const .I "0")) [] [])] []), (.ret (some (.binop "iadd" (.load (.local "p0")) (.load (.local "p1")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.IfRule#exitBothArmsToJoin(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.block 0 [(.loop 1 [(.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.brk 0)] []), (.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "-1")) false), (.checkDivisor (.const .I "2")), (.ite (.cmp "icmpne" (.binop "irem" (.load (.local "p0")) (.const .I "2")) (.const .I "0")) [(.brk 1)] [])]), (.assign "p1" (.binop "iadd" (.load (.local "p1")) (.const .I "1")) false), (.ite (.cmp "icmpeq" (.load (.local "p1")) (.const .I "0")) [] [])]), (.ret (some (.binop "iadd" (.load (.local "p0")) (.load (.local "p1")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.IfRule#nestedSizeTie(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpeq" (.load (.local "p0")) (.const .I "0")) [(.assign "p0" (.const .I "1") false), (.assign "p1" (.const .I "2") false), (.ret (some (.binop "iadd" (.load (.local "p0")) (.load (.local "p1")))))] []), (.ite (.cmp "icmpeq" (.load (.local "p1")) (.const .I "0")) [(.ret (some (.const .I "2")))] []), (.ret (some (.const .I "1")))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.IfRule#nestedSizeWins(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpeq" (.load (.local "p0")) (.const .I "0")) [(.assign "p0" (.const .I "1") false), (.assign "p1" (.const .I "2") false), (.assign "p1" (.binop "iadd" (.load (.local "p1")) (.const .I "3")) false), (.ret (some (.binop "iadd" (.load (.local "p0")) (.load (.local "p1")))))] []), (.ite (.cmp "icmpeq" (.load (.local "p1")) (.const .I "0")) [(.ret (some (.const .I "2")))] []), (.ite (.cmp "icmpeq" (.load (.local "p1")) (.const .I "1")) [(.ret (some (.const .I "3")))] []), (.ret (some (.const .I "4")))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.IfRule#takenIsHeader(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.loop 0 [(.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "-1")) false), (.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.brk 0)] [])]), (.ret (some (.load (.local "p0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "43caca55a29e82d365eab2df4415b911a2d665cab718dd05b6d7752ebdeed8f0"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.IfRule#armsMeetInsideLoop(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.IfRule#bothArmsBreak(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.IfRule#bothArmsToLabeled(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.IfRule#exitBothArmsToJoin(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.IfRule#nestedSizeTie(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.IfRule#nestedSizeWins(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.IfRule#takenIsHeader(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
