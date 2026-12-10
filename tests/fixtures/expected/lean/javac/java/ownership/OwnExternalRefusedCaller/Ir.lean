import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnExternalRefusedCaller#floatCopy(F[I[I)V" [{ code := "FLOAT", detail := (some "F") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnExternalRefusedCaller#handlerCopy([I[I)V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V") }, { code := "EXCEPTION_HANDLER", detail := none }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnExternalRefusedCaller#mergeLinked(Z[I[J[II)V" [{ code := "UNSUPPORTED_INSN", detail := (some "astore") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnExternalRefusedCaller#mergeMixed(Z[I[JI)V" [{ code := "UNSUPPORTED_INSN", detail := (some "astore") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnExternalRefusedCaller#mergeNested(Z[I[J[[I)V" [{ code := "UNSUPPORTED_INSN", detail := (some "astore") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnExternalRefusedCaller#mergeNulls(Z[I[J)V" [{ code := "UNSUPPORTED_INSN", detail := (some "astore") }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V") }, { code := "UNSUPPORTED_INSN", detail := (some "aload") }])

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnExternalRefusedCaller#plainCopy([I[II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "a")), (.const .I "0"), (.load (.local "b")), (.const .I "0"), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnExternalRefusedCaller#syncCopy([I[I)V" [{ code := "MONITOR", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V") }])

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnExternalRefusedCaller#syncMixed([I[J)V" [{ code := "MONITOR", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V") }])

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnExternalRefusedCaller#syncNested([[I[[I)V" [{ code := "MONITOR", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V") }])

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnExternalRefusedCaller#syncNulls()V" [{ code := "MONITOR", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V") }])

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.refused "ownership.OwnExternalRefusedCaller#syncObject(Z[I[J[I)V" [{ code := "MONITOR", detail := none }, { code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V") }])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "235aa1689a614e1fa74ac80509575dd6222e985f92b7e9e1b08e010d974594a8"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnExternalRefusedCaller#plainCopy([I[II)V", [1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
