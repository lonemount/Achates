import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldNarrowRaw65535#both(Lspec/FnNarrow;I)I", params := [{ name := "p0", ty := (.cls "spec.FnNarrow"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.call "spec.FieldNarrowRaw65535#storeParam(Lspec/FnNarrow;I)V" [(.load (.local "p0")), (.load (.local "p1"))] none), (.assign "t1" (.call "spec.FieldNarrowRaw65535#loadAll(Lspec/FnNarrow;)I" [(.load (.local "p0"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldNarrowRaw65535#loadAll(Lspec/FnNarrow;)I", params := [{ name := "p0", ty := (.cls "spec.FnNarrow"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }], body := [(.checkNonnull (.local "p0")), (.assign "t1" (.load (.field (.local "p0") "spec.FnNarrow" "b")) false), (.checkNonnull (.local "p0")), (.assign "t2" (.load (.field (.local "p0") "spec.FnNarrow" "s")) false), (.checkNonnull (.local "p0")), (.assign "t3" (.load (.field (.local "p0") "spec.FnNarrow" "c")) false), (.checkNonnull (.local "p0")), (.assign "t4" (.load (.field (.local "p0") "spec.FnNarrow" "z")) false), (.ret (some (.binop "iadd" (.binop "imul" (.binop "iadd" (.binop "imul" (.binop "iadd" (.binop "imul" (.load (.local "t1")) (.const .I "31")) (.load (.local "t2"))) (.const .I "31")) (.load (.local "t3"))) (.const .I "31")) (.load (.local "t4")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldNarrowRaw65535#storeParam(Lspec/FnNarrow;I)V", params := [{ name := "p0", ty := (.cls "spec.FnNarrow"), nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "p0")), (.store (.field (.local "p0") "spec.FnNarrow" "b") (.load (.local "p1"))), (.checkNonnull (.local "p0")), (.store (.field (.local "p0") "spec.FnNarrow" "s") (.load (.local "p1"))), (.checkNonnull (.local "p0")), (.store (.field (.local "p0") "spec.FnNarrow" "c") (.load (.local "p1"))), (.checkNonnull (.local "p0")), (.store (.field (.local "p0") "spec.FnNarrow" "z") (.load (.local "p1"))), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.FieldNarrowRaw65535#storeRaw(Lspec/FnNarrow;)V", params := [{ name := "p0", ty := (.cls "spec.FnNarrow"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "p0")), (.store (.field (.local "p0") "spec.FnNarrow" "b") (.const .I "65535")), (.checkNonnull (.local "p0")), (.store (.field (.local "p0") "spec.FnNarrow" "s") (.const .I "65535")), (.checkNonnull (.local "p0")), (.store (.field (.local "p0") "spec.FnNarrow" "c") (.const .I "65535")), (.checkNonnull (.local "p0")), (.store (.field (.local "p0") "spec.FnNarrow" "z") (.const .I "65535")), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3»]
  classes := [{ name := "spec.FnNarrow", kind := "final", super := "java.lang.Object", fields := [{ name := "b", ty := .B, isFinal := false, nullable := false, unsigned := false }, { name := "s", ty := .S, isFinal := false, nullable := false, unsigned := false }, { name := "c", ty := .C, isFinal := false, nullable := false, unsigned := false }, { name := "z", ty := .Z, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "95c98c68c656f125a6ee3fc7268f07ccc3d03de7aabf994d2d212e153b1dc751"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.FieldNarrowRaw65535#both(Lspec/FnNarrow;I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldNarrowRaw65535#loadAll(Lspec/FnNarrow;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldNarrowRaw65535#storeParam(Lspec/FnNarrow;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.FieldNarrowRaw65535#storeRaw(Lspec/FnNarrow;)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
