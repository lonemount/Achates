import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnExnThrowFreshKt#always(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "java.lang.IllegalArgumentException")], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnExnThrowFreshKt#check(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpge" (.load (.local "x")) (.const .I "0")) [(.ret (some (.load (.local "x"))))] []), (.throw "java.lang.IllegalArgumentException")], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "b98f952a99ec6dc6a52af89447289735fd61cde1f7d1bee3c14b60e9e06fc22f"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnExnThrowFreshKt#always(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnExnThrowFreshKt#check(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
