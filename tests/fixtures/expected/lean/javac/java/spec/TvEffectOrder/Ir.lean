import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Counter#touch()I", params := [{ name := "this", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Counter" "n")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvEffectOrder#argsRead(Lspec/Counter;)I", params := [{ name := "c", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "t1" (.call "spec.TvEffectOrder#bump(Lspec/Counter;)I" [(.load (.local "c"))] none)), (.checkNonnull (.local "c")), (.assign "t2" (.load (.field (.local "c") "spec.Counter" "n")) false), (.assign "t3" (.call "spec.TvEffectOrder#sum(II)I" [(.load (.local "t1")), (.load (.local "t2"))] none)), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvEffectOrder#argsReadReversed(Lspec/Counter;)I", params := [{ name := "c", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "spec.Counter" "n")) false), (.assign "t2" (.call "spec.TvEffectOrder#bump(Lspec/Counter;)I" [(.load (.local "c"))] none)), (.assign "t3" (.call "spec.TvEffectOrder#sum(II)I" [(.load (.local "t1")), (.load (.local "t2"))] none)), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvEffectOrder#argsTwice(Lspec/Counter;)I", params := [{ name := "c", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "t1" (.call "spec.TvEffectOrder#bump(Lspec/Counter;)I" [(.load (.local "c"))] none)), (.assign "t2" (.call "spec.TvEffectOrder#bump(Lspec/Counter;)I" [(.load (.local "c"))] none)), (.assign "t3" (.call "spec.TvEffectOrder#sum(II)I" [(.load (.local "t1")), (.load (.local "t2"))] none)), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvEffectOrder#bump(Lspec/Counter;)I", params := [{ name := "c", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "spec.Counter" "n")) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Counter" "n") (.binop "iadd" (.load (.local "t1")) (.const .I "1"))), (.checkNonnull (.local "c")), (.assign "t2" (.load (.field (.local "c") "spec.Counter" "n")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvEffectOrder#divInArg(Lspec/Counter;II)I", params := [{ name := "c", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "spec.TvEffectOrder#bump(Lspec/Counter;)I" [(.load (.local "c"))] none)), (.checkDivisor (.load (.local "b"))), (.assign "t2" (.call "spec.TvEffectOrder#sum(II)I" [(.load (.local "t1")), (.binop "idiv" (.load (.local "a")) (.load (.local "b")))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvEffectOrder#divThenIndex([III)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkDivisor (.load (.local "d"))), (.ret (some (.binop "idiv" (.load (.local "t1")) (.load (.local "d")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvEffectOrder#indexThenDiv([III)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkDivisor (.load (.local "t1"))), (.ret (some (.binop "idiv" (.load (.local "d")) (.load (.local "t1")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvEffectOrder#nullThenField(Lspec/Counter;Z)I", params := [{ name := "c", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }, { name := "z", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "z_1", ty := .I }, { name := "s0", ty := (.cls "spec.Counter") }, { name := "t", ty := (.cls "spec.Counter") }, { name := "t1", ty := .I }], body := [(.assign "z_1" (.conv "ofBool" (.load (.local "z"))) false), (.ite (.cmp "icmpeq" (.load (.local "z_1")) (.const .I "0")) [(.assign "s0" (.load (.local "c")) false)] [(.assign "s0" (.const (.cls "spec.Counter") "null") false)]), (.assign "t" (.load (.local "s0")) false), (.checkNonnull (.local "t")), (.assign "t1" (.load (.field (.local "t") "spec.Counter" "n")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvEffectOrder#nullThenIndex([IIZ)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "z", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "z_1", ty := .I }, { name := "s0", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }, { name := "t1", ty := .I }], body := [(.assign "z_1" (.conv "ofBool" (.load (.local "z"))) false), (.ite (.cmp "icmpeq" (.load (.local "z_1")) (.const .I "0")) [(.assign "s0" (.load (.local "a")) false)] [(.assign "s0" (.const (.arr .I) "null") false)]), (.assign "t" (.load (.local "s0")) false), (.checkNonnull (.local "t")), (.checkIndex (.local "t") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "t") (.load (.local "i")))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvEffectOrder#sizeThenNull(IZ)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "z", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "z_1", ty := .I }, { name := "t1", ty := (.arr .I) }, { name := "s0", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }], body := [(.assign "z_1" (.conv "ofBool" (.load (.local "z"))) false), (.ite (.cmp "icmpeq" (.load (.local "z_1")) (.const .I "0")) [(.checkNewsize (.binop "ishr" (.load (.local "n")) (.const .I "26"))), (.assign "t1" (.newarray (.arr .I) (.binop "ishr" (.load (.local "n")) (.const .I "26"))) false), (.assign "s0" (.load (.local "t1")) false)] [(.assign "s0" (.const (.arr .I) "null") false)]), (.assign "t" (.load (.local "s0")) false), (.checkNonnull (.local "t")), (.ret (some (.alen (.local "t"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvEffectOrder#storeThenIndex(Lspec/Counter;[II)I", params := [{ name := "c", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Counter" "n") (.load (.local "t1"))), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Counter" "n") (.load (.local "t2"))), (.checkNonnull (.local "c")), (.assign "t3" (.load (.field (.local "c") "spec.Counter" "n")) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvEffectOrder#storeThenThrow(Lspec/Counter;I)I", params := [{ name := "c", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "q", ty := .I }], body := [(.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Counter" "n") (.const .I "5")), (.checkDivisor (.load (.local "d"))), (.assign "q" (.binop "idiv" (.const .I "10") (.load (.local "d"))) false), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Counter" "n") (.load (.local "q"))), (.ret (some (.load (.local "q"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvEffectOrder#sum(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.binop "imul" (.load (.local "a")) (.const .I "10")) (.load (.local "b")))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvEffectOrder#thisCheck(Lspec/Counter;)V", params := [{ name := "c", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "c")), (.call "spec.Counter#touch()I" [(.load (.local "c"))] (some "exact")), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14»]
  classes := [{ name := "spec.Counter", kind := "final", super := "java.lang.Object", fields := [{ name := "n", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "752946bc793be34580723ae5c7127ad730b4cdd648704f31bd381daea533a87a"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.Counter#touch()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvEffectOrder#argsRead(Lspec/Counter;)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvEffectOrder#argsReadReversed(Lspec/Counter;)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvEffectOrder#argsTwice(Lspec/Counter;)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvEffectOrder#bump(Lspec/Counter;)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvEffectOrder#divInArg(Lspec/Counter;II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvEffectOrder#divThenIndex([III)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvEffectOrder#indexThenDiv([III)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvEffectOrder#nullThenField(Lspec/Counter;Z)I", [], [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvEffectOrder#nullThenIndex([IIZ)I", [], [(.nonnull 0), (.unshared 0), (.inRange 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvEffectOrder#sizeThenNull(IZ)I", [], [(.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvEffectOrder#storeThenIndex(Lspec/Counter;[II)I", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvEffectOrder#storeThenThrow(Lspec/Counter;I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvEffectOrder#sum(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvEffectOrder#thisCheck(Lspec/Counter;)V", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
