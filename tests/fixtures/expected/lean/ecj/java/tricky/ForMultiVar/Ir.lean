import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ForMultiVar#converge(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "j", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.assign "j" (.load (.local "n")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "j"))) [(.brk 0)] []), (.assign "s" (.binop "iadd" (.load (.local "s")) (.binop "imul" (.load (.local "i")) (.load (.local "j")))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "-1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ForMultiVar#convergeConst(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "j", ty := .I }], body := [(.assign "s" (.load (.local "a")) false), (.assign "i" (.const .I "0") false), (.assign "j" (.const .I "10") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "j"))) [(.brk 0)] []), (.assign "s" (.binop "isub" (.binop "iadd" (.binop "imul" (.load (.local "s")) (.const .I "3")) (.load (.local "i"))) (.load (.local "j"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "2")) false), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "-1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ForMultiVar#longSecond(I)J", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "acc", ty := .J }, { name := "i", ty := .I }, { name := "j", ty := .I }], body := [(.assign "acc" (.const .J "0") false), (.assign "i" (.const .I "0") false), (.assign "j" (.load (.local "n")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.assign "acc" (.binop "ladd" (.load (.local "acc")) (.binop "lmul" (.conv "i2l" (.load (.local "i"))) (.conv "i2l" (.load (.local "j"))))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "-1")) false)]), (.ret (some (.load (.local "acc"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ForMultiVar#mixedSteps(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "k", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.assign "k" (.load (.local "a")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.const .I "10")) [(.brk 0)] []), (.assign "s" (.binop "ixor" (.load (.local "s")) (.load (.local "k"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.assign "k" (.binop "iadd" (.load (.local "k")) (.const .I "3")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "e0557da1c9f05614ae88d56d11613bbc9e541991305fdba95ddbf8e5a4dff0f7"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.ForMultiVar#converge(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ForMultiVar#convergeConst(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ForMultiVar#longSecond(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ForMultiVar#mixedSteps(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
