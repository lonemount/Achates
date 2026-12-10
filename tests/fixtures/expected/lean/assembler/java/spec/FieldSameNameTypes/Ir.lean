import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.FieldSameNameTypes#passTwo(Lspec/FsTwo;)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Lspec/FsTwo;") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldSameNameTypes#readOne(Lspec/FsOne;)J", params := [{ name := "p0", ty := (.cls "spec.FsOne"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .J }], body := [(.checkNonnull (.local "p0")), (.assign "t1" (.load (.field (.local "p0") "spec.FsOne" "x")) false), (.checkNonnull (.local "p0")), (.assign "t2" (.load (.field (.local "p0") "spec.FsOne" "y")) false), (.ret (some (.binop "ladd" (.conv "i2l" (.load (.local "t1"))) (.load (.local "t2")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldSameNameTypes#readStatic(Lspec/FsStatic;)I", params := [{ name := "p0", ty := (.cls "spec.FsStatic"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "p0")), (.assign "t1" (.load (.field (.local "p0") "spec.FsStatic" "x")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.FieldSameNameTypes#readTwoInt(Lspec/FsTwo;)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Lspec/FsTwo;") }, { code := "UNSUPPORTED_INSN", detail := (some "getfield") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.FieldSameNameTypes#readTwoLong(Lspec/FsTwo;)J" [{ code := "UNSUPPORTED_TYPE", detail := (some "Lspec/FsTwo;") }, { code := "UNSUPPORTED_INSN", detail := (some "getfield") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldSameNameTypes#writeOne(Lspec/FsOne;I)V", params := [{ name := "p0", ty := (.cls "spec.FsOne"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "p0")), (.store (.field (.local "p0") "spec.FsOne" "x") (.load (.local "p1"))), (.checkNonnull (.local "p0")), (.store (.field (.local "p0") "spec.FsOne" "y") (.conv "i2l" (.load (.local "p1")))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := [{ name := "spec.FsOne", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "y", ty := .J, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.FsStatic", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "0061c9defbcfd91bd6c9d00e9501b9071d8af559a9c5de375f32a15e5e248211"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.FieldSameNameTypes#readOne(Lspec/FsOne;)J", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldSameNameTypes#readStatic(Lspec/FsStatic;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldSameNameTypes#writeOne(Lspec/FsOne;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
