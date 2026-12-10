import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CtorObjectInitKt#emptyObject(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Empty") }, { name := "e", ty := (.cls "spec.Empty") }], body := [(.assign "t1" (.new "spec.Empty") false), (.call "spec.Empty#<init>()V" [(.load (.local "t1"))] (some "exact")), (.assign "e" (.load (.local "t1")) false), (.ret (some (.binop "iadd" (.load (.local "x")) (.const .I "1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CtorObjectInitKt#makeSum(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Duo") }, { name := "p", ty := (.cls "spec.Duo") }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "t1" (.new "spec.Duo") false), (.call "spec.Duo#<init>(II)V" [(.load (.local "t1")), (.load (.local "a")), (.load (.local "b"))] (some "exact")), (.assign "p" (.load (.local "t1")) false), (.checkNonnull (.local "p")), (.assign "t2" (.load (.field (.local "p") "spec.Duo" "x")) false), (.checkNonnull (.local "p")), (.assign "t3" (.load (.field (.local "p") "spec.Duo" "y")) false), (.ret (some (.binop "iadd" (.load (.local "t2")) (.load (.local "t3")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CtorObjectInitKt#makeWide(JIZBSC)J", params := [{ name := "l", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "z", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }, { name := "s", ty := .S, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "z_1", ty := .I }, { name := "b_1", ty := .I }, { name := "s_1", ty := .I }, { name := "c_1", ty := .I }, { name := "t1", ty := (.cls "spec.Wide") }, { name := "w", ty := (.cls "spec.Wide") }, { name := "t2", ty := .J }, { name := "t3", ty := .I }, { name := "t4", ty := .I }, { name := "s0", ty := .J }, { name := "s1", ty := .I }, { name := "t5", ty := .I }, { name := "t6", ty := .I }, { name := "t7", ty := .I }], body := [(.assign "z_1" (.conv "ofBool" (.load (.local "z"))) false), (.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.assign "t1" (.new "spec.Wide") false), (.call "spec.Wide#<init>(JIZBSC)V" [(.load (.local "t1")), (.load (.local "l")), (.load (.local "i")), (.load (.local "z_1")), (.load (.local "b_1")), (.load (.local "s_1")), (.load (.local "c_1"))] (some "exact")), (.assign "w" (.load (.local "t1")) false), (.checkNonnull (.local "w")), (.assign "t2" (.load (.field (.local "w") "spec.Wide" "l")) false), (.checkNonnull (.local "w")), (.assign "t3" (.load (.field (.local "w") "spec.Wide" "i")) false), (.checkNonnull (.local "w")), (.assign "t4" (.load (.field (.local "w") "spec.Wide" "z")) false), (.assign "s0" (.binop "ladd" (.load (.local "t2")) (.conv "i2l" (.load (.local "t3")))) false), (.ite (.cmp "icmpeq" (.load (.local "t4")) (.const .I "0")) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "1") false)]), (.checkNonnull (.local "w")), (.assign "t5" (.load (.field (.local "w") "spec.Wide" "b")) false), (.checkNonnull (.local "w")), (.assign "t6" (.load (.field (.local "w") "spec.Wide" "s")) false), (.checkNonnull (.local "w")), (.assign "t7" (.load (.field (.local "w") "spec.Wide" "c")) false), (.ret (some (.binop "ladd" (.binop "ladd" (.binop "ladd" (.binop "ladd" (.load (.local "s0")) (.conv "i2l" (.load (.local "s1")))) (.conv "i2l" (.load (.local "t5")))) (.conv "i2l" (.load (.local "t6")))) (.conv "i2l" (.load (.local "t7"))))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Duo"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Duo") }], body := [(.assign "t1" (.new "spec.Duo") false), (.call "spec.Duo#<init>(II)V" [(.load (.local "t1")), (.load (.local "b")), (.load (.local "a"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Duo#<init>(II)V", params := [{ name := "this", ty := (.cls "spec.Duo"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Duo" "x") (.load (.local "x"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Duo" "y") (.load (.local "y"))), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Empty#<init>()V", params := [{ name := "this", ty := (.cls "spec.Empty"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ret none)], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Wide#<init>(JIZBSC)V", params := [{ name := "this", ty := (.cls "spec.Wide"), nullable := false, unsigned := false, kind := .ordinary }, { name := "l", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "z", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }, { name := "s", ty := .S, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "z_1", ty := .I }, { name := "b_1", ty := .I }, { name := "s_1", ty := .I }, { name := "c_1", ty := .I }], body := [(.assign "z_1" (.conv "ofBool" (.load (.local "z"))) false), (.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Wide" "l") (.load (.local "l"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Wide" "i") (.load (.local "i"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Wide" "z") (.load (.local "z_1"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Wide" "b") (.load (.local "b_1"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Wide" "s") (.load (.local "s_1"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Wide" "c") (.load (.local "c_1"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := [{ name := "spec.Duo", kind := "final", super := "java.lang.Object", fields := [{ name := "x", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "y", ty := .I, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Empty", kind := "final", super := "java.lang.Object", fields := [], «sealed» := none }, { name := "spec.Wide", kind := "final", super := "java.lang.Object", fields := [{ name := "l", ty := .J, isFinal := false, nullable := false, unsigned := false }, { name := "i", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "z", ty := .Z, isFinal := false, nullable := false, unsigned := false }, { name := "b", ty := .B, isFinal := false, nullable := false, unsigned := false }, { name := "s", ty := .S, isFinal := false, nullable := false, unsigned := false }, { name := "c", ty := .C, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "1c5b29f283d34421136b256798e91401431e5863f4e891d62cd242ed12bf5680"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.CtorObjectInitKt#emptyObject(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CtorObjectInitKt#makeSum(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CtorObjectInitKt#makeWide(JIZBSC)J", [], [(.inRange 2), (.inRange 3), (.inRange 4), (.inRange 5), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CtorObjectInitKt#roundTrip(II)Lspec/Duo;", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Duo#<init>(II)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Empty#<init>()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Wide#<init>(JIZBSC)V", [], [(.inRange 3), (.inRange 4), (.inRange 5), (.inRange 6), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
