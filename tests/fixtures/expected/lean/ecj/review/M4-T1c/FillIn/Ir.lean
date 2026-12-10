import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.FillIn#f()V" [{ code := "UNSUPPORTED_TYPE", detail := (some "Lreview/Stackless;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "review.Stackless#<init>()V") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.FillIn#mid()V" [{ code := "UNSUPPORTED_TYPE", detail := (some "Lreview/Leaf;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "review.Leaf#<init>()V") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.FillIn#ok()V", params := [], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.throw "review.Plain")], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := [{ name := "review.Plain", kind := "class", super := "java.lang.RuntimeException", fields := [], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "88276a8b610549a84370030bf154e876f451bd070c163236aad6a2e0cf70281f"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.FillIn#ok()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
