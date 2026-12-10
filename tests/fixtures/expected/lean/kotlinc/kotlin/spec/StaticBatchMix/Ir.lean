import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticBatchMixKt#readClean(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticBatchMixKt" "CLEAN" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.StaticBatchMixKt#readPriv(I)I" [{ code := "CLINIT_SIDE_EFFECT", detail := none }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.StaticBatchMixKt#readPub(I)I" [{ code := "CLINIT_SIDE_EFFECT", detail := none }])

def «#constant700c1bb6f99cea5b83479c9090e3867de3e9a640d12e31bd3993d83342a396benode0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "1"), (.scalar "2")] }

def «#constant700c1bb6f99cea5b83479c9090e3867de3e9a640d12e31bd3993d83342a396be» : _root_.Sem.Ir.Constant :=
  (.array "spec.StaticBatchMixKt" "CLEAN" (.arr .I) 0 [«#constant700c1bb6f99cea5b83479c9090e3867de3e9a640d12e31bd3993d83342a396benode0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := [«#constant700c1bb6f99cea5b83479c9090e3867de3e9a640d12e31bd3993d83342a396be»]
}

def sha256 : _root_.String := "bf211ade1124c42df6b79d6202ab109670d1e8cc3d63bb3a7cbab1d2c8a5bbcc"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.StaticBatchMixKt#readClean(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
