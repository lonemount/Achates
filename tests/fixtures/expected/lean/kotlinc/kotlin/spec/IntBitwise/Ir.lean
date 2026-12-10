import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IntBitwiseKt#and(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iand" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IntBitwiseKt#andNot(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iand" (.load (.local "a")) (.binop "ixor" (.load (.local "b")) (.const .I "-1")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IntBitwiseKt#maskLow(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iand" (.load (.local "a")) (.const .I "255"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IntBitwiseKt#maskSign(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iand" (.load (.local "a")) (.const .I "-2147483648"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IntBitwiseKt#mixed(III)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ixor" (.binop "ior" (.binop "iand" (.load (.local "a")) (.load (.local "b"))) (.binop "iand" (.binop "ixor" (.load (.local "a")) (.const .I "-1")) (.load (.local "c")))) (.binop "ior" (.load (.local "b")) (.load (.local "c"))))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IntBitwiseKt#not(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ixor" (.load (.local "a")) (.const .I "-1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IntBitwiseKt#or(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ior" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IntBitwiseKt#setBit(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ior" (.load (.local "a")) (.const .I "1073741824"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.IntBitwiseKt#xor(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ixor" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "771ffde6495fbec37cc01d91650f49ad222d3dd10dd0ca80a5486f8baa258085"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.IntBitwiseKt#and(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IntBitwiseKt#andNot(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IntBitwiseKt#maskLow(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IntBitwiseKt#maskSign(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IntBitwiseKt#mixed(III)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IntBitwiseKt#not(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IntBitwiseKt#or(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IntBitwiseKt#setBit(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.IntBitwiseKt#xor(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
