import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkCopyOfFresh#dropped(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "ownership.OwnJdkCopyOfFresh" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.call "java.util.Arrays#copyOf([II)[I" [(.load (.local "t1")), (.load (.local "n"))] none), (.ret (some (.load (.local "n"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkCopyOfFresh#emptyCopy()[I", params := [], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "ownership.OwnJdkCopyOfFresh" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.assign "t2" (.call "java.util.Arrays#copyOf([II)[I" [(.load (.local "t1")), (.const .I "0")] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkCopyOfFresh#independent(I)I", params := [{ name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "c", ty := (.arr .I) }, { name := "t3", ty := .I }, { name := "t4", ty := (.arr .I) }, { name := "t5", ty := .I }], body := [(.assign "t1" (.load (.static "ownership.OwnJdkCopyOfFresh" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.assign "t2" (.call "java.util.Arrays#copyOf([II)[I" [(.load (.local "t1")), (.const .I "4")] none)), (.assign "c" (.load (.local "t2")) false), (.checkNonnull (.local "c")), (.checkIndex (.local "c") (.const .I "0")), (.store (.elem (.local "c") (.const .I "0")) (.load (.local "v"))), (.checkNonnull (.local "c")), (.checkIndex (.local "c") (.const .I "0")), (.assign "t3" (.load (.elem (.local "c") (.const .I "0"))) false), (.assign "t4" (.load (.static "ownership.OwnJdkCopyOfFresh" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t4")), (.checkIndex (.local "t4") (.const .I "0")), (.assign "t5" (.load (.elem (.local "t4") (.const .I "0"))) false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "t3")) (.const .I "16")) (.load (.local "t5")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkCopyOfFresh#sameLength(I)I", params := [{ name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := (.arr .I) }, { name := "c", ty := (.arr .I) }, { name := "t4", ty := .I }, { name := "t5", ty := (.arr .I) }, { name := "t6", ty := .I }], body := [(.assign "t1" (.load (.static "ownership.OwnJdkCopyOfFresh" "TABLE" (.arr .I))) false), (.assign "t2" (.load (.static "ownership.OwnJdkCopyOfFresh" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t2")), (.checkNonnull (.local "t1")), (.assign "t3" (.call "java.util.Arrays#copyOf([II)[I" [(.load (.local "t1")), (.alen (.local "t2"))] none)), (.assign "c" (.load (.local "t3")) false), (.checkNonnull (.local "c")), (.checkIndex (.local "c") (.const .I "1")), (.store (.elem (.local "c") (.const .I "1")) (.load (.local "v"))), (.checkNonnull (.local "c")), (.checkIndex (.local "c") (.const .I "1")), (.assign "t4" (.load (.elem (.local "c") (.const .I "1"))) false), (.assign "t5" (.load (.static "ownership.OwnJdkCopyOfFresh" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t5")), (.checkIndex (.local "t5") (.const .I "1")), (.assign "t6" (.load (.elem (.local "t5") (.const .I "1"))) false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "t4")) (.const .I "16")) (.load (.local "t6")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkCopyOfFresh#snapshot(I)[I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "ownership.OwnJdkCopyOfFresh" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.assign "t2" (.call "java.util.Arrays#copyOf([II)[I" [(.load (.local "t1")), (.load (.local "n"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I", params := [{ name := "r", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "ownership.OwnJdkCopyOfFresh" "GRID" (.arr (.arr .I)))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "r"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "r")))) false), (.checkNonnull (.local "t2")), (.assign "t3" (.call "java.util.Arrays#copyOf([II)[I" [(.load (.local "t2")), (.load (.local "n"))] none)), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkCopyOfFresh#twoCopies(I)I", params := [{ name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "a", ty := (.arr .I) }, { name := "t3", ty := (.arr .I) }, { name := "t4", ty := (.arr .I) }, { name := "b", ty := (.arr .I) }, { name := "t5", ty := .I }, { name := "t6", ty := .I }], body := [(.assign "t1" (.load (.static "ownership.OwnJdkCopyOfFresh" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.assign "t2" (.call "java.util.Arrays#copyOf([II)[I" [(.load (.local "t1")), (.const .I "4")] none)), (.assign "a" (.load (.local "t2")) false), (.assign "t3" (.load (.static "ownership.OwnJdkCopyOfFresh" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t3")), (.assign "t4" (.call "java.util.Arrays#copyOf([II)[I" [(.load (.local "t3")), (.const .I "4")] none)), (.assign "b" (.load (.local "t4")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "2")), (.store (.elem (.local "a") (.const .I "2")) (.load (.local "v"))), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "2")), (.assign "t5" (.load (.elem (.local "a") (.const .I "2"))) false), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.const .I "2")), (.assign "t6" (.load (.elem (.local "b") (.const .I "2"))) false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "t5")) (.const .I "16")) (.load (.local "t6")))))], outlines := [] })

def «#constant60f78c75b0638267af4bf33c8db307ac304dca9e84e98ef6f72df35fc6f3f907node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "1"), (.scalar "2"), (.scalar "3")] }

def «#constant60f78c75b0638267af4bf33c8db307ac304dca9e84e98ef6f72df35fc6f3f907node1» : _root_.Sem.Ir.ConstantArray :=
  { id := 1, ty := (.arr .I), elements := [(.scalar "4"), (.scalar "5"), (.scalar "6")] }

def «#constant60f78c75b0638267af4bf33c8db307ac304dca9e84e98ef6f72df35fc6f3f907node2» : _root_.Sem.Ir.ConstantArray :=
  { id := 2, ty := (.arr (.arr .I)), elements := [(.ref 0), (.ref 1)] }

def «#constant60f78c75b0638267af4bf33c8db307ac304dca9e84e98ef6f72df35fc6f3f907» : _root_.Sem.Ir.Constant :=
  (.array "ownership.OwnJdkCopyOfFresh" "GRID" (.arr (.arr .I)) 2 [«#constant60f78c75b0638267af4bf33c8db307ac304dca9e84e98ef6f72df35fc6f3f907node0», «#constant60f78c75b0638267af4bf33c8db307ac304dca9e84e98ef6f72df35fc6f3f907node1», «#constant60f78c75b0638267af4bf33c8db307ac304dca9e84e98ef6f72df35fc6f3f907node2»])

def «#constantd200ba956d339aa10871b745c7b4a864d8a10d73d3a867e1fdb9b164c5e3e191node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "2"), (.scalar "3"), (.scalar "5"), (.scalar "7")] }

def «#constantd200ba956d339aa10871b745c7b4a864d8a10d73d3a867e1fdb9b164c5e3e191» : _root_.Sem.Ir.Constant :=
  (.array "ownership.OwnJdkCopyOfFresh" "TABLE" (.arr .I) 0 [«#constantd200ba956d339aa10871b745c7b4a864d8a10d73d3a867e1fdb9b164c5e3e191node0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := [«#constant60f78c75b0638267af4bf33c8db307ac304dca9e84e98ef6f72df35fc6f3f907», «#constantd200ba956d339aa10871b745c7b4a864d8a10d73d3a867e1fdb9b164c5e3e191»]
}

def sha256 : _root_.String := "1b986e50ee4fd913718740042b73c77a8da9800b0b414ee4417d47149ab4a535"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnJdkCopyOfFresh#dropped(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnJdkCopyOfFresh#emptyCopy()[I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnJdkCopyOfFresh#independent(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnJdkCopyOfFresh#sameLength(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnJdkCopyOfFresh#snapshot(I)[I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnJdkCopyOfFresh#snapshotRow(II)[I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnJdkCopyOfFresh#twoCopies(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
