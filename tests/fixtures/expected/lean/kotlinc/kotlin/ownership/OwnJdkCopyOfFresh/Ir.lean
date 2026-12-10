import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkCopyOfFreshKt#dropped(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "ownership.OwnJdkCopyOfFreshKt" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.call "java.util.Arrays#copyOf([II)[I" [(.load (.local "t1")), (.load (.local "n"))] none), (.ret (some (.load (.local "n"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I", params := [], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "ownership.OwnJdkCopyOfFreshKt" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.assign "t2" (.call "java.util.Arrays#copyOf([II)[I" [(.load (.local "t1")), (.const .I "0")] none)), (.checkNonnull (.local "t2")), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkCopyOfFreshKt#independent(I)I", params := [{ name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "c", ty := (.arr .I) }, { name := "t3", ty := .I }, { name := "t4", ty := (.arr .I) }, { name := "t5", ty := .I }], body := [(.assign "t1" (.load (.static "ownership.OwnJdkCopyOfFreshKt" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.assign "t2" (.call "java.util.Arrays#copyOf([II)[I" [(.load (.local "t1")), (.const .I "4")] none)), (.assign "c" (.load (.local "t2")) false), (.checkNonnull (.local "c")), (.checkIndex (.local "c") (.const .I "0")), (.store (.elem (.local "c") (.const .I "0")) (.load (.local "v"))), (.checkNonnull (.local "c")), (.checkIndex (.local "c") (.const .I "0")), (.assign "t3" (.load (.elem (.local "c") (.const .I "0"))) false), (.assign "t4" (.load (.static "ownership.OwnJdkCopyOfFreshKt" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t4")), (.checkIndex (.local "t4") (.const .I "0")), (.assign "t5" (.load (.elem (.local "t4") (.const .I "0"))) false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "t3")) (.const .I "16")) (.load (.local "t5")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkCopyOfFreshKt#sameLength(I)I", params := [{ name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := (.arr .I) }, { name := "c", ty := (.arr .I) }, { name := "t4", ty := .I }, { name := "t5", ty := (.arr .I) }, { name := "t6", ty := .I }], body := [(.assign "t1" (.load (.static "ownership.OwnJdkCopyOfFreshKt" "TABLE" (.arr .I))) false), (.assign "t2" (.load (.static "ownership.OwnJdkCopyOfFreshKt" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t2")), (.checkNonnull (.local "t1")), (.assign "t3" (.call "java.util.Arrays#copyOf([II)[I" [(.load (.local "t1")), (.alen (.local "t2"))] none)), (.assign "c" (.load (.local "t3")) false), (.checkNonnull (.local "c")), (.checkIndex (.local "c") (.const .I "1")), (.store (.elem (.local "c") (.const .I "1")) (.load (.local "v"))), (.checkNonnull (.local "c")), (.checkIndex (.local "c") (.const .I "1")), (.assign "t4" (.load (.elem (.local "c") (.const .I "1"))) false), (.assign "t5" (.load (.static "ownership.OwnJdkCopyOfFreshKt" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t5")), (.checkIndex (.local "t5") (.const .I "1")), (.assign "t6" (.load (.elem (.local "t5") (.const .I "1"))) false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "t4")) (.const .I "16")) (.load (.local "t6")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "ownership.OwnJdkCopyOfFreshKt" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.assign "t2" (.call "java.util.Arrays#copyOf([II)[I" [(.load (.local "t1")), (.load (.local "n"))] none)), (.checkNonnull (.local "t2")), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I", params := [{ name := "r", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "ownership.OwnJdkCopyOfFreshKt" "GRID" (.arr (.arr .I)))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "r"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "r")))) false), (.checkNonnull (.local "t2")), (.assign "t3" (.call "java.util.Arrays#copyOf([II)[I" [(.load (.local "t2")), (.load (.local "n"))] none)), (.checkNonnull (.local "t3")), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I", params := [{ name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "a", ty := (.arr .I) }, { name := "t3", ty := (.arr .I) }, { name := "t4", ty := (.arr .I) }, { name := "b", ty := (.arr .I) }, { name := "t5", ty := .I }, { name := "t6", ty := .I }], body := [(.assign "t1" (.load (.static "ownership.OwnJdkCopyOfFreshKt" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.assign "t2" (.call "java.util.Arrays#copyOf([II)[I" [(.load (.local "t1")), (.const .I "4")] none)), (.assign "a" (.load (.local "t2")) false), (.assign "t3" (.load (.static "ownership.OwnJdkCopyOfFreshKt" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t3")), (.assign "t4" (.call "java.util.Arrays#copyOf([II)[I" [(.load (.local "t3")), (.const .I "4")] none)), (.assign "b" (.load (.local "t4")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "2")), (.store (.elem (.local "a") (.const .I "2")) (.load (.local "v"))), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "2")), (.assign "t5" (.load (.elem (.local "a") (.const .I "2"))) false), (.checkNonnull (.local "b")), (.checkIndex (.local "b") (.const .I "2")), (.assign "t6" (.load (.elem (.local "b") (.const .I "2"))) false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "t5")) (.const .I "16")) (.load (.local "t6")))))], outlines := [] })

