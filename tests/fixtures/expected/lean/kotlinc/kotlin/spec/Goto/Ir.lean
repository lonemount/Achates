import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.GotoKt#backEdge(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "s" (.binop "ixor" (.load (.local "s")) (.load (.local "i"))) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "3")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.GotoKt#breakOut(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "s", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.assign "s" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "s" (.binop "iadd" (.load (.local "s")) (.binop "iadd" (.binop "imul" (.load (.local "i")) (.const .I "2")) (.const .I "1"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.GotoKt#jumpOverChain(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.const .I "0") false), (.ite (.cmp "icmpge" (.load (.local "x")) (.const .I "-10")) [(.ite (.cmp "icmpge" (.load (.local "x")) (.const .I "0")) [(.ite (.cmp "icmpne" (.load (.local "x")) (.const .I "0")) [(.ite (.cmp "icmpge" (.load (.local "x")) (.const .I "10")) [(.assign "r" (.const .I "5") false)] [(.assign "r" (.const .I "4") false)])] [(.assign "r" (.const .I "3") false)])] [(.assign "r" (.const .I "2") false)])] [(.assign "r" (.const .I "1") false)]), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "r")) (.const .I "100")) (.load (.local "x")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.GotoKt#longLoop(I)J", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .J }, { name := "i", ty := .I }], body := [(.assign "s" (.const .J "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "s" (.binop "ladd" (.load (.local "s")) (.binop "lmul" (.conv "i2l" (.load (.local "i"))) (.conv "i2l" (.load (.local "i"))))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.GotoKt#nestedGoto(II)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.checkDivisor (.load (.local "k"))), (.ite (.cmp "icmpne" (.binop "irem" (.load (.local "i")) (.load (.local "k"))) (.const .I "0")) [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "1")) false)] [(.assign "s" (.binop "iadd" (.load (.local "s")) (.const .I "10")) false)]), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.GotoKt#skipElse(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.const .I "0") false), (.ite (.cmp "icmple" (.load (.local "x")) (.const .I "0")) [(.assign "r" (.unop "ineg" (.load (.local "x"))) false)] [(.assign "r" (.binop "imul" (.load (.local "x")) (.const .I "2")) false)]), (.ret (some (.binop "iadd" (.load (.local "r")) (.const .I "1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "1fb72be116647035dcbf9a1d6d7accbe289885f9c08af3c1f62ac476489c0770"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.GotoKt#backEdge(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.GotoKt#breakOut(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.GotoKt#jumpOverChain(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.GotoKt#longLoop(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.GotoKt#nestedGoto(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.GotoKt#skipElse(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
