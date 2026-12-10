import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.StaticWriterUncalled#at(I)I" [{ code := "MUTABLE_STATIC", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticWriterUncalled#cleanAt(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.WuClean" "T" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "p0"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "p0")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#constant5fcc805093421dba35d5bd7b62c177d30010467c1f5721811a55a99ccd0ebab2node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "5"), (.scalar "6"), (.scalar "7")] }

def «#constant5fcc805093421dba35d5bd7b62c177d30010467c1f5721811a55a99ccd0ebab2» : _root_.Sem.Ir.Constant :=
  (.array "spec.WuClean" "T" (.arr .I) 0 [«#constant5fcc805093421dba35d5bd7b62c177d30010467c1f5721811a55a99ccd0ebab2node0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := [«#constant5fcc805093421dba35d5bd7b62c177d30010467c1f5721811a55a99ccd0ebab2»]
}

def sha256 : _root_.String := "7c8ddbda6cd2591197171ceecfef55f51becc471d71a8dbedaadb3eeae4b055f"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.StaticWriterUncalled#cleanAt(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
