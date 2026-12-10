import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTablePassedToReader#mix([I[I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "w", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.checkNonnull (.local "w")), (.checkIndex (.local "w") (.const .I "0")), (.store (.elem (.local "w") (.const .I "0")) (.binop "iadd" (.load (.local "t1")) (.const .I "1"))), (.checkNonnull (.local "w")), (.checkIndex (.local "w") (.const .I "0")), (.assign "t2" (.load (.elem (.local "w") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTablePassedToReader#mixM([I[I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "w", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := (.arr (.arr .I)) }, { name := "t3", ty := (.arr .I) }, { name := "t4", ty := .I }, { name := "t5", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.assign "t2" (.load (.static "ownership.OwnStaticTablePassedToReader" "M" (.arr (.arr .I)))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.const .I "1")), (.assign "t3" (.load (.elem (.local "t2") (.const .I "1"))) false), (.checkNonnull (.local "t3")), (.checkIndex (.local "t3") (.const .I "0")), (.assign "t4" (.load (.elem (.local "t3") (.const .I "0"))) false), (.checkNonnull (.local "w")), (.checkIndex (.local "w") (.const .I "0")), (.store (.elem (.local "w") (.const .I "0")) (.binop "iadd" (.load (.local "t1")) (.load (.local "t4")))), (.checkNonnull (.local "w")), (.checkIndex (.local "w") (.const .I "0")), (.assign "t5" (.load (.elem (.local "w") (.const .I "0"))) false), (.ret (some (.load (.local "t5"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTablePassedToReader#mixT([I[I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "w", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }, { name := "t4", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.assign "t2" (.load (.static "ownership.OwnStaticTablePassedToReader" "T" (.arr .I))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.const .I "1")), (.assign "t3" (.load (.elem (.local "t2") (.const .I "1"))) false), (.checkNonnull (.local "w")), (.checkIndex (.local "w") (.const .I "0")), (.store (.elem (.local "w") (.const .I "0")) (.binop "iadd" (.load (.local "t1")) (.load (.local "t3")))), (.checkNonnull (.local "w")), (.checkIndex (.local "w") (.const .I "0")), (.assign "t4" (.load (.elem (.local "w") (.const .I "0"))) false), (.ret (some (.load (.local "t4"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTablePassedToReader#passClean([I)I", params := [{ name := "w", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "ownership.OwnStaticTablePassedToReader" "T" (.arr .I))) false), (.assign "t2" (.call "ownership.OwnStaticTablePassedToReader#mix([I[I)I" [(.load (.local "t1")), (.load (.local "w"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTablePassedToReader#passOther([I)I", params := [{ name := "w", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "ownership.OwnStaticTablePassedToReader" "T" (.arr .I))) false), (.assign "t2" (.call "ownership.OwnStaticTablePassedToReader#mixM([I[I)I" [(.load (.local "t1")), (.load (.local "w"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnStaticTablePassedToReader#passSame([I)I", params := [{ name := "w", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.assign "t1" (.load (.static "ownership.OwnStaticTablePassedToReader" "T" (.arr .I))) false), (.assign "t2" (.call "ownership.OwnStaticTablePassedToReader#mixT([I[I)I" [(.load (.local "t1")), (.load (.local "w"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#constant0e6b18b75859f4ca7d55dfb8351593632f97e03e8246fea34bde4d0cf2f8d0d2node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "1"), (.scalar "2")] }

def «#constant0e6b18b75859f4ca7d55dfb8351593632f97e03e8246fea34bde4d0cf2f8d0d2node1» : _root_.Sem.Ir.ConstantArray :=
  { id := 1, ty := (.arr .I), elements := [(.scalar "3"), (.scalar "4")] }

def «#constant0e6b18b75859f4ca7d55dfb8351593632f97e03e8246fea34bde4d0cf2f8d0d2node2» : _root_.Sem.Ir.ConstantArray :=
  { id := 2, ty := (.arr (.arr .I)), elements := [(.ref 0), (.ref 1)] }

def «#constant0e6b18b75859f4ca7d55dfb8351593632f97e03e8246fea34bde4d0cf2f8d0d2» : _root_.Sem.Ir.Constant :=
  (.array "ownership.OwnStaticTablePassedToReader" "M" (.arr (.arr .I)) 2 [«#constant0e6b18b75859f4ca7d55dfb8351593632f97e03e8246fea34bde4d0cf2f8d0d2node0», «#constant0e6b18b75859f4ca7d55dfb8351593632f97e03e8246fea34bde4d0cf2f8d0d2node1», «#constant0e6b18b75859f4ca7d55dfb8351593632f97e03e8246fea34bde4d0cf2f8d0d2node2»])

def «#constant976e35bbab041aa26b5473c679df674256411cf1a0c30bd7393989e8a6f6c65anode0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "2"), (.scalar "3"), (.scalar "5"), (.scalar "7")] }

def «#constant976e35bbab041aa26b5473c679df674256411cf1a0c30bd7393989e8a6f6c65a» : _root_.Sem.Ir.Constant :=
  (.array "ownership.OwnStaticTablePassedToReader" "T" (.arr .I) 0 [«#constant976e35bbab041aa26b5473c679df674256411cf1a0c30bd7393989e8a6f6c65anode0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := []
  constants := [«#constant0e6b18b75859f4ca7d55dfb8351593632f97e03e8246fea34bde4d0cf2f8d0d2», «#constant976e35bbab041aa26b5473c679df674256411cf1a0c30bd7393989e8a6f6c65a»]
}

def sha256 : _root_.String := "bc1cc1ae4a3e94a8b11f3436589919d92699a53a6d281ac324ee276482be9c2f"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnStaticTablePassedToReader#mix([I[I)I", [1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnStaticTablePassedToReader#mixM([I[I)I", [1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnStaticTablePassedToReader#mixT([I[I)I", [1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnStaticTablePassedToReader#passClean([I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
