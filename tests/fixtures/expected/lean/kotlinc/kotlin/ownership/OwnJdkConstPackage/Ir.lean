import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkConstPackageKt#load([I)V", params := [{ name := "dst", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }], body := [(.checkNonnull (.local "dst")), (.assign "t1" (.load (.static "ownership.OwnJdkConstPackageKt" "W" (.arr .I))) false), (.assign "t2" (.load (.static "ownership.OwnJdkConstPackageKt" "W" (.arr .I))) false), (.checkNonnull (.local "t2")), (.checkNonnull (.local "t1")), (.checkNonnull (.local "dst")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "t1")), (.const .I "0"), (.load (.local "dst")), (.const .I "0"), (.alen (.local "t2"))] none), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkConstPackageKt#mix(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }, { name := "t4", ty := .I }, { name := "t5", ty := .I }, { name := "t6", ty := (.arr .I) }, { name := "t7", ty := .I }], body := [(.assign "t1" (.load (.static "ownership.OwnJdkConstPackageKt" "M" (.arr (.arr .I)))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.binop "iand" (.load (.local "x")) (.const .I "1"))), (.assign "t2" (.load (.elem (.local "t1") (.binop "iand" (.load (.local "x")) (.const .I "1")))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.const .I "1")), (.assign "t3" (.load (.elem (.local "t2") (.const .I "1"))) false), (.assign "t4" (.call "java.lang.Math#abs(I)I" [(.load (.local "x"))] none)), (.assign "t5" (.call "java.lang.Math#max(II)I" [(.load (.local "t3")), (.binop "ishr" (.load (.local "t4")) (.const .I "1"))] none)), (.assign "t6" (.load (.static "ownership.OwnJdkConstPackageKt" "W" (.arr .I))) false), (.checkNonnull (.local "t6")), (.checkIndex (.local "t6") (.binop "iand" (.binop "ishr" (.load (.local "x")) (.const .I "1")) (.const .I "3"))), (.assign "t7" (.load (.elem (.local "t6") (.binop "iand" (.binop "ishr" (.load (.local "x")) (.const .I "1")) (.const .I "3")))) false), (.ret (some (.binop "ixor" (.load (.local "t5")) (.load (.local "t7")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkConstPackageKt#scaled(I)[I", params := [{ name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := (.arr .I) }, { name := "c", ty := (.arr .I) }, { name := "i", ty := .I }, { name := "l3", ty := .I }, { name := "t4", ty := .I }, { name := "t5", ty := .I }, { name := "t6", ty := .I }], body := [(.assign "t1" (.load (.static "ownership.OwnJdkConstPackageKt" "W" (.arr .I))) false), (.assign "t2" (.load (.static "ownership.OwnJdkConstPackageKt" "W" (.arr .I))) false), (.checkNonnull (.local "t2")), (.checkNonnull (.local "t1")), (.assign "t3" (.call "java.util.Arrays#copyOf([II)[I" [(.load (.local "t1")), (.alen (.local "t2"))] none)), (.assign "c" (.load (.local "t3")) false), (.assign "i" (.const .I "0") false), (.checkNonnull (.local "c")), (.assign "l3" (.alen (.local "c")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "l3"))) [(.brk 0)] []), (.checkNonnull (.local "c")), (.checkIndex (.local "c") (.load (.local "i"))), (.assign "t4" (.load (.elem (.local "c") (.load (.local "i")))) false), (.assign "t5" (.call "java.lang.Math#min(II)I" [(.binop "imul" (.load (.local "t4")) (.load (.local "k"))), (.const .I "100")] none)), (.assign "t6" (.call "java.lang.Math#max(II)I" [(.const .I "-100"), (.load (.local "t5"))] none)), (.checkNonnull (.local "c")), (.checkIndex (.local "c") (.load (.local "i"))), (.store (.elem (.local "c") (.load (.local "i"))) (.load (.local "t6"))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.checkNonnull (.local "c")), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkConstPackageKt#score(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }], body := [(.assign "t1" (.load (.static "ownership.OwnJdkConstPackageKt" "W" (.arr .I))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.binop "iand" (.load (.local "x")) (.const .I "3"))), (.assign "t2" (.load (.elem (.local "t1") (.binop "iand" (.load (.local "x")) (.const .I "3")))) false), (.assign "t3" (.call "java.lang.Math#abs(I)I" [(.load (.local "t2"))] none)), (.assign "t4" (.call "java.lang.Integer#bitCount(I)I" [(.load (.local "x"))] none)), (.ret (some (.binop "iadd" (.load (.local "t3")) (.load (.local "t4")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkConstPackageKt#viaHelper(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "ownership.OwnJdkConstPackageKt#mix(I)I" [(.load (.local "x"))] none)), (.assign "t2" (.call "java.lang.Integer#numberOfTrailingZeros(I)I" [(.load (.local "x"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkConstPackageKt#window([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "l4", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := (.arr .I) }, { name := "t4", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.checkNonnull (.local "a")), (.assign "l4" (.alen (.local "a")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "l4"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "t2" (.call "java.lang.Math#min(II)I" [(.load (.local "t1")), (.load (.local "k"))] none)), (.assign "t3" (.load (.static "ownership.OwnJdkConstPackageKt" "W" (.arr .I))) false), (.checkNonnull (.local "t3")), (.checkIndex (.local "t3") (.binop "iand" (.load (.local "i")) (.const .I "3"))), (.assign "t4" (.load (.elem (.local "t3") (.binop "iand" (.load (.local "i")) (.const .I "3")))) false), (.assign "s" (.binop "iadd" (.load (.local "s")) (.binop "imul" (.load (.local "t2")) (.load (.local "t4")))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnJdkConstPackageKt#wipe([II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "t1" (.call "java.lang.Math#abs(I)I" [(.load (.local "v"))] none)), (.assign "t2" (.call "java.lang.Math#min(II)I" [(.load (.local "t1")), (.const .I "50")] none)), (.checkNonnull (.local "a")), (.call "java.util.Arrays#fill([II)V" [(.load (.local "a")), (.load (.local "t2"))] none), (.ret none)], outlines := [] })

