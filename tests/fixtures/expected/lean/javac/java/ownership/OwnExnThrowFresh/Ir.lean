import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnExnThrowFresh#always(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.throw "java.lang.IllegalArgumentException")], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnExnThrowFresh#check(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpge" (.load (.local "x")) (.const .I "0")) [(.ret (some (.load (.local "x"))))] []), (.throw "java.lang.IllegalArgumentException")], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "b96475fad2d6f7d757810fa1be641187f6aca4b00c13dc55a1d6ba1fd5cbe5b8"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnExnThrowFresh#always(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnExnThrowFresh#check(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
