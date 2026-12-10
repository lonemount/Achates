import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticRowStored#copyRow(I)[[I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr (.arr .I)), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "f", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := (.arr (.arr .I)) }, { name := "t4", ty := (.arr .I) }, { name := "t5", ty := .I }, { name := "t6", ty := (.arr .I) }, { name := "t7", ty := (.arr (.arr .I)) }, { name := "t8", ty := (.arr .I) }, { name := "t9", ty := .I }, { name := "t10", ty := (.arr .I) }, { name := "t11", ty := (.arr (.arr .I)) }, { name := "t12", ty := (.arr .I) }, { name := "t13", ty := .I }, { name := "t14", ty := (.arr .I) }, { name := "t15", ty := (.arr (.arr .I)) }, { name := "t16", ty := (.arr .I) }, { name := "t17", ty := .I }], body := [(.checkNewsize (.const .I "2")), (.checkNewsize (.const .I "2")), (.assign "t1" (.multianewarray (.arr (.arr .I)) [(.const .I "2"), (.const .I "2")]) false), (.assign "f" (.load (.local "t1")) false), (.checkNonnull (.local "f")), (.checkIndex (.local "f") (.const .I "0")), (.assign "t2" (.load (.elem (.local "f") (.const .I "0"))) false), (.assign "t3" (.load (.static "ownership.OwnStaticRowStored" "M" (.arr (.arr .I)))) false), (.checkNonnull (.local "t3")), (.checkIndex (.local "t3") (.load (.local "i"))), (.assign "t4" (.load (.elem (.local "t3") (.load (.local "i")))) false), (.checkNonnull (.local "t4")), (.checkIndex (.local "t4") (.const .I "0")), (.assign "t5" (.load (.elem (.local "t4") (.const .I "0"))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.const .I "0")), (.store (.elem (.local "t2") (.const .I "0")) (.load (.local "t5"))), (.checkNonnull (.local "f")), (.checkIndex (.local "f") (.const .I "0")), (.assign "t6" (.load (.elem (.local "f") (.const .I "0"))) false), (.assign "t7" (.load (.static "ownership.OwnStaticRowStored" "M" (.arr (.arr .I)))) false), (.checkNonnull (.local "t7")), (.checkIndex (.local "t7") (.load (.local "i"))), (.assign "t8" (.load (.elem (.local "t7") (.load (.local "i")))) false), (.checkNonnull (.local "t8")), (.checkIndex (.local "t8") (.const .I "1")), (.assign "t9" (.load (.elem (.local "t8") (.const .I "1"))) false), (.checkNonnull (.local "t6")), (.checkIndex (.local "t6") (.const .I "1")), (.store (.elem (.local "t6") (.const .I "1")) (.load (.local "t9"))), (.checkNonnull (.local "f")), (.checkIndex (.local "f") (.const .I "1")), (.assign "t10" (.load (.elem (.local "f") (.const .I "1"))) false), (.assign "t11" (.load (.static "ownership.OwnStaticRowStored" "M" (.arr (.arr .I)))) false), (.checkNonnull (.local "t11")), (.checkIndex (.local "t11") (.load (.local "i"))), (.assign "t12" (.load (.elem (.local "t11") (.load (.local "i")))) false), (.checkNonnull (.local "t12")), (.checkIndex (.local "t12") (.const .I "1")), (.assign "t13" (.load (.elem (.local "t12") (.const .I "1"))) false), (.checkNonnull (.local "t10")), (.checkIndex (.local "t10") (.const .I "0")), (.store (.elem (.local "t10") (.const .I "0")) (.load (.local "t13"))), (.checkNonnull (.local "f")), (.checkIndex (.local "f") (.const .I "1")), (.assign "t14" (.load (.elem (.local "f") (.const .I "1"))) false), (.assign "t15" (.load (.static "ownership.OwnStaticRowStored" "M" (.arr (.arr .I)))) false), (.checkNonnull (.local "t15")), (.checkIndex (.local "t15") (.load (.local "i"))), (.assign "t16" (.load (.elem (.local "t15") (.load (.local "i")))) false), (.checkNonnull (.local "t16")), (.checkIndex (.local "t16") (.const .I "0")), (.assign "t17" (.load (.elem (.local "t16") (.const .I "0"))) false), (.checkNonnull (.local "t14")), (.checkIndex (.local "t14") (.const .I "1")), (.store (.elem (.local "t14") (.const .I "1")) (.load (.local "t17"))), (.ret (some (.load (.local "f"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticRowStored#installTwice([[II)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := (.arr (.arr .I)) }, { name := "t4", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "ownership.OwnStaticRowStored" "M" (.arr (.arr .I)))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.store (.elem (.local "m") (.const .I "0")) (.load (.local "t2"))), (.assign "t3" (.load (.static "ownership.OwnStaticRowStored" "M" (.arr (.arr .I)))) false), (.checkNonnull (.local "t3")), (.checkIndex (.local "t3") (.load (.local "i"))), (.assign "t4" (.load (.elem (.local "t3") (.load (.local "i")))) false), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "1")), (.store (.elem (.local "m") (.const .I "1")) (.load (.local "t4"))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticRowStored#wrapTwice(I)[[I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr (.arr .I)), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "f", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr (.arr .I)) }, { name := "t3", ty := (.arr .I) }, { name := "t4", ty := (.arr (.arr .I)) }, { name := "t5", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "2")), (.checkNewsize (.const .I "2")), (.assign "t1" (.multianewarray (.arr (.arr .I)) [(.const .I "2"), (.const .I "2")]) false), (.assign "f" (.load (.local "t1")) false), (.assign "t2" (.load (.static "ownership.OwnStaticRowStored" "M" (.arr (.arr .I)))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.load (.local "i"))), (.assign "t3" (.load (.elem (.local "t2") (.load (.local "i")))) false), (.checkNonnull (.local "f")), (.checkIndex (.local "f") (.const .I "0")), (.store (.elem (.local "f") (.const .I "0")) (.load (.local "t3"))), (.assign "t4" (.load (.static "ownership.OwnStaticRowStored" "M" (.arr (.arr .I)))) false), (.checkNonnull (.local "t4")), (.checkIndex (.local "t4") (.load (.local "i"))), (.assign "t5" (.load (.elem (.local "t4") (.load (.local "i")))) false), (.checkNonnull (.local "f")), (.checkIndex (.local "f") (.const .I "1")), (.store (.elem (.local "f") (.const .I "1")) (.load (.local "t5"))), (.ret (some (.load (.local "f"))))], outlines := [] })

