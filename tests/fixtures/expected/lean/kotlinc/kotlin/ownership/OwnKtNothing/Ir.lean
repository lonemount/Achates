import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtNothingKt#direct(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpge" (.load (.local "n")) (.const .I "0")) [(.ret (some (.binop "iadd" (.load (.local "n")) (.const .I "1"))))] []), (.throw "java.lang.IllegalStateException")], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnKtNothingKt#fail()Ljava/lang/Void;" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/Void;") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnKtNothingKt#viaNothing(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "ownership.OwnKtNothingKt#fail()Ljava/lang/Void;") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "187376165d0a0668803d6b2d155e8b3b5de358a8a806e77aa47f2f7db1324303"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnKtNothingKt#direct(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
