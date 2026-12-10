import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnExnAppClassKt#check(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpne" (.load (.local "x")) (.const .I "0")) [(.ret (some (.load (.local "x"))))] []), (.throw "ownership.AppFailure")], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnExnAppClassKt#pick(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpgt" (.load (.local "x")) (.const .I "10")) [(.throw "ownership.AppFailure")] []), (.ite (.cmp "icmpge" (.load (.local "x")) (.const .I "0")) [(.ret (some (.load (.local "x"))))] []), (.throw "java.lang.IllegalStateException")], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := [{ name := "ownership.AppFailure", kind := "final", super := "java.lang.RuntimeException", fields := [], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "213bd2165abab19a188f3aba681c4cb7eaf72250a1961090a80e69a67f3e499c"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnExnAppClassKt#check(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnExnAppClassKt#pick(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
