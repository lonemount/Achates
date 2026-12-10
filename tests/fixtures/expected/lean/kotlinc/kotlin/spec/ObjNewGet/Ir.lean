import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Item#<init>(I)V", params := [{ name := "this", ty := (.cls "spec.Item"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Item" "v") (.load (.local "v"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Item#get()I", params := [{ name := "this", ty := (.cls "spec.Item"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Item" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjNewGetKt#make(I)Lspec/Item;", params := [{ name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Item"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Item") }], body := [(.assign "t1" (.new "spec.Item") false), (.call "spec.Item#<init>(I)V" [(.load (.local "t1")), (.load (.local "v"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjNewGetKt#roundTrip(I)I", params := [{ name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Item") }, { name := "o", ty := (.cls "spec.Item") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "spec.Item") false), (.call "spec.Item#<init>(I)V" [(.load (.local "t1")), (.load (.local "v"))] (some "exact")), (.assign "o" (.load (.local "t1")) false), (.checkNonnull (.local "o")), (.assign "t2" (.load (.field (.local "o") "spec.Item" "v")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjNewGetKt#twoObjects(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Item") }, { name := "p", ty := (.cls "spec.Item") }, { name := "t2", ty := (.cls "spec.Item") }, { name := "q", ty := (.cls "spec.Item") }, { name := "t3", ty := .I }, { name := "t4", ty := .I }], body := [(.assign "t1" (.new "spec.Item") false), (.call "spec.Item#<init>(I)V" [(.load (.local "t1")), (.load (.local "a"))] (some "exact")), (.assign "p" (.load (.local "t1")) false), (.assign "t2" (.new "spec.Item") false), (.call "spec.Item#<init>(I)V" [(.load (.local "t2")), (.load (.local "b"))] (some "exact")), (.assign "q" (.load (.local "t2")) false), (.checkNonnull (.local "p")), (.assign "t3" (.load (.field (.local "p") "spec.Item" "v")) false), (.checkNonnull (.local "q")), (.assign "t4" (.load (.field (.local "q") "spec.Item" "v")) false), (.ret (some (.binop "isub" (.load (.local "t3")) (.load (.local "t4")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjNewGetKt#viaParam(Lspec/Item;)I", params := [{ name := "o", ty := (.cls "spec.Item"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "o")), (.checkNonnull (.local "o")), (.assign "t1" (.load (.field (.local "o") "spec.Item" "v")) false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := [{ name := "spec.Item", kind := "final", super := "java.lang.Object", fields := [{ name := "v", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "aa6b9cb355a11a43fea1c510dd9a7a87d612371f74ca151600dfcbac9d4e4f90"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.Item#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Item#get()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ObjNewGetKt#make(I)Lspec/Item;", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ObjNewGetKt#roundTrip(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ObjNewGetKt#twoObjects(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ObjNewGetKt#viaParam(Lspec/Item;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
