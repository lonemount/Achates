import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.RBox#<init>()V", params := [{ name := "this", ty := (.cls "review.RBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "2")), (.assign "t1" (.newarray (.arr .I) (.const .I "2")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.RBox" "w") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.RBox#self()Lreview/RBox;", params := [{ name := "this", ty := (.cls "review.RBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "review.RBox"), nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.load (.local "this"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.RBox#setX(I)Lreview/RBox;", params := [{ name := "this", ty := (.cls "review.RBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "review.RBox"), nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "review.RBox" "x") (.load (.local "v"))), (.ret (some (.load (.local "this"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.RCtr#getW()[I", params := [{ name := "this", ty := (.cls "review.RCtr"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "review.RCtr" "w")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.ShareReturns#condStore(Lreview/RBox;Z)[I", params := [{ name := "b", ty := (.cls "review.RBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "f", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "f_1", ty := .I }, { name := "t2", ty := (.arr .I) }, { name := "s0", ty := (.arr .I) }, { name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }], body := [(.assign "f_1" (.conv "ofBool" (.load (.local "f"))) false), (.ite (.cmp "icmpeq" (.load (.local "f_1")) (.const .I "0")) [(.checkNonnull (.local "b")), (.assign "t2" (.load (.field (.local "b") "review.RBox" "w")) false), (.assign "s0" (.load (.local "t2")) false)] [(.checkNewsize (.const .I "2")), (.assign "t1" (.newarray (.arr .I) (.const .I "2")) false), (.checkNonnull (.local "b")), (.store (.field (.local "b") "review.RBox" "w") (.load (.local "t1"))), (.assign "s0" (.load (.local "t1")) false)]), (.assign "t" (.load (.local "s0")) false), (.ret (some (.load (.local "t"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.ShareReturns#freshRowsMoved(Lreview/RCell;)[[I", params := [{ name := "c", ty := (.cls "review.RCell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr (.arr .I)), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "g", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.cls "review.RBox") }, { name := "t3", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "2")), (.checkNewsize (.const .I "2")), (.assign "t1" (.multianewarray (.arr (.arr .I)) [(.const .I "2"), (.const .I "2")]) false), (.assign "g" (.load (.local "t1")) false), (.checkNonnull (.local "c")), (.assign "t2" (.load (.field (.local "c") "review.RCell" "b")) false), (.checkNonnull (.local "g")), (.checkIndex (.local "g") (.const .I "1")), (.assign "t3" (.load (.elem (.local "g") (.const .I "1"))) false), (.checkNonnull (.local "t2")), (.store (.field (.local "t2") "review.RBox" "w") (.load (.local "t3"))), (.ret (some (.load (.local "g"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.ShareReturns#leafField(Lreview/RFrame;)Lreview/RCtr;", params := [{ name := "f", ty := (.cls "review.RFrame"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "review.RCtr"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.RCtr") }], body := [(.checkNonnull (.local "f")), (.assign "t1" (.load (.field (.local "f") "review.RFrame" "c")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.ShareReturns#moveThenPart(Lreview/RCell;)Lreview/RBox;", params := [{ name := "c", ty := (.cls "review.RCell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "review.RBox"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.RBox") }, { name := "t", ty := (.cls "review.RBox") }, { name := "t2", ty := (.cls "review.RBox") }], body := [(.assign "t1" (.new "review.RBox") false), (.call "review.RBox#<init>()V" [(.load (.local "t1"))] (some "exact")), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "review.RCell" "b") (.load (.local "t"))), (.checkNonnull (.local "c")), (.assign "t2" (.load (.field (.local "c") "review.RCell" "b")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.ShareReturns#retAssign(Lreview/RBox;I)[I", params := [{ name := "b", ty := (.cls "review.RBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.checkNonnull (.local "b")), (.store (.field (.local "b") "review.RBox" "w") (.load (.local "t1"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.ShareReturns#retAssignObj(Lreview/RCell;)Lreview/RBox;", params := [{ name := "c", ty := (.cls "review.RCell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "review.RBox"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.RBox") }, { name := "b", ty := (.cls "review.RBox") }], body := [(.assign "t1" (.new "review.RBox") false), (.call "review.RBox#<init>()V" [(.load (.local "t1"))] (some "exact")), (.assign "b" (.load (.local "t1")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "review.RCell" "b") (.load (.local "b"))), (.ret (some (.load (.local "b"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.ShareReturns#tempThenRet(Lreview/RBox;)[I", params := [{ name := "b", ty := (.cls "review.RBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "2")), (.assign "t1" (.newarray (.arr .I) (.const .I "2")) false), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "b")), (.store (.field (.local "b") "review.RBox" "w") (.load (.local "t1"))), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.const .I "0")), (.store (.elem (.local "t") (.const .I "0")) (.const .I "1")), (.ret (some (.load (.local "t"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10»]
  classes := [{ name := "review.RBox", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.RCell", kind := "final", super := "java.lang.Object", fields := [{ name := "b", ty := (.cls "review.RBox"), isFinal := false, nullable := false, unsigned := false }, { name := "k", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.RCtr", kind := "class", super := "java.lang.Object", fields := [{ name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.RFrame", kind := "final", super := "java.lang.Object", fields := [{ name := "c", ty := (.cls "review.RCtr"), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "bd1c40015f10e76a6de327a273e920ed427207767b8554f3ca92453a4c9556ce"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.RBox#<init>()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
