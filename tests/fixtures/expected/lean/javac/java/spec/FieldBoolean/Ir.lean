import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldBoolean#andIn(Lspec/Flag;Z)V", params := [{ name := "f", ty := (.cls "spec.Flag"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "x_1", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "x_1" (.conv "ofBool" (.load (.local "x"))) false), (.checkNonnull (.local "f")), (.assign "t1" (.load (.field (.local "f") "spec.Flag" "on")) false), (.checkNonnull (.local "f")), (.store (.field (.local "f") "spec.Flag" "on") (.binop "iand" (.load (.local "t1")) (.load (.local "x_1")))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldBoolean#any(Lspec/Flag;Lspec/Flag;)Z", params := [{ name := "a", ty := (.cls "spec.Flag"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "spec.Flag"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "s0", ty := .I }], body := [(.block 0 [(.checkNonnull (.local "a")), (.assign "t1" (.load (.field (.local "a") "spec.Flag" "on")) false), (.ite (.cmp "icmpeq" (.load (.local "t1")) (.const .I "0")) [(.checkNonnull (.local "b")), (.assign "t2" (.load (.field (.local "b") "spec.Flag" "on")) false), (.ite (.cmp "icmpeq" (.load (.local "t2")) (.const .I "0")) [(.assign "s0" (.const .I "0") false), (.brk 0)] [])] []), (.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldBoolean#both(Lspec/Flag;Lspec/Flag;)Z", params := [{ name := "a", ty := (.cls "spec.Flag"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "spec.Flag"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "s0", ty := .I }], body := [(.block 0 [(.checkNonnull (.local "a")), (.assign "t1" (.load (.field (.local "a") "spec.Flag" "on")) false), (.ite (.cmp "icmpne" (.load (.local "t1")) (.const .I "0")) [(.checkNonnull (.local "b")), (.assign "t2" (.load (.field (.local "b") "spec.Flag" "on")) false), (.ite (.cmp "icmpne" (.load (.local "t2")) (.const .I "0")) [(.assign "s0" (.const .I "1") false), (.brk 0)] [])] []), (.assign "s0" (.const .I "0") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldBoolean#copy(Lspec/Flag;Lspec/Flag;)V", params := [{ name := "dst", ty := (.cls "spec.Flag"), nullable := false, unsigned := false, kind := .ordinary }, { name := "src", ty := (.cls "spec.Flag"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "src")), (.assign "t1" (.load (.field (.local "src") "spec.Flag" "on")) false), (.checkNonnull (.local "dst")), (.store (.field (.local "dst") "spec.Flag" "on") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldBoolean#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I", params := [{ name := "a", ty := (.cls "spec.Flag"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "spec.Flag"), nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := (.cls "spec.Flag"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }, { name := "t2", ty := .I }, { name := "s1", ty := .I }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "t1" (.load (.field (.local "a") "spec.Flag" "on")) false), (.ite (.cmp "icmpeq" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.checkNonnull (.local "b")), (.assign "t2" (.load (.field (.local "b") "spec.Flag" "on")) false), (.ite (.cmp "icmpeq" (.load (.local "t2")) (.const .I "0")) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "1") false)]), (.checkNonnull (.local "c")), (.assign "t3" (.load (.field (.local "c") "spec.Flag" "on")) false), (.assign "s0" (.binop "iadd" (.load (.local "s0")) (.load (.local "s1"))) false), (.ite (.cmp "icmpeq" (.load (.local "t3")) (.const .I "0")) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "1") false)]), (.ret (some (.binop "iadd" (.load (.local "s0")) (.load (.local "s1")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldBoolean#flip(Lspec/Flag;)V", params := [{ name := "f", ty := (.cls "spec.Flag"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := (.cls "spec.Flag") }, { name := "s1", ty := .I }], body := [(.checkNonnull (.local "f")), (.assign "t1" (.load (.field (.local "f") "spec.Flag" "on")) false), (.assign "s0" (.load (.local "f")) false), (.ite (.cmp "icmpne" (.load (.local "t1")) (.const .I "0")) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "1") false)]), (.checkNonnull (.local "s0")), (.store (.field (.local "s0") "spec.Flag" "on") (.load (.local "s1"))), (.ret none)], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldBoolean#get(Lspec/Flag;)Z", params := [{ name := "f", ty := (.cls "spec.Flag"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "f")), (.assign "t1" (.load (.field (.local "f") "spec.Flag" "on")) false), (.ret (some (.conv "toBool" (.load (.local "t1")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldBoolean#orIn(Lspec/Flag;Z)V", params := [{ name := "f", ty := (.cls "spec.Flag"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "x_1", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "x_1" (.conv "ofBool" (.load (.local "x"))) false), (.checkNonnull (.local "f")), (.assign "t1" (.load (.field (.local "f") "spec.Flag" "on")) false), (.checkNonnull (.local "f")), (.store (.field (.local "f") "spec.Flag" "on") (.binop "ior" (.load (.local "t1")) (.load (.local "x_1")))), (.ret none)], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldBoolean#set(Lspec/Flag;Z)V", params := [{ name := "f", ty := (.cls "spec.Flag"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "v_1", ty := .I }], body := [(.assign "v_1" (.conv "ofBool" (.load (.local "v"))) false), (.checkNonnull (.local "f")), (.store (.field (.local "f") "spec.Flag" "on") (.load (.local "v_1"))), (.ret none)], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldBoolean#setIf(Lspec/Flag;I)V", params := [{ name := "f", ty := (.cls "spec.Flag"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.cls "spec.Flag") }, { name := "s1", ty := .I }], body := [(.assign "s0" (.load (.local "f")) false), (.ite (.cmp "icmple" (.load (.local "x")) (.const .I "0")) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "1") false)]), (.checkNonnull (.local "s0")), (.store (.field (.local "s0") "spec.Flag" "on") (.load (.local "s1"))), (.ret none)], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldBoolean#xorIn(Lspec/Flag;Z)V", params := [{ name := "f", ty := (.cls "spec.Flag"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "x_1", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "x_1" (.conv "ofBool" (.load (.local "x"))) false), (.checkNonnull (.local "f")), (.assign "t1" (.load (.field (.local "f") "spec.Flag" "on")) false), (.checkNonnull (.local "f")), (.store (.field (.local "f") "spec.Flag" "on") (.binop "ixor" (.load (.local "t1")) (.load (.local "x_1")))), (.ret none)], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Flag#assign(Z)V", params := [{ name := "this", ty := (.cls "spec.Flag"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "v_1", ty := .I }], body := [(.assign "v_1" (.conv "ofBool" (.load (.local "v"))) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Flag" "on") (.load (.local "v_1"))), (.ret none)], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Flag#isOn()Z", params := [{ name := "this", ty := (.cls "spec.Flag"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Flag" "on")) false), (.ret (some (.conv "toBool" (.load (.local "t1")))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Flag#toggle()V", params := [{ name := "this", ty := (.cls "spec.Flag"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := (.cls "spec.Flag") }, { name := "s1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Flag" "on")) false), (.assign "s0" (.load (.local "this")) false), (.ite (.cmp "icmpne" (.load (.local "t1")) (.const .I "0")) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "1") false)]), (.checkNonnull (.local "s0")), (.store (.field (.local "s0") "spec.Flag" "on") (.load (.local "s1"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13»]
  classes := [{ name := "spec.Flag", kind := "final", super := "java.lang.Object", fields := [{ name := "on", ty := .Z, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "5049306d0a8b2e812dad3ca8c5d84c4022cd3cdc0f11daac477af48c928f26c8"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.FieldBoolean#andIn(Lspec/Flag;Z)V", [0], [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldBoolean#any(Lspec/Flag;Lspec/Flag;)Z", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldBoolean#both(Lspec/Flag;Lspec/Flag;)Z", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldBoolean#copy(Lspec/Flag;Lspec/Flag;)V", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldBoolean#count(Lspec/Flag;Lspec/Flag;Lspec/Flag;)I", [], [(.nonnull 0), (.nonnull 1), (.nonnull 2), (.unshared 0), (.unshared 1), (.unshared 2), (.disjoint 0 1), (.disjoint 0 2), (.disjoint 1 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldBoolean#flip(Lspec/Flag;)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldBoolean#get(Lspec/Flag;)Z", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldBoolean#orIn(Lspec/Flag;Z)V", [0], [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldBoolean#set(Lspec/Flag;Z)V", [0], [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldBoolean#setIf(Lspec/Flag;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldBoolean#xorIn(Lspec/Flag;Z)V", [0], [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Flag#assign(Z)V", [0], [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Flag#isOn()Z", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Flag#toggle()V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
