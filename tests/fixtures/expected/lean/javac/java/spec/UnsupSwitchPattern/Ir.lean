import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupSwitchPattern#area(Lspec/UnsupSwitchPattern$Shape;)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.util.Objects#requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;") }, { code := "INVOKEDYNAMIC", detail := none }, { code := "UNSUPPORTED_INSN", detail := (some "new") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.MatchException#<init>(Ljava/lang/String;Ljava/lang/Throwable;)V") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "de13bddad76b3eb6080c8a4836cc1c46676dc3446153538f291cefb6da977d4f"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
