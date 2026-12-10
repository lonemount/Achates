import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.ExGenSymExeFalse#entry(I)V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "jpf_regression.ExGenSymExeFalse$Node#swapNode()Ljpf_regression/ExGenSymExeFalse$Node;") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "jpf_regression.ExGenSymExeFalse$Node#<init>()V", params := [{ name := "this", ty := (.cls "jpf_regression.ExGenSymExeFalse$Node"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.ExGenSymExeFalse$Node#swapNode()Ljpf_regression/ExGenSymExeFalse$Node;" [{ code := "MUTABLE_STATIC", detail := none }, { code := "MUTABLE_STATIC", detail := none }, { code := "MUTABLE_STATIC", detail := none }, { code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.AssertionError#<init>()V") }, { code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.AssertionError#<init>()V") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := [{ name := "jpf_regression.ExGenSymExeFalse$Node", kind := "class", super := "java.lang.Object", fields := [{ name := "elem", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "next", ty := (.cls "jpf_regression.ExGenSymExeFalse$Node"), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "2b7ffd4594c6a34b5be9da1d27faa1dc364bb6598b7fc499d16c751e6636671f"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
