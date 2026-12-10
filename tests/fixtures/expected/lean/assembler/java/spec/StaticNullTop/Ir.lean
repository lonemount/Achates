import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.StaticNullTop#lengthNull()I" [{ code := "NULL_ELEMENTS", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.StaticNullTop#readNull(I)I" [{ code := "NULL_ELEMENTS", detail := none }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticNullTop#readOk(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.NtHolder" "OK" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "p0"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "p0")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#constantc098d3da9c2d3b576ceb848cd60aae1ee96c5bebc3a2d8370cb99cf0d2068be0node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "7"), (.scalar "8")] }

def «#constantc098d3da9c2d3b576ceb848cd60aae1ee96c5bebc3a2d8370cb99cf0d2068be0» : _root_.Sem.Ir.Constant :=
  (.array "spec.NtHolder" "OK" (.arr .I) 0 [«#constantc098d3da9c2d3b576ceb848cd60aae1ee96c5bebc3a2d8370cb99cf0d2068be0node0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := [«#constantc098d3da9c2d3b576ceb848cd60aae1ee96c5bebc3a2d8370cb99cf0d2068be0»]
}

def sha256 : _root_.String := "10426ca0237fc0d7e50d1fb06b946ab90ed003378a8ca737e4d306442e46e233"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.StaticNullTop#readOk(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
