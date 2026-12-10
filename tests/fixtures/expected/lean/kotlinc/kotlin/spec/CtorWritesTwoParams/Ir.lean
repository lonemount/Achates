import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CtorWritesTwoParamsKt#build([ILspec/Cell;I)I", params := [{ name := "out", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Sink") }, { name := "a", ty := (.cls "spec.Sink") }, { name := "t2", ty := (.cls "spec.Sink") }, { name := "b", ty := (.cls "spec.Sink") }, { name := "t3", ty := .I }, { name := "t4", ty := .I }, { name := "t5", ty := .I }, { name := "t6", ty := .I }, { name := "t7", ty := (.arr .I) }, { name := "t8", ty := .I }], body := [(.checkNonnull (.local "out")), (.checkNonnull (.local "c")), (.assign "t1" (.new "spec.Sink") false), (.call "spec.Sink#<init>([ILspec/Cell;I)V" [(.load (.local "t1")), (.load (.local "out")), (.load (.local "c")), (.load (.local "k"))] (some "exact")), (.assign "a" (.load (.local "t1")) false), (.assign "t2" (.new "spec.Sink") false), (.call "spec.Sink#<init>([ILspec/Cell;)V" [(.load (.local "t2")), (.load (.local "out")), (.load (.local "c"))] (some "exact")), (.assign "b" (.load (.local "t2")) false), (.checkNonnull (.local "a")), (.assign "t3" (.load (.field (.local "a") "spec.Sink" "count")) false), (.checkNonnull (.local "b")), (.assign "t4" (.load (.field (.local "b") "spec.Sink" "count")) false), (.checkNonnull (.local "out")), (.checkIndex (.local "out") (.const .I "0")), (.assign "t5" (.load (.elem (.local "out") (.const .I "0"))) false), (.checkNonnull (.local "c")), (.assign "t6" (.load (.field (.local "c") "spec.Cell" "v")) false), (.checkNonnull (.local "c")), (.assign "t7" (.load (.field (.local "c") "spec.Cell" "w")) false), (.checkNonnull (.local "t7")), (.checkIndex (.local "t7") (.const .I "0")), (.assign "t8" (.load (.elem (.local "t7") (.const .I "0"))) false), (.ret (some (.binop "iadd" (.binop "iadd" (.binop "iadd" (.binop "iadd" (.binop "imul" (.load (.local "t3")) (.const .I "31")) (.load (.local "t4"))) (.load (.local "t5"))) (.load (.local "t6"))) (.load (.local "t8")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Sink#<init>([ILspec/Cell;)V", params := [{ name := "this", ty := (.cls "spec.Sink"), nullable := false, unsigned := false, kind := .ordinary }, { name := "out", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "out")), (.checkNonnull (.local "c")), (.call "spec.Sink#<init>([ILspec/Cell;I)V" [(.load (.local "this")), (.load (.local "out")), (.load (.local "c")), (.const .I "7")] (some "exact")), (.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "spec.Cell" "v")) false), (.checkNonnull (.local "out")), (.checkIndex (.local "out") (.const .I "1")), (.store (.elem (.local "out") (.const .I "1")) (.load (.local "t1"))), (.checkNonnull (.local "c")), (.assign "t2" (.load (.field (.local "c") "spec.Cell" "w")) false), (.checkNonnull (.local "out")), (.checkIndex (.local "out") (.const .I "0")), (.assign "t3" (.load (.elem (.local "out") (.const .I "0"))) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.const .I "1")), (.store (.elem (.local "t2") (.const .I "1")) (.load (.local "t3"))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Sink#<init>([ILspec/Cell;I)V", params := [{ name := "this", ty := (.cls "spec.Sink"), nullable := false, unsigned := false, kind := .ordinary }, { name := "out", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }], body := [(.checkNonnull (.local "out")), (.checkNonnull (.local "c")), (.checkNewsize (.const .I "3")), (.assign "t1" (.newarray (.arr .I) (.const .I "3")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Sink" "log") (.load (.local "t1"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Sink" "count") (.load (.local "k"))), (.checkNonnull (.local "out")), (.checkIndex (.local "out") (.const .I "0")), (.store (.elem (.local "out") (.const .I "0")) (.load (.local "k"))), (.checkNonnull (.local "out")), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "v") (.binop "iadd" (.load (.local "k")) (.alen (.local "out")))), (.checkNonnull (.local "c")), (.assign "t2" (.load (.field (.local "c") "spec.Cell" "w")) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.const .I "0")), (.store (.elem (.local "t2") (.const .I "0")) (.binop "isub" (.load (.local "k")) (.const .I "1"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2»]
  classes := [{ name := "spec.Cell", kind := "final", super := "java.lang.Object", fields := [{ name := "v", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Sink", kind := "final", super := "java.lang.Object", fields := [{ name := "log", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }, { name := "count", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "cf749b6808cfbfb465177f55e095ba95f52814da5d88e1a0e6684d6fc360ae46"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.CtorWritesTwoParamsKt#build([ILspec/Cell;I)I", [0, 1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Sink#<init>([ILspec/Cell;)V", [1, 2], [(.nonnull 1), (.nonnull 2), (.unshared 1), (.unshared 2), (.disjoint 1 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Sink#<init>([ILspec/Cell;I)V", [1, 2], [(.nonnull 1), (.nonnull 2), (.unshared 1), (.unshared 2), (.disjoint 1 2), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
