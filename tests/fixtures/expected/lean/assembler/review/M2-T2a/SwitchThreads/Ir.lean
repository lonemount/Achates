import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SwitchThreads#allThreadToDefault(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "p0")) [] [(.ret (some (.binop "iadd" (.load (.local "p0")) (.const .I "1"))))])], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SwitchThreads#casesToDefault(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "p0")) [(["0"], [(.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "10")) false)]), (["2"], [(.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "20")) false)])] []), (.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SwitchThreads#chains(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "p0")) [(["0", "2"], [(.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "1")) false)]), (["1"], [(.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "2")) false)]), (["3"], [(.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "3")) false)])] [(.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "4")) false)]), (.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SwitchThreads#defaultThreadsToCase(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "p0")) [(["1"], [(.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "2")) false)])] [(.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "1")) false)]), (.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SwitchThreads#defaultTrivial(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "p0")) [(["0"], [(.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "10")) false)]), (["2"], [(.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "20")) false)])] []), (.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SwitchThreads#lookupMerges(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "p0")) [(["-2147483648", "-5"], [(.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "1")) false)]), (["2147483647"], [(.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "2")) false)])] [(.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "3")) false)]), (.ret (some (.load (.local "p0"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SwitchThreads#switchBackEdge(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.block 0 [(.loop 1 [(.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "-1")) false), (.switch (.load (.local "p0")) [(["0"], [(.brk 0)]), (["1"], [(.brk 1)])] [])]), (.ret (some (.const .I "1")))]), (.ret (some (.const .I "0")))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SwitchThreads#switchInLoop(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.block 0 [(.block 1 [(.loop 2 [(.ite (.cmp "icmple" (.load (.local "p0")) (.const .I "0")) [(.brk 0)] []), (.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "-1")) false), (.checkDivisor (.const .I "3")), (.switch (.binop "irem" (.load (.local "p0")) (.const .I "3")) [(["1"], [(.brk 2)]), (["2"], [(.brk 1)])] [])]), (.assign "p1" (.binop "iadd" (.load (.local "p1")) (.const .I "1")) false)]), (.assign "p1" (.binop "iadd" (.load (.local "p1")) (.const .I "10")) false)]), (.ret (some (.load (.local "p1"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.SwitchThreads#twoKeysOneTrivial(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.switch (.load (.local "p0")) [(["0", "1"], [(.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "1")) false)]), (["2"], [(.assign "p0" (.binop "iadd" (.load (.local "p0")) (.const .I "2")) false)])] []), (.ret (some (.load (.local "p0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "f53cfaadc4d4a8ee95563fa2749f3bbba509e3c56ed287d88fa1088a9cd372f0"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.SwitchThreads#allThreadToDefault(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.SwitchThreads#casesToDefault(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.SwitchThreads#chains(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.SwitchThreads#defaultThreadsToCase(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.SwitchThreads#defaultTrivial(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.SwitchThreads#lookupMerges(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.SwitchThreads#switchBackEdge(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.SwitchThreads#switchInLoop(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.SwitchThreads#twoKeysOneTrivial(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
