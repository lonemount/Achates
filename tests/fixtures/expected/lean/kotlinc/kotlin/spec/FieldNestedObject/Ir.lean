import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldNestedObjectKt#build(I)Lspec/Outer;", params := [{ name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Outer"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Outer") }, { name := "o", ty := (.cls "spec.Outer") }, { name := "t2", ty := (.cls "spec.Inner") }], body := [(.assign "t1" (.new "spec.Outer") false), (.call "spec.Outer#<init>()V" [(.load (.local "t1"))] (some "exact")), (.assign "o" (.load (.local "t1")) false), (.checkNonnull (.local "o")), (.assign "t2" (.load (.field (.local "o") "spec.Outer" "inner")) false), (.checkNonnull (.local "t2")), (.store (.field (.local "t2") "spec.Inner" "x") (.load (.local "v"))), (.checkNonnull (.local "o")), (.store (.field (.local "o") "spec.Outer" "k") (.binop "iadd" (.load (.local "v")) (.const .I "1"))), (.ret (some (.load (.local "o"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldNestedObjectKt#bump(Lspec/Outer;)V", params := [{ name := "o", ty := (.cls "spec.Outer"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Inner") }, { name := "l1", ty := (.cls "spec.Inner") }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "l1_1", ty := .I }], body := [(.checkNonnull (.local "o")), (.checkNonnull (.local "o")), (.assign "t1" (.load (.field (.local "o") "spec.Outer" "inner")) false), (.assign "l1" (.load (.local "t1")) false), (.checkNonnull (.local "l1")), (.assign "t2" (.load (.field (.local "l1") "spec.Inner" "x")) false), (.checkNonnull (.local "l1")), (.store (.field (.local "l1") "spec.Inner" "x") (.binop "iadd" (.load (.local "t2")) (.const .I "1"))), (.checkNonnull (.local "o")), (.assign "t3" (.load (.field (.local "o") "spec.Outer" "k")) false), (.assign "l1_1" (.load (.local "t3")) false), (.checkNonnull (.local "o")), (.store (.field (.local "o") "spec.Outer" "k") (.binop "iadd" (.load (.local "l1_1")) (.const .I "1"))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldNestedObjectKt#moveThenWrite(Lspec/Outer;I)V", params := [{ name := "o", ty := (.cls "spec.Outer"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Inner") }, { name := "t", ty := (.cls "spec.Inner") }], body := [(.checkNonnull (.local "o")), (.assign "t1" (.new "spec.Inner") false), (.call "spec.Inner#<init>()V" [(.load (.local "t1"))] (some "exact")), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "o")), (.store (.field (.local "o") "spec.Outer" "inner") (.load (.local "t"))), (.checkNonnull (.local "t")), (.store (.field (.local "t") "spec.Inner" "x") (.load (.local "v"))), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldNestedObjectKt#readNested(Lspec/Outer;)I", params := [{ name := "o", ty := (.cls "spec.Outer"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Inner") }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "o")), (.checkNonnull (.local "o")), (.assign "t1" (.load (.field (.local "o") "spec.Outer" "inner")) false), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "spec.Inner" "x")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldNestedObjectKt#replaceInner(Lspec/Outer;I)V", params := [{ name := "o", ty := (.cls "spec.Outer"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Inner") }, { name := "t", ty := (.cls "spec.Inner") }], body := [(.checkNonnull (.local "o")), (.assign "t1" (.new "spec.Inner") false), (.call "spec.Inner#<init>()V" [(.load (.local "t1"))] (some "exact")), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "t")), (.store (.field (.local "t") "spec.Inner" "x") (.load (.local "v"))), (.checkNonnull (.local "o")), (.store (.field (.local "o") "spec.Outer" "inner") (.load (.local "t"))), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldNestedObjectKt#sumBoth(Lspec/Outer;Lspec/Outer;)I", params := [{ name := "a", ty := (.cls "spec.Outer"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "spec.Outer"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Inner") }, { name := "t2", ty := .I }, { name := "t3", ty := (.cls "spec.Inner") }, { name := "t4", ty := .I }, { name := "t5", ty := .I }, { name := "t6", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.checkNonnull (.local "a")), (.assign "t1" (.load (.field (.local "a") "spec.Outer" "inner")) false), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "spec.Inner" "x")) false), (.checkNonnull (.local "b")), (.assign "t3" (.load (.field (.local "b") "spec.Outer" "inner")) false), (.checkNonnull (.local "t3")), (.assign "t4" (.load (.field (.local "t3") "spec.Inner" "x")) false), (.checkNonnull (.local "a")), (.assign "t5" (.load (.field (.local "a") "spec.Outer" "k")) false), (.checkNonnull (.local "b")), (.assign "t6" (.load (.field (.local "b") "spec.Outer" "k")) false), (.ret (some (.binop "iadd" (.binop "iadd" (.binop "iadd" (.load (.local "t2")) (.load (.local "t4"))) (.load (.local "t5"))) (.load (.local "t6")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldNestedObjectKt#writeNested(Lspec/Outer;I)V", params := [{ name := "o", ty := (.cls "spec.Outer"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Inner") }], body := [(.checkNonnull (.local "o")), (.checkNonnull (.local "o")), (.assign "t1" (.load (.field (.local "o") "spec.Outer" "inner")) false), (.checkNonnull (.local "t1")), (.store (.field (.local "t1") "spec.Inner" "x") (.load (.local "v"))), (.ret none)], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Inner#<init>()V", params := [{ name := "this", ty := (.cls "spec.Inner"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Outer#<init>()V", params := [{ name := "this", ty := (.cls "spec.Outer"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Inner") }], body := [(.assign "t1" (.new "spec.Inner") false), (.call "spec.Inner#<init>()V" [(.load (.local "t1"))] (some "exact")), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Outer" "inner") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Outer#<init>(I)V", params := [{ name := "this", ty := (.cls "spec.Outer"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Inner") }, { name := "t2", ty := (.cls "spec.Inner") }], body := [(.assign "t1" (.new "spec.Inner") false), (.call "spec.Inner#<init>()V" [(.load (.local "t1"))] (some "exact")), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Outer" "inner") (.load (.local "t1"))), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "spec.Outer" "inner")) false), (.checkNonnull (.local "t2")), (.store (.field (.local "t2") "spec.Inner" "x") (.load (.local "v"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Outer" "k") (.load (.local "v"))), (.ret none)], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Outer#depth()I", params := [{ name := "this", ty := (.cls "spec.Outer"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Inner") }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Outer" "inner")) false), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "spec.Inner" "x")) false), (.checkNonnull (.local "this")), (.assign "t3" (.load (.field (.local "this") "spec.Outer" "k")) false), (.ret (some (.binop "iadd" (.load (.local "t2")) (.load (.local "t3")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10»]
  classes := [{ name := "spec.Inner", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Outer", kind := "final", super := "java.lang.Object", fields := [{ name := "inner", ty := (.cls "spec.Inner"), isFinal := false, nullable := false, unsigned := false }, { name := "k", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "313cfb0a938b4aab3407ce2099f6aaffb15155d043be59020e4eadae2afb3143"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.FieldNestedObjectKt#build(I)Lspec/Outer;", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldNestedObjectKt#bump(Lspec/Outer;)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldNestedObjectKt#moveThenWrite(Lspec/Outer;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldNestedObjectKt#readNested(Lspec/Outer;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldNestedObjectKt#replaceInner(Lspec/Outer;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldNestedObjectKt#sumBoth(Lspec/Outer;Lspec/Outer;)I", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldNestedObjectKt#writeNested(Lspec/Outer;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Inner#<init>()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Outer#<init>()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Outer#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Outer#depth()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
