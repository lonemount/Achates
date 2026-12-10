import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowNameGrammarRaw#throwCond(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpge" (.load (.local "p0")) (.const .I "0")) [(.ret (some (.load (.local "p0"))))] []), (.throw "spec.$Err_")], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.ThrowNameGrammarRaw#throwDigit(I)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Lspec/1Err;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "spec.1Err#<init>()V") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowNameGrammarRaw#throwDollar(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "spec.$Err_")], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.ThrowNameGrammarRaw#throwHash(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNSUPPORTED_INSN", detail := (some "invokespecial") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.ThrowNameGrammarRaw#throwHyphen(I)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Lspec/Err-X;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "spec.Err-X#<init>()V") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowNameGrammarRaw#throwNested(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "spec.Outer$Err")], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.ThrowNameGrammarRaw#throwPkgDigit(I)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Lspec/9p/Err;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "spec.9p.Err#<init>()V") }])

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ThrowNameGrammarRaw#throwUnderscore(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "spec._Err")], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := [{ name := "spec.$Err_", kind := "final", super := "java.lang.RuntimeException", fields := [], «sealed» := none }, { name := "spec.Outer$Err", kind := "final", super := "java.lang.RuntimeException", fields := [], «sealed» := none }, { name := "spec._Err", kind := "final", super := "java.lang.RuntimeException", fields := [], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "14c5652b00744fed25b029f5fe1de6b1b648cf2187bc74d9be0ce06c0fc7852b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ThrowNameGrammarRaw#throwCond(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowNameGrammarRaw#throwDollar(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowNameGrammarRaw#throwNested(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ThrowNameGrammarRaw#throwUnderscore(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
