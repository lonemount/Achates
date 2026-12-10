import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ObjectBuilderStyle#build()Ltricky/Span;", params := [{ name := "this", ty := (.cls "tricky.ObjectBuilderStyle"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "tricky.Span"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "tricky.Span") }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "t1" (.new "tricky.Span") false), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "tricky.ObjectBuilderStyle" "lo")) false), (.checkNonnull (.local "this")), (.assign "t3" (.load (.field (.local "this") "tricky.ObjectBuilderStyle" "hi")) false), (.call "tricky.Span#<init>(II)V" [(.load (.local "t1")), (.load (.local "t2")), (.load (.local "t3"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ObjectBuilderStyle#fluentLow(I)Ltricky/ObjectBuilderStyle;", params := [{ name := "this", ty := (.cls "tricky.ObjectBuilderStyle"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "tricky.ObjectBuilderStyle"), nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "tricky.ObjectBuilderStyle" "lo") (.load (.local "v"))), (.ret (some (.load (.local "this"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ObjectBuilderStyle#fluentRange(II)Ltricky/ObjectBuilderStyle;", params := [{ name := "this", ty := (.cls "tricky.ObjectBuilderStyle"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "tricky.ObjectBuilderStyle"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "tricky.ObjectBuilderStyle") }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.call "tricky.ObjectBuilderStyle#fluentLow(I)Ltricky/ObjectBuilderStyle;" [(.load (.local "this")), (.load (.local "a"))] (some "exact"))), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ObjectBuilderStyle#high(I)V", params := [{ name := "this", ty := (.cls "tricky.ObjectBuilderStyle"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "tricky.ObjectBuilderStyle" "hi") (.load (.local "v"))), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ObjectBuilderStyle#low(I)V", params := [{ name := "this", ty := (.cls "tricky.ObjectBuilderStyle"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "tricky.ObjectBuilderStyle" "lo") (.load (.local "v"))), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ObjectBuilderStyle#mark(II)V", params := [{ name := "this", ty := (.cls "tricky.ObjectBuilderStyle"), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "tricky.ObjectBuilderStyle" "marks")) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.load (.local "i"))), (.store (.elem (.local "t1") (.load (.local "i"))) (.load (.local "v"))), (.ret none)], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ObjectBuilderStyle#range(II)V", params := [{ name := "this", ty := (.cls "tricky.ObjectBuilderStyle"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.call "tricky.ObjectBuilderStyle#low(I)V" [(.load (.local "this")), (.load (.local "a"))] (some "exact")), (.checkNonnull (.local "this")), (.call "tricky.ObjectBuilderStyle#high(I)V" [(.load (.local "this")), (.load (.local "b"))] (some "exact")), (.ret none)], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ObjectBuilderStyle#run(IIII)I", params := [{ name := "this", ty := (.cls "tricky.ObjectBuilderStyle"), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "this")), (.call "tricky.ObjectBuilderStyle#range(II)V" [(.load (.local "this")), (.load (.local "a")), (.load (.local "b"))] (some "exact")), (.checkNonnull (.local "this")), (.call "tricky.ObjectBuilderStyle#mark(II)V" [(.load (.local "this")), (.load (.local "i")), (.load (.local "v"))] (some "exact")), (.checkNonnull (.local "this")), (.assign "t1" (.call "tricky.ObjectBuilderStyle#width()I" [(.load (.local "this"))] (some "exact"))), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "tricky.ObjectBuilderStyle" "marks")) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.load (.local "i"))), (.assign "t3" (.load (.elem (.local "t2") (.load (.local "i")))) false), (.ret (some (.binop "iadd" (.load (.local "t1")) (.load (.local "t3")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ObjectBuilderStyle#snapshot()[I", params := [{ name := "this", ty := (.cls "tricky.ObjectBuilderStyle"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "c", ty := (.arr .I) }, { name := "i", ty := .I }, { name := "t3", ty := (.arr .I) }, { name := "t4", ty := (.arr .I) }, { name := "t5", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "tricky.ObjectBuilderStyle" "marks")) false), (.checkNonnull (.local "t1")), (.checkNewsize (.alen (.local "t1"))), (.assign "t2" (.newarray (.arr .I) (.alen (.local "t1"))) false), (.assign "c" (.load (.local "t2")) false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "this")), (.assign "t3" (.load (.field (.local "this") "tricky.ObjectBuilderStyle" "marks")) false), (.checkNonnull (.local "t3")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "t3"))) [(.brk 0)] []), (.checkNonnull (.local "this")), (.assign "t4" (.load (.field (.local "this") "tricky.ObjectBuilderStyle" "marks")) false), (.checkNonnull (.local "t4")), (.checkIndex (.local "t4") (.load (.local "i"))), (.assign "t5" (.load (.elem (.local "t4") (.load (.local "i")))) false), (.checkNonnull (.local "c")), (.checkIndex (.local "c") (.load (.local "i"))), (.store (.elem (.local "c") (.load (.local "i"))) (.load (.local "t5"))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ObjectBuilderStyle#width()I", params := [{ name := "this", ty := (.cls "tricky.ObjectBuilderStyle"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "tricky.ObjectBuilderStyle" "hi")) false), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "tricky.ObjectBuilderStyle" "lo")) false), (.ret (some (.binop "isub" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.Span#<init>(II)V", params := [{ name := "this", ty := (.cls "tricky.Span"), nullable := false, unsigned := false, kind := .ordinary }, { name := "lo", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "hi", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "tricky.Span" "lo") (.load (.local "lo"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "tricky.Span" "hi") (.load (.local "hi"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10»]
  classes := [{ name := "tricky.ObjectBuilderStyle", kind := "final", super := "java.lang.Object", fields := [{ name := "lo", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "hi", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "marks", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "tricky.Span", kind := "final", super := "java.lang.Object", fields := [{ name := "lo", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "hi", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "759da95bd68d363787794a9cdbdeb961d73eb46848f5412ef5fa47991dc19878"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.ObjectBuilderStyle#build()Ltricky/Span;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ObjectBuilderStyle#high(I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ObjectBuilderStyle#low(I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ObjectBuilderStyle#mark(II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ObjectBuilderStyle#range(II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ObjectBuilderStyle#run(IIII)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ObjectBuilderStyle#snapshot()[I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ObjectBuilderStyle#width()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.Span#<init>(II)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
