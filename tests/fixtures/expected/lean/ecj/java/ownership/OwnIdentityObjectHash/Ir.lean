import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnIdentityObjectHash#hash(Lownership/Box;)I" [{ code := "IDENTITY", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnIdentityObjectHash#sameHash(Lownership/Box;Lownership/Box;)Z" [{ code := "IDENTITY", detail := none }, { code := "IDENTITY", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "0566b1b797f2bdfb2144091156d8431f86639a115a59187a6cd3a21a4030d37e"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
