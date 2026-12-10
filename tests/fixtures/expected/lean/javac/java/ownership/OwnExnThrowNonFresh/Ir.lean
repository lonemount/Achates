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

def sha256 : _root_.String := "12969b733f65bf208959c883ec5cc1d7327bfb8a0811c79ca027dc2c7a6f3044"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
