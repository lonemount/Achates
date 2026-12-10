import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupClassLiteral#classHash(I)I" [{ code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "IDENTITY", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupClassLiteral#classHashLong(J)J" [{ code := "UNSUPPORTED_INSN", detail := (some "ldc") }, { code := "IDENTITY", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "724e00368b4678585fbd283f5010f6c86cf7206b3daf37fd659d03602029422f"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
