import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.StaticTableV50#at50(I)I" [{ code := "VERIFIER_CHOICE", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableV50#at51(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.V51Table" "T" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "p0"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "p0")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.StaticTableV50#len50()I" [{ code := "VERIFIER_CHOICE", detail := none }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticTableV50#len51()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "spec.V51Table" "T" (.arr .I))) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#constant822c5af975f13ac5bfc9fccd018293df8ca771234254d72cbee74762a1fb8fa2node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "7"), (.scalar "8"), (.scalar "9")] }

def «#constant822c5af975f13ac5bfc9fccd018293df8ca771234254d72cbee74762a1fb8fa2» : _root_.Sem.Ir.Constant :=
  (.array "spec.V51Table" "T" (.arr .I) 0 [«#constant822c5af975f13ac5bfc9fccd018293df8ca771234254d72cbee74762a1fb8fa2node0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := []
  constants := [«#constant822c5af975f13ac5bfc9fccd018293df8ca771234254d72cbee74762a1fb8fa2»]
}

def sha256 : _root_.String := "2ddcc53e2410d27e361c8bc14da5a209e52a190ef389a7e661ff9734ea68f227"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.StaticTableV50#at51(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticTableV50#len51()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
