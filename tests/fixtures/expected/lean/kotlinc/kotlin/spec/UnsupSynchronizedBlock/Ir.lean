import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.Lock#tick()I" [{ code := "MONITOR", detail := none }, { code := "MONITOR", detail := none }, { code := "EXCEPTION_HANDLER", detail := none }, { code := "MONITOR", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupSynchronizedBlockKt#bump([I)V" [{ code := "MONITOR", detail := none }, { code := "MONITOR", detail := none }, { code := "EXCEPTION_HANDLER", detail := none }, { code := "MONITOR", detail := none }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupSynchronizedBlockKt#guarded([I)I" [{ code := "MONITOR", detail := none }, { code := "MONITOR", detail := none }, { code := "EXCEPTION_HANDLER", detail := none }, { code := "MONITOR", detail := none }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "f8c57e8487dbe86f85048e9a3a56beccd2caeccab68b5895b3b9d9451d1d0c06"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
