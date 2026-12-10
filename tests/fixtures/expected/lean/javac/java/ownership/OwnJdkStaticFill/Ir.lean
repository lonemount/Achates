import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkStaticFill#clearViaWrapper(I)V", params := [{ name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "ownership.OwnJdkStaticFill" "TABLE" (.arr .I))) false), (.call "ownership.OwnJdkStaticFill#fillAny([II)V" [(.load (.local "t1")), (.load (.local "v"))] none), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkStaticFill#copyInto(I)V", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "ownership.OwnJdkStaticFill" "SRC" (.arr .I))) false), (.assign "t2" (.load (.static "ownership.OwnJdkStaticFill" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkNonnull (.local "t2")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "t1")), (.const .I "0"), (.load (.local "t2")), (.const .I "0"), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkStaticFill#fillAny([II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.call "java.util.Arrays#fill([II)V" [(.load (.local "a")), (.load (.local "v"))] none), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkStaticFill#fillRow(II)V", params := [{ name := "r", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "ownership.OwnJdkStaticFill" "GRID" (.arr (.arr .I)))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "r"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "r")))) false), (.checkNonnull (.local "t2")), (.call "java.util.Arrays#fill([II)V" [(.load (.local "t2")), (.load (.local "v"))] none), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkStaticFill#fillTable(I)V", params := [{ name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "ownership.OwnJdkStaticFill" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.call "java.util.Arrays#fill([II)V" [(.load (.local "t1")), (.load (.local "v"))] none), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkStaticFill#readInto([II)V", params := [{ name := "dst", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "ownership.OwnJdkStaticFill" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkNonnull (.local "dst")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "t1")), (.const .I "0"), (.load (.local "dst")), (.const .I "0"), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkStaticFill#shiftRow(II)V", params := [{ name := "r", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := (.arr (.arr .I)) }, { name := "t4", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "ownership.OwnJdkStaticFill" "GRID" (.arr (.arr .I)))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "r"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "r")))) false), (.assign "t3" (.load (.static "ownership.OwnJdkStaticFill" "GRID" (.arr (.arr .I)))) false), (.checkNonnull (.local "t3")), (.checkIndex (.local "t3") (.load (.local "r"))), (.assign "t4" (.load (.elem (.local "t3") (.load (.local "r")))) false), (.checkNonnull (.local "t2")), (.checkNonnull (.local "t4")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "t2")), (.const .I "0"), (.load (.local "t4")), (.const .I "1"), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkStaticFill#shiftTable(I)V", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "ownership.OwnJdkStaticFill" "TABLE" (.arr .I))) false), (.assign "t2" (.load (.static "ownership.OwnJdkStaticFill" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkNonnull (.local "t2")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "t1")), (.const .I "0"), (.load (.local "t2")), (.const .I "1"), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#constantcbdfdb150ebb2807b4e53296cfa7768dcb14d93a9e51055167dac4317dec7ee1node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "1"), (.scalar "2")] }

def «#constantcbdfdb150ebb2807b4e53296cfa7768dcb14d93a9e51055167dac4317dec7ee1node1» : _root_.Sem.Ir.ConstantArray :=
  { id := 1, ty := (.arr .I), elements := [(.scalar "3"), (.scalar "4")] }

def «#constantcbdfdb150ebb2807b4e53296cfa7768dcb14d93a9e51055167dac4317dec7ee1node2» : _root_.Sem.Ir.ConstantArray :=
  { id := 2, ty := (.arr (.arr .I)), elements := [(.ref 0), (.ref 1)] }

def «#constantcbdfdb150ebb2807b4e53296cfa7768dcb14d93a9e51055167dac4317dec7ee1» : _root_.Sem.Ir.Constant :=
  (.array "ownership.OwnJdkStaticFill" "GRID" (.arr (.arr .I)) 2 [«#constantcbdfdb150ebb2807b4e53296cfa7768dcb14d93a9e51055167dac4317dec7ee1node0», «#constantcbdfdb150ebb2807b4e53296cfa7768dcb14d93a9e51055167dac4317dec7ee1node1», «#constantcbdfdb150ebb2807b4e53296cfa7768dcb14d93a9e51055167dac4317dec7ee1node2»])

def «#constant39e9757c737ab2318e044eeace699dcddb2d3537f5998385b5e7c084cf2ff6f7node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "5"), (.scalar "6"), (.scalar "7"), (.scalar "8")] }

def «#constant39e9757c737ab2318e044eeace699dcddb2d3537f5998385b5e7c084cf2ff6f7» : _root_.Sem.Ir.Constant :=
  (.array "ownership.OwnJdkStaticFill" "SRC" (.arr .I) 0 [«#constant39e9757c737ab2318e044eeace699dcddb2d3537f5998385b5e7c084cf2ff6f7node0»])

def «#constantb2aa3364f690c14f899532a73cf5962b29e82bc49d4f3a2d395130747c82cae8node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "1"), (.scalar "2"), (.scalar "3"), (.scalar "4")] }

def «#constantb2aa3364f690c14f899532a73cf5962b29e82bc49d4f3a2d395130747c82cae8» : _root_.Sem.Ir.Constant :=
  (.array "ownership.OwnJdkStaticFill" "TABLE" (.arr .I) 0 [«#constantb2aa3364f690c14f899532a73cf5962b29e82bc49d4f3a2d395130747c82cae8node0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := [«#constantcbdfdb150ebb2807b4e53296cfa7768dcb14d93a9e51055167dac4317dec7ee1», «#constant39e9757c737ab2318e044eeace699dcddb2d3537f5998385b5e7c084cf2ff6f7», «#constantb2aa3364f690c14f899532a73cf5962b29e82bc49d4f3a2d395130747c82cae8»]
}

def sha256 : _root_.String := "d3eecfe47736aadc0078bc00d0baefce04c639425d76d5844de955086feec709"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnJdkStaticFill#fillAny([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnJdkStaticFill#readInto([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
