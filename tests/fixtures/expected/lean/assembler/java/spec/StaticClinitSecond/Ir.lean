import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.StaticClinitSecond#at(I)I" [{ code := "CLINIT_SIDE_EFFECT", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticClinitSecond#cleanAt(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.CsClean" "T" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "p0"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "p0")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#constantfe9988133949001008b3ea15a8db7a7307bf87e30309db2e034db6d05a8c73d9node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "5"), (.scalar "6"), (.scalar "7")] }

def «#constantfe9988133949001008b3ea15a8db7a7307bf87e30309db2e034db6d05a8c73d9» : _root_.Sem.Ir.Constant :=
  (.array "spec.CsClean" "T" (.arr .I) 0 [«#constantfe9988133949001008b3ea15a8db7a7307bf87e30309db2e034db6d05a8c73d9node0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := [«#constantfe9988133949001008b3ea15a8db7a7307bf87e30309db2e034db6d05a8c73d9»]
}

def sha256 : _root_.String := "0b920d4ca14e2ed71c668828ed6e219d4586948ab762a0930741d7327ade9977"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.StaticClinitSecond#cleanAt(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
