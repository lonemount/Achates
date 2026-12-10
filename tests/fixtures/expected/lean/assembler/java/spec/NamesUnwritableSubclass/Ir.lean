import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.NamesUnwritableSubclass#passBadFieldName(Lspec/UwBadFieldName;)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Lspec/UwBadFieldName;") }])

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.NamesUnwritableSubclass#passBadFieldType(Lspec/UwBadFieldType;)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Lspec/UwBadFieldType;") }])

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.NamesUnwritableSubclass#passBadSuper(Lspec/UwBadSuper;)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Lspec/UwBadSuper;") }])

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.NamesUnwritableSubclass#passBase(Lspec/UwBase;)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Lspec/UwBase;") }])

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.NamesUnwritableSubclass#passMid(Lspec/UwMid;)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Lspec/UwMid;") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.NamesUnwritableSubclass#passTop(Lspec/UwTop;)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Lspec/UwTop;") }])

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.NamesUnwritableSubclass#readBase(Lspec/UwBase;)I" [{ code := "UNSUPPORTED_TYPE", detail := (some "Lspec/UwBase;") }, { code := "UNSUPPORTED_INSN", detail := (some "getfield") }])

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.NamesUnwritableSubclass#readLeaf(Lspec/UwLeaf;)I", params := [{ name := "p0", ty := (.cls "spec.UwLeaf"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "p0")), (.assign "t1" (.load (.field (.local "p0") "spec.UwLeaf" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.UwLeaf#<init>(I)V", params := [{ name := "this", ty := (.cls "spec.UwLeaf"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.UwLeaf" "v") (.load (.local "p0"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := [{ name := "spec.UwLeaf", kind := "class", super := "java.lang.Object", fields := [{ name := "v", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "b929bfd794e5098c0a94d906281ccc0b391dda296b7066fd567d75f744de3701"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.NamesUnwritableSubclass#readLeaf(Lspec/UwLeaf;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.UwLeaf#<init>(I)V", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
