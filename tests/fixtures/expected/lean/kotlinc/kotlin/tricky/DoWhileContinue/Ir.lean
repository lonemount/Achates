import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.DoWhileContinueKt#continueAtBottom(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "s", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.assign "s" (.load (.local "a")) false), (.loop 0 [(.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.assign "s" (.binop "ixor" (.load (.local "s")) (.load (.local "i"))) false), (.ite (.cmp "icmpge" (.load (.local "s")) (.const .I "0")) [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "7")) false)] []), (.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "12")) [(.brk 0)] [])]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.DoWhileContinueKt#skipMod(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "s", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.assign "s" (.const .I "0") false), (.loop 0 [(.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.checkDivisor (.const .I "3")), (.ite (.cmp "icmpne" (.binop "irem" (.load (.local "i")) (.const .I "3")) (.load (.local "x"))) [(.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "i"))) false)] []), (.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "20")) [(.brk 0)] [])]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.DoWhileContinueKt#skipOdd(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "s", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.assign "s" (.const .I "0") false), (.loop 0 [(.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.ite (.cmp "icmpne" (.binop "iand" (.load (.local "i")) (.const .I "1")) (.const .I "1")) [(.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "i"))) false)] []), (.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] [])]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.DoWhileContinueKt#skipThenBreak(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "stop", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "s", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.assign "s" (.const .I "0") false), (.loop 0 [(.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.checkDivisor (.const .I "2")), (.ite (.cmp "icmpne" (.binop "irem" (.load (.local "i")) (.const .I "2")) (.const .I "0")) [(.ite (.cmp "icmpgt" (.load (.local "i")) (.load (.local "stop"))) [(.brk 0)] []), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "i"))) false)] []), (.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] [])]), (.ret (some (.load (.local "s"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "e88dbdccfd6779b078c4b4ff1644e88243eb369503acc48e78801fe2bf77c3a7"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.DoWhileContinueKt#continueAtBottom(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.DoWhileContinueKt#skipMod(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.DoWhileContinueKt#skipOdd(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.DoWhileContinueKt#skipThenBreak(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
