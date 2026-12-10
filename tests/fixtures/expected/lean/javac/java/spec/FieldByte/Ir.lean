import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ByteBox#plus(I)I", params := [{ name := "this", ty := (.cls "spec.ByteBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.ByteBox" "v")) false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "d")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ByteBox#store(I)V", params := [{ name := "this", ty := (.cls "spec.ByteBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.ByteBox" "v") (.conv "i2b" (.load (.local "x")))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldByte#addTo(Lspec/ByteBox;I)V", params := [{ name := "b", ty := (.cls "spec.ByteBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.ByteBox" "v")) false), (.checkNonnull (.local "b")), (.store (.field (.local "b") "spec.ByteBox" "v") (.conv "i2b" (.binop "iadd" (.load (.local "t1")) (.load (.local "d"))))), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V", params := [{ name := "dst", ty := (.cls "spec.ByteBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "src", ty := (.cls "spec.ByteBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "src")), (.assign "t1" (.load (.field (.local "src") "spec.ByteBox" "v")) false), (.checkNonnull (.local "dst")), (.store (.field (.local "dst") "spec.ByteBox" "v") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldByte#get(Lspec/ByteBox;)B", params := [{ name := "b", ty := (.cls "spec.ByteBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.ByteBox" "v")) false), (.ret (some (.conv "toByte" (.load (.local "t1")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldByte#getInt(Lspec/ByteBox;)I", params := [{ name := "b", ty := (.cls "spec.ByteBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.ByteBox" "v")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldByte#inc(Lspec/ByteBox;)V", params := [{ name := "b", ty := (.cls "spec.ByteBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.ByteBox" "v")) false), (.checkNonnull (.local "b")), (.store (.field (.local "b") "spec.ByteBox" "v") (.conv "i2b" (.binop "iadd" (.load (.local "t1")) (.const .I "1")))), (.ret none)], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldByte#isNegative(Lspec/ByteBox;)Z", params := [{ name := "b", ty := (.cls "spec.ByteBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.ByteBox" "v")) false), (.ite (.cmp "icmpge" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldByte#negate(Lspec/ByteBox;)V", params := [{ name := "b", ty := (.cls "spec.ByteBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.ByteBox" "v")) false), (.checkNonnull (.local "b")), (.store (.field (.local "b") "spec.ByteBox" "v") (.conv "i2b" (.unop "ineg" (.load (.local "t1"))))), (.ret none)], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldByte#setByte(Lspec/ByteBox;B)V", params := [{ name := "b", ty := (.cls "spec.ByteBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "x_1", ty := .I }], body := [(.assign "x_1" (.conv "ofByte" (.load (.local "x"))) false), (.checkNonnull (.local "b")), (.store (.field (.local "b") "spec.ByteBox" "v") (.load (.local "x_1"))), (.ret none)], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldByte#setInt(Lspec/ByteBox;I)V", params := [{ name := "b", ty := (.cls "spec.ByteBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "b")), (.store (.field (.local "b") "spec.ByteBox" "v") (.conv "i2b" (.load (.local "x")))), (.ret none)], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I", params := [{ name := "a", ty := (.cls "spec.ByteBox"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "spec.ByteBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "t1" (.load (.field (.local "a") "spec.ByteBox" "v")) false), (.checkNonnull (.local "b")), (.assign "t2" (.load (.field (.local "b") "spec.ByteBox" "v")) false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldByte#unsigned(Lspec/ByteBox;)I", params := [{ name := "b", ty := (.cls "spec.ByteBox"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "b")), (.assign "t1" (.load (.field (.local "b") "spec.ByteBox" "v")) false), (.ret (some (.binop "iand" (.load (.local "t1")) (.const .I "255"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12»]
  classes := [{ name := "spec.ByteBox", kind := "final", super := "java.lang.Object", fields := [{ name := "v", ty := .B, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "49141f7db03bdb9681c22ce971e7e1e55a0b0a5f633acbfa5226175a7d7bdcb8"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.ByteBox#plus(I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.ByteBox#store(I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldByte#addTo(Lspec/ByteBox;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldByte#copy(Lspec/ByteBox;Lspec/ByteBox;)V", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldByte#get(Lspec/ByteBox;)B", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldByte#getInt(Lspec/ByteBox;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldByte#inc(Lspec/ByteBox;)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldByte#isNegative(Lspec/ByteBox;)Z", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldByte#negate(Lspec/ByteBox;)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldByte#setByte(Lspec/ByteBox;B)V", [0], [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldByte#setInt(Lspec/ByteBox;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldByte#sum(Lspec/ByteBox;Lspec/ByteBox;)I", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldByte#unsigned(Lspec/ByteBox;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