def «#constant2971675e67278b7dd993b79b52b0f0550f9f2d18c5c8a3fe894b9c50cb1e4078node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "1"), (.scalar "2")] }

def «#constant2971675e67278b7dd993b79b52b0f0550f9f2d18c5c8a3fe894b9c50cb1e4078node1» : _root_.Sem.Ir.ConstantArray :=
  { id := 1, ty := (.arr .I), elements := [(.scalar "3"), (.scalar "4")] }

def «#constant2971675e67278b7dd993b79b52b0f0550f9f2d18c5c8a3fe894b9c50cb1e4078node2» : _root_.Sem.Ir.ConstantArray :=
  { id := 2, ty := (.arr .I), elements := [(.scalar "5"), (.scalar "6")] }

def «#constant2971675e67278b7dd993b79b52b0f0550f9f2d18c5c8a3fe894b9c50cb1e4078node3» : _root_.Sem.Ir.ConstantArray :=
  { id := 3, ty := (.arr (.arr .I)), elements := [(.ref 0), (.ref 1), (.ref 2)] }

def «#constant2971675e67278b7dd993b79b52b0f0550f9f2d18c5c8a3fe894b9c50cb1e4078» : _root_.Sem.Ir.Constant :=
  (.array "ownership.OwnStaticRowStored" "M" (.arr (.arr .I)) 3 [«#constant2971675e67278b7dd993b79b52b0f0550f9f2d18c5c8a3fe894b9c50cb1e4078node0», «#constant2971675e67278b7dd993b79b52b0f0550f9f2d18c5c8a3fe894b9c50cb1e4078node1», «#constant2971675e67278b7dd993b79b52b0f0550f9f2d18c5c8a3fe894b9c50cb1e4078node2», «#constant2971675e67278b7dd993b79b52b0f0550f9f2d18c5c8a3fe894b9c50cb1e4078node3»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := [«#constant2971675e67278b7dd993b79b52b0f0550f9f2d18c5c8a3fe894b9c50cb1e4078»]
}

def sha256 : _root_.String := "638032d4360db24ad384f63be58cd288f842d3dd923f6d5f677afa8fdf80246b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnStaticRowStored#copyRow(I)[[I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
