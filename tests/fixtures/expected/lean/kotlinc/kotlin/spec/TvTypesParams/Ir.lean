import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvTypesParamsKt#firstB([B)B", params := [{ name := "a", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.ret (some (.conv "toByte" (.load (.local "t1")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvTypesParamsKt#firstC([C)C", params := [{ name := "a", ty := (.arr .C), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.ret (some (.conv "toChar" (.load (.local "t1")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvTypesParamsKt#firstI([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvTypesParamsKt#firstJ([J)J", params := [{ name := "a", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvTypesParamsKt#firstOf(Lspec/Cell;)I", params := [{ name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "spec.Cell" "a")) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvTypesParamsKt#firstS([S)S", params := [{ name := "a", ty := (.arr .S), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.ret (some (.conv "toShort" (.load (.local "t1")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvTypesParamsKt#firstZ([Z)Z", params := [{ name := "a", ty := (.arr .Z), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t1" (.load (.elem (.local "a") (.const .I "0"))) false), (.ret (some (.conv "toBool" (.load (.local "t1")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvTypesParamsKt#getAll(Lspec/Cell;)I", params := [{ name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }, { name := "t5", ty := .I }, { name := "s0", ty := .I }, { name := "s1", ty := .I }, { name := "t6", ty := .J }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "spec.Cell" "i")) false), (.checkNonnull (.local "c")), (.assign "t2" (.load (.field (.local "c") "spec.Cell" "b")) false), (.checkNonnull (.local "c")), (.assign "t3" (.load (.field (.local "c") "spec.Cell" "s")) false), (.checkNonnull (.local "c")), (.assign "t4" (.load (.field (.local "c") "spec.Cell" "c")) false), (.checkNonnull (.local "c")), (.assign "t5" (.load (.field (.local "c") "spec.Cell" "z")) false), (.assign "s0" (.binop "iadd" (.binop "iadd" (.binop "iadd" (.load (.local "t1")) (.load (.local "t2"))) (.load (.local "t3"))) (.load (.local "t4"))) false), (.ite (.cmp "icmpeq" (.load (.local "t5")) (.const .I "0")) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "1") false)]), (.checkNonnull (.local "c")), (.assign "t6" (.load (.field (.local "c") "spec.Cell" "j")) false), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "s0")) (.load (.local "s1"))) (.conv "l2i" (.load (.local "t6"))))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvTypesParamsKt#idB(B)B", params := [{ name := "x", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "x_1", ty := .I }], body := [(.assign "x_1" (.conv "ofByte" (.load (.local "x"))) false), (.ret (some (.conv "toByte" (.load (.local "x_1")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvTypesParamsKt#idC(C)C", params := [{ name := "x", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "x_1", ty := .I }], body := [(.assign "x_1" (.conv "ofChar" (.load (.local "x"))) false), (.ret (some (.conv "toChar" (.load (.local "x_1")))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvTypesParamsKt#idI(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.load (.local "x"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvTypesParamsKt#idJ(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.load (.local "x"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvTypesParamsKt#idS(S)S", params := [{ name := "x", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := false }, locals := [{ name := "x_1", ty := .I }], body := [(.assign "x_1" (.conv "ofShort" (.load (.local "x"))) false), (.ret (some (.conv "toShort" (.load (.local "x_1")))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvTypesParamsKt#idZ(Z)Z", params := [{ name := "x", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "x_1", ty := .I }], body := [(.assign "x_1" (.conv "ofBool" (.load (.local "x"))) false), (.ret (some (.conv "toBool" (.load (.local "x_1")))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvTypesParamsKt#isNeg(I)Z", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpge" (.load (.local "x")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvTypesParamsKt#lenOf([B)I", params := [{ name := "a", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.ret (some (.alen (.local "a"))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvTypesParamsKt#mixed(ZBSCIJ)I", params := [{ name := "z", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }, { name := "s", ty := .S, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "j", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "z_1", ty := .I }, { name := "b_1", ty := .I }, { name := "s_1", ty := .I }, { name := "c_1", ty := .I }, { name := "s0", ty := .I }, { name := "r", ty := .I }], body := [(.assign "z_1" (.conv "ofBool" (.load (.local "z"))) false), (.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.ite (.cmp "icmpeq" (.load (.local "z_1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.assign "r" (.load (.local "s0")) false), (.assign "r" (.binop "iadd" (.load (.local "r")) (.load (.local "b_1"))) false), (.assign "r" (.binop "iadd" (.load (.local "r")) (.load (.local "s_1"))) false), (.assign "r" (.binop "iadd" (.load (.local "r")) (.load (.local "c_1"))) false), (.assign "r" (.binop "iadd" (.load (.local "r")) (.load (.local "i"))) false), (.assign "r" (.binop "iadd" (.load (.local "r")) (.conv "l2i" (.load (.local "j")))) false), (.ret (some (.load (.local "r"))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvTypesParamsKt#narrowB(I)B", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "toByte" (.conv "i2b" (.load (.local "x"))))))], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvTypesParamsKt#narrowC(I)C", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "toChar" (.conv "i2c" (.load (.local "x"))))))], outlines := [] })

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvTypesParamsKt#narrowS(I)S", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "toShort" (.conv "i2s" (.load (.local "x"))))))], outlines := [] })

