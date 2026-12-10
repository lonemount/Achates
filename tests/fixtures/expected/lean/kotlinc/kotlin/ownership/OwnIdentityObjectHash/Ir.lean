import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnIdentityObjectHashKt#hash(Lownership/Box;)I" [{ code := "IDENTITY", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnIdentityObjectHashKt#sameHash(Lownership/Box;Lownership/Box;)Z" [{ code := "IDENTITY", detail := none }, { code := "IDENTITY", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "01e3a59705fd1cbae7e5adf8969576595179303902242ade061e24b3dd0f9f3d"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
