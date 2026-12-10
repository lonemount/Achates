import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Holder#radius()I", params := [{ name := "this", ty := (.cls "spec.Holder"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Shape") }, { name := "t", ty := (.cls "spec.Shape") }, { name := "t2", ty := (.cls "spec.Circle") }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Holder" "s")) false), (.assign "t" (.load (.local "t1")) false), (.ite (.cmp "icmpeq" (.test "spec.Circle" (.load (.local "t"))) (.const .I "0")) [(.ret (some (.const .I "-1")))] []), (.assign "t2" (.load (.local "t")) true), (.checkNonnull (.local "t2")), (.assign "t3" (.load (.field (.local "t2") "spec.Circle" "r")) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I", params := [{ name := "a", ty := (.cls "spec.Holder"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := (.cls "spec.Holder"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.assign "t1" (.call "spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I" [(.load (.local "a"))] none)), (.assign "t2" (.call "spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I" [(.load (.local "b"))] none)), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "t1")) (.const .I "10")) (.load (.local "t2")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I", params := [{ name := "h", ty := (.cls "spec.Holder"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Shape") }, { name := "s", ty := (.cls "spec.Shape") }], body := [(.checkNonnull (.local "h")), (.checkNonnull (.local "h")), (.assign "t1" (.load (.field (.local "h") "spec.Holder" "s")) false), (.assign "s" (.load (.local "t1")) false), (.ite (.cmp "icmpne" (.test "spec.Circle" (.load (.local "s"))) (.const .I "0")) [(.ret (some (.const .I "1")))] []), (.ite (.cmp "icmpeq" (.test "spec.Rect" (.load (.local "s"))) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.ret (some (.const .I "2")))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I", params := [{ name := "h", ty := (.cls "spec.Holder"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Shape") }, { name := "s", ty := (.cls "spec.Shape") }, { name := "t2", ty := (.cls "spec.Circle") }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "h")), (.checkNonnull (.local "h")), (.assign "t1" (.load (.field (.local "h") "spec.Holder" "s")) false), (.assign "s" (.load (.local "t1")) false), (.ite (.cmp "icmpeq" (.test "spec.Circle" (.load (.local "s"))) (.const .I "0")) [(.ret (some (.const .I "-1")))] []), (.assign "t2" (.load (.local "s")) true), (.checkNonnull (.local "t2")), (.assign "t3" (.load (.field (.local "t2") "spec.Circle" "r")) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.ObjSealedFieldKt#repeatRead(Lspec/Holder;)I" [{ code := "UNSUPPORTED_INSN", detail := (some "checkcast") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I", params := [{ name := "h", ty := (.cls "spec.Holder"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Shape") }, { name := "s", ty := (.cls "spec.Shape") }, { name := "t7", ty := .I }, { name := "t2", ty := (.cls "spec.Rect") }, { name := "t3", ty := .I }, { name := "t4", ty := .I }, { name := "t5", ty := (.cls "spec.Rect") }, { name := "t6", ty := .I }], body := [(.checkNonnull (.local "h")), (.checkNonnull (.local "h")), (.assign "t1" (.load (.field (.local "h") "spec.Holder" "s")) false), (.assign "s" (.load (.local "t1")) false), (.ite (.cmp "icmpeq" (.test "spec.Rect" (.load (.local "s"))) (.const .I "0")) [(.checkNonnull (.local "h")), (.assign "t7" (.load (.field (.local "h") "spec.Holder" "n")) false), (.ret (some (.load (.local "t7"))))] []), (.assign "t2" (.load (.local "s")) true), (.checkNonnull (.local "t2")), (.assign "t3" (.load (.field (.local "t2") "spec.Rect" "w")) false), (.checkNonnull (.local "h")), (.assign "t4" (.load (.field (.local "h") "spec.Holder" "n")) false), (.assign "t5" (.load (.local "s")) true), (.checkNonnull (.local "t5")), (.assign "t6" (.load (.field (.local "t5") "spec.Rect" "h")) false), (.ret (some (.binop "iadd" (.binop "imul" (.load (.local "t3")) (.load (.local "t4"))) (.load (.local "t6")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5»]
  classes := [{ name := "spec.Circle", kind := "final", super := "spec.Shape", fields := [{ name := "r", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Holder", kind := "final", super := "java.lang.Object", fields := [{ name := "s", ty := (.cls "spec.Shape"), isFinal := true, nullable := false, unsigned := false }, { name := "n", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Rect", kind := "final", super := "spec.Shape", fields := [{ name := "w", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "h", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Shape", kind := "abstract", super := "java.lang.Object", fields := [], «sealed» := (some ["spec.Circle", "spec.Rect"]) }]
  constants := []
}

def sha256 : _root_.String := "27071f44c4574d4f956d081234d6426831d73406a730a76a1b4345f8a2751eac"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.Holder#radius()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjSealedFieldKt#bothKinds(Lspec/Holder;Lspec/Holder;)I", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjSealedFieldKt#kindOf(Lspec/Holder;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjSealedFieldKt#radiusOf(Lspec/Holder;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.ObjSealedFieldKt#withScalar(Lspec/Holder;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  ]

end Ir
