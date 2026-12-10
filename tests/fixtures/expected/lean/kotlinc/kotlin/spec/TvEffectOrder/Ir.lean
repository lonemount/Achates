import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Counter#touch()I", params := [{ name := "this", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Counter" "n")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I", params := [{ name := "c", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "c")), (.assign "t1" (.call "spec.TvEffectOrderKt#bump(Lspec/Counter;)I" [(.load (.local "c"))] none)), (.checkNonnull (.local "c")), (.assign "t2" (.load (.field (.local "c") "spec.Counter" "n")) false), (.assign "t3" (.call "spec.TvEffectOrderKt#sum(II)I" [(.load (.local "t1")), (.load (.local "t2"))] none)), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I", params := [{ name := "c", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "spec.Counter" "n")) false), (.assign "t2" (.call "spec.TvEffectOrderKt#bump(Lspec/Counter;)I" [(.load (.local "c"))] none)), (.assign "t3" (.call "spec.TvEffectOrderKt#sum(II)I" [(.load (.local "t1")), (.load (.local "t2"))] none)), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I", params := [{ name := "c", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "c")), (.assign "t1" (.call "spec.TvEffectOrderKt#bump(Lspec/Counter;)I" [(.load (.local "c"))] none)), (.assign "t2" (.call "spec.TvEffectOrderKt#bump(Lspec/Counter;)I" [(.load (.local "c"))] none)), (.assign "t3" (.call "spec.TvEffectOrderKt#sum(II)I" [(.load (.local "t1")), (.load (.local "t2"))] none)), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvEffectOrderKt#bump(Lspec/Counter;)I", params := [{ name := "c", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "spec.Counter" "n")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Counter" "n") (.binop "iadd" (.load (.local "t1")) (.const .I "1"))), (.checkNonnull (.local "c")), (.assign "t2" (.load (.field (.local "c") "spec.Counter" "n")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I", params := [{ name := "c", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "c")), (.assign "t1" (.call "spec.TvEffectOrderKt#bump(Lspec/Counter;)I" [(.load (.local "c"))] none)), (.checkDivisor (.load (.local "b"))), (.assign "t2" (.call "spec.TvEffectOrderKt#sum(II)I" [(.load (.local "t1")), (.binop "idiv" (.load (.local "a")) (.load (.local "b")))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvEffectOrderKt#divThenIndex([III)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkDivisor (.load (.local "d"))), (.ret (some (.binop "idiv" (.load (.local "t1")) (.load (.local "d")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvEffectOrderKt#indexThenDiv([III)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkDivisor (.load (.local "t1"))), (.ret (some (.binop "idiv" (.load (.local "d")) (.load (.local "t1")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvEffectOrderKt#nullThenIndex([IIZ)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "z", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "z_1", ty := .I }, { name := "s0", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }, { name := "t1", ty := .I }], body := [(.assign "z_1" (.conv "ofBool" (.load (.local "z"))) false), (.checkNonnull (.local "a")), (.ite (.cmp "icmpeq" (.load (.local "z_1")) (.const .I "0")) [(.assign "s0" (.load (.local "a")) false)] [(.assign "s0" (.const (.arr .I) "null") false)]), (.assign "t" (.load (.local "s0")) false), (.checkNonnull (.local "t")), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "t") (.load (.local "i")))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I", params := [{ name := "c", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Counter" "n") (.load (.local "t1"))), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Counter" "n") (.load (.local "t2"))), (.checkNonnull (.local "c")), (.assign "t3" (.load (.field (.local "c") "spec.Counter" "n")) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I", params := [{ name := "c", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "q", ty := .I }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Counter" "n") (.const .I "5")), (.checkDivisor (.load (.local "d"))), (.assign "q" (.binop "idiv" (.const .I "10") (.load (.local "d"))) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Counter" "n") (.load (.local "q"))), (.ret (some (.load (.local "q"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvEffectOrderKt#sum(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.binop "imul" (.load (.local "a")) (.const .I "10")) (.load (.local "b")))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V", params := [{ name := "c", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.call "spec.Counter#touch()I" [(.load (.local "c"))] (some "exact")), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12»]
  classes := [{ name := "spec.Counter", kind := "final", super := "java.lang.Object", fields := [{ name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "80d4d40531c3d21ec0f33cc8a3da7d11fe7e9a42491fb571cd42717ecc0ce517"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.Counter#touch()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvEffectOrderKt#argsRead(Lspec/Counter;)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvEffectOrderKt#argsReadReversed(Lspec/Counter;)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvEffectOrderKt#argsTwice(Lspec/Counter;)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvEffectOrderKt#bump(Lspec/Counter;)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvEffectOrderKt#divInArg(Lspec/Counter;II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvEffectOrderKt#divThenIndex([III)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvEffectOrderKt#indexThenDiv([III)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvEffectOrderKt#nullThenIndex([IIZ)I", [], [(.nonnull 0), (.unshared 0), (.inRange 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvEffectOrderKt#storeThenIndex(Lspec/Counter;[II)I", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvEffectOrderKt#storeThenThrow(Lspec/Counter;I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvEffectOrderKt#sum(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvEffectOrderKt#thisCheck(Lspec/Counter;)V", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
