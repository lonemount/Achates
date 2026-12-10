import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ObjectMethodCalls#addInto([II)V", params := [{ name := "this", ty := (.cls "tricky.ObjectMethodCalls"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "tricky.ObjectMethodCalls" "w")) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.load (.local "i"))), (.assign "t3" (.load (.elem (.local "t2") (.load (.local "i")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.binop "iadd" (.load (.local "t1")) (.load (.local "t3")))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ObjectMethodCalls#addToCount([II)V", params := [{ name := "this", ty := (.cls "tricky.ObjectMethodCalls"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "tricky.ObjectMethodCalls" "count")) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "tricky.ObjectMethodCalls" "count") (.binop "iadd" (.load (.local "t1")) (.load (.local "t2")))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ObjectMethodCalls#at(I)I", params := [{ name := "this", ty := (.cls "tricky.ObjectMethodCalls"), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "tricky.ObjectMethodCalls" "w")) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.assign "t2" (.load (.elem (.local "t1") (.load (.local "i")))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ObjectMethodCalls#countOwn(I)I", params := [{ name := "this", ty := (.cls "tricky.ObjectMethodCalls"), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "tricky.ObjectMethodCalls" "w")) false), (.checkNonnull (.local "this")), (.call "tricky.ObjectMethodCalls#addToCount([II)V" [(.load (.local "this")), (.load (.local "t1")), (.load (.local "i"))] (some "exact")), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "tricky.ObjectMethodCalls" "count")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ObjectMethodCalls#len()I", params := [{ name := "this", ty := (.cls "tricky.ObjectMethodCalls"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "tricky.ObjectMethodCalls" "w")) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ObjectMethodCalls#push(I)V", params := [{ name := "this", ty := (.cls "tricky.ObjectMethodCalls"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "tricky.ObjectMethodCalls" "pos")) false), (.checkNonnull (.local "this")), (.call "tricky.ObjectMethodCalls#put(II)V" [(.load (.local "this")), (.load (.local "t1")), (.load (.local "v"))] (some "exact")), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "tricky.ObjectMethodCalls" "pos")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "tricky.ObjectMethodCalls" "pos") (.binop "iadd" (.load (.local "t2")) (.const .I "1"))), (.ret none)], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ObjectMethodCalls#pushPair(II)I", params := [{ name := "this", ty := (.cls "tricky.ObjectMethodCalls"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.call "tricky.ObjectMethodCalls#push(I)V" [(.load (.local "this")), (.load (.local "a"))] (some "exact")), (.checkNonnull (.local "this")), (.call "tricky.ObjectMethodCalls#push(I)V" [(.load (.local "this")), (.load (.local "b"))] (some "exact")), (.checkNonnull (.local "this")), (.assign "t1" (.call "tricky.ObjectMethodCalls#total()I" [(.load (.local "this"))] (some "exact"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ObjectMethodCalls#put(II)V", params := [{ name := "this", ty := (.cls "tricky.ObjectMethodCalls"), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "tricky.ObjectMethodCalls" "w")) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.store (.elem (.local "t1") (.load (.local "i"))) (.load (.local "v"))), (.ret none)], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ObjectMethodCalls#raw()[I", params := [{ name := "this", ty := (.cls "tricky.ObjectMethodCalls"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "tricky.ObjectMethodCalls" "w")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ObjectMethodCalls#scaleAll(I)V", params := [{ name := "this", ty := (.cls "tricky.ObjectMethodCalls"), nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "this")), (.assign "t1" (.call "tricky.ObjectMethodCalls#len()I" [(.load (.local "this"))] (some "exact"))), (.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "t1"))) [(.brk 0)] []), (.checkNonnull (.local "this")), (.assign "t2" (.call "tricky.ObjectMethodCalls#at(I)I" [(.load (.local "this")), (.load (.local "i"))] (some "exact"))), (.checkNonnull (.local "this")), (.call "tricky.ObjectMethodCalls#put(II)V" [(.load (.local "this")), (.load (.local "i")), (.binop "imul" (.load (.local "t2")) (.load (.local "k")))] (some "exact")), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret none)], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ObjectMethodCalls#selfAdd(I)V", params := [{ name := "this", ty := (.cls "tricky.ObjectMethodCalls"), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "tricky.ObjectMethodCalls" "w")) false), (.checkNonnull (.local "this")), (.call "tricky.ObjectMethodCalls#addInto([II)V" [(.load (.local "this")), (.load (.local "t1")), (.load (.local "i"))] (some "exact")), (.ret none)], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ObjectMethodCalls#sumFrom(I)I", params := [{ name := "this", ty := (.cls "tricky.ObjectMethodCalls"), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.call "tricky.ObjectMethodCalls#len()I" [(.load (.local "this"))] (some "exact"))), (.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "t1"))) [(.ret (some (.const .I "0")))] []), (.checkNonnull (.local "this")), (.assign "t2" (.call "tricky.ObjectMethodCalls#at(I)I" [(.load (.local "this")), (.load (.local "i"))] (some "exact"))), (.checkNonnull (.local "this")), (.assign "t3" (.call "tricky.ObjectMethodCalls#sumFrom(I)I" [(.load (.local "this")), (.binop "iadd" (.load (.local "i")) (.const .I "1"))] (some "exact"))), (.ret (some (.binop "iadd" (.load (.local "t2")) (.load (.local "t3")))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ObjectMethodCalls#total()I", params := [{ name := "this", ty := (.cls "tricky.ObjectMethodCalls"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "this")), (.assign "t1" (.call "tricky.ObjectMethodCalls#len()I" [(.load (.local "this"))] (some "exact"))), (.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "t1"))) [(.brk 0)] []), (.checkNonnull (.local "this")), (.assign "t2" (.call "tricky.ObjectMethodCalls#at(I)I" [(.load (.local "this")), (.load (.local "i"))] (some "exact"))), (.assign "s" (.binop "iadd" (.load (.local "s")) (.load (.local "t2"))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "s"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ObjectMethodCalls#viaRaw()[I", params := [{ name := "this", ty := (.cls "tricky.ObjectMethodCalls"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.call "tricky.ObjectMethodCalls#raw()[I" [(.load (.local "this"))] (some "exact"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13»]
  classes := [{ name := "tricky.ObjectMethodCalls", kind := "final", super := "java.lang.Object", fields := [{ name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }, { name := "pos", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "count", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "aac7804619c6d31565fd505710d8c4a7b56183a555424344dcbc5ea2937a5594"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.ObjectMethodCalls#addInto([II)V", [1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ObjectMethodCalls#addToCount([II)V", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ObjectMethodCalls#at(I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ObjectMethodCalls#countOwn(I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ObjectMethodCalls#len()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ObjectMethodCalls#push(I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ObjectMethodCalls#pushPair(II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ObjectMethodCalls#put(II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ObjectMethodCalls#scaleAll(I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ObjectMethodCalls#sumFrom(I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ObjectMethodCalls#total()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
