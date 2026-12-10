import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.StaticTableSharedRowKt#aAt(I)I" [{ code := "CLINIT_SIDE_EFFECT", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.StaticTableSharedRowKt#bAt(I)I" [{ code := "CLINIT_SIDE_EFFECT", detail := none }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableSharedRowKt#distinctAt(II)I", params := [{ name := "r", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticTableSharedRowKt" "DISTINCT" (.arr (.arr .I)))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "r"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "r")))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.load (.local "c"))), (.assign "t3" (.load (.elem (.local "t2") (.load (.local "c")))) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.StaticTableSharedRowKt#gridAt(II)I" [{ code := "CLINIT_SIDE_EFFECT", detail := none }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableSharedRowKt#soloAt(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticTableSharedRowKt" "SOLO" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#constantb5d138b862b47543688b74c84baf8102810a6fb0116d9f4a0eccce50160cab0anode0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "1"), (.scalar "2")] }

def «#constantb5d138b862b47543688b74c84baf8102810a6fb0116d9f4a0eccce50160cab0anode1» : _root_.Sem.Ir.ConstantArray :=
  { id := 1, ty := (.arr .I), elements := [(.scalar "1"), (.scalar "2")] }

def «#constantb5d138b862b47543688b74c84baf8102810a6fb0116d9f4a0eccce50160cab0anode2» : _root_.Sem.Ir.ConstantArray :=
  { id := 2, ty := (.arr (.arr .I)), elements := [(.ref 0), (.ref 1)] }

def «#constantb5d138b862b47543688b74c84baf8102810a6fb0116d9f4a0eccce50160cab0a» : _root_.Sem.Ir.Constant :=
  (.array "spec.StaticTableSharedRowKt" "DISTINCT" (.arr (.arr .I)) 2 [«#constantb5d138b862b47543688b74c84baf8102810a6fb0116d9f4a0eccce50160cab0anode0», «#constantb5d138b862b47543688b74c84baf8102810a6fb0116d9f4a0eccce50160cab0anode1», «#constantb5d138b862b47543688b74c84baf8102810a6fb0116d9f4a0eccce50160cab0anode2»])

def «#constantee5534b84e6c004cdd2dcd2f515f8b0c769c4335111d387f081874fdf16f1820node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "9"), (.scalar "9"), (.scalar "9")] }

def «#constantee5534b84e6c004cdd2dcd2f515f8b0c769c4335111d387f081874fdf16f1820» : _root_.Sem.Ir.Constant :=
  (.array "spec.StaticTableSharedRowKt" "SOLO" (.arr .I) 0 [«#constantee5534b84e6c004cdd2dcd2f515f8b0c769c4335111d387f081874fdf16f1820node0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := [«#constantb5d138b862b47543688b74c84baf8102810a6fb0116d9f4a0eccce50160cab0a», «#constantee5534b84e6c004cdd2dcd2f515f8b0c769c4335111d387f081874fdf16f1820»]
}

def sha256 : _root_.String := "e36e93725d78926c69c311984d3b779c48fed309d8af957556376467bf70ea9a"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.StaticTableSharedRowKt#distinctAt(II)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTableSharedRowKt#soloAt(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
