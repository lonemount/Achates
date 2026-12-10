import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIntKt#overwrite(II)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "q", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a", ty := .I }, { name := "b", ty := .I }, { name := "t", ty := .I }], body := [(.assign "a" (.load (.local "p")) false), (.assign "b" (.load (.local "q")) false), (.assign "t" (.load (.local "a")) false), (.assign "t" (.binop "iadd" (.load (.local "t")) (.load (.local "b"))) false), (.assign "a" (.binop "imul" (.load (.local "t")) (.const .I "2")) false), (.assign "t" (.binop "isub" (.load (.local "a")) (.load (.local "b"))) false), (.assign "b" (.binop "ixor" (.load (.local "t")) (.load (.local "a"))) false), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "a")) (.load (.local "b"))) (.load (.local "t")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIntKt#sum6(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c", ty := .I }, { name := "d", ty := .I }, { name := "e", ty := .I }, { name := "f", ty := .I }, { name := "g", ty := .I }], body := [(.assign "c" (.binop "iadd" (.load (.local "a")) (.load (.local "b"))) false), (.assign "d" (.binop "imul" (.load (.local "c")) (.const .I "2")) false), (.assign "e" (.binop "isub" (.load (.local "d")) (.load (.local "a"))) false), (.assign "f" (.binop "ixor" (.load (.local "e")) (.load (.local "b"))) false), (.assign "g" (.binop "iadd" (.load (.local "f")) (.load (.local "c"))) false), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "g")) (.load (.local "d"))) (.load (.local "e")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIntKt#swapThroughLocal(II)I", params := [{ name := "p", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "q", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a", ty := .I }, { name := "b", ty := .I }, { name := "t", ty := .I }], body := [(.assign "a" (.load (.local "p")) false), (.assign "b" (.load (.local "q")) false), (.assign "t" (.load (.local "a")) false), (.assign "a" (.load (.local "b")) false), (.assign "b" (.load (.local "t")) false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "a")) (.const .I "31")) (.load (.local "b")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.LocalsIntKt#ten(III)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "d", ty := .I }, { name := "e", ty := .I }, { name := "f", ty := .I }, { name := "g", ty := .I }, { name := "h", ty := .I }, { name := "i", ty := .I }, { name := "j", ty := .I }, { name := "k", ty := .I }, { name := "l", ty := .I }], body := [(.assign "d" (.binop "iadd" (.load (.local "a")) (.load (.local "b"))) false), (.assign "e" (.binop "iadd" (.load (.local "b")) (.load (.local "c"))) false), (.assign "f" (.binop "iadd" (.load (.local "c")) (.load (.local "a"))) false), (.assign "g" (.binop "imul" (.load (.local "d")) (.load (.local "e"))) false), (.assign "h" (.binop "imul" (.load (.local "e")) (.load (.local "f"))) false), (.assign "i" (.binop "imul" (.load (.local "f")) (.load (.local "d"))) false), (.assign "j" (.binop "isub" (.load (.local "g")) (.load (.local "h"))) false), (.assign "k" (.binop "isub" (.load (.local "h")) (.load (.local "i"))) false), (.assign "l" (.binop "isub" (.load (.local "i")) (.load (.local "j"))) false), (.ret (some (.binop "iadd" (.binop "iadd" (.binop "iadd" (.binop "iadd" (.binop "iadd" (.load (.local "j")) (.load (.local "k"))) (.load (.local "l"))) (.load (.local "g"))) (.load (.local "h"))) (.load (.local "i")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "d5655d4417405aade2e5bb6318b4537efa05016b9ae876c2bc74950fc1cf4ba4"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.LocalsIntKt#overwrite(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsIntKt#sum6(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsIntKt#swapThroughLocal(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.LocalsIntKt#ten(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
