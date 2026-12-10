import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Counter#<init>(I)V", params := [{ name := "this", ty := (.cls "ownership.Counter"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNewsize (.binop "iadd" (.binop "iand" (.load (.local "n")) (.const .I "7")) (.const .I "1"))), (.assign "t1" (.newarray (.arr .I) (.binop "iadd" (.binop "iand" (.load (.local "n")) (.const .I "7")) (.const .I "1"))) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Counter" "w") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Counter#bump(I)V", params := [{ name := "this", ty := (.cls "ownership.Counter"), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.Counter" "w")) false), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "ownership.Counter" "w")) false), (.checkNonnull (.local "t2")), (.checkIndex (.local "t2") (.const .I "0")), (.assign "t3" (.load (.elem (.local "t2") (.const .I "0"))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.store (.elem (.local "t1") (.const .I "0")) (.binop "iadd" (.load (.local "t3")) (.load (.local "i")))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Counter#first()I", params := [{ name := "this", ty := (.cls "ownership.Counter"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.Counter" "w")) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.OwnKtValFieldsKt#width(Lownership/Span;)I", params := [{ name := "s", ty := (.cls "ownership.Span"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "s")), (.checkNonnull (.local "s")), (.assign "t1" (.call "ownership.Span#getHi()I" [(.load (.local "s"))] (some "exact"))), (.checkNonnull (.local "s")), (.assign "t2" (.call "ownership.Span#getLo()I" [(.load (.local "s"))] (some "exact"))), (.ret (some (.binop "isub" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Span#<init>(II)V", params := [{ name := "this", ty := (.cls "ownership.Span"), nullable := false, unsigned := false, kind := .ordinary }, { name := "lo", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "hi", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Span" "lo") (.load (.local "lo"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "ownership.Span" "hi") (.load (.local "hi"))), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Span#getHi()I", params := [{ name := "this", ty := (.cls "ownership.Span"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.Span" "hi")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Span#getLo()I", params := [{ name := "this", ty := (.cls "ownership.Span"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.Span" "lo")) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Span#length()I", params := [{ name := "this", ty := (.cls "ownership.Span"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "ownership.Span" "hi")) false), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "ownership.Span" "lo")) false), (.ret (some (.binop "isub" (.load (.local "t1")) (.load (.local "t2")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "ownership.Span#shifted(I)Lownership/Span;", params := [{ name := "this", ty := (.cls "ownership.Span"), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "ownership.Span"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "ownership.Span") }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "t1" (.new "ownership.Span") false), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "ownership.Span" "lo")) false), (.checkNonnull (.local "this")), (.assign "t3" (.load (.field (.local "this") "ownership.Span" "hi")) false), (.call "ownership.Span#<init>(II)V" [(.load (.local "t1")), (.binop "iadd" (.load (.local "t2")) (.load (.local "d"))), (.binop "iadd" (.load (.local "t3")) (.load (.local "d")))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := [{ name := "ownership.Counter", kind := "final", super := "java.lang.Object", fields := [{ name := "w", ty := (.arr .I), isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "ownership.Span", kind := "final", super := "java.lang.Object", fields := [{ name := "lo", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "hi", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "3a51fd9a480e76cfa3411fcb0ea94aa664eb968c02a3ccdb9f502e4570137d42"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("ownership.Counter#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.Counter#bump(I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.Counter#first()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.OwnKtValFieldsKt#width(Lownership/Span;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.Span#<init>(II)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.Span#getHi()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.Span#getLo()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.Span#length()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("ownership.Span#shifted(I)Lownership/Span;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