def «#constantcb988e2a75b7c036ab04a05eea09621d9244687c4820614106b52c5aa500aed1node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "1"), (.scalar "2")] }

def «#constantcb988e2a75b7c036ab04a05eea09621d9244687c4820614106b52c5aa500aed1node1» : _root_.Sem.Ir.ConstantArray :=
  { id := 1, ty := (.arr .I), elements := [(.scalar "3"), (.scalar "4")] }

def «#constantcb988e2a75b7c036ab04a05eea09621d9244687c4820614106b52c5aa500aed1node2» : _root_.Sem.Ir.ConstantArray :=
  { id := 2, ty := (.arr (.arr .I)), elements := [(.ref 0), (.ref 1)] }

def «#constantcb988e2a75b7c036ab04a05eea09621d9244687c4820614106b52c5aa500aed1» : _root_.Sem.Ir.Constant :=
  (.array "ownership.OwnJdkConstPackageKt" "M" (.arr (.arr .I)) 2 [«#constantcb988e2a75b7c036ab04a05eea09621d9244687c4820614106b52c5aa500aed1node0», «#constantcb988e2a75b7c036ab04a05eea09621d9244687c4820614106b52c5aa500aed1node1», «#constantcb988e2a75b7c036ab04a05eea09621d9244687c4820614106b52c5aa500aed1node2»])

def «#constantb6425f8dfa4d5b0908140c12a05af179a392db4d7f751c18a0dbf6563cc7a747node0» : _root_.Sem.Ir.ConstantArray :=
  { id := 0, ty := (.arr .I), elements := [(.scalar "-3"), (.scalar "8"), (.scalar "-13"), (.scalar "21")] }

def «#constantb6425f8dfa4d5b0908140c12a05af179a392db4d7f751c18a0dbf6563cc7a747» : _root_.Sem.Ir.Constant :=
  (.array "ownership.OwnJdkConstPackageKt" "W" (.arr .I) 0 [«#constantb6425f8dfa4d5b0908140c12a05af179a392db4d7f751c18a0dbf6563cc7a747node0»])

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := [«#constantcb988e2a75b7c036ab04a05eea09621d9244687c4820614106b52c5aa500aed1», «#constantb6425f8dfa4d5b0908140c12a05af179a392db4d7f751c18a0dbf6563cc7a747»]
}

def sha256 : _root_.String := "50b85ba9a88ed36cdb797c337eaa173a987231f7838f1c0453e9386e4d0ddff4"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.OwnJdkConstPackageKt#load([I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnJdkConstPackageKt#mix(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnJdkConstPackageKt#scaled(I)[I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnJdkConstPackageKt#score(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnJdkConstPackageKt#viaHelper(I)I", [], [.clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnJdkConstPackageKt#window([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .extractedConstants, .noStackOverflow, .noOom])]

  , [("ownership.OwnJdkConstPackageKt#wipe([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
