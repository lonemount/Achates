import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchBreakInLoopKt#breakLoopFromSwitch(I)I", params := [{ name := "stop", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }, { name := "i", ty := .I }], body := [(.assign "c" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "10")) [(.brk 0)] []), (.switch (.load (.local "i")) [(["5"], [(.ite (.cmp "icmpeq" (.load (.local "stop")) (.load (.local "i"))) [(.brk 0)] []), (.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "100")) false)]), (["8"], [(.brk 0)])] [(.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "1")) false)]), (.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "2")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchBreakInLoopKt#fixedLoop(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }, { name := "i", ty := .I }], body := [(.assign "r" (.load (.local "a")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "6")) [(.brk 0)] []), (.switch (.load (.local "i")) [(["0"], [(.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "1")) false)]), (["3"], [(.assign "r" (.binop "imul" (.load (.local "r")) (.const .I "2")) false)])] [(.assign "r" (.binop "ixor" (.load (.local "r")) (.load (.local "i"))) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchBreakInLoopKt#loopSwitch(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.checkDivisor (.const .I "4")), (.switch (.binop "irem" (.load (.local "i")) (.const .I "4")) [(["0"], [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "1")) false)]), (["1"], [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "10")) false)]), (["2"], [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "100")) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "1000")) false)])] [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "1000")) false)]), (.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "3")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchBreakInLoopKt#plainBreakLeavesLoop(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.switch (.load (.local "i")) [(["3"], [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "50")) false)]), (["7"], [(.brk 0)])] [(.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "i"))) false)]), (.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "1")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchBreakInLoopKt#whileSwitch(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "s", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.assign "s" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.ite (.cmp "icmpne" (.binop "iand" (.load (.local "i")) (.const .I "1")) (.const .I "0")) [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "-1")) false)] [(.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "i"))) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "3248702cf831643d6eccf8442d54bb19fcaa8eb7476666913866e01dacdad100"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.SwitchBreakInLoopKt#breakLoopFromSwitch(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.SwitchBreakInLoopKt#fixedLoop(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.SwitchBreakInLoopKt#loopSwitch(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.SwitchBreakInLoopKt#plainBreakLeavesLoop(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.SwitchBreakInLoopKt#whileSwitch(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
