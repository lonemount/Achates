import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I", params := [{ name := "n", ty := (.cls "spec.Narrow"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }, { name := "s0", ty := .I }, { name := "s1", ty := .I }], body := [(.checkNonnull (.local "n")), (.checkNonnull (.local "n")), (.assign "t1" (.load (.field (.local "n") "spec.Narrow" "b")) false), (.checkNonnull (.local "n")), (.assign "t2" (.load (.field (.local "n") "spec.Narrow" "s")) false), (.checkNonnull (.local "n")), (.assign "t3" (.load (.field (.local "n") "spec.Narrow" "c")) false), (.checkNonnull (.local "n")), (.assign "t4" (.load (.field (.local "n") "spec.Narrow" "z")) false), (.assign "s0" (.binop "imul" (.binop "iadd" (.binop "imul" (.binop "iadd" (.binop "imul" (.load (.local "t1")) (.const .I "31")) (.load (.local "t2"))) (.const .I "31")) (.load (.local "t3"))) (.const .I "31")) false), (.ite (.cmp "icmpeq" (.load (.local "t4")) (.const .I "0")) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "1") false)]), (.ret (some (.binop "iadd" (.load (.local "s0")) (.load (.local "s1")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I", params := [{ name := "n", ty := (.cls "spec.Narrow"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "a", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "n")), (.call "spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V" [(.load (.local "n"))] none), (.assign "t1" (.call "spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I" [(.load (.local "n"))] none)), (.assign "a" (.load (.local "t1")) false), (.call "spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V" [(.load (.local "n")), (.load (.local "v"))] none), (.assign "t2" (.call "spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I" [(.load (.local "n"))] none)), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "a")) (.const .I "7")) (.load (.local "t2")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V", params := [{ name := "n", ty := (.cls "spec.Narrow"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "n")), (.checkNonnull (.local "n")), (.store (.field (.local "n") "spec.Narrow" "b") (.const .I "-1")), (.checkNonnull (.local "n")), (.store (.field (.local "n") "spec.Narrow" "s") (.const .I "-1")), (.checkNonnull (.local "n")), (.store (.field (.local "n") "spec.Narrow" "c") (.const .I "65535")), (.checkNonnull (.local "n")), (.store (.field (.local "n") "spec.Narrow" "z") (.const .I "1")), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V", params := [{ name := "n", ty := (.cls "spec.Narrow"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.cls "spec.Narrow") }, { name := "s1", ty := .I }], body := [(.checkNonnull (.local "n")), (.checkNonnull (.local "n")), (.store (.field (.local "n") "spec.Narrow" "b") (.conv "i2b" (.load (.local "v")))), (.checkNonnull (.local "n")), (.store (.field (.local "n") "spec.Narrow" "s") (.conv "i2s" (.load (.local "v")))), (.checkNonnull (.local "n")), (.store (.field (.local "n") "spec.Narrow" "c") (.conv "i2c" (.load (.local "v")))), (.assign "s0" (.load (.local "n")) false), (.ite (.cmp "icmpeq" (.binop "iand" (.load (.local "v")) (.const .I "1")) (.const .I "0")) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "1") false)]), (.checkNonnull (.local "s0")), (.store (.field (.local "s0") "spec.Narrow" "z") (.load (.local "s1"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := [{ name := "spec.Narrow", kind := "final", super := "java.lang.Object", fields := [{ name := "b", ty := .B, isFinal := false, nullable := false, unsigned := false }, { name := "s", ty := .S, isFinal := false, nullable := false, unsigned := false }, { name := "c", ty := .C, isFinal := false, nullable := false, unsigned := false }, { name := "z", ty := .Z, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "5d594456ee11d88db614f8e5e2809952663edf1c949476aec0ab6f8f73e31296"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.FieldNarrowTogetherKt#load(Lspec/Narrow;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldNarrowTogetherKt#roundTrip(Lspec/Narrow;I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldNarrowTogetherKt#store65535(Lspec/Narrow;)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldNarrowTogetherKt#storeAny(Lspec/Narrow;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
