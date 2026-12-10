import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupMap#local(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.util.HashMap#<init>()V") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#valueOf(I)Ljava/lang/Integer;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#valueOf(I)Ljava/lang/Integer;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.util.Map#put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.util.Map#size()I") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupMap#putOne(Ljava/util/Map;II)V" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/util/Map;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#valueOf(I)Ljava/lang/Integer;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#valueOf(I)Ljava/lang/Integer;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.util.Map#put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupMap#sizeOf(Ljava/util/Map;)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/util/Map;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.util.Map#size()I") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "598e2b64d9d0ed4bdc0e24c631bad3e145e0ee83bf619b912f0912e278fed0ab"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
