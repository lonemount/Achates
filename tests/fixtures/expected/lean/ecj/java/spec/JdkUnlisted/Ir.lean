import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkUnlisted#absExact(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Math#absExact(I)I") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkUnlisted#compare(II)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#compare(II)I") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkUnlisted#copyRange([III)[I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.util.Arrays#copyOfRange([III)[I") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkUnlisted#equalArrays([I[I)Z" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.util.Arrays#equals([I[I)Z") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkUnlisted#floorMod(II)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Math#floorMod(II)I") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkUnlisted#hashBool(Z)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Boolean#hashCode(Z)I") }])

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkUnlisted#hashInt(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#hashCode(I)I") }])

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkUnlisted#hashLong(J)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Long#hashCode(J)I") }])

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkUnlisted#highestBit(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#highestOneBit(I)I") }])

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkUnlisted#integerMax(II)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#max(II)I") }])

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkUnlisted#mulHigh(JJ)J" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Math#multiplyHigh(JJ)J") }])

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkUnlisted#reverse(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#reverse(I)I") }])

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkUnlisted#signum(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#signum(I)I") }])

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkUnlisted#strictAbs(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.StrictMath#abs(I)I") }])

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.JdkUnlisted#sum(II)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Integer#sum(II)I") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "ab5b3152cc6144a23e99db83d2b72fc6b0759e3bd71bdcd73eb5dc961cd4f8d9"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  ]

end Ir
