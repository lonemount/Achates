import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.ExLazyTrue#entry(II)V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "jpf_regression.ExLazyTrue#test(Ljpf_regression/ExLazyTrue;I)V") }, { code := "UNKNOWN_EXTERNAL", detail := (some "jpf_regression.ExLazyTrue#test(Ljpf_regression/ExLazyTrue;I)V") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "jpf_regression.ExLazyTrue#test(Ljpf_regression/ExLazyTrue;I)V" [{ code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(I)V") }, { code := "UNSUPPORTED_INSN", detail := (some "getstatic") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.io.PrintStream#println(I)V") }, { code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.AssertionError#<init>()V") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "a0a8f4fd134456fdce2f177601da96909629c030eefd585a6154a08238dc1776"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