def «#method20» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvTypesParamsKt#notZ(Z)Z", params := [{ name := "x", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "x_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "x_1" (.conv "ofBool" (.load (.local "x"))) false), (.ite (.cmp "icmpne" (.load (.local "x_1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method21» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvTypesParamsKt#setAll(Lspec/Cell;I)V", params := [{ name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.cls "spec.Cell") }, { name := "s1", ty := .I }], body := [(.checkNonnull (.local "c")), (.assign "s0" (.load (.local "c")) false), (.ite (.cmp "icmpeq" (.binop "iand" (.load (.local "v")) (.const .I "1")) (.const .I "0")) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "1") false)]), (.checkNonnull (.local "s0")), (.store (.field (.local "s0") "spec.Cell" "z") (.load (.local "s1"))), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "b") (.conv "i2b" (.load (.local "v")))), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "s") (.conv "i2s" (.load (.local "v")))), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "c") (.conv "i2c" (.load (.local "v")))), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "i") (.load (.local "v"))), (.checkNonnull (.local "c")), (.store (.field (.local "c") "spec.Cell" "j") (.conv "i2l" (.load (.local "v")))), (.ret none)], outlines := [] })

def «#method22» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvTypesParamsKt#widenB(B)I", params := [{ name := "x", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x_1", ty := .I }], body := [(.assign "x_1" (.conv "ofByte" (.load (.local "x"))) false), (.ret (some (.load (.local "x_1"))))], outlines := [] })

def «#method23» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvTypesParamsKt#widenC(C)I", params := [{ name := "x", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x_1", ty := .I }], body := [(.assign "x_1" (.conv "ofChar" (.load (.local "x"))) false), (.ret (some (.load (.local "x_1"))))], outlines := [] })

def «#method24» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvTypesParamsKt#widenIJ(I)J", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2l" (.load (.local "x")))))], outlines := [] })

def «#method25» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvTypesParamsKt#widenS(S)I", params := [{ name := "x", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x_1", ty := .I }], body := [(.assign "x_1" (.conv "ofShort" (.load (.local "x"))) false), (.ret (some (.load (.local "x_1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19», «#method20», «#method21», «#method22», «#method23», «#method24», «#method25»]
  classes := [{ name := "spec.Cell", kind := "final", super := "java.lang.Object", fields := [{ name := "z", ty := .Z, isFinal := false, nullable := false, unsigned := false }, { name := "b", ty := .B, isFinal := false, nullable := false, unsigned := false }, { name := "s", ty := .S, isFinal := false, nullable := false, unsigned := false }, { name := "c", ty := .C, isFinal := false, nullable := false, unsigned := false }, { name := "i", ty := .I, isFinal := false, nullable := false, unsigned := false }, { name := "j", ty := .J, isFinal := false, nullable := false, unsigned := false }, { name := "a", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "6fabf437abe97cbd146f7f77a66b1c78c2e2341f15934384bf17217ff90963a5"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.TvTypesParamsKt#firstB([B)B", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvTypesParamsKt#firstC([C)C", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvTypesParamsKt#firstI([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvTypesParamsKt#firstJ([J)J", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvTypesParamsKt#firstOf(Lspec/Cell;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvTypesParamsKt#firstS([S)S", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvTypesParamsKt#firstZ([Z)Z", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvTypesParamsKt#getAll(Lspec/Cell;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvTypesParamsKt#idB(B)B", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvTypesParamsKt#idC(C)C", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvTypesParamsKt#idI(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvTypesParamsKt#idJ(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvTypesParamsKt#idS(S)S", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvTypesParamsKt#idZ(Z)Z", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvTypesParamsKt#isNeg(I)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvTypesParamsKt#lenOf([B)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvTypesParamsKt#mixed(ZBSCIJ)I", [], [(.inRange 0), (.inRange 1), (.inRange 2), (.inRange 3), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvTypesParamsKt#narrowB(I)B", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvTypesParamsKt#narrowC(I)C", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvTypesParamsKt#narrowS(I)S", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvTypesParamsKt#notZ(Z)Z", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvTypesParamsKt#setAll(Lspec/Cell;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvTypesParamsKt#widenB(B)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvTypesParamsKt#widenC(C)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvTypesParamsKt#widenIJ(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvTypesParamsKt#widenS(S)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
