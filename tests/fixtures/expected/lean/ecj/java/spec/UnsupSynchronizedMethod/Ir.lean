import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.Gauge#tick()I" [{ code := "MONITOR", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupSynchronizedMethod#inc([I)I" [{ code := "MONITOR", detail := none }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.UnsupSynchronizedMethod#viaInc([I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "spec.UnsupSynchronizedMethod#inc([I)I") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "73c155ca01972936e7d41e0fe488e48acbb61b5bf650255d90ca21a5f2da5868"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
