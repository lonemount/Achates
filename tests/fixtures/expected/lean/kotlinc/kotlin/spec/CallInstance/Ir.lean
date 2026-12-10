import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallInstanceKt#scale(Lspec/Counter;J)J", params := [{ name := "c", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.assign "t1" (.call "spec.Counter#scaled(J)J" [(.load (.local "c")), (.load (.local "k"))] (some "exact"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallInstanceKt#selfPlus(Lspec/Counter;)I", params := [{ name := "c", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.assign "t1" (.call "spec.Counter#plus(Lspec/Counter;)I" [(.load (.local "c")), (.load (.local "c"))] (some "exact"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallInstanceKt#tick(Lspec/Counter;I)I", params := [{ name := "c", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.call "spec.Counter#add(I)V" [(.load (.local "c")), (.load (.local "d"))] (some "exact")), (.checkNonnull (.local "c")), (.call "spec.Counter#add(I)V" [(.load (.local "c")), (.binop "iadd" (.load (.local "d")) (.const .I "1"))] (some "exact")), (.checkNonnull (.local "c")), (.assign "t1" (.call "spec.Counter#get()I" [(.load (.local "c"))] (some "exact"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallInstanceKt#total(Lspec/Counter;[I)I", params := [{ name := "c", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "a")), (.checkNonnull (.local "c")), (.assign "t1" (.call "spec.Counter#sumInto([I)I" [(.load (.local "c")), (.load (.local "a"))] (some "exact"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallInstanceKt#viaNew(I)I", params := [{ name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Counter") }, { name := "c", ty := (.cls "spec.Counter") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "spec.Counter") false), (.call "spec.Counter#<init>(I)V" [(.load (.local "t1")), (.load (.local "d"))] (some "exact")), (.assign "c" (.load (.local "t1")) false), (.checkNonnull (.local "c")), (.call "spec.Counter#add(I)V" [(.load (.local "c")), (.const .I "1")] (some "exact")), (.checkNonnull (.local "c")), (.assign "t2" (.call "spec.Counter#get()I" [(.load (.local "c"))] (some "exact"))), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallInstanceKt#wipe(Lspec/Counter;)V", params := [{ name := "c", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.call "spec.Counter#reset()V" [(.load (.local "c"))] (some "exact")), (.ret none)], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Counter#<init>(I)V", params := [{ name := "this", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }, { name := "start", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Counter" "total") (.load (.local "start"))), (.ret none)], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Counter#add(I)V", params := [{ name := "this", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Counter" "total")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Counter" "total") (.binop "iadd" (.load (.local "t1")) (.load (.local "d")))), (.ret none)], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Counter#addTwice(I)I", params := [{ name := "this", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.call "spec.Counter#add(I)V" [(.load (.local "this")), (.load (.local "d"))] (some "exact")), (.checkNonnull (.local "this")), (.call "spec.Counter#add(I)V" [(.load (.local "this")), (.load (.local "d"))] (some "exact")), (.checkNonnull (.local "this")), (.assign "t1" (.call "spec.Counter#get()I" [(.load (.local "this"))] (some "exact"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Counter#get()I", params := [{ name := "this", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Counter" "total")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Counter#plus(Lspec/Counter;)I", params := [{ name := "this", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }, { name := "o", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "o")), (.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Counter" "total")) false), (.checkNonnull (.local "o")), (.assign "t2" (.load (.field (.local "o") "spec.Counter" "total")) false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Counter#reset()V", params := [{ name := "this", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Counter" "total") (.const .I "0")), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Counter" "wide") (.const .J "0")), (.ret none)], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Counter#scaled(J)J", params := [{ name := "this", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }, { name := "t2", ty := .I }, { name := "t3", ty := .J }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Counter" "wide")) false), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "spec.Counter" "total")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Counter" "wide") (.binop "ladd" (.load (.local "t1")) (.binop "lmul" (.load (.local "k")) (.conv "i2l" (.load (.local "t2")))))), (.checkNonnull (.local "this")), (.assign "t3" (.load (.field (.local "this") "spec.Counter" "wide")) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Counter#sumInto([I)I", params := [{ name := "this", ty := (.cls "spec.Counter"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "l3", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "i" (.const .I "0") false), (.checkNonnull (.local "a")), (.assign "l3" (.alen (.local "a")) false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "l3"))) [(.brk 0)] []), (.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Counter" "total")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Counter" "total") (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.checkNonnull (.local "this")), (.assign "t3" (.load (.field (.local "this") "spec.Counter" "total")) false), (.ret (some (.load (.local "t3"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13»]
  classes := [{ name := "spec.Counter", kind := "final", super := "java.lang.Object", fields := [{ name := "total", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "wide", ty := .J, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "587b752c08beef1afa876526836f47eb8a742f7b6a47d62aa49362e8bcd71543"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.CallInstanceKt#scale(Lspec/Counter;J)J", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallInstanceKt#selfPlus(Lspec/Counter;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallInstanceKt#tick(Lspec/Counter;I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallInstanceKt#total(Lspec/Counter;[I)I", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallInstanceKt#viaNew(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallInstanceKt#wipe(Lspec/Counter;)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Counter#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Counter#add(I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Counter#addTwice(I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Counter#get()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Counter#plus(Lspec/Counter;)I", [], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Counter#reset()V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Counter#scaled(J)J", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Counter#sumInto([I)I", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
