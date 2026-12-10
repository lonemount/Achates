import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Switches#allSame(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.switch (.load (.local "x")) [(["1", "2", "3"], [(.assign "r" (.const .I "1") false)])] [(.assign "r" (.const .I "0") false)]), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Switches#defaultFirst(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.block 0 [(.assign "r" (.const .I "0") false), (.switch (.load (.local "x")) [(["1"], []), (["2"], [(.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "2")) false), (.brk 0)])] [(.assign "r" (.const .I "9") false)]), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "1")) false)]), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Switches#defaultShared(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["1"], [(.ret (some (.const .I "10")))]), (["5"], [(.ret (some (.const .I "50")))])] [(.ret (some (.const .I "30")))])], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Switches#fallChain(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.block 0 [(.block 1 [(.block 2 [(.assign "r" (.const .I "0") false), (.switch (.load (.local "x")) [(["1"], [(.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "1")) false), (.brk 2)]), (["2"], [(.brk 2)]), (["3"], [(.brk 1)]), (["4"], [(.assign "r" (.const .I "40") false)])] []), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "5")) false), (.brk 0)]), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "2")) false)]), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "3")) false)]), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Switches#nestedSwitch(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["0"], [(.switch (.load (.local "y")) [(["0"], [(.ret (some (.const .I "0")))]), (["1"], [(.ret (some (.const .I "1")))])] [(.ret (some (.const .I "2")))])]), (["1"], [(.ret (some (.binop "iadd" (.const .I "10") (.load (.local "y")))))])] [(.ret (some (.const .I "-1")))])], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Switches#onlyDefault(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.const .I "0") false), (.switch (.load (.local "x")) [] [(.assign "r" (.const .I "1") false), (.ret (some (.binop "iadd" (.load (.local "r")) (.load (.local "x")))))])], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Switches#returnsAndBreaks(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.const .I "1") false), (.switch (.load (.local "x")) [(["0"], [(.ret (some (.const .I "0")))]), (["1"], [(.assign "r" (.const .I "2") false)]), (["2"], [(.assign "r" (.const .I "3") false)])] []), (.ret (some (.binop "imul" (.load (.local "r")) (.const .I "2"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Switches#selectorDivides(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.switch (.binop "idiv" (.load (.local "a")) (.load (.local "b"))) [(["0"], [(.ret (some (.const .I "0")))]), (["1"], [(.ret (some (.const .I "1")))])] [(.ret (some (.const .I "9")))])], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Switches#sparseExtremes(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "x")) [(["-2147483648"], [(.ret (some (.const .I "1")))]), (["-1"], [(.ret (some (.const .I "2")))]), (["0"], [(.ret (some (.const .I "3")))]), (["2147483647"], [(.ret (some (.const .I "4")))])] [(.ret (some (.const .I "0")))])], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Switches#switchExpr(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "t", ty := .I }], body := [(.switch (.load (.local "x")) [(["1", "2"], [(.assign "s0" (.const .I "12") false)]), (["3"], [(.assign "s0" (.const .I "3") false)])] [(.assign "t" (.binop "imul" (.load (.local "x")) (.const .I "2")) false), (.assign "s0" (.load (.local "t")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "30c0910c097321b79015d8003638c4eb1586219ed5e1f3b8f6962afd6c78920e"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Switches#allSame(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Switches#defaultFirst(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Switches#defaultShared(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Switches#fallChain(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Switches#nestedSwitch(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Switches#onlyDefault(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Switches#returnsAndBreaks(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Switches#selectorDivides(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Switches#sparseExtremes(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Switches#switchExpr(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
