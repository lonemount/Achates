import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Module_info#<init>(I)V", params := [{ name := "this", ty := (.cls "spec.Module_info"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Module_info" "v") (.load (.local "p0"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.UnsupClassNameGrammar#useAccent(Lspec/Café;)I", params := [{ name := "p0", ty := (.cls "spec.Café"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "p0")), (.assign "t1" (.load (.field (.local "p0") "spec.Café" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.UnsupClassNameGrammar#useCapital(Lspec/Module-info;)I", params := [{ name := "p0", ty := (.cls "spec.Module-info"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "p0")), (.assign "t1" (.load (.field (.local "p0") "spec.Module-info" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.UnsupClassNameGrammar#useHolder(Lspec/Holder;)I", params := [{ name := "p0", ty := (.cls "spec.Holder"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "p0")), (.assign "t1" (.load (.field (.local "p0") "spec.Holder" "n")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.UnsupClassNameGrammar#useHyphen(Lspec/Hy-phen;)I", params := [{ name := "p0", ty := (.cls "spec.Hy-phen"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "p0")), (.assign "t1" (.load (.field (.local "p0") "spec.Hy-phen" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.UnsupClassNameGrammar#useUnderscore(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Module_info") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "spec.Module_info") false), (.call "spec.Module_info#<init>(I)V" [(.load (.local "t1")), (.load (.local "p0"))] (some "exact")), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "spec.Module_info" "v")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := [{ name := "spec.Café", kind := "class", super := "java.lang.Object", fields := [{ name := "v", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Holder", kind := "final", super := "java.lang.Object", fields := [{ name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "m", ty := (.cls "spec.Hy-phen"), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Hy-phen", kind := "class", super := "java.lang.Object", fields := [{ name := "v", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Module-info", kind := "class", super := "java.lang.Object", fields := [{ name := "v", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Module_info", kind := "final", super := "java.lang.Object", fields := [{ name := "v", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "4c12e8c93b96257aa51bf153b7693775c4f738c864e4a8ca1e34d0da3e1f87bb"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.Module_info#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.UnsupClassNameGrammar#useUnderscore(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
