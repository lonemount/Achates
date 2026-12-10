import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUntilKt#countUntil(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }, { name := "i", ty := .I }], body := [(.assign "c" (.const .I "0") false), (.assign "i" (.const .I "1") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "1")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUntilKt#nestedUntil(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "j", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "j" (.load (.local "i")) false), (.loop 1 [(.ite (.cmp "icmpge" (.load (.local "j")) (.load (.local "m"))) [(.brk 1)] []), (.assign "s" (.binop "iadd" (.load (.local "s")) (.binop "imul" (.load (.local "i")) (.load (.local "j")))) false), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUntilKt#sumUntil(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "i"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUntilKt#untilExpr(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "m", ty := .I }, { name := "c", ty := .I }, { name := "i", ty := .I }, { name := "l4", ty := .I }], body := [(.assign "m" (.load (.local "n")) false), (.assign "c" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.assign "l4" (.binop "iadd" (.load (.local "m")) (.const .I "2")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "l4"))) [(.brk 0)] []), (.assign "m" (.binop "iadd" (.load (.local "m")) (.const .I "5")) false), (.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "1")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "c")) (.const .I "1000")) (.load (.local "m")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUntilKt#untilLong(J)J", params := [{ name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .J }, { name := "i", ty := .J }], body := [(.assign "s" (.const .J "0") false), (.assign "i" (.const .J "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.binop "lcmp" (.load (.local "i")) (.load (.local "n"))) (.const .I "0")) [(.brk 0)] []), (.assign "s" (.binop "ladd" (.load (.local "s")) (.load (.local "i"))) false), (.assign "i" (.binop "ladd" (.load (.local "i")) (.const .J "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.KtUntilKt#untilVar(II)I", params := [{ name := "lo", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "hi", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.load (.local "lo")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "hi"))) [(.brk 0)] []), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "i"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "496b36ca84e4ae29fe39b6a8f9c9d164fbf4d55cbb41c3e3daeebcae7e52a5dc"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.KtUntilKt#countUntil(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUntilKt#nestedUntil(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUntilKt#sumUntil(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUntilKt#untilExpr(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUntilKt#untilLong(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.KtUntilKt#untilVar(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
