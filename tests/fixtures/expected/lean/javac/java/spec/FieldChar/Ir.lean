import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CharBox#plus(I)I", params := [{ name := "this", ty := (.cls "spec.CharBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.CharBox" "v")) false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "d")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CharBox#store(I)V", params := [{ name := "this", ty := (.cls "spec.CharBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.CharBox" "v") (.conv "i2c" (.load (.local "x")))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldChar#addTo(Lspec/CharBox;I)V", params := [{ name := "b", ty := (.cls "spec.CharBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.CharBox" "v")) false), (.checkNonnull (.local "b")), (.store (.field (.local "b") "spec.CharBox" "v") (.conv "i2c" (.binop "iadd" (.load (.local "t1")) (.load (.local "d"))))), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldChar#copy(Lspec/CharBox;Lspec/CharBox;)V", params := [{ name := "dst", ty := (.cls "spec.CharBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "src", ty := (.cls "spec.CharBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "src")), (.assign "t1" (.load (.field (.local "src") "spec.CharBox" "v")) false), (.checkNonnull (.local "dst")), (.store (.field (.local "dst") "spec.CharBox" "v") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldChar#dec(Lspec/CharBox;)V", params := [{ name := "b", ty := (.cls "spec.CharBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.CharBox" "v")) false), (.checkNonnull (.local "b")), (.store (.field (.local "b") "spec.CharBox" "v") (.conv "i2c" (.binop "isub" (.load (.local "t1")) (.const .I "1")))), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldChar#get(Lspec/CharBox;)C", params := [{ name := "b", ty := (.cls "spec.CharBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.CharBox" "v")) false), (.ret (some (.conv "toChar" (.load (.local "t1")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldChar#getInt(Lspec/CharBox;)I", params := [{ name := "b", ty := (.cls "spec.CharBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.CharBox" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldChar#inc(Lspec/CharBox;)V", params := [{ name := "b", ty := (.cls "spec.CharBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.CharBox" "v")) false), (.checkNonnull (.local "b")), (.store (.field (.local "b") "spec.CharBox" "v") (.conv "i2c" (.binop "iadd" (.load (.local "t1")) (.const .I "1")))), (.ret none)], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldChar#isUpper(Lspec/CharBox;)Z", params := [{ name := "b", ty := (.cls "spec.CharBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "s0", ty := .I }], body := [(.block 0 [(.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.CharBox" "v")) false), (.ite (.cmp "icmpge" (.load (.local "t1")) (.const .I "65")) [(.checkNonnull (.local "b")), (.assign "t2" (.load (.field (.local "b") "spec.CharBox" "v")) false), (.ite (.cmp "icmple" (.load (.local "t2")) (.const .I "90")) [(.assign "s0" (.const .I "1") false), (.brk 0)] [])] []), (.assign "s0" (.const .I "0") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldChar#setChar(Lspec/CharBox;C)V", params := [{ name := "b", ty := (.cls "spec.CharBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "x_1", ty := .I }], body := [(.assign "x_1" (.conv "ofChar" (.load (.local "x"))) false), (.checkNonnull (.local "b")), (.store (.field (.local "b") "spec.CharBox" "v") (.load (.local "x_1"))), (.ret none)], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldChar#setInt(Lspec/CharBox;I)V", params := [{ name := "b", ty := (.cls "spec.CharBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "b")), (.store (.field (.local "b") "spec.CharBox" "v") (.conv "i2c" (.load (.local "x")))), (.ret none)], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldChar#sum(Lspec/CharBox;Lspec/CharBox;)I", params := [{ name := "a", ty := (.cls "spec.CharBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "spec.CharBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "t1" (.load (.field (.local "a") "spec.CharBox" "v")) false), (.checkNonnull (.local "b")), (.assign "t2" (.load (.field (.local "b") "spec.CharBox" "v")) false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11»]
  classes := [{ name := "spec.CharBox", kind := "final", super := "java.lang.Object", fields := [{ name := "v", ty := .C, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "d1a8f7e9d57e97422d62b781f389459beaebd9a706d08eab4d2531c41608b37b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.CharBox#plus(I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CharBox#store(I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldChar#addTo(Lspec/CharBox;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldChar#copy(Lspec/CharBox;Lspec/CharBox;)V", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldChar#dec(Lspec/CharBox;)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldChar#get(Lspec/CharBox;)C", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldChar#getInt(Lspec/CharBox;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldChar#inc(Lspec/CharBox;)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldChar#isUpper(Lspec/CharBox;)Z", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldChar#setChar(Lspec/CharBox;C)V", [0], [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldChar#setInt(Lspec/CharBox;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldChar#sum(Lspec/CharBox;Lspec/CharBox;)I", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
