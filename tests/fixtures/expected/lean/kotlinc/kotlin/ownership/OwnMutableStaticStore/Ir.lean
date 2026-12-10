import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnMutableStaticStore#store([I)V" [{ code := "MUTABLE_STATIC", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnMutableStaticStore#storeBox(Lownership/Box;)V" [{ code := "MUTABLE_STATIC", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "13b6b49f4943eca49ee947af73a92fc3bba49bc727786f51682c404f2c6a4bc0"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
