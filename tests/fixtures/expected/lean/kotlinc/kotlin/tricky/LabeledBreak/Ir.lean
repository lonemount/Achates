import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.LabeledBreakKt#countUntil(I)I", params := [{ name := "limit", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }, { name := "i", ty := .I }, { name := "j", ty := .I }], body := [(.assign "c" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "6")) [(.brk 0)] []), (.assign "j" (.const .I "0") false), (.loop 1 [(.ite (.cmp "icmpge" (.load (.local "j")) (.const .I "6")) [(.brk 1)] []), (.ite (.cmp "icmpgt" (.binop "iadd" (.load (.local "i")) (.load (.local "j"))) (.load (.local "limit"))) [(.brk 0)] []), (.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "1")) false), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.LabeledBreakKt#firstProduct(I)I", params := [{ name := "target", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "found", ty := .I }, { name := "i", ty := .I }, { name := "j", ty := .I }], body := [(.assign "found" (.const .I "-1") false), (.assign "i" (.const .I "1") false), (.block 0 [(.loop 1 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "10")) [(.brk 0)] []), (.assign "j" (.const .I "1") false), (.loop 2 [(.ite (.cmp "icmpge" (.load (.local "j")) (.const .I "10")) [(.brk 2)] []), (.ite (.cmp "icmpeq" (.binop "imul" (.load (.local "i")) (.load (.local "j"))) (.load (.local "target"))) [(.brk 1)] []), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.assign "found" (.binop "iadd" (.binop "imul" (.load (.local "i")) (.const .I "10")) (.load (.local "j"))) false)]), (.ret (some (.load (.local "found"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.LabeledBreakKt#labeledBlock(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.const .I "0") false), (.ite (.cmp "icmple" (.load (.local "x")) (.const .I "10")) [(.assign "r" (.const .I "5") false), (.ite (.cmp "icmpge" (.load (.local "x")) (.const .I "0")) [(.assign "r" (.const .I "7") false)] [])] []), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.LabeledBreakKt#threeDeep(J)J", params := [{ name := "t", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "found", ty := .J }, { name := "i", ty := .I }, { name := "j", ty := .I }, { name := "k", ty := .I }], body := [(.assign "found" (.const .J "-1") false), (.assign "i" (.const .I "0") false), (.block 0 [(.loop 1 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "4")) [(.brk 0)] []), (.assign "j" (.const .I "0") false), (.loop 2 [(.ite (.cmp "icmpge" (.load (.local "j")) (.const .I "4")) [(.brk 2)] []), (.assign "k" (.const .I "0") false), (.loop 3 [(.ite (.cmp "icmpge" (.load (.local "k")) (.const .I "4")) [(.brk 3)] []), (.ite (.cmp "icmpeq" (.binop "lcmp" (.conv "i2l" (.binop "iadd" (.binop "iadd" (.binop "imul" (.load (.local "i")) (.const .I "16")) (.binop "imul" (.load (.local "j")) (.const .I "4"))) (.load (.local "k")))) (.load (.local "t"))) (.const .I "0")) [(.brk 1)] []), (.assign "k" (.binop "iadd" (.load (.local "k")) (.const .I "1")) false)]), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.assign "found" (.binop "ladd" (.binop "ladd" (.binop "lmul" (.conv "i2l" (.load (.local "i"))) (.const .J "100")) (.conv "i2l" (.binop "imul" (.load (.local "j")) (.const .I "10")))) (.conv "i2l" (.load (.local "k")))) false)]), (.ret (some (.load (.local "found"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.LabeledBreakKt#whileOuter(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "j", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "8")) [(.brk 0)] []), (.assign "j" (.const .I "0") false), (.loop 1 [(.ite (.cmp "icmpge" (.load (.local "j")) (.const .I "8")) [(.brk 1)] []), (.ite (.cmp "icmpeq" (.binop "ixor" (.load (.local "i")) (.load (.local "j"))) (.load (.local "a"))) [(.brk 0)] []), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "j"))) false), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "s")) (.const .I "100")) (.load (.local "i")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "09b517be15d3c9675f9e50d3e464b27c3555721d6102f2d92ef795aafe2e48ff"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.LabeledBreakKt#countUntil(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.LabeledBreakKt#firstProduct(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.LabeledBreakKt#labeledBlock(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.LabeledBreakKt#threeDeep(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.LabeledBreakKt#whileOuter(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
