import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.IrreducibleCaller#deadAndVoid(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "iconst_0") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.IrreducibleCaller#intCallee(I)I" [{ code := "IRREDUCIBLE_CFG", detail := none }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.IrreducibleCaller#jdkVoidCallee(I)I" [{ code := "IRREDUCIBLE_CFG", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.System#gc()V") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.IrreducibleCaller#nothing()V", params := [], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.IrreducibleCaller#voidCallee(I)I" [{ code := "IRREDUCIBLE_CFG", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "bafe24d4f1934d4856f051b23c9865381ff619dbccabca9133b39a8d345eb511"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.IrreducibleCaller#nothing()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
