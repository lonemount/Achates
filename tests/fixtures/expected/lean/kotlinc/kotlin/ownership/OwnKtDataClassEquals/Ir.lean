import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnKtDataClassEqualsKt#hashOf(Lownership/Tag;)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "ownership.Tag#hashCode()I") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnKtDataClassEqualsKt#sameEq(Lownership/Tag;Lownership/Tag;)Z" [{ code := "UNKNOWN_EXTERNAL", detail := (some "ownership.Tag#equals(Ljava/lang/Object;)Z") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnKtDataClassEqualsKt#sameOp(Lownership/Tag;Lownership/Tag;)Z" [{ code := "UNKNOWN_EXTERNAL", detail := (some "kotlin.jvm.internal.Intrinsics#areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnKtDataClassEqualsKt#shown(Lownership/Tag;)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "ownership.Tag#toString()Ljava/lang/String;") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.Tag#equals(Ljava/lang/Object;)Z" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/Object;") }, { code := "UNSUPPORTED_INSN", detail := (some "instanceof") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.Tag#hashCode()I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#hashCode(I)I") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#hashCode(I)I") }])

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.Tag#toString()Ljava/lang/String;" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/String;") }, { code := "INVOKEDYNAMIC", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "a01103b826c9c079ef2285d0299a9b3d294e5eab4e9b7c61218ce135a5636ad5"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
