import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.JdkRefusedUnverified#lenAfterAbs(I)I" [{ code := "MONITOR", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.JdkRefusedUnverified#lenAfterCopy([I[I)V" [{ code := "MONITOR", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.JdkRefusedUnverified#underflowAfterCopy([I[IF)V" [{ code := "FLOAT", detail := (some "F") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "830f0fc664bc8973b74d3df7cd79ad3587ddaf55c5a4011a959d0e7b3d6d5230"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
