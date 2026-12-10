import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackDup#assignValue(I)I", params := [{ name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }], body := [(.assign "x" (.binop "imul" (.load (.local "k")) (.const .I "3")) false), (.ret (some (.binop "imul" (.load (.local "k")) (.const .I "3"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackDup#assignValueL(J)J", params := [{ name := "k", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .J }], body := [(.assign "x" (.binop "lmul" (.load (.local "k")) (.const .J "3")) false), (.ret (some (.binop "lmul" (.load (.local "k")) (.const .J "3"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackDup#chain(I)I", params := [{ name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "y", ty := .I }, { name := "x", ty := .I }], body := [(.assign "y" (.load (.local "k")) false), (.assign "x" (.load (.local "k")) false), (.ret (some (.binop "iadd" (.load (.local "x")) (.binop "imul" (.load (.local "y")) (.const .I "2")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackDup#chain3(I)I", params := [{ name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "z", ty := .I }, { name := "y", ty := .I }, { name := "x", ty := .I }], body := [(.assign "z" (.binop "iadd" (.load (.local "k")) (.const .I "1")) false), (.assign "y" (.binop "iadd" (.load (.local "k")) (.const .I "1")) false), (.assign "x" (.binop "iadd" (.load (.local "k")) (.const .I "1")) false), (.ret (some (.binop "iadd" (.binop "iadd" (.binop "imul" (.load (.local "x")) (.const .I "100")) (.binop "imul" (.load (.local "y")) (.const .I "10"))) (.load (.local "z")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackDup#chain3L(J)J", params := [{ name := "k", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "z", ty := .J }, { name := "y", ty := .J }, { name := "x", ty := .J }], body := [(.assign "z" (.binop "ladd" (.load (.local "k")) (.const .J "1")) false), (.assign "y" (.binop "ladd" (.load (.local "k")) (.const .J "1")) false), (.assign "x" (.binop "ladd" (.load (.local "k")) (.const .J "1")) false), (.ret (some (.binop "ladd" (.binop "ladd" (.binop "lmul" (.load (.local "x")) (.const .J "100")) (.binop "lmul" (.load (.local "y")) (.const .J "10"))) (.load (.local "z")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackDup#chainL(J)J", params := [{ name := "k", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "y", ty := .J }, { name := "x", ty := .J }], body := [(.assign "y" (.binop "lmul" (.load (.local "k")) (.const .J "3")) false), (.assign "x" (.binop "lmul" (.load (.local "k")) (.const .J "3")) false), (.ret (some (.binop "ladd" (.load (.local "x")) (.binop "lmul" (.load (.local "y")) (.const .J "2")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackDup#dupCompound(I)I", params := [{ name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "y", ty := .I }, { name := "t1", ty := .I }, { name := "z", ty := .I }], body := [(.assign "y" (.load (.local "k")) false), (.assign "t1" (.binop "iadd" (.load (.local "y")) (.load (.local "k"))) false), (.assign "y" (.binop "iadd" (.load (.local "y")) (.load (.local "k"))) false), (.assign "z" (.load (.local "t1")) false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "z")) (.const .I "2")) (.load (.local "y")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackDup#dupCompoundL(J)J", params := [{ name := "k", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "y", ty := .J }, { name := "t1", ty := .J }, { name := "z", ty := .J }], body := [(.assign "y" (.load (.local "k")) false), (.assign "t1" (.binop "ladd" (.load (.local "y")) (.load (.local "k"))) false), (.assign "y" (.binop "ladd" (.load (.local "y")) (.load (.local "k"))) false), (.assign "z" (.load (.local "t1")) false), (.ret (some (.binop "ladd" (.binop "lmul" (.load (.local "z")) (.const .J "2")) (.load (.local "y")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackDup#dupWiden(I)J", params := [{ name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "y", ty := .I }, { name := "x", ty := .J }], body := [(.assign "y" (.load (.local "k")) false), (.assign "x" (.conv "i2l" (.load (.local "k"))) false), (.ret (some (.binop "ladd" (.load (.local "x")) (.conv "i2l" (.load (.local "y"))))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "a20c1c26d15b54d4ceb7143bb4b554a5c0f3309c115472d284f7e26ab38adf2f"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.StackDup#assignValue(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackDup#assignValueL(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackDup#chain(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackDup#chain3(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackDup#chain3L(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackDup#chainL(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackDup#dupCompound(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackDup#dupCompoundL(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackDup#dupWiden(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
