import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.NestedLoopsContinueOuterKt#doWhileOuter(I)I", params := [{ name := "skip", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "s", ty := .I }, { name := "j", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.assign "s" (.const .I "0") false), (.loop 0 [(.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.assign "j" (.const .I "0") false), (.block 1 [(.loop 2 [(.ite (.cmp "icmpge" (.load (.local "j")) (.const .I "5")) [(.brk 2)] []), (.ite (.cmp "icmpeq" (.load (.local "j")) (.load (.local "skip"))) [(.brk 1)] []), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "j"))) false), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false)]), (.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "100")) false)]), (.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "6")) [(.brk 0)] [])]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.NestedLoopsContinueOuterKt#threeLevels(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }, { name := "i", ty := .I }, { name := "j", ty := .I }, { name := "k", ty := .I }], body := [(.assign "c" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "4")) [(.brk 0)] []), (.assign "j" (.const .I "0") false), (.loop 1 [(.ite (.cmp "icmpge" (.load (.local "j")) (.const .I "4")) [(.brk 1)] []), (.assign "k" (.const .I "0") false), (.loop 2 [(.ite (.cmp "icmpge" (.load (.local "k")) (.const .I "4")) [(.brk 2)] []), (.ite (.cmp "icmpeq" (.load (.local "k")) (.load (.local "x"))) [(.brk 2)] []), (.ite (.cmp "icmpeq" (.binop "iadd" (.load (.local "j")) (.load (.local "k"))) (.load (.local "x"))) [(.brk 1)] []), (.assign "c" (.binop "iadd" (.load (.local "c")) (.const .I "1")) false), (.assign "k" (.binop "iadd" (.load (.local "k")) (.const .I "1")) false)]), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.NestedLoopsContinueOuterKt#triangle(I)I", params := [{ name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "j", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "10")) [(.brk 0)] []), (.assign "j" (.const .I "0") false), (.block 1 [(.loop 2 [(.ite (.cmp "icmpge" (.load (.local "j")) (.const .I "10")) [(.brk 2)] []), (.ite (.cmp "icmpgt" (.load (.local "j")) (.load (.local "i"))) [(.brk 1)] []), (.ite (.cmp "icmpeq" (.binop "iadd" (.load (.local "i")) (.load (.local "j"))) (.load (.local "m"))) [(.brk 2)] []), (.assign "s" (.binop "iadd" (.load (.local "s")) (.binop "isub" (.load (.local "i")) (.load (.local "j")))) false), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false)]), (.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "1000")) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "3b62c236664a2bc7ec4c5fbb38ff6e51ca3044c3cdecb0fc959f35303d7f5adb"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.NestedLoopsContinueOuterKt#doWhileOuter(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.NestedLoopsContinueOuterKt#threeLevels(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.NestedLoopsContinueOuterKt#triangle(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
