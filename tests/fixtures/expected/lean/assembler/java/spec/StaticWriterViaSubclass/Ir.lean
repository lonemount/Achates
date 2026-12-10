import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.StaticWriterViaSubclass#at(I)I" [{ code := "MUTABLE_STATIC", detail := none }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticWriterViaSubclass#cleanAt(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.WswClean" "T" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "p0"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "p0")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#constant729a1a9d744dae2a33dd89f948cb8ef19bfe23b3e1809f1534964514861eb0f4node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "5"), (.scalar "6"), (.scalar "7")] }

def «#constant729a1a9d744dae2a33dd89f948cb8ef19bfe23b3e1809f1534964514861eb0f4» : _root_.Sem.Ir.Constant :=
  (.array "spec.WswClean" "T" (.arr .I) 0 [«#constant729a1a9d744dae2a33dd89f948cb8ef19bfe23b3e1809f1534964514861eb0f4node0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1»]
  classes := []
  constants := [«#constant729a1a9d744dae2a33dd89f948cb8ef19bfe23b3e1809f1534964514861eb0f4»]
}

def sha256 : _root_.String := "1a1e3184281f33152ae2a11a1e3658599853fdc9c6a90b0adee53dc25ab6b3ec"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.StaticWriterViaSubclass#cleanAt(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
