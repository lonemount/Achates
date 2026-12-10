import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackDupFieldKt#compound(Lspec/Cell;I)V", params := [{ name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "spec.Cell" "i")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "i") (.binop "iadd" (.load (.local "t1")) (.load (.local "x")))), (.checkNonnull (.local "c")), (.assign "t2" (.load (.field (.local "c") "spec.Cell" "j")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "j") (.binop "isub" (.load (.local "t2")) (.load (.local "x")))), (.checkNonnull (.local "c")), (.assign "t3" (.load (.field (.local "c") "spec.Cell" "i")) false), (.checkNonnull (.local "c")), (.assign "t4" (.load (.field (.local "c") "spec.Cell" "j")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "i") (.binop "ixor" (.load (.local "t3")) (.load (.local "t4")))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V", params := [{ name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }, { name := "t3", ty := .J }, { name := "t4", ty := .J }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "spec.Cell" "l")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "l") (.binop "ladd" (.load (.local "t1")) (.load (.local "x")))), (.checkNonnull (.local "c")), (.assign "t2" (.load (.field (.local "c") "spec.Cell" "m")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "m") (.binop "lshl" (.load (.local "t2")) (.const .I "3"))), (.checkNonnull (.local "c")), (.assign "t3" (.load (.field (.local "c") "spec.Cell" "l")) false), (.checkNonnull (.local "c")), (.assign "t4" (.load (.field (.local "c") "spec.Cell" "m")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "l") (.binop "lor" (.load (.local "t3")) (.load (.local "t4")))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackDupFieldKt#postDec(Lspec/Cell;)I", params := [{ name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "l1", ty := .I }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "spec.Cell" "i")) false), (.assign "l1" (.load (.local "t1")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "i") (.binop "iadd" (.load (.local "l1")) (.const .I "-1"))), (.ret (some (.load (.local "l1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackDupFieldKt#postInc(Lspec/Cell;)I", params := [{ name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "l1", ty := .I }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "spec.Cell" "i")) false), (.assign "l1" (.load (.local "t1")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "i") (.binop "iadd" (.load (.local "l1")) (.const .I "1"))), (.ret (some (.load (.local "l1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B", params := [{ name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "l1", ty := .I }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "spec.Cell" "b")) false), (.assign "l1" (.load (.local "t1")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "b") (.conv "i2b" (.binop "iadd" (.load (.local "l1")) (.const .I "1")))), (.ret (some (.conv "toByte" (.load (.local "l1")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J", params := [{ name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "l1", ty := .J }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "spec.Cell" "l")) false), (.assign "l1" (.load (.local "t1")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "l") (.binop "ladd" (.load (.local "l1")) (.const .J "1"))), (.ret (some (.load (.local "l1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J", params := [{ name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "spec.Cell" "l")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "l") (.binop "ladd" (.load (.local "t1")) (.const .J "-1"))), (.checkNonnull (.local "c")), (.assign "t2" (.load (.field (.local "c") "spec.Cell" "l")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackDupFieldKt#preInc(Lspec/Cell;)I", params := [{ name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "spec.Cell" "i")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "i") (.binop "iadd" (.load (.local "t1")) (.const .I "1"))), (.checkNonnull (.local "c")), (.assign "t2" (.load (.field (.local "c") "spec.Cell" "i")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := [{ name := "spec.Cell", kind := "final", super := "java.lang.Object", fields := [{ name := "i", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "j", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "l", ty := .J, isFinal := false, nullable := false, unsigned := false }, { name := "m", ty := .J, isFinal := false, nullable := false, unsigned := false }, { name := "b", ty := .B, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "cfd88570657a6727238dc8765019bc74b46e4537932547e584080182409cb596"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.StackDupFieldKt#compound(Lspec/Cell;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackDupFieldKt#compoundLong(Lspec/Cell;J)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackDupFieldKt#postDec(Lspec/Cell;)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackDupFieldKt#postInc(Lspec/Cell;)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackDupFieldKt#postIncByte(Lspec/Cell;)B", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackDupFieldKt#postIncLong(Lspec/Cell;)J", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackDupFieldKt#preDecLong(Lspec/Cell;)J", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackDupFieldKt#preInc(Lspec/Cell;)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
