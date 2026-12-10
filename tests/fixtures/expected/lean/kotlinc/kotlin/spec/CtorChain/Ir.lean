import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Chain#<init>()V", params := [{ name := "this", ty := (.cls "spec.Chain"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.call "spec.Chain#<init>(I)V" [(.load (.local "this")), (.const .I "7")] (some "exact")), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Chain#<init>(I)V", params := [{ name := "this", ty := (.cls "spec.Chain"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.call "spec.Chain#<init>(II)V" [(.load (.local "this")), (.load (.local "a")), (.binop "imul" (.load (.local "a")) (.const .I "2"))] (some "exact")), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Chain#<init>(II)V", params := [{ name := "this", ty := (.cls "spec.Chain"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.call "spec.Chain#<init>(III)V" [(.load (.local "this")), (.load (.local "a")), (.load (.local "b")), (.binop "iadd" (.load (.local "a")) (.load (.local "b")))] (some "exact")), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Chain#<init>(III)V", params := [{ name := "this", ty := (.cls "spec.Chain"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Chain" "a") (.load (.local "a"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Chain" "b") (.load (.local "b"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Chain" "c") (.load (.local "c"))), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CtorChainKt#sumOf(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Chain") }, { name := "c", ty := (.cls "spec.Chain") }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }], body := [(.assign "t1" (.new "spec.Chain") false), (.call "spec.Chain#<init>(I)V" [(.load (.local "t1")), (.load (.local "a"))] (some "exact")), (.assign "c" (.load (.local "t1")) false), (.checkNonnull (.local "c")), (.assign "t2" (.load (.field (.local "c") "spec.Chain" "a")) false), (.checkNonnull (.local "c")), (.assign "t3" (.load (.field (.local "c") "spec.Chain" "b")) false), (.checkNonnull (.local "c")), (.assign "t4" (.load (.field (.local "c") "spec.Chain" "c")) false), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "t2")) (.load (.local "t3"))) (.load (.local "t4")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CtorChainKt#total(Lspec/Chain;)I", params := [{ name := "c", ty := (.cls "spec.Chain"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "spec.Chain" "a")) false), (.checkNonnull (.local "c")), (.assign "t2" (.load (.field (.local "c") "spec.Chain" "b")) false), (.checkNonnull (.local "c")), (.assign "t3" (.load (.field (.local "c") "spec.Chain" "c")) false), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "t1")) (.load (.local "t2"))) (.load (.local "t3")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CtorChainKt#viaDefault()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Chain") }, { name := "c", ty := (.cls "spec.Chain") }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }], body := [(.assign "t1" (.new "spec.Chain") false), (.call "spec.Chain#<init>()V" [(.load (.local "t1"))] (some "exact")), (.assign "c" (.load (.local "t1")) false), (.checkNonnull (.local "c")), (.assign "t2" (.load (.field (.local "c") "spec.Chain" "a")) false), (.checkNonnull (.local "c")), (.assign "t3" (.load (.field (.local "c") "spec.Chain" "b")) false), (.checkNonnull (.local "c")), (.assign "t4" (.load (.field (.local "c") "spec.Chain" "c")) false), (.ret (some (.binop "iadd" (.binop "iadd" (.binop "imul" (.load (.local "t2")) (.const .I "100")) (.binop "imul" (.load (.local "t3")) (.const .I "10"))) (.load (.local "t4")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CtorChainKt#viaTwo(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Chain") }, { name := "c", ty := (.cls "spec.Chain") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "spec.Chain") false), (.call "spec.Chain#<init>(II)V" [(.load (.local "t1")), (.load (.local "a")), (.load (.local "b"))] (some "exact")), (.assign "c" (.load (.local "t1")) false), (.checkNonnull (.local "c")), (.assign "t2" (.load (.field (.local "c") "spec.Chain" "c")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := [{ name := "spec.Chain", kind := "final", super := "java.lang.Object", fields := [{ name := "a", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "b", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "c", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "eb80c74d31d211b5a708f50aee7222b7f07a21ab0efe60b25607a7b429785d93"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.Chain#<init>()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Chain#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Chain#<init>(II)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Chain#<init>(III)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CtorChainKt#sumOf(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CtorChainKt#total(Lspec/Chain;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CtorChainKt#viaDefault()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CtorChainKt#viaTwo(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
