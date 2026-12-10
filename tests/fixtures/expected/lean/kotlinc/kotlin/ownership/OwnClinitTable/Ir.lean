import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnClinitTableKt#fib(I)I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "ownership.OwnClinitTableKt" "T" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnClinitTableKt#last()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }], body := [(.assign "t1" (.load (.static "ownership.OwnClinitTableKt" "T" (.arr .I))) false), (.assign "t2" (.load (.static "ownership.OwnClinitTableKt" "T" (.arr .I))) false), (.checkNonnull (.local "t2")), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.binop "isub" (.alen (.local "t2")) (.const .I "1"))), (.assign "t3" (.load (.elem (.local "t1") (.binop "isub" (.alen (.local "t2")) (.const .I "1")))) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnClinitTableKt#wide(I)J", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .J) }, { name := "t2", ty := .J }], body := [(.assign "t1" (.load (.static "ownership.OwnClinitTableKt" "W" (.arr .J))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "2")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "2"))) false), (.ret (some (.binop "ladd" (.load (.local "t2")) (.conv "i2l" (.load (.local "x"))))))], outlines := [] })

def «#constantad7ba28fd155d248e6cff0cfa6b55e98b4ea96b6ce01db47247450afb5ec2b6bnode0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "1"), (.scalar "1"), (.scalar "2"), (.scalar "3"), (.scalar "5"), (.scalar "8"), (.scalar "13"), (.scalar "21")] }

def «#constantad7ba28fd155d248e6cff0cfa6b55e98b4ea96b6ce01db47247450afb5ec2b6b» : _root_.Sem.Ir.Constant :=
  (.array "ownership.OwnClinitTableKt" "T" (.arr .I) 0 [«#constantad7ba28fd155d248e6cff0cfa6b55e98b4ea96b6ce01db47247450afb5ec2b6bnode0»])

def «#constantb07f98e48ed1f1cb6fe480ab945429cef13a343776d55ea77a726971d278117dnode0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .J), elements := [(.scalar "8589934592"), (.scalar "-7"), (.scalar "8589934585")] }

def «#constantb07f98e48ed1f1cb6fe480ab945429cef13a343776d55ea77a726971d278117d» : _root_.Sem.Ir.Constant :=
  (.array "ownership.OwnClinitTableKt" "W" (.arr .J) 0 [«#constantb07f98e48ed1f1cb6fe480ab945429cef13a343776d55ea77a726971d278117dnode0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := []
  constants := [«#constantad7ba28fd155d248e6cff0cfa6b55e98b4ea96b6ce01db47247450afb5ec2b6b», «#constantb07f98e48ed1f1cb6fe480ab945429cef13a343776d55ea77a726971d278117d»]
}

def sha256 : _root_.String := "a11261f3c8e1c074e77386b668bb0dd71dde76ec472058b54dab72f5effdda56"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnClinitTableKt#fib(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnClinitTableKt#last()I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnClinitTableKt#wide(I)J", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
