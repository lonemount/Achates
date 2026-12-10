import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchContinueInLoopKt#continueOuter(I)I", params := [{ name := "skip", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "j", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "5")) [(.brk 0)] []), (.assign "j" (.const .I "0") false), (.loop 1 [(.ite (.cmp "icmpge" (.load (.local "j")) (.const .I "5")) [(.brk 1)] []), (.block 2 [(.switch (.load (.local "j")) [(["1"], [(.ite (.cmp "icmpeq" (.load (.local "skip")) (.load (.local "i"))) [(.brk 1)] [])]), (["3"], [(.brk 2)])] [(.assign "s" (.binop "iadd" (.load (.local "s")) (.binop "iadd" (.load (.local "i")) (.load (.local "j")))) false)]), (.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "100")) false)]), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchContinueInLoopKt#doWhileContinue(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "s", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.assign "s" (.load (.local "a")) false), (.loop 0 [(.block 1 [(.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.checkDivisor (.const .I "4")), (.switch (.binop "irem" (.load (.local "i")) (.const .I "4")) [(["0"], [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "5")) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "-1")) false)]), (["3"], [(.brk 1)])] [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "-1")) false)]), (.assign "s" (.binop "imul" (.load (.local "s")) (.const .I "3")) false)]), (.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "12")) [(.brk 0)] [])]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchContinueInLoopKt#skipCases(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.block 1 [(.checkDivisor (.const .I "3")), (.switch (.binop "irem" (.load (.local "i")) (.const .I "3")) [(["0"], [(.brk 1)]), (["1"], [(.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "i"))) false)])] [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "2")) false)]), (.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "1")) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.SwitchContinueInLoopKt#whileContinue(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "s", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.assign "s" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.switch (.binop "iand" (.load (.local "i")) (.const .I "3")) [(["1"], [(.cont 0)]), (["2"], [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "10")) false)])] [(.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "i"))) false)]), (.assign "s" (.binop "ixor" (.load (.local "s")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "07afd314798ad36c4db2bdf785d06b4e61675671bdc5f36f8a09691c5cb7d019"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.SwitchContinueInLoopKt#continueOuter(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.SwitchContinueInLoopKt#doWhileContinue(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.SwitchContinueInLoopKt#skipCases(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.SwitchContinueInLoopKt#whileContinue(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
