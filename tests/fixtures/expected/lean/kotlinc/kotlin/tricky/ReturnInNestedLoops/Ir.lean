import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ReturnInNestedLoopsKt#findFirst(I)I", params := [{ name := "target", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "j", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.block 0 [(.loop 1 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "10")) [(.brk 1)] []), (.assign "j" (.const .I "0") false), (.loop 2 [(.ite (.cmp "icmpge" (.load (.local "j")) (.const .I "10")) [(.brk 2)] []), (.ite (.cmp "icmpeq" (.binop "iadd" (.binop "imul" (.load (.local "i")) (.load (.local "j"))) (.load (.local "i"))) (.load (.local "target"))) [(.brk 0)] []), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.const .I "-1")))]), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "i")) (.const .I "10")) (.load (.local "j")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ReturnInNestedLoopsKt#longResult(J)J", params := [{ name := "t", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "j", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.block 0 [(.loop 1 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "8")) [(.brk 1)] []), (.assign "j" (.const .I "0") false), (.loop 2 [(.ite (.cmp "icmpge" (.load (.local "j")) (.const .I "8")) [(.brk 2)] []), (.ite (.cmp "icmpeq" (.binop "lcmp" (.binop "lmul" (.conv "i2l" (.load (.local "i"))) (.conv "i2l" (.load (.local "j")))) (.load (.local "t"))) (.const .I "0")) [(.brk 0)] []), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "t"))))]), (.ret (some (.binop "lor" (.binop "lshl" (.conv "i2l" (.load (.local "i"))) (.const .I "32")) (.conv "i2l" (.load (.local "j"))))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ReturnInNestedLoopsKt#threeDeep(I)I", params := [{ name := "t", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "j", ty := .I }, { name := "k", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.block 0 [(.loop 1 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "5")) [(.brk 1)] []), (.assign "j" (.const .I "0") false), (.loop 2 [(.ite (.cmp "icmpge" (.load (.local "j")) (.const .I "5")) [(.brk 2)] []), (.assign "k" (.const .I "0") false), (.loop 3 [(.ite (.cmp "icmpge" (.load (.local "k")) (.const .I "5")) [(.brk 3)] []), (.ite (.cmp "icmpeq" (.binop "iadd" (.binop "iadd" (.binop "imul" (.load (.local "i")) (.const .I "25")) (.binop "imul" (.load (.local "j")) (.const .I "5"))) (.load (.local "k"))) (.load (.local "t"))) [(.brk 0)] []), (.assign "k" (.binop "iadd" (.load (.local "k")) (.const .I "1")) false)]), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.const .I "-1")))]), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "i")) (.load (.local "j"))) (.load (.local "k")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ReturnInNestedLoopsKt#whileInWhile(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "j", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.block 0 [(.loop 1 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "50")) [(.brk 1)] []), (.assign "j" (.load (.local "i")) false), (.loop 2 [(.ite (.cmp "icmple" (.load (.local "j")) (.const .I "0")) [(.brk 2)] []), (.ite (.cmp "icmpeq" (.binop "imul" (.load (.local "j")) (.load (.local "i"))) (.load (.local "a"))) [(.brk 0)] []), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "-1")) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.const .I "0")))]), (.ret (some (.load (.local "j"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "7e58399819f26c685fe3b86ba87f150ea1ae79fd3f9c8a632b180da817eae99c"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.ReturnInNestedLoopsKt#findFirst(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ReturnInNestedLoopsKt#longResult(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ReturnInNestedLoopsKt#threeDeep(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ReturnInNestedLoopsKt#whileInWhile(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
