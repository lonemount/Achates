import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnExnThrowNonFresh#nothing(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "athrow") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnExnThrowNonFresh#rethrow(Ljava/lang/RuntimeException;)V" [{ code := "UNSUPPORTED_TYPE", detail := (some "Ljava/lang/RuntimeException;") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "94751db2f546ad186d203cde131848cc2bb0b7805d259d7033ff5ea0080753a9"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
