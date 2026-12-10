import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Box#<init>(B)V", params := [{ name := "this", ty := (.cls "review.Box"), nullable := false, unsigned := false, kind := .ordinary }, { name := "f", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "f_1", ty := .I }, { name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }, { name := "h", ty := .I }], body := [(.assign "f_1" (.conv "ofByte" (.load (.local "f"))) false), (.checkNewsize (.const .I "1")), (.assign "t1" (.newarray (.arr .I) (.const .I "1")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Box" "w") (.load (.local "t1"))), (.checkNonnull (.local "this")), (.assign "t2" (.call "review.Box#helper()I" [(.load (.local "this"))] (some "exact"))), (.assign "h" (.load (.local "t2")) false), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Box#<init>(CI)V", params := [{ name := "this", ty := (.cls "review.Box"), nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "t1", ty := (.arr .I) }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.ite (.cmp "icmpne" (.load (.local "c_1")) (.const .I "0")) [(.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Box" "w") (.load (.local "t1")))] []), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Box#<init>(I)V", params := [{ name := "this", ty := (.cls "review.Box"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "review.Box" "w")) false), (.assign "t" (.load (.local "t1")) false), (.checkNonnull (.local "t")), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Box" "x") (.alen (.local "t"))), (.checkNewsize (.load (.local "n"))), (.assign "t2" (.newarray (.arr .I) (.load (.local "n"))) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Box" "w") (.load (.local "t2"))), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Box#<init>(II)V", params := [{ name := "this", ty := (.cls "review.Box"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Box" "x") (.load (.local "x"))), (.checkNewsize (.load (.local "n"))), (.assign "t1" (.newarray (.arr .I) (.load (.local "n"))) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Box" "w") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Box#<init>(J)V", params := [{ name := "this", ty := (.cls "review.Box"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Box" "x") (.conv "l2i" (.load (.local "n")))), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Box#<init>(Z)V", params := [{ name := "this", ty := (.cls "review.Box"), nullable := false, unsigned := false, kind := .ordinary }, { name := "f", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "f_1", ty := .I }, { name := "t1", ty := .I }, { name := "h", ty := .I }, { name := "t2", ty := (.arr .I) }], body := [(.assign "f_1" (.conv "ofBool" (.load (.local "f"))) false), (.checkNonnull (.local "this")), (.assign "t1" (.call "review.Box#helper()I" [(.load (.local "this"))] (some "exact"))), (.assign "h" (.load (.local "t1")) false), (.checkNewsize (.const .I "1")), (.assign "t2" (.newarray (.arr .I) (.const .I "1")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.Box" "w") (.load (.local "t2"))), (.ret none)], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Box#helper()I", params := [{ name := "this", ty := (.cls "review.Box"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "review.Box" "w")) false), (.checkNonnull (.local "t1")), (.ret (some (.alen (.local "t1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.CtorFields#set(Lreview/Box;I)V", params := [{ name := "b", ty := (.cls "review.Box"), nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t", ty := (.arr .I) }, { name := "t1", ty := (.arr .I) }], body := [(.assign "t" (.const (.arr .I) "null") false), (.ite (.cmp "icmpgt" (.load (.local "c")) (.const .I "0")) [(.checkNewsize (.const .I "1")), (.assign "t1" (.newarray (.arr .I) (.const .I "1")) false), (.assign "t" (.load (.local "t1")) false)] []), (.checkNonnull (.local "b")), (.store (.field (.local "b") "review.Box" "w") (.load (.local "t"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7»]
  classes := [{ name := "review.Box", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "3e8f1a7887c92d5c47b2e47373fbfdcaf55dc30bb791e6d8f7ef7f187b3c2f0f"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Box#<init>(B)V", [], [(.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.Box#<init>(II)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Box#helper()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
