import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnStaticArrayWrite#bump(I)V" [{ code := "STATIC_ARRAY_WRITE", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnStaticArrayWrite#write(II)V" [{ code := "STATIC_ARRAY_WRITE", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "52118b64c3d52b69f125662061de22899da444cf4a584f59d6cd795002423877"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
