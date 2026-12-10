import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.FieldOps#<init>()V", params := [{ name := "this", ty := (.cls "review.FieldOps"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "0")), (.assign "t1" (.newarray (.arr .I) (.const .I "0")) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.FieldOps" "fA") (.load (.local "t1"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.FieldOps#arrField(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.FieldOps") }, { name := "l1", ty := (.cls "review.FieldOps") }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := (.arr .I) }, { name := "t4", ty := (.arr .I) }, { name := "t5", ty := .I }], body := [(.assign "t1" (.new "review.FieldOps") false), (.call "review.FieldOps#<init>()V" [(.load (.local "t1"))] (some "exact")), (.assign "l1" (.load (.local "t1")) false), (.checkNewsize (.const .I "1")), (.assign "t2" (.newarray (.arr .I) (.const .I "1")) false), (.checkNonnull (.local "l1")), (.store (.field (.local "l1") "review.FieldOps" "fA") (.load (.local "t2"))), (.checkNonnull (.local "l1")), (.assign "t3" (.load (.field (.local "l1") "review.FieldOps" "fA")) false), (.checkNonnull (.local "t3")), (.checkIndex (.local "t3") (.const .I "0")), (.store (.elem (.local "t3") (.const .I "0")) (.load (.local "p0"))), (.checkNonnull (.local "l1")), (.assign "t4" (.load (.field (.local "l1") "review.FieldOps" "fA")) false), (.checkNonnull (.local "t4")), (.checkIndex (.local "t4") (.const .I "0")), (.assign "t5" (.load (.elem (.local "t4") (.const .I "0"))) false), (.ret (some (.load (.local "t5"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.FieldOps#boolRt(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.FieldOps") }, { name := "l1", ty := (.cls "review.FieldOps") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "review.FieldOps") false), (.call "review.FieldOps#<init>()V" [(.load (.local "t1"))] (some "exact")), (.assign "l1" (.load (.local "t1")) false), (.checkNonnull (.local "l1")), (.store (.field (.local "l1") "review.FieldOps" "fZ") (.load (.local "p0"))), (.checkNonnull (.local "l1")), (.assign "t2" (.load (.field (.local "l1") "review.FieldOps" "fZ")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.FieldOps#byteRt(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.FieldOps") }, { name := "l1", ty := (.cls "review.FieldOps") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "review.FieldOps") false), (.call "review.FieldOps#<init>()V" [(.load (.local "t1"))] (some "exact")), (.assign "l1" (.load (.local "t1")) false), (.checkNonnull (.local "l1")), (.store (.field (.local "l1") "review.FieldOps" "fB") (.load (.local "p0"))), (.checkNonnull (.local "l1")), (.assign "t2" (.load (.field (.local "l1") "review.FieldOps" "fB")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.FieldOps#charRt(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.FieldOps") }, { name := "l1", ty := (.cls "review.FieldOps") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "review.FieldOps") false), (.call "review.FieldOps#<init>()V" [(.load (.local "t1"))] (some "exact")), (.assign "l1" (.load (.local "t1")) false), (.checkNonnull (.local "l1")), (.store (.field (.local "l1") "review.FieldOps" "fC") (.load (.local "p0"))), (.checkNonnull (.local "l1")), (.assign "t2" (.load (.field (.local "l1") "review.FieldOps" "fC")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.FieldOps#frame(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.FieldOps") }, { name := "l1", ty := (.cls "review.FieldOps") }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }], body := [(.assign "t1" (.new "review.FieldOps") false), (.call "review.FieldOps#<init>()V" [(.load (.local "t1"))] (some "exact")), (.assign "l1" (.load (.local "t1")) false), (.checkNonnull (.local "l1")), (.store (.field (.local "l1") "review.FieldOps" "fI") (.load (.local "p0"))), (.checkNonnull (.local "l1")), (.store (.field (.local "l1") "review.FieldOps" "fB") (.binop "iadd" (.load (.local "p0")) (.const .I "1"))), (.checkNonnull (.local "l1")), (.store (.field (.local "l1") "review.FieldOps" "fC") (.binop "iadd" (.load (.local "p0")) (.const .I "2"))), (.checkNonnull (.local "l1")), (.assign "t2" (.load (.field (.local "l1") "review.FieldOps" "fI")) false), (.checkNonnull (.local "l1")), (.assign "t3" (.load (.field (.local "l1") "review.FieldOps" "fB")) false), (.checkNonnull (.local "l1")), (.assign "t4" (.load (.field (.local "l1") "review.FieldOps" "fC")) false), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "t2")) (.binop "imul" (.load (.local "t3")) (.const .I "3"))) (.binop "imul" (.load (.local "t4")) (.const .I "5")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.FieldOps#fresh()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.FieldOps") }, { name := "l0", ty := (.cls "review.FieldOps") }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }, { name := "t5", ty := .I }, { name := "t6", ty := .I }, { name := "t7", ty := .J }, { name := "t8", ty := (.arr .I) }, { name := "s0", ty := .I }, { name := "s1", ty := .I }], body := [(.assign "t1" (.new "review.FieldOps") false), (.call "review.FieldOps#<init>()V" [(.load (.local "t1"))] (some "exact")), (.assign "l0" (.load (.local "t1")) false), (.checkNonnull (.local "l0")), (.assign "t2" (.load (.field (.local "l0") "review.FieldOps" "fI")) false), (.checkNonnull (.local "l0")), (.assign "t3" (.load (.field (.local "l0") "review.FieldOps" "fB")) false), (.checkNonnull (.local "l0")), (.assign "t4" (.load (.field (.local "l0") "review.FieldOps" "fZ")) false), (.checkNonnull (.local "l0")), (.assign "t5" (.load (.field (.local "l0") "review.FieldOps" "fS")) false), (.checkNonnull (.local "l0")), (.assign "t6" (.load (.field (.local "l0") "review.FieldOps" "fC")) false), (.checkNonnull (.local "l0")), (.assign "t7" (.load (.field (.local "l0") "review.FieldOps" "fJ")) false), (.checkNonnull (.local "l0")), (.assign "t8" (.load (.field (.local "l0") "review.FieldOps" "fA")) false), (.assign "s0" (.binop "iadd" (.binop "iadd" (.binop "iadd" (.binop "iadd" (.binop "iadd" (.load (.local "t2")) (.load (.local "t3"))) (.load (.local "t4"))) (.load (.local "t5"))) (.load (.local "t6"))) (.conv "l2i" (.load (.local "t7")))) false), (.ite (.nullcmp "notnull" (.load (.local "t8"))) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "100") false)]), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "s0")) (.load (.local "s1"))) (.const .I "1000"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.FieldOps#getNull()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.FieldOps") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.const (.cls "review.FieldOps") "null") false), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "review.FieldOps" "fI")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.FieldOps#intRt(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.FieldOps") }, { name := "l1", ty := (.cls "review.FieldOps") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "review.FieldOps") false), (.call "review.FieldOps#<init>()V" [(.load (.local "t1"))] (some "exact")), (.assign "l1" (.load (.local "t1")) false), (.checkNonnull (.local "l1")), (.store (.field (.local "l1") "review.FieldOps" "fI") (.load (.local "p0"))), (.checkNonnull (.local "l1")), (.assign "t2" (.load (.field (.local "l1") "review.FieldOps" "fI")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.FieldOps#longRt(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.FieldOps") }, { name := "l1", ty := (.cls "review.FieldOps") }, { name := "t2", ty := .J }, { name := "l2", ty := .I }], body := [(.assign "t1" (.new "review.FieldOps") false), (.call "review.FieldOps#<init>()V" [(.load (.local "t1"))] (some "exact")), (.assign "l1" (.load (.local "t1")) false), (.checkNonnull (.local "l1")), (.store (.field (.local "l1") "review.FieldOps" "fJ") (.binop "lmul" (.conv "i2l" (.load (.local "p0"))) (.const .J "4294967297"))), (.checkNonnull (.local "l1")), (.assign "t2" (.load (.field (.local "l1") "review.FieldOps" "fJ")) false), (.assign "l2" (.conv "l2i" (.binop "lshr" (.load (.local "t2")) (.const .I "32"))) false), (.ret (some (.binop "iadd" (.conv "l2i" (.load (.local "t2"))) (.load (.local "l2")))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.FieldOps#putNull(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.FieldOps") }], body := [(.assign "t1" (.const (.cls "review.FieldOps") "null") false), (.checkNonnull (.local "t1")), (.store (.field (.local "t1") "review.FieldOps" "fB") (.load (.local "p0"))), (.ret (some (.const .I "0")))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.FieldOps#putOrder(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.FieldOps") }], body := [(.checkDivisor (.load (.local "p0"))), (.assign "t1" (.const (.cls "review.FieldOps") "null") false), (.checkNonnull (.local "t1")), (.store (.field (.local "t1") "review.FieldOps" "fI") (.binop "idiv" (.const .I "1") (.load (.local "p0")))), (.ret (some (.const .I "0")))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.FieldOps#shortRt(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.FieldOps") }, { name := "l1", ty := (.cls "review.FieldOps") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "review.FieldOps") false), (.call "review.FieldOps#<init>()V" [(.load (.local "t1"))] (some "exact")), (.assign "l1" (.load (.local "t1")) false), (.checkNonnull (.local "l1")), (.store (.field (.local "l1") "review.FieldOps" "fS") (.load (.local "p0"))), (.checkNonnull (.local "l1")), (.assign "t2" (.load (.field (.local "l1") "review.FieldOps" "fS")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.FieldOps#throwAnon(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpge" (.load (.local "p0")) (.const .I "0")) [(.ret (some (.load (.local "p0"))))] []), (.throw "review.FieldOps$1")], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.FieldOps#throwIt(I)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpge" (.load (.local "p0")) (.const .I "0")) [(.ret (some (.load (.local "p0"))))] []), (.throw "review.FieldOps$MyExn")], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.FieldOps#twice(II)I", params := [{ name := "p0", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "p1", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "review.FieldOps") }, { name := "l2", ty := (.cls "review.FieldOps") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "review.FieldOps") false), (.call "review.FieldOps#<init>()V" [(.load (.local "t1"))] (some "exact")), (.assign "l2" (.load (.local "t1")) false), (.checkNonnull (.local "l2")), (.store (.field (.local "l2") "review.FieldOps" "fB") (.load (.local "p0"))), (.checkNonnull (.local "l2")), (.store (.field (.local "l2") "review.FieldOps" "fB") (.load (.local "p1"))), (.checkNonnull (.local "l2")), (.assign "t2" (.load (.field (.local "l2") "review.FieldOps" "fB")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15»]
  classes := [{ name := "review.FieldOps", kind := "final", super := "java.lang.Object", fields := [{ name := "fZ", ty := .Z, isFinal := false, nullable := false, unsigned := false }, { name := "fB", ty := .B, isFinal := false, nullable := false, unsigned := false }, { name := "fS", ty := .S, isFinal := false, nullable := false, unsigned := false }, { name := "fC", ty := .C, isFinal := false, nullable := false, unsigned := false }, { name := "fI", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "fJ", ty := .J, isFinal := false, nullable := false, unsigned := false }, { name := "fA", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }, { name := "review.FieldOps$1", kind := "class", super := "review.FieldOps$MyExn", fields := [], «sealed» := none }, { name := "review.FieldOps$MyExn", kind := "class", super := "java.lang.RuntimeException", fields := [], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "4fac005c46e1bfd064e94e798b8e44b4ada1ccb7b9e035a345c9579288b0adc8"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.FieldOps#<init>()V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.FieldOps#arrField(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.FieldOps#boolRt(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.FieldOps#byteRt(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.FieldOps#charRt(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.FieldOps#frame(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.FieldOps#fresh()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.FieldOps#getNull()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.FieldOps#intRt(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.FieldOps#longRt(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.FieldOps#putNull(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.FieldOps#putOrder(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.FieldOps#shortRt(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.FieldOps#throwAnon(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.FieldOps#throwIt(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.FieldOps#twice(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
