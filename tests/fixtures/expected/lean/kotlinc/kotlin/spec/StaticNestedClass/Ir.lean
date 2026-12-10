import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticNestedClass$Cell#<init>(I)V", params := [{ name := "this", ty := (.cls "spec.StaticNestedClass$Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.StaticNestedClass$Cell" "v") (.load (.local "v"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticNestedClass$Cell#get()I", params := [{ name := "this", ty := (.cls "spec.StaticNestedClass$Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.StaticNestedClass$Cell" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticNestedClass$Mid$Leaf#<init>(I)V", params := [{ name := "this", ty := (.cls "spec.StaticNestedClass$Mid$Leaf"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.StaticNestedClass$Mid$Leaf" "v") (.load (.local "v"))), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticNestedClass$Mid$Leaf#get()I", params := [{ name := "this", ty := (.cls "spec.StaticNestedClass$Mid$Leaf"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.StaticNestedClass$Mid$Leaf" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V", params := [{ name := "c", ty := (.cls "spec.StaticNestedClass$Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "l1", ty := .I }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "spec.StaticNestedClass$Cell" "v")) false), (.assign "l1" (.load (.local "t1")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.StaticNestedClass$Cell" "v") (.binop "iadd" (.load (.local "l1")) (.const .I "1"))), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;", params := [{ name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.StaticNestedClass$Cell"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.StaticNestedClass$Cell") }], body := [(.assign "t1" (.new "spec.StaticNestedClass$Cell") false), (.call "spec.StaticNestedClass$Cell#<init>(I)V" [(.load (.local "t1")), (.load (.local "v"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticNestedClassKt#viaDeep(I)I", params := [{ name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.StaticNestedClass$Mid$Leaf") }, { name := "l", ty := (.cls "spec.StaticNestedClass$Mid$Leaf") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "spec.StaticNestedClass$Mid$Leaf") false), (.call "spec.StaticNestedClass$Mid$Leaf#<init>(I)V" [(.load (.local "t1")), (.load (.local "v"))] (some "exact")), (.assign "l" (.load (.local "t1")) false), (.checkNonnull (.local "l")), (.assign "t2" (.call "spec.StaticNestedClass$Mid$Leaf#get()I" [(.load (.local "l"))] (some "exact"))), (.ret (some (.binop "imul" (.load (.local "t2")) (.const .I "2"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StaticNestedClassKt#viaNested(I)I", params := [{ name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.StaticNestedClass$Cell") }, { name := "c", ty := (.cls "spec.StaticNestedClass$Cell") }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "t1" (.new "spec.StaticNestedClass$Cell") false), (.call "spec.StaticNestedClass$Cell#<init>(I)V" [(.load (.local "t1")), (.load (.local "v"))] (some "exact")), (.assign "c" (.load (.local "t1")) false), (.checkNonnull (.local "c")), (.assign "t2" (.load (.field (.local "c") "spec.StaticNestedClass$Cell" "v")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.StaticNestedClass$Cell" "v") (.binop "iadd" (.load (.local "t2")) (.const .I "1"))), (.checkNonnull (.local "c")), (.assign "t3" (.load (.field (.local "c") "spec.StaticNestedClass$Cell" "v")) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := [{ name := "spec.StaticNestedClass$Cell", kind := "final", super := "java.lang.Object", fields := [{ name := "v", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.StaticNestedClass$Mid$Leaf", kind := "final", super := "java.lang.Object", fields := [{ name := "v", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "990c20fc8e42283de066d0d52ca5c3fbed37f4294ed2fbe92988cea11d6a8091"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.StaticNestedClass$Cell#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StaticNestedClass$Cell#get()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StaticNestedClass$Mid$Leaf#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StaticNestedClass$Mid$Leaf#get()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StaticNestedClassKt#bump(Lspec/StaticNestedClass$Cell;)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StaticNestedClassKt#make(I)Lspec/StaticNestedClass$Cell;", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StaticNestedClassKt#viaDeep(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StaticNestedClassKt#viaNested(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
