import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.FieldRules#both(Lreview/Shadow;)I", params := [{ name := "s", ty := (.cls "review.Shadow"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "s")), (.assign "t1" (.load (.field (.local "s") "review.Plain" "x")) false), (.checkNonnull (.local "s")), (.assign "t2" (.load (.field (.local "s") "review.Shadow" "x")) false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.FieldRules#finalInCtor()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.Fin") }, { name := "f", ty := (.cls "review.Fin") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "review.Fin") false), (.call "review.Fin#<init>(I)V" [(.load (.local "t1")), (.const .I "7")] (some "exact")), (.assign "f" (.load (.local "t1")) false), (.checkNonnull (.local "f")), (.assign "t2" (.load (.field (.local "f") "review.Fin" "fin")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.FieldRules#readInner(Lreview/FieldRules$Inner;)I" [{ code := "UNSUPPORTED_INSN", detail := (some "getfield") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.FieldRules#viaStatic()I" [{ code := "MUTABLE_STATIC", detail := none }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.FieldRules#writeInner(Lreview/FieldRules$Inner;I)V" [{ code := "UNSUPPORTED_INSN", detail := (some "putfield") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Fin#<init>(I)V", params := [{ name := "this", ty := (.cls "review.Fin"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Fin" "fin") (.load (.local "n"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := [{ name := "review.Fin", kind := "class", super := "java.lang.Object", fields := [{ name := "fin", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.Plain", kind := "class", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.Shadow", kind := "class", super := "review.Plain", fields := [{ name := "x", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "bf7eabad61bb4c5481e8efa544b93cb396744e4a7f23fd3f7dc9c2c5d85d21e2"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.FieldRules#finalInCtor()I", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("review.Fin#<init>(I)V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
