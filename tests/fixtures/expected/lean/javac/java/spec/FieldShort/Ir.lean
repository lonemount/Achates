import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldShort#addTo(Lspec/ShortBox;I)V", params := [{ name := "b", ty := (.cls "spec.ShortBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.ShortBox" "v")) false), (.checkNonnull (.local "b")), (.store (.field (.local "b") "spec.ShortBox" "v") (.conv "i2s" (.binop "iadd" (.load (.local "t1")) (.load (.local "d"))))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldShort#copy(Lspec/ShortBox;Lspec/ShortBox;)V", params := [{ name := "dst", ty := (.cls "spec.ShortBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "src", ty := (.cls "spec.ShortBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "src")), (.assign "t1" (.load (.field (.local "src") "spec.ShortBox" "v")) false), (.checkNonnull (.local "dst")), (.store (.field (.local "dst") "spec.ShortBox" "v") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldShort#get(Lspec/ShortBox;)S", params := [{ name := "b", ty := (.cls "spec.ShortBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.ShortBox" "v")) false), (.ret (some (.conv "toShort" (.load (.local "t1")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldShort#getInt(Lspec/ShortBox;)I", params := [{ name := "b", ty := (.cls "spec.ShortBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.ShortBox" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldShort#inc(Lspec/ShortBox;)V", params := [{ name := "b", ty := (.cls "spec.ShortBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.ShortBox" "v")) false), (.checkNonnull (.local "b")), (.store (.field (.local "b") "spec.ShortBox" "v") (.conv "i2s" (.binop "iadd" (.load (.local "t1")) (.const .I "1")))), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldShort#isNegative(Lspec/ShortBox;)Z", params := [{ name := "b", ty := (.cls "spec.ShortBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.ShortBox" "v")) false), (.ite (.cmp "icmpge" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldShort#negate(Lspec/ShortBox;)V", params := [{ name := "b", ty := (.cls "spec.ShortBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.ShortBox" "v")) false), (.checkNonnull (.local "b")), (.store (.field (.local "b") "spec.ShortBox" "v") (.conv "i2s" (.unop "ineg" (.load (.local "t1"))))), (.ret none)], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldShort#setInt(Lspec/ShortBox;I)V", params := [{ name := "b", ty := (.cls "spec.ShortBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "b")), (.store (.field (.local "b") "spec.ShortBox" "v") (.conv "i2s" (.load (.local "x")))), (.ret none)], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldShort#setShort(Lspec/ShortBox;S)V", params := [{ name := "b", ty := (.cls "spec.ShortBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "x_1", ty := .I }], body := [(.assign "x_1" (.conv "ofShort" (.load (.local "x"))) false), (.checkNonnull (.local "b")), (.store (.field (.local "b") "spec.ShortBox" "v") (.load (.local "x_1"))), (.ret none)], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldShort#sum(Lspec/ShortBox;Lspec/ShortBox;)I", params := [{ name := "a", ty := (.cls "spec.ShortBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "spec.ShortBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "t1" (.load (.field (.local "a") "spec.ShortBox" "v")) false), (.checkNonnull (.local "b")), (.assign "t2" (.load (.field (.local "b") "spec.ShortBox" "v")) false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldShort#unsigned(Lspec/ShortBox;)I", params := [{ name := "b", ty := (.cls "spec.ShortBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.ShortBox" "v")) false), (.ret (some (.binop "iand" (.load (.local "t1")) (.const .I "65535"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShortBox#plus(I)I", params := [{ name := "this", ty := (.cls "spec.ShortBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.ShortBox" "v")) false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "d")))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ShortBox#store(I)V", params := [{ name := "this", ty := (.cls "spec.ShortBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.ShortBox" "v") (.conv "i2s" (.load (.local "x")))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12»]
  classes := [{ name := "spec.ShortBox", kind := "final", super := "java.lang.Object", fields := [{ name := "v", ty := .S, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "92e1d32f40f351f730bf79bb6f610437cffc02e412187253df464b3c8e4d09e0"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.FieldShort#addTo(Lspec/ShortBox;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldShort#copy(Lspec/ShortBox;Lspec/ShortBox;)V", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldShort#get(Lspec/ShortBox;)S", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldShort#getInt(Lspec/ShortBox;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldShort#inc(Lspec/ShortBox;)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldShort#isNegative(Lspec/ShortBox;)Z", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldShort#negate(Lspec/ShortBox;)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldShort#setInt(Lspec/ShortBox;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldShort#setShort(Lspec/ShortBox;S)V", [0], [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldShort#sum(Lspec/ShortBox;Lspec/ShortBox;)I", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldShort#unsigned(Lspec/ShortBox;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShortBox#plus(I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ShortBox#store(I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
