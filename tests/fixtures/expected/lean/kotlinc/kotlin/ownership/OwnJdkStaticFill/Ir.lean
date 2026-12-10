import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkStaticFillKt#clearViaWrapper(I)V", params := [{ name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "ownership.OwnJdkStaticFillKt" "TABLE" (.arr .I))) false), (.call "ownership.OwnJdkStaticFillKt#fillAny([II)V" [(.load (.local "t1")), (.load (.local "v"))] none), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkStaticFillKt#copyInto(I)V", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "ownership.OwnJdkStaticFillKt" "SRC" (.arr .I))) false), (.assign "t2" (.load (.static "ownership.OwnJdkStaticFillKt" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkNonnull (.local "t2")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "t1")), (.const .I "0"), (.load (.local "t2")), (.const .I "0"), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkStaticFillKt#fillAny([II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.call "java.util.Arrays#fill([II)V" [(.load (.local "a")), (.load (.local "v"))] none), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkStaticFillKt#fillRow(II)V", params := [{ name := "r", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "ownership.OwnJdkStaticFillKt" "GRID" (.arr (.arr .I)))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "r"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "r")))) false), (.checkNonnull (.local "t2")), (.call "java.util.Arrays#fill([II)V" [(.load (.local "t2")), (.load (.local "v"))] none), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkStaticFillKt#fillTable(I)V", params := [{ name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "ownership.OwnJdkStaticFillKt" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.call "java.util.Arrays#fill([II)V" [(.load (.local "t1")), (.load (.local "v"))] none), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkStaticFillKt#readInto([II)V", params := [{ name := "dst", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "dst")), (.assign "t1" (.load (.static "ownership.OwnJdkStaticFillKt" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkNonnull (.local "dst")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "t1")), (.const .I "0"), (.load (.local "dst")), (.const .I "0"), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkStaticFillKt#shiftRow(II)V", params := [{ name := "r", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := (.arr (.arr .I)) }, { name := "t4", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "ownership.OwnJdkStaticFillKt" "GRID" (.arr (.arr .I)))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "r"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "r")))) false), (.assign "t3" (.load (.static "ownership.OwnJdkStaticFillKt" "GRID" (.arr (.arr .I)))) false), (.checkNonnull (.local "t3")), (.checkIndex (.local "t3") (.load (.local "r"))), (.assign "t4" (.load (.elem (.local "t3") (.load (.local "r")))) false), (.checkNonnull (.local "t2")), (.checkNonnull (.local "t4")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "t2")), (.const .I "0"), (.load (.local "t4")), (.const .I "1"), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkStaticFillKt#shiftTable(I)V", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }], body := [(.assign "t1" (.load (.static "ownership.OwnJdkStaticFillKt" "TABLE" (.arr .I))) false), (.assign "t2" (.load (.static "ownership.OwnJdkStaticFillKt" "TABLE" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkNonnull (.local "t2")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "t1")), (.const .I "0"), (.load (.local "t2")), (.const .I "1"), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#constant54c09ce2c9694fe619d8e22cf85690df86cf1a3e11ef8ac10e0b2a02544f969fnode0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "1"), (.scalar "2")] }

def «#constant54c09ce2c9694fe619d8e22cf85690df86cf1a3e11ef8ac10e0b2a02544f969fnode1» : _root_.Sem.Ir.ConstantArray :=
  { id := 1, ty := (.arr .I), elements := [(.scalar "3"), (.scalar "4")] }

def «#constant54c09ce2c9694fe619d8e22cf85690df86cf1a3e11ef8ac10e0b2a02544f969fnode2» : _root_.Sem.Ir.ConstantArray :=
  { id := 2, ty := (.arr (.arr .I)), elements := [(.ref 0), (.ref 1)] }

def «#constant54c09ce2c9694fe619d8e22cf85690df86cf1a3e11ef8ac10e0b2a02544f969f» : _root_.Sem.Ir.Constant :=
  (.array "ownership.OwnJdkStaticFillKt" "GRID" (.arr (.arr .I)) 2 [«#constant54c09ce2c9694fe619d8e22cf85690df86cf1a3e11ef8ac10e0b2a02544f969fnode0», «#constant54c09ce2c9694fe619d8e22cf85690df86cf1a3e11ef8ac10e0b2a02544f969fnode1», «#constant54c09ce2c9694fe619d8e22cf85690df86cf1a3e11ef8ac10e0b2a02544f969fnode2»])

def «#constantfca598559c5cf2374785ea80ad6471b4d76aa6b466a4be4f4facd9c3ca3d5eb8node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "5"), (.scalar "6"), (.scalar "7"), (.scalar "8")] }

def «#constantfca598559c5cf2374785ea80ad6471b4d76aa6b466a4be4f4facd9c3ca3d5eb8» : _root_.Sem.Ir.Constant :=
  (.array "ownership.OwnJdkStaticFillKt" "SRC" (.arr .I) 0 [«#constantfca598559c5cf2374785ea80ad6471b4d76aa6b466a4be4f4facd9c3ca3d5eb8node0»])

def «#constantacddaaf5f6d06d2f9ee09c07f5343b32015237eb7f2cda3d2f6cee421aabe0e0node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "1"), (.scalar "2"), (.scalar "3"), (.scalar "4")] }

def «#constantacddaaf5f6d06d2f9ee09c07f5343b32015237eb7f2cda3d2f6cee421aabe0e0» : _root_.Sem.Ir.Constant :=
  (.array "ownership.OwnJdkStaticFillKt" "TABLE" (.arr .I) 0 [«#constantacddaaf5f6d06d2f9ee09c07f5343b32015237eb7f2cda3d2f6cee421aabe0e0node0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := []
  constants := [«#constant54c09ce2c9694fe619d8e22cf85690df86cf1a3e11ef8ac10e0b2a02544f969f», «#constantfca598559c5cf2374785ea80ad6471b4d76aa6b466a4be4f4facd9c3ca3d5eb8», «#constantacddaaf5f6d06d2f9ee09c07f5343b32015237eb7f2cda3d2f6cee421aabe0e0»]
}

def sha256 : _root_.String := "d1949a6dbad98605655bb58bf026c15410faff8dd41bda1f4eb9bb6aab6bbe1a"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnJdkStaticFillKt#fillAny([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnJdkStaticFillKt#readInto([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  ]

end Ir
