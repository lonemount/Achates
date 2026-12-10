import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupStringOpsKt#at(Ljava/lang/String;I)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/String;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.String#charAt(I)C") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupStringOpsKt#len(Ljava/lang/String;)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/String;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.String#length()I") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupStringOpsKt#same(Ljava/lang/String;Ljava/lang/String;)Z" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/String;") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.String#equals(Ljava/lang/Object;)Z") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "5427fea872e3276b777b3ad0fc531133cc192861b467f00323716746ca97f8f3"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
