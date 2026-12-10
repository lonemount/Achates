import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KSBox#fill([I)V", params := [{ name := "this", ty := (.cls "review.KSBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.KSBox" "x") (.const .I "1")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.store (.elem (.local "a") (.const .I "0")) (.const .I "2")), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KSBox#getV()[I", params := [{ name := "this", ty := (.cls "review.KSBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "review.KSBox" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KSBox#setW2([I)V", params := [{ name := "this", ty := (.cls "review.KSBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.KSBox" "w") (.load (.local "a"))), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KSCell#<init>(Lreview/KSBox;)V", params := [{ name := "this", ty := (.cls "review.KSCell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "review.KSBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "b")), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.KSCell" "b") (.load (.local "b"))), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KSCell#getB()Lreview/KSBox;", params := [{ name := "this", ty := (.cls "review.KSCell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "review.KSBox"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.KSBox") }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "review.KSCell" "b")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KSCtr#addFrom(Lreview/KSCtr;)I", params := [{ name := "this", ty := (.cls "review.KSCtr"), nullable := false, unsigned := false, kind := .ordinary }, { name := "o", ty := (.cls "review.KSCtr"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "o")), (.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "review.KSCtr" "n")) false), (.checkNonnull (.local "o")), (.store (.field (.local "o") "review.KSCtr" "n") (.binop "iadd" (.load (.local "t1")) (.const .I "1"))), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "review.KSCtr" "n")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KSCtr#getW()[I", params := [{ name := "this", ty := (.cls "review.KSCtr"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "review.KSCtr" "w")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KSCtr#setW([I)V", params := [{ name := "this", ty := (.cls "review.KSCtr"), nullable := false, unsigned := false, kind := .ordinary }, { name := "_set___", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "_set___")), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.KSCtr" "w") (.load (.local "_set___"))), (.ret none)], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KShareKt#alsoStore(Lreview/KSBox;[I)Lreview/KSBox;", params := [{ name := "b", ty := (.cls "review.KSBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "review.KSBox"), nullable := false, unsigned := false }, locals := [{ name := "l2", ty := (.cls "review.KSBox") }, { name := "it", ty := (.cls "review.KSBox") }, { name := "_i_a__also_KShareKt_alsoStore_1", ty := .I }], body := [(.checkNonnull (.local "b")), (.checkNonnull (.local "a")), (.assign "l2" (.load (.local "b")) false), (.assign "it" (.load (.local "l2")) false), (.assign "_i_a__also_KShareKt_alsoStore_1" (.const .I "0") false), (.checkNonnull (.local "it")), (.store (.field (.local "it") "review.KSBox" "w") (.load (.local "a"))), (.ret (some (.load (.local "l2"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KShareKt#applyBuilder(Lreview/KSBox;)Lreview/KSBox;", params := [{ name := "b", ty := (.cls "review.KSBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "review.KSBox"), nullable := false, unsigned := false }, locals := [{ name := "l1", ty := (.cls "review.KSBox") }, { name := "_this_applyBuilder_u24lambda_u240", ty := (.cls "review.KSBox") }, { name := "_i_a__apply_KShareKt_applyBuilder_1", ty := .I }], body := [(.checkNonnull (.local "b")), (.assign "l1" (.load (.local "b")) false), (.assign "_this_applyBuilder_u24lambda_u240" (.load (.local "l1")) false), (.assign "_i_a__apply_KShareKt_applyBuilder_1" (.const .I "0") false), (.checkNonnull (.local "_this_applyBuilder_u24lambda_u240")), (.store (.field (.local "_this_applyBuilder_u24lambda_u240") "review.KSBox" "x") (.const .I "1")), (.ret (some (.load (.local "l1"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KShareKt#selfFill(Lreview/KSBox;)V", params := [{ name := "b", ty := (.cls "review.KSBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "b")), (.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "review.KSBox" "w")) false), (.checkNonnull (.local "b")), (.call "review.KSBox#fill([I)V" [(.load (.local "b")), (.load (.local "t1"))] (some "exact")), (.ret none)], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KShareKt#shareField(Lreview/KSBox;Lreview/KSBox;)V", params := [{ name := "a", ty := (.cls "review.KSBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "review.KSBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "review.KSBox" "w")) false), (.checkNonnull (.local "a")), (.store (.field (.local "a") "review.KSBox" "w") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.KShareKt#tickSame(Lreview/KSCtr;)I", params := [{ name := "c", ty := (.cls "review.KSCtr"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.assign "t1" (.call "review.KSCtr#addFrom(Lreview/KSCtr;)I" [(.load (.local "c")), (.load (.local "c"))] (some "cha"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12»]
  classes := [{ name := "review.KSBox", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }, { name := "v", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.KSCell", kind := "final", super := "java.lang.Object", fields := [{ name := "b", ty := (.cls "review.KSBox"), isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.KSCtr", kind := "class", super := "java.lang.Object", fields := [{ name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "5484525cfe8486b5bfb8582f7986b7e6fdb3d821fca2d66cde26b197393b8c80"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.KSBox#fill([I)V", [0, 1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.KSCtr#addFrom(Lreview/KSCtr;)I", [1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
