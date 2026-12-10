import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkArraycopyKt#copyAll([I[I)I", params := [{ name := "src", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "dst", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "n", ty := .I }], body := [(.checkNonnull (.local "src")), (.checkNonnull (.local "dst")), (.checkNonnull (.local "src")), (.checkNonnull (.local "dst")), (.assign "t1" (.call "java.lang.Math#min(II)I" [(.alen (.local "src")), (.alen (.local "dst"))] none)), (.assign "n" (.load (.local "t1")) false), (.checkNonnull (.local "src")), (.checkNonnull (.local "dst")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "src")), (.const .I "0"), (.load (.local "dst")), (.const .I "0"), (.load (.local "n"))] none), (.ret (some (.load (.local "n"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkArraycopyKt#copyB([BI[BII)V", params := [{ name := "src", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "sp", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "dst", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "dp", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "src")), (.checkNonnull (.local "dst")), (.checkNonnull (.local "src")), (.checkNonnull (.local "dst")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "src")), (.load (.local "sp")), (.load (.local "dst")), (.load (.local "dp")), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkArraycopyKt#copyC([CI[CII)V", params := [{ name := "src", ty := (.arr .C), nullable := false, unsigned := false, kind := .ordinary }, { name := "sp", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "dst", ty := (.arr .C), nullable := false, unsigned := false, kind := .ordinary }, { name := "dp", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "src")), (.checkNonnull (.local "dst")), (.checkNonnull (.local "src")), (.checkNonnull (.local "dst")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "src")), (.load (.local "sp")), (.load (.local "dst")), (.load (.local "dp")), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkArraycopyKt#copyFresh([I)[I", params := [{ name := "src", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }], body := [(.checkNonnull (.local "src")), (.checkNonnull (.local "src")), (.checkNewsize (.alen (.local "src"))), (.assign "t1" (.newarray (.arr .I) (.alen (.local "src"))) false), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "src")), (.checkNonnull (.local "src")), (.checkNonnull (.local "t")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "src")), (.const .I "0"), (.load (.local "t")), (.const .I "0"), (.alen (.local "src"))] none), (.ret (some (.load (.local "t"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkArraycopyKt#copyHead([I[I)V", params := [{ name := "src", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "dst", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "src")), (.checkNonnull (.local "dst")), (.checkNonnull (.local "src")), (.checkNonnull (.local "dst")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "src")), (.const .I "0"), (.load (.local "dst")), (.const .I "0"), (.const .I "1")] none), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkArraycopyKt#copyI([II[III)V", params := [{ name := "src", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "sp", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "dst", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "dp", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "src")), (.checkNonnull (.local "dst")), (.checkNonnull (.local "src")), (.checkNonnull (.local "dst")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "src")), (.load (.local "sp")), (.load (.local "dst")), (.load (.local "dp")), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkArraycopyKt#copyJ([JI[JII)V", params := [{ name := "src", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }, { name := "sp", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "dst", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }, { name := "dp", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "src")), (.checkNonnull (.local "dst")), (.checkNonnull (.local "src")), (.checkNonnull (.local "dst")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "src")), (.load (.local "sp")), (.load (.local "dst")), (.load (.local "dp")), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkArraycopyKt#copyS([SI[SII)V", params := [{ name := "src", ty := (.arr .S), nullable := false, unsigned := false, kind := .ordinary }, { name := "sp", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "dst", ty := (.arr .S), nullable := false, unsigned := false, kind := .ordinary }, { name := "dp", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "src")), (.checkNonnull (.local "dst")), (.checkNonnull (.local "src")), (.checkNonnull (.local "dst")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "src")), (.load (.local "sp")), (.load (.local "dst")), (.load (.local "dp")), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkArraycopyKt#copyTail([J[J)V", params := [{ name := "src", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }, { name := "dst", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "src")), (.checkNonnull (.local "dst")), (.checkNonnull (.local "src")), (.checkNonnull (.local "dst")), (.checkNonnull (.local "src")), (.checkNonnull (.local "dst")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "src")), (.binop "isub" (.alen (.local "src")) (.const .I "1")), (.load (.local "dst")), (.binop "isub" (.alen (.local "dst")) (.const .I "1")), (.const .I "1")] none), (.ret none)], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkArraycopyKt#copyThenRead([B[BI)I", params := [{ name := "src", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "dst", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "src")), (.checkNonnull (.local "dst")), (.checkNonnull (.local "src")), (.checkNonnull (.local "dst")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "src")), (.const .I "0"), (.load (.local "dst")), (.const .I "0"), (.load (.local "n"))] none), (.checkNonnull (.local "dst")), (.checkIndex (.local "dst") (.const .I "0")), (.assign "t1" (.load (.elem (.local "dst") (.const .I "0"))) false), (.checkNonnull (.local "dst")), (.ret (some (.binop "iadd" (.load (.local "t1")) (.alen (.local "dst")))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkArraycopyKt#copyZ([ZI[ZII)V", params := [{ name := "src", ty := (.arr .Z), nullable := false, unsigned := false, kind := .ordinary }, { name := "sp", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "dst", ty := (.arr .Z), nullable := false, unsigned := false, kind := .ordinary }, { name := "dp", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "src")), (.checkNonnull (.local "dst")), (.checkNonnull (.local "src")), (.checkNonnull (.local "dst")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "src")), (.load (.local "sp")), (.load (.local "dst")), (.load (.local "dp")), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V", params := [{ name := "src", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "dst", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "src")), (.checkNonnull (.local "dst")), (.checkNonnull (.local "src")), (.checkNonnull (.local "dst")), (.checkNonnull (.local "src")), (.checkNonnull (.local "dst")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "src")), (.alen (.local "src")), (.load (.local "dst")), (.alen (.local "dst")), (.const .I "0")] none), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "05eda16db7d40a906f3c9634c7dd48a9650f35aadc3ec45fdf1e756722745bc3"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.JdkArraycopyKt#copyAll([I[I)I", [1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkArraycopyKt#copyB([BI[BII)V", [2], [(.nonnull 0), (.nonnull 2), (.unshared 0), (.unshared 2), (.disjoint 0 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkArraycopyKt#copyC([CI[CII)V", [2], [(.nonnull 0), (.nonnull 2), (.unshared 0), (.unshared 2), (.disjoint 0 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkArraycopyKt#copyFresh([I)[I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkArraycopyKt#copyHead([I[I)V", [1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkArraycopyKt#copyI([II[III)V", [2], [(.nonnull 0), (.nonnull 2), (.unshared 0), (.unshared 2), (.disjoint 0 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkArraycopyKt#copyJ([JI[JII)V", [2], [(.nonnull 0), (.nonnull 2), (.unshared 0), (.unshared 2), (.disjoint 0 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkArraycopyKt#copyS([SI[SII)V", [2], [(.nonnull 0), (.nonnull 2), (.unshared 0), (.unshared 2), (.disjoint 0 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkArraycopyKt#copyTail([J[J)V", [1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkArraycopyKt#copyThenRead([B[BI)I", [1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkArraycopyKt#copyZ([ZI[ZII)V", [2], [(.nonnull 0), (.nonnull 2), (.unshared 0), (.unshared 2), (.disjoint 0 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkArraycopyKt#copyZeroAtEnd([I[I)V", [1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
