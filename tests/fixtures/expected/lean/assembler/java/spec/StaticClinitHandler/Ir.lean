import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.StaticClinitHandler#at(I)I" [{ code := "CLINIT_SIDE_EFFECT", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticClinitHandler#cleanAt(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.ChClean" "T" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "p0"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "p0")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#constant67d8a49b76eeab850458901f5abae7d43c24dc15348984f609d858134a7fa48enode0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "5"), (.scalar "6"), (.scalar "7")] }

def «#constant67d8a49b76eeab850458901f5abae7d43c24dc15348984f609d858134a7fa48e» : _root_.Sem.Ir.Constant :=
  (.array "spec.ChClean" "T" (.arr .I) 0 [«#constant67d8a49b76eeab850458901f5abae7d43c24dc15348984f609d858134a7fa48enode0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := [«#constant67d8a49b76eeab850458901f5abae7d43c24dc15348984f609d858134a7fa48e»]
}

def sha256 : _root_.String := "2c08b5f064bae08f5ae1459b4c7a579ae7db0e5cc146fe6f185be94fe6b43b15"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.StaticClinitHandler#cleanAt(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
