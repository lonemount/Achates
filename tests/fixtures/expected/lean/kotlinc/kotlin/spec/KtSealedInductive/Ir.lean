import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Add#<init>(II)V", params := [{ name := "this", ty := (.cls "spec.Add"), nullable := false, unsigned := false, kind := .ordinary }, { name := "l", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "r", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Add" "l") (.load (.local "l"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Add" "r") (.load (.local "r"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J", params := [{ name := "b", ty := (.cls "spec.Bin"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Add") }, { name := "t2", ty := .I }, { name := "t3", ty := (.cls "spec.Add") }, { name := "t4", ty := .I }, { name := "t5", ty := (.cls "spec.Mul") }, { name := "t6", ty := .J }, { name := "t7", ty := (.cls "spec.Mul") }, { name := "t8", ty := .J }], body := [(.checkNonnull (.local "b")), (.ite (.cmp "icmpne" (.test "spec.Add" (.load (.local "b"))) (.const .I "0")) [(.assign "t1" (.load (.local "b")) true), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "spec.Add" "l")) false), (.assign "t3" (.load (.local "b")) true), (.checkNonnull (.local "t3")), (.assign "t4" (.load (.field (.local "t3") "spec.Add" "r")) false), (.ret (some (.conv "i2l" (.binop "iadd" (.load (.local "t2")) (.load (.local "t4"))))))] []), (.ite (.cmp "icmpeq" (.test "spec.Mul" (.load (.local "b"))) (.const .I "0")) [(.ret (some (.const .J "0")))] []), (.assign "t5" (.load (.local "b")) true), (.checkNonnull (.local "t5")), (.assign "t6" (.load (.field (.local "t5") "spec.Mul" "l")) false), (.assign "t7" (.load (.local "b")) true), (.checkNonnull (.local "t7")), (.assign "t8" (.load (.field (.local "t7") "spec.Mul" "r")) false), (.ret (some (.binop "lmul" (.load (.local "t6")) (.load (.local "t8")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I", params := [{ name := "e", ty := (.cls "spec.Expr"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "e")), (.ite (.cmp "icmpeq" (.test "spec.Bin" (.load (.local "e"))) (.const .I "0")) [(.ret (some (.const .I "0")))] []), (.ite (.cmp "icmpeq" (.test "spec.Add" (.load (.local "e"))) (.const .I "0")) [(.ret (some (.const .I "2")))] []), (.ret (some (.const .I "1")))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtSealedInductiveKt#eval(Lspec/Expr;)J", params := [{ name := "e", ty := (.cls "spec.Expr"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Num") }, { name := "t2", ty := .I }, { name := "t3", ty := (.cls "spec.Add") }, { name := "t4", ty := .I }, { name := "t5", ty := (.cls "spec.Add") }, { name := "t6", ty := .I }, { name := "t7", ty := (.cls "spec.Mul") }, { name := "t8", ty := .J }, { name := "t9", ty := (.cls "spec.Mul") }, { name := "t10", ty := .J }], body := [(.checkNonnull (.local "e")), (.ite (.cmp "icmpne" (.test "spec.Num" (.load (.local "e"))) (.const .I "0")) [(.assign "t1" (.load (.local "e")) true), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "spec.Num" "v")) false), (.ret (some (.conv "i2l" (.load (.local "t2")))))] []), (.ite (.cmp "icmpne" (.test "spec.Add" (.load (.local "e"))) (.const .I "0")) [(.assign "t3" (.load (.local "e")) true), (.checkNonnull (.local "t3")), (.assign "t4" (.load (.field (.local "t3") "spec.Add" "l")) false), (.assign "t5" (.load (.local "e")) true), (.checkNonnull (.local "t5")), (.assign "t6" (.load (.field (.local "t5") "spec.Add" "r")) false), (.ret (some (.conv "i2l" (.binop "iadd" (.load (.local "t4")) (.load (.local "t6"))))))] []), (.ite (.cmp "icmpeq" (.test "spec.Mul" (.load (.local "e"))) (.const .I "0")) [(.ret (some (.const .J "0")))] []), (.assign "t7" (.load (.local "e")) true), (.checkNonnull (.local "t7")), (.assign "t8" (.load (.field (.local "t7") "spec.Mul" "l")) false), (.assign "t9" (.load (.local "e")) true), (.checkNonnull (.local "t9")), (.assign "t10" (.load (.field (.local "t9") "spec.Mul" "r")) false), (.ret (some (.binop "lmul" (.load (.local "t8")) (.load (.local "t10")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z", params := [{ name := "e", ty := (.cls "spec.Expr"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "e")), (.ret (some (.conv "toBool" (.test "spec.Add" (.load (.local "e"))))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z", params := [{ name := "e", ty := (.cls "spec.Expr"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "e")), (.ret (some (.conv "toBool" (.test "spec.Bin" (.load (.local "e"))))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z", params := [{ name := "e", ty := (.cls "spec.Expr"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "e")), (.ret (some (.conv "toBool" (.test "spec.Num" (.load (.local "e"))))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I", params := [{ name := "e", ty := (.cls "spec.Expr"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Add") }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "e")), (.ite (.cmp "icmpeq" (.test "spec.Add" (.load (.local "e"))) (.const .I "0")) [(.ret (some (.const .I "-1")))] []), (.assign "t1" (.load (.local "e")) true), (.checkNonnull (.local "t1")), (.assign "t2" (.load (.field (.local "t1") "spec.Add" "l")) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;", params := [{ name := "l", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "r", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Bin"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Add") }], body := [(.assign "t1" (.new "spec.Add") false), (.call "spec.Add#<init>(II)V" [(.load (.local "t1")), (.load (.local "l")), (.load (.local "r"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;", params := [{ name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Expr"), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Num") }], body := [(.assign "t1" (.new "spec.Num") false), (.call "spec.Num#<init>(I)V" [(.load (.local "t1")), (.load (.local "v"))] (some "exact")), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I", params := [{ name := "e", ty := (.cls "spec.Expr"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }, { name := "s1", ty := .I }], body := [(.checkNonnull (.local "e")), (.assign "t1" (.call "spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I" [(.load (.local "e"))] none)), (.assign "s0" (.load (.local "t1")) false), (.ite (.cmp "icmpeq" (.test "spec.Bin" (.load (.local "e"))) (.const .I "0")) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "10") false)]), (.ret (some (.binop "iadd" (.load (.local "s0")) (.load (.local "s1")))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;", params := [{ name := "a", ty := (.cls "spec.Add"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.cls "spec.Expr"), nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.ret (some (.load (.local "a"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Num#<init>(I)V", params := [{ name := "this", ty := (.cls "spec.Num"), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Num" "v") (.load (.local "v"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12»]
  classes := [{ name := "spec.Add", kind := "final", super := "spec.Bin", fields := [{ name := "l", ty := .I, isFinal := true, nullable := false, unsigned := false }, { name := "r", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Bin", kind := "abstract", super := "spec.Expr", fields := [], «sealed» := (some ["spec.Add", "spec.Mul"]) }, { name := "spec.Expr", kind := "abstract", super := "java.lang.Object", fields := [], «sealed» := (some ["spec.Bin", "spec.Num"]) }, { name := "spec.Mul", kind := "final", super := "spec.Bin", fields := [{ name := "l", ty := .J, isFinal := true, nullable := false, unsigned := false }, { name := "r", ty := .J, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }, { name := "spec.Num", kind := "final", super := "spec.Expr", fields := [{ name := "v", ty := .I, isFinal := true, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "24f1b13f3380f6f1d7a502cbb2a029244049fbe640263497f31de7de5a139da9"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.Add#<init>(II)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.KtSealedInductiveKt#binEval(Lspec/Bin;)J", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.KtSealedInductiveKt#binKind(Lspec/Expr;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.KtSealedInductiveKt#eval(Lspec/Expr;)J", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.KtSealedInductiveKt#isAdd(Lspec/Expr;)Z", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.KtSealedInductiveKt#isBin(Lspec/Expr;)Z", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.KtSealedInductiveKt#isNum(Lspec/Expr;)Z", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.KtSealedInductiveKt#leftOf(Lspec/Expr;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.KtSealedInductiveKt#mkAdd(II)Lspec/Bin;", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.KtSealedInductiveKt#mkNum(I)Lspec/Expr;", [], [.clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.KtSealedInductiveKt#passBin(Lspec/Expr;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.KtSealedInductiveKt#upcast(Lspec/Add;)Lspec/Expr;", [], [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom])]

  , [("spec.Num#<init>(I)V", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
