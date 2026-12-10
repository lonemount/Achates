import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnIdentityHashCode#hash([I)I" [{ code := "IDENTITY", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnIdentityHashCode#sameHash([I[I)Z" [{ code := "IDENTITY", detail := none }, { code := "IDENTITY", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "dba86a0a21855eaa7e57bd08f282c5ef46fef9dfc627104730b69962021e2f46"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
