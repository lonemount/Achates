import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.SwitchDefaultOnly#defaultBreak(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.assign "r" (.load (.local "x")) false), (.assign "r" (.binop "iadd" (.load (.local "r")) (.const .I "1")) false), (.ret (some (.binop "imul" (.load (.local "r")) (.const .I "2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.SwitchDefaultOnly#divSelector(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.load (.local "b"))), (.ret (some (.const .I "1")))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.SwitchDefaultOnly#onlyDefault(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "7")))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.SwitchDefaultOnly#selectorSideEffect(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "i" (.load (.local "x")) false), (.assign "t1" (.load (.local "i")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "10")) false), (.ret (some (.load (.local "i"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "4235c32a75f11ef6752033f1ecce51a4a1a0443542540ed87bbafd0a537e4f9b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.SwitchDefaultOnly#defaultBreak(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.SwitchDefaultOnly#divSelector(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.SwitchDefaultOnly#onlyDefault(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.SwitchDefaultOnly#selectorSideEffect(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
