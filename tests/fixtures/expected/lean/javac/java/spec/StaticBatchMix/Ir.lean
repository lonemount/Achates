import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.BatchReader#peek(I)I" [{ code := "CLINIT_SIDE_EFFECT", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticBatchMix#readClean(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticBatchMix" "CLEAN" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.StaticBatchMix#readMix(II)I" [{ code := "CLINIT_SIDE_EFFECT", detail := none }, { code := "NULL_ELEMENTS", detail := none }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.StaticBatchMix#readPriv(I)I" [{ code := "CLINIT_SIDE_EFFECT", detail := none }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.StaticBatchMix#readPub(I)I" [{ code := "CLINIT_SIDE_EFFECT", detail := none }])

def «#constant7620d97baab06ec6460745386eb35118a4c33f288f1ecac1e2c6e40fc1704c71node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "1"), (.scalar "2")] }

def «#constant7620d97baab06ec6460745386eb35118a4c33f288f1ecac1e2c6e40fc1704c71» : _root_.Sem.Ir.Constant :=
  (.array "spec.StaticBatchMix" "CLEAN" (.arr .I) 0 [«#constant7620d97baab06ec6460745386eb35118a4c33f288f1ecac1e2c6e40fc1704c71node0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := [«#constant7620d97baab06ec6460745386eb35118a4c33f288f1ecac1e2c6e40fc1704c71»]
}

def sha256 : _root_.String := "5dcbad9262a953f57b43a9655bf43662e8d56c5183a7700182d7a4e6f7c359dd"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.StaticBatchMix#readClean(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
