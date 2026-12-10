import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTableReturned#copy()[I", params := [], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "c", ty := (.arr .I) }, { name := "i", ty := .I }, { name := "t3", ty := (.arr .I) }, { name := "t4", ty := .I }], body := [(.assign "t1" (.load (.static "ownership.OwnStaticTableReturned" "T" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkNewsize (.alen (.local "t1"))), (.assign "t2" (.newarray (.arr .I) (.alen (.local "t1"))) false), (.assign "c" (.load (.local "t2")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "c")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "c"))) [(.brk 0)] []), (.assign "t3" (.load (.static "ownership.OwnStaticTableReturned" "T" (.arr .I))) false), (.checkNonnull (.local "t3")), (.checkIndex (.local "t3") (.load (.local "i"))), (.assign "t4" (.load (.elem (.local "t3") (.load (.local "i")))) false), (.checkNonnull (.local "c")), (.checkIndex (.local "c") (.load (.local "i"))), (.store (.elem (.local "c") (.load (.local "i"))) (.load (.local "t4"))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTableReturned#row(I)[I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "ownership.OwnStaticTableReturned" "M" (.arr (.arr .I)))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTableReturned#rowCopy(I)[I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "r", ty := (.arr .I) }, { name := "t3", ty := (.arr .I) }, { name := "c", ty := (.arr .I) }, { name := "j", ty := .I }, { name := "t4", ty := .I }], body := [(.assign "t1" (.load (.static "ownership.OwnStaticTableReturned" "M" (.arr (.arr .I)))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.assign "r" (.load (.local "t2")) false), (.checkNonnull (.local "r")), (.checkNewsize (.alen (.local "r"))), (.assign "t3" (.newarray (.arr .I) (.alen (.local "r"))) false), (.assign "c" (.load (.local "t3")) false), (.assign "j" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "c")), (.ite (.cmp "icmpge" (.load (.local "j")) (.alen (.local "c"))) [(.brk 0)] []), (.checkNonnull (.local "r")), (.checkIndex (.local "r") (.load (.local "j"))), (.assign "t4" (.load (.elem (.local "r") (.load (.local "j")))) false), (.checkNonnull (.local "c")), (.checkIndex (.local "c") (.load (.local "j"))), (.store (.elem (.local "c") (.load (.local "j"))) (.load (.local "t4"))), (.assign "j" (.binop "iadd" (.load (.local "j")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTableReturned#rowViaLocal(I)[I", params := [{ name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "r", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "ownership.OwnStaticTableReturned" "M" (.arr (.arr .I)))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.assign "r" (.load (.local "t2")) false), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTableReturned#table()[I", params := [], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "ownership.OwnStaticTableReturned" "T" (.arr .I))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#constanta65ae85e7f079ef1e1023df85213c3b6b6025625d7b795eec29b43dbf219eed2node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "1"), (.scalar "2")] }

def «#constanta65ae85e7f079ef1e1023df85213c3b6b6025625d7b795eec29b43dbf219eed2node1» : _root_.Sem.Ir.ConstantArray :=
  { id := 1, ty := (.arr .I), elements := [(.scalar "3"), (.scalar "4")] }

def «#constanta65ae85e7f079ef1e1023df85213c3b6b6025625d7b795eec29b43dbf219eed2node2» : _root_.Sem.Ir.ConstantArray :=
  { id := 2, ty := (.arr .I), elements := [(.scalar "5"), (.scalar "6")] }

def «#constanta65ae85e7f079ef1e1023df85213c3b6b6025625d7b795eec29b43dbf219eed2node3» : _root_.Sem.Ir.ConstantArray :=
  { id := 3, ty := (.arr (.arr .I)), elements := [(.ref 0), (.ref 1), (.ref 2)] }

def «#constanta65ae85e7f079ef1e1023df85213c3b6b6025625d7b795eec29b43dbf219eed2» : _root_.Sem.Ir.Constant :=
  (.array "ownership.OwnStaticTableReturned" "M" (.arr (.arr .I)) 3 [«#constanta65ae85e7f079ef1e1023df85213c3b6b6025625d7b795eec29b43dbf219eed2node0», «#constanta65ae85e7f079ef1e1023df85213c3b6b6025625d7b795eec29b43dbf219eed2node1», «#constanta65ae85e7f079ef1e1023df85213c3b6b6025625d7b795eec29b43dbf219eed2node2», «#constanta65ae85e7f079ef1e1023df85213c3b6b6025625d7b795eec29b43dbf219eed2node3»])

def «#constantb30bb80b344cf50dbfb5326e296c3cb21e8ffab6a7a356c781781b92142577b0node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "2"), (.scalar "3"), (.scalar "5"), (.scalar "7")] }

def «#constantb30bb80b344cf50dbfb5326e296c3cb21e8ffab6a7a356c781781b92142577b0» : _root_.Sem.Ir.Constant :=
  (.array "ownership.OwnStaticTableReturned" "T" (.arr .I) 0 [«#constantb30bb80b344cf50dbfb5326e296c3cb21e8ffab6a7a356c781781b92142577b0node0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4»]
  classes := []
  constants := [«#constanta65ae85e7f079ef1e1023df85213c3b6b6025625d7b795eec29b43dbf219eed2», «#constantb30bb80b344cf50dbfb5326e296c3cb21e8ffab6a7a356c781781b92142577b0»]
}

def sha256 : _root_.String := "0d341161109a0b9eb20203f12c3f20d473d3ca4e0e38f2037a4b83ab1d2c4266"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnStaticTableReturned#copy()[I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnStaticTableReturned#rowCopy(I)[I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
