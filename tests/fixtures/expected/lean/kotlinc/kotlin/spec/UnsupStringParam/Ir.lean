import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupStringParamKt#ignore(Ljava/lang/String;I)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/String;") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupStringParamKt#none(I)Ljava/lang/String;" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/String;") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupStringParamKt#same(Ljava/lang/String;)Ljava/lang/String;" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/String;") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "17907381536d57fd835d288783743ba77a028e728c1f3594b4afb1a1e5383a21"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
