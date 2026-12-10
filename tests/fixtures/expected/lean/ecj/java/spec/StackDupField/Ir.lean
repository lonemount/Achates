import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackDupField#chainByte(Lspec/Cell;I)B", params := [{ name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }], body := [(.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "b") (.conv "i2b" (.load (.local "v")))), (.assign "r" (.conv "i2b" (.load (.local "v"))) false), (.ret (some (.conv "toByte" (.load (.local "r")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackDupField#chainInt(Lspec/Cell;I)I", params := [{ name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .I }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "i") (.load (.local "v"))), (.assign "r" (.load (.local "v")) false), (.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "spec.Cell" "i")) false), (.ret (some (.binop "iadd" (.load (.local "r")) (.load (.local "t1")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackDupField#chainLong(Lspec/Cell;J)J", params := [{ name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "r", ty := .J }, { name := "t1", ty := .J }], body := [(.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "l") (.load (.local "v"))), (.assign "r" (.load (.local "v")) false), (.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "spec.Cell" "l")) false), (.ret (some (.binop "lxor" (.load (.local "r")) (.load (.local "t1")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackDupField#chainReturn(Lspec/Cell;I)I", params := [{ name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "i") (.load (.local "v"))), (.ret (some (.load (.local "v"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackDupField#chainReturnLong(Lspec/Cell;J)J", params := [{ name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "l") (.load (.local "v"))), (.ret (some (.load (.local "v"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackDupField#chainTwo(Lspec/Cell;I)I", params := [{ name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "j") (.load (.local "v"))), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "i") (.load (.local "v"))), (.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "spec.Cell" "i")) false), (.checkNonnull (.local "c")), (.assign "t2" (.load (.field (.local "c") "spec.Cell" "j")) false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackDupField#chainTwoLong(Lspec/Cell;J)J", params := [{ name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }], body := [(.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "m") (.load (.local "v"))), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "l") (.load (.local "v"))), (.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "spec.Cell" "l")) false), (.checkNonnull (.local "c")), (.assign "t2" (.load (.field (.local "c") "spec.Cell" "m")) false), (.ret (some (.binop "lsub" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackDupField#compound(Lspec/Cell;I)V", params := [{ name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }], body := [(.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "spec.Cell" "i")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "i") (.binop "iadd" (.load (.local "t1")) (.load (.local "x")))), (.checkNonnull (.local "c")), (.assign "t2" (.load (.field (.local "c") "spec.Cell" "j")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "j") (.binop "isub" (.load (.local "t2")) (.load (.local "x")))), (.checkNonnull (.local "c")), (.assign "t3" (.load (.field (.local "c") "spec.Cell" "i")) false), (.checkNonnull (.local "c")), (.assign "t4" (.load (.field (.local "c") "spec.Cell" "j")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "i") (.binop "ixor" (.load (.local "t3")) (.load (.local "t4")))), (.ret none)], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackDupField#compoundLong(Lspec/Cell;J)V", params := [{ name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .J }, { name := "t3", ty := .J }, { name := "t4", ty := .J }], body := [(.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "spec.Cell" "l")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "l") (.binop "ladd" (.load (.local "t1")) (.load (.local "x")))), (.checkNonnull (.local "c")), (.assign "t2" (.load (.field (.local "c") "spec.Cell" "m")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "m") (.binop "lshl" (.load (.local "t2")) (.const .I "3"))), (.checkNonnull (.local "c")), (.assign "t3" (.load (.field (.local "c") "spec.Cell" "l")) false), (.checkNonnull (.local "c")), (.assign "t4" (.load (.field (.local "c") "spec.Cell" "m")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "l") (.binop "lor" (.load (.local "t3")) (.load (.local "t4")))), (.ret none)], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackDupField#compoundValue(Lspec/Cell;I)I", params := [{ name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "spec.Cell" "i")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "i") (.binop "iadd" (.load (.local "t1")) (.load (.local "x")))), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "x")))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackDupField#compoundValueLong(Lspec/Cell;J)J", params := [{ name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "spec.Cell" "l")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "l") (.binop "ladd" (.load (.local "t1")) (.load (.local "x")))), (.ret (some (.binop "ladd" (.load (.local "t1")) (.load (.local "x")))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackDupField#postDec(Lspec/Cell;)I", params := [{ name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "spec.Cell" "i")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "i") (.binop "isub" (.load (.local "t1")) (.const .I "1"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackDupField#postInc(Lspec/Cell;)I", params := [{ name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "spec.Cell" "i")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "i") (.binop "iadd" (.load (.local "t1")) (.const .I "1"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackDupField#postIncLong(Lspec/Cell;)J", params := [{ name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "spec.Cell" "l")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "l") (.binop "ladd" (.load (.local "t1")) (.const .J "1"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackDupField#preDecLong(Lspec/Cell;)J", params := [{ name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "spec.Cell" "l")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "l") (.binop "lsub" (.load (.local "t1")) (.const .J "1"))), (.ret (some (.binop "lsub" (.load (.local "t1")) (.const .J "1"))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.StackDupField#preInc(Lspec/Cell;)I", params := [{ name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "spec.Cell" "i")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "i") (.binop "iadd" (.load (.local "t1")) (.const .I "1"))), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15»]
  classes := [{ name := "spec.Cell", kind := "final", super := "java.lang.Object", fields := [{ name := "i", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "j", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "l", ty := .J, isFinal := false, nullable := false, unsigned := false }, { name := "m", ty := .J, isFinal := false, nullable := false, unsigned := false }, { name := "b", ty := .B, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "16cfe5181bfad0061b24e146b0b0c5f258eb77eed6b5fdf9a033acea9d287e05"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.StackDupField#chainByte(Lspec/Cell;I)B", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackDupField#chainInt(Lspec/Cell;I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackDupField#chainLong(Lspec/Cell;J)J", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackDupField#chainReturn(Lspec/Cell;I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackDupField#chainReturnLong(Lspec/Cell;J)J", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackDupField#chainTwo(Lspec/Cell;I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackDupField#chainTwoLong(Lspec/Cell;J)J", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackDupField#compound(Lspec/Cell;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackDupField#compoundLong(Lspec/Cell;J)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackDupField#compoundValue(Lspec/Cell;I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackDupField#compoundValueLong(Lspec/Cell;J)J", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackDupField#postDec(Lspec/Cell;)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackDupField#postInc(Lspec/Cell;)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackDupField#postIncLong(Lspec/Cell;)J", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackDupField#preDecLong(Lspec/Cell;)J", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.StackDupField#preInc(Lspec/Cell;)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
