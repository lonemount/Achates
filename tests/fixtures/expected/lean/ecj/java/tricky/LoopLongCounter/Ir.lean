import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.LoopLongCounter#nearMax(J)I", params := [{ name := "start", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }, { name := "i", ty := .J }], body := [(.assign "c" (.const .I "0") false), (.assign "i" (.load (.local "start")) false), (.loop 0 [(.ite (.cmp "icmpge" (.binop "lcmp" (.load (.local "i")) (.binop "ladd" (.load (.local "start")) (.const .J "5"))) (.const .I "0")) [(.brk 0)] []), (.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "1")) false), (.assign "i" (.binop "ladd" (.load (.local "i")) (.const .J "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.LoopLongCounter#shiftsToZero(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .J }], body := [(.assign "c" (.const .J "0") false), (.loop 0 [(.ite (.cmp "icmpeq" (.binop "lcmp" (.load (.local "x")) (.const .J "0")) (.const .I "0")) [(.brk 0)] []), (.assign "x" (.binop "lushr" (.load (.local "x")) (.const .I "1")) false), (.assign "c" (.binop "ladd" (.load (.local "c")) (.const .J "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.LoopLongCounter#sumLong(J)J", params := [{ name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .J }, { name := "i", ty := .J }], body := [(.assign "s" (.const .J "0") false), (.assign "i" (.const .J "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.binop "lcmp" (.load (.local "i")) (.load (.local "n"))) (.const .I "0")) [(.brk 0)] []), (.assign "s" (.binop "ladd" (.load (.local "s")) (.load (.local "i"))) false), (.assign "i" (.binop "ladd" (.load (.local "i")) (.const .J "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.LoopLongCounter#sumRange(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .J }, { name := "i", ty := .J }], body := [(.assign "s" (.const .J "0") false), (.assign "i" (.load (.local "a")) false), (.loop 0 [(.ite (.cmp "icmpgt" (.binop "lcmp" (.load (.local "i")) (.load (.local "b"))) (.const .I "0")) [(.brk 0)] []), (.assign "s" (.binop "ladd" (.load (.local "s")) (.load (.local "i"))) false), (.assign "i" (.binop "ladd" (.load (.local "i")) (.const .J "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "862c43b6ae23b8f9b0052c15da90f73ab3554a7c49aa89ab2f22f1680839393d"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.LoopLongCounter#nearMax(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.LoopLongCounter#shiftsToZero(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.LoopLongCounter#sumLong(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.LoopLongCounter#sumRange(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