def «#constant0382ec838324e1b51f539f817778c73c8286ddbc2f432f6575b1908b4ecb6274node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "1"), (.scalar "2"), (.scalar "3")] }

def «#constant0382ec838324e1b51f539f817778c73c8286ddbc2f432f6575b1908b4ecb6274node1» : _root_.Sem.Ir.ConstantArray :=
  { id := 1, ty := (.arr .I), elements := [(.scalar "4"), (.scalar "5"), (.scalar "6")] }

def «#constant0382ec838324e1b51f539f817778c73c8286ddbc2f432f6575b1908b4ecb6274node2» : _root_.Sem.Ir.ConstantArray :=
  { id := 2, ty := (.arr (.arr .I)), elements := [(.ref 0), (.ref 1)] }

def «#constant0382ec838324e1b51f539f817778c73c8286ddbc2f432f6575b1908b4ecb6274» : _root_.Sem.Ir.Constant :=
  (.array "ownership.OwnJdkCopyOfFreshKt" "GRID" (.arr (.arr .I)) 2 [«#constant0382ec838324e1b51f539f817778c73c8286ddbc2f432f6575b1908b4ecb6274node0», «#constant0382ec838324e1b51f539f817778c73c8286ddbc2f432f6575b1908b4ecb6274node1», «#constant0382ec838324e1b51f539f817778c73c8286ddbc2f432f6575b1908b4ecb6274node2»])

def «#constant963931876d7bbac6d7518da066c0d76a8242ed7bee96fbc778cfabc86d248baanode0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "2"), (.scalar "3"), (.scalar "5"), (.scalar "7")] }

def «#constant963931876d7bbac6d7518da066c0d76a8242ed7bee96fbc778cfabc86d248baa» : _root_.Sem.Ir.Constant :=
  (.array "ownership.OwnJdkCopyOfFreshKt" "TABLE" (.arr .I) 0 [«#constant963931876d7bbac6d7518da066c0d76a8242ed7bee96fbc778cfabc86d248baanode0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := [«#constant0382ec838324e1b51f539f817778c73c8286ddbc2f432f6575b1908b4ecb6274», «#constant963931876d7bbac6d7518da066c0d76a8242ed7bee96fbc778cfabc86d248baa»]
}

def sha256 : _root_.String := "bae105b7544c63e09688a4b88bc80d4d2bd4170e1a3ae2b56824cc596f6f0d13"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnJdkCopyOfFreshKt#dropped(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnJdkCopyOfFreshKt#emptyCopy()[I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnJdkCopyOfFreshKt#independent(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnJdkCopyOfFreshKt#sameLength(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnJdkCopyOfFreshKt#snapshot(I)[I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnJdkCopyOfFreshKt#snapshotRow(II)[I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnJdkCopyOfFreshKt#twoCopies(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
