import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnMonitorBlock#bump()I" [{ code := "MONITOR", detail := none }, { code := "MONITOR", detail := none }, { code := "EXCEPTION_HANDLER", detail := none }, { code := "MONITOR", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnMonitorBlock#read(Lownership/Box;)I" [{ code := "MONITOR", detail := none }, { code := "MONITOR", detail := none }, { code := "EXCEPTION_HANDLER", detail := none }, { code := "MONITOR", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "00607a499f25a286d42f8b28d858ded5aab7c67c1666099a731c39516aa65680"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
