import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullMessage#cast()V", params := [], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.throw "java.lang.IllegalStateException")], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.NullMessage#local()V", params := [], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.throw "review.Plain")], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := [{ name := "review.Plain", kind := "class", super := "java.lang.RuntimeException", fields := [], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "7c28d8b4472b72e355c00847b26e9573568e3a2c381206631f13b09a31265ea7"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.NullMessage#cast()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.NullMessage#local()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
