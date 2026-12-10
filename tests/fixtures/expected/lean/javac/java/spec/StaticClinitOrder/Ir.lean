import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticClinitOrder#at(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticClinitOrder" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticClinitOrder#base()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticClinitOrder" "BASE" .I)) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticClinitOrder#sumPlusBase()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }, { name := "t3", ty := (.arr .I) }, { name := "t4", ty := .I }, { name := "t5", ty := (.arr .I) }, { name := "t6", ty := .I }, { name := "t7", ty := .I }], body := [(.assign "t1" (.load (.static "spec.StaticClinitOrder" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "0"))) false), (.assign "t3" (.load (.static "spec.StaticClinitOrder" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t3")), (.checkIndex (.local "t3") (.const .I "1")), (.assign "t4" (.load (.elem (.local "t3") (.const .I "1"))) false), (.assign "t5" (.load (.static "spec.StaticClinitOrder" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t5")), (.checkIndex (.local "t5") (.const .I "2")), (.assign "t6" (.load (.elem (.local "t5") (.const .I "2"))) false), (.assign "t7" (.load (.static "spec.StaticClinitOrder" "BASE" .I)) false), (.ret (some (.binop "iadd" (.binop "iadd" (.binop "iadd" (.load (.local "t2")) (.load (.local "t4"))) (.load (.local "t6"))) (.load (.local "t7")))))], outlines := [] })

def «#constant6330b6c02f4d21f7a19a50e99824acd1ee0988485be7583f81e2ada980e668bb» : _root_.Sem.Ir.Constant :=
  (.scalar "spec.StaticClinitOrder" "BASE" .I "10")

def «#constant32fad17485c4f01a9f090184d87cd4a00ed9ca7bc446387d96b63733681a06e8node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "10"), (.scalar "11"), (.scalar "20")] }

def «#constant32fad17485c4f01a9f090184d87cd4a00ed9ca7bc446387d96b63733681a06e8» : _root_.Sem.Ir.Constant :=
  (.array "spec.StaticClinitOrder" "TABLE" (.arr .I) 0 [«#constant32fad17485c4f01a9f090184d87cd4a00ed9ca7bc446387d96b63733681a06e8node0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := [«#constant6330b6c02f4d21f7a19a50e99824acd1ee0988485be7583f81e2ada980e668bb», «#constant32fad17485c4f01a9f090184d87cd4a00ed9ca7bc446387d96b63733681a06e8»]
}

def sha256 : _root_.String := "58710ae514ff3f7a79947e09e9c52bbf42f1d5d2d48a8543d83ba8dc9420d88b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.StaticClinitOrder#at(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticClinitOrder#base()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("spec.StaticClinitOrder#sumPlusBase()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
