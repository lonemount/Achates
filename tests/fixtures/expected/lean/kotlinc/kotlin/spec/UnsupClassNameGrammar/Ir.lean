import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Module_info#<init>(I)V", params := [{ name := "this", ty := (.cls "spec.Module_info"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Module_info" "v") (.load (.local "v"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.UnsupClassNameGrammarKt#useAccent(Lspec/Café;)I", params := [{ name := "c", ty := (.cls "spec.Café"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "spec.Café" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.UnsupClassNameGrammarKt#useCapital(Lspec/Module-info;)I", params := [{ name := "m", ty := (.cls "spec.Module-info"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "m")), (.checkNonnull (.local "m")), (.assign "t1" (.load (.field (.local "m") "spec.Module-info" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.UnsupClassNameGrammarKt#useHolder(Lspec/Holder;)I", params := [{ name := "h", ty := (.cls "spec.Holder"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "h")), (.checkNonnull (.local "h")), (.assign "t1" (.load (.field (.local "h") "spec.Holder" "n")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.UnsupClassNameGrammarKt#useHyphen(Lspec/Hy-phen;)I", params := [{ name := "h", ty := (.cls "spec.Hy-phen"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "h")), (.checkNonnull (.local "h")), (.assign "t1" (.load (.field (.local "h") "spec.Hy-phen" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.UnsupClassNameGrammarKt#useUnderscore(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Module_info") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "spec.Module_info") false), (.call "spec.Module_info#<init>(I)V" [(.load (.local "t1")), (.load (.local "x"))] (some "exact")), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "spec.Module_info" "v")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := [{ name := "spec.Café", kind := "final", super := "java.lang.Object", fields := [{ name := "v", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Holder", kind := "final", super := "java.lang.Object", fields := [{ name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "m", ty := (.cls "spec.Hy-phen"), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Hy-phen", kind := "final", super := "java.lang.Object", fields := [{ name := "v", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Module-info", kind := "final", super := "java.lang.Object", fields := [{ name := "v", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Module_info", kind := "final", super := "java.lang.Object", fields := [{ name := "v", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "d881b7d3262ceff1fcb7d78b78a01a507148735aab221430164dc9def35a930a"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.Module_info#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.UnsupClassNameGrammarKt#useUnderscore(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
