import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowAppExn#base(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "spec.Base")], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowAppExn#chain(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "spec.Leaf")], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowAppExn#conditional(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmplt" (.load (.local "x")) (.const .I "0")) [(.throw "spec.AppExn")] []), (.ite (.cmp "icmpne" (.load (.local "x")) (.const .I "0")) [(.ret (some (.load (.local "x"))))] []), (.throw "spec.Leaf")], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowAppExn#one(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "spec.AppExn")], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowAppExn#plain(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "spec.Plain")], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowAppExn#viaHelper(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.ThrowAppExn#one(I)I" [(.load (.local "x"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowAppExn#withMessage(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "spec.AppExn")], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := [{ name := "spec.AppExn", kind := "final", super := "java.lang.RuntimeException", fields := [], «sealed» := none }, { name := "spec.Base", kind := "class", super := "java.lang.IllegalStateException", fields := [], «sealed» := none }, { name := "spec.Leaf", kind := "final", super := "spec.Base", fields := [], «sealed» := none }, { name := "spec.Plain", kind := "final", super := "java.lang.RuntimeException", fields := [], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "36518601a5f9db9d6ad50085c69adb7f8bae38501dd39c1c22fa431b3b936e66"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ThrowAppExn#base(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowAppExn#chain(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowAppExn#conditional(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowAppExn#one(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowAppExn#plain(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowAppExn#viaHelper(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowAppExn#withMessage(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
