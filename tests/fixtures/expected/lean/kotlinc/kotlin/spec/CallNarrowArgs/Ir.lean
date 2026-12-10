import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowArgsKt#fromArray([B[S[CI)I", params := [{ name := "bs", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "ss", ty := (.arr .S), nullable := false, unsigned := false, kind := .ordinary }, { name := "cs", ty := (.arr .C), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }, { name := "t5", ty := .I }, { name := "t6", ty := .I }, { name := "t7", ty := .I }, { name := "t8", ty := .I }], body := [(.checkNonnull (.local "bs")), (.checkNonnull (.local "ss")), (.checkNonnull (.local "cs")), (.checkNonnull (.local "bs")), (.checkIndex (.local "bs") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "bs") (.load (.local "i")))) false), (.checkNonnull (.local "bs")), (.checkIndex (.local "bs") (.binop "iadd" (.load (.local "i")) (.const .I "1"))), (.assign "t2" (.load (.elem (.local "bs") (.binop "iadd" (.load (.local "i")) (.const .I "1")))) false), (.assign "t3" (.call "spec.CallNarrowArgsKt#sumB(BB)I" [(.load (.local "t1")), (.load (.local "t2"))] none)), (.checkNonnull (.local "ss")), (.checkIndex (.local "ss") (.load (.local "i"))), (.assign "t4" (.load (.elem (.local "ss") (.load (.local "i")))) false), (.checkNonnull (.local "ss")), (.checkIndex (.local "ss") (.binop "iadd" (.load (.local "i")) (.const .I "1"))), (.assign "t5" (.load (.elem (.local "ss") (.binop "iadd" (.load (.local "i")) (.const .I "1")))) false), (.assign "t6" (.call "spec.CallNarrowArgsKt#sumS(SS)I" [(.load (.local "t4")), (.load (.local "t5"))] none)), (.checkNonnull (.local "cs")), (.checkIndex (.local "cs") (.load (.local "i"))), (.assign "t7" (.load (.elem (.local "cs") (.load (.local "i")))) false), (.assign "t8" (.call "spec.CallNarrowArgsKt#useC(C)I" [(.load (.local "t7"))] none)), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "t3")) (.load (.local "t6"))) (.load (.local "t8")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowArgsKt#fromCall(B)I", params := [{ name := "a", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.assign "t1" (.call "spec.CallNarrowArgsKt#inc(B)B" [(.load (.local "a_1"))] none)), (.assign "t2" (.call "spec.CallNarrowArgsKt#sumB(BB)I" [(.load (.local "t1")), (.load (.local "a_1"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowArgsKt#fromConst()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "t1" (.call "spec.CallNarrowArgsKt#sumB(BB)I" [(.const .I "100"), (.const .I "-100")] none)), (.assign "t2" (.call "spec.CallNarrowArgsKt#sumS(SS)I" [(.const .I "30000"), (.const .I "-2")] none)), (.assign "t3" (.call "spec.CallNarrowArgsKt#useC(C)I" [(.const .I "120")] none)), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "t1")) (.load (.local "t2"))) (.load (.local "t3")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowArgsKt#fromConv(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "t1" (.call "spec.CallNarrowArgsKt#sumB(BB)I" [(.conv "i2b" (.load (.local "x"))), (.conv "i2b" (.binop "ishr" (.load (.local "x")) (.const .I "3")))] none)), (.assign "t2" (.call "spec.CallNarrowArgsKt#sumS(SS)I" [(.conv "i2s" (.load (.local "x"))), (.conv "i2s" (.binop "ishr" (.load (.local "x")) (.const .I "9")))] none)), (.assign "t3" (.call "spec.CallNarrowArgsKt#useC(C)I" [(.conv "i2c" (.load (.local "x")))] none)), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "t1")) (.load (.local "t2"))) (.load (.local "t3")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I", params := [{ name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }, { name := "t5", ty := .I }, { name := "t6", ty := .I }, { name := "t7", ty := .I }, { name := "t8", ty := .I }], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.assign "t1" (.load (.field (.local "c") "spec.Cell" "b")) false), (.checkNonnull (.local "c")), (.assign "t2" (.load (.field (.local "c") "spec.Cell" "b")) false), (.assign "t3" (.call "spec.CallNarrowArgsKt#sumB(BB)I" [(.load (.local "t1")), (.load (.local "t2"))] none)), (.checkNonnull (.local "c")), (.assign "t4" (.load (.field (.local "c") "spec.Cell" "s")) false), (.checkNonnull (.local "c")), (.assign "t5" (.load (.field (.local "c") "spec.Cell" "b")) false), (.assign "t6" (.call "spec.CallNarrowArgsKt#sumS(SS)I" [(.load (.local "t4")), (.conv "i2s" (.load (.local "t5")))] none)), (.checkNonnull (.local "c")), (.assign "t7" (.load (.field (.local "c") "spec.Cell" "c")) false), (.assign "t8" (.call "spec.CallNarrowArgsKt#useC(C)I" [(.load (.local "t7"))] none)), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "t3")) (.load (.local "t6"))) (.load (.local "t8")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowArgsKt#fromLocals(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t", ty := .I }, { name := "u", ty := .I }, { name := "k", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "t" (.conv "i2b" (.load (.local "x"))) false), (.assign "u" (.conv "i2s" (.binop "imul" (.load (.local "t")) (.const .I "3"))) false), (.assign "k" (.conv "i2c" (.binop "iadd" (.load (.local "x")) (.load (.local "u")))) false), (.assign "t1" (.call "spec.CallNarrowArgsKt#sumB(BB)I" [(.load (.local "t")), (.load (.local "t"))] none)), (.assign "t2" (.call "spec.CallNarrowArgsKt#sumS(SS)I" [(.load (.local "u")), (.conv "i2s" (.load (.local "t")))] none)), (.assign "t3" (.call "spec.CallNarrowArgsKt#useC(C)I" [(.load (.local "k"))] none)), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "t1")) (.load (.local "t2"))) (.load (.local "t3")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowArgsKt#fromParam(BBSC)I", params := [{ name := "a", ty := .B, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }, { name := "s", ty := .S, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "s_1", ty := .I }, { name := "c_1", ty := .I }, { name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.assign "t1" (.call "spec.CallNarrowArgsKt#sumB(BB)I" [(.load (.local "a_1")), (.load (.local "b_1"))] none)), (.assign "t2" (.call "spec.CallNarrowArgsKt#sumS(SS)I" [(.load (.local "s_1")), (.load (.local "s_1"))] none)), (.assign "t3" (.call "spec.CallNarrowArgsKt#useC(C)I" [(.load (.local "c_1"))] none)), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "t1")) (.load (.local "t2"))) (.load (.local "t3")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowArgsKt#fromTernary(ZBB)I", params := [{ name := "f", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .B, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "f_1", ty := .I }, { name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "s0", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "f_1" (.conv "ofBool" (.load (.local "f"))) false), (.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.ite (.cmp "icmpeq" (.load (.local "f_1")) (.const .I "0")) [(.assign "s0" (.load (.local "b_1")) false)] [(.assign "s0" (.load (.local "a_1")) false)]), (.assign "t1" (.call "spec.CallNarrowArgsKt#sumB(BB)I" [(.load (.local "s0")), (.load (.local "a_1"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowArgsKt#fromWiden(BB)I", params := [{ name := "a", ty := .B, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "t1" (.call "spec.CallNarrowArgsKt#sumS(SS)I" [(.conv "i2s" (.load (.local "a_1"))), (.conv "i2s" (.load (.local "b_1")))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowArgsKt#inc(B)B", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.ret (some (.conv "toByte" (.conv "i2b" (.binop "iadd" (.load (.local "b_1")) (.const .I "1"))))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowArgsKt#make(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.cls "spec.Cell") }, { name := "t2", ty := .I }], body := [(.assign "t1" (.new "spec.Cell") false), (.call "spec.Cell#<init>(BSC)V" [(.load (.local "t1")), (.conv "i2b" (.load (.local "x"))), (.conv "i2s" (.binop "imul" (.load (.local "x")) (.const .I "300"))), (.conv "i2c" (.binop "imul" (.load (.local "x")) (.const .I "7000")))] (some "exact")), (.checkNonnull (.local "t1")), (.assign "t2" (.call "spec.Cell#sum()I" [(.load (.local "t1"))] (some "exact"))), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V", params := [{ name := "c", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.call "spec.Cell#set(BSC)V" [(.load (.local "c")), (.conv "i2b" (.load (.local "x"))), (.conv "i2s" (.load (.local "x"))), (.conv "i2c" (.load (.local "x")))] (some "exact")), (.ret none)], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowArgsKt#sumB(BB)I", params := [{ name := "a", ty := .B, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }], body := [(.assign "a_1" (.conv "ofByte" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.ret (some (.binop "iadd" (.load (.local "a_1")) (.load (.local "b_1")))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowArgsKt#sumS(SS)I", params := [{ name := "a", ty := .S, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }], body := [(.assign "a_1" (.conv "ofShort" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofShort" (.load (.local "b"))) false), (.ret (some (.binop "imul" (.load (.local "a_1")) (.load (.local "b_1")))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallNarrowArgsKt#useC(C)I", params := [{ name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.ret (some (.load (.local "c_1"))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Cell#<init>(BSC)V", params := [{ name := "this", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }, { name := "s", ty := .S, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }, { name := "s_1", ty := .I }, { name := "c_1", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Cell" "b") (.load (.local "b_1"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Cell" "s") (.load (.local "s_1"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Cell" "c") (.load (.local "c_1"))), (.ret none)], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Cell#set(BSC)V", params := [{ name := "this", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }, { name := "s", ty := .S, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }, { name := "s_1", ty := .I }, { name := "c_1", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Cell" "b") (.load (.local "b_1"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Cell" "s") (.load (.local "s_1"))), (.checkNonnull (.local "this")), (.store (.field (.local "this") "spec.Cell" "c") (.load (.local "c_1"))), (.ret none)], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.Cell#sum()I", params := [{ name := "this", ty := (.cls "spec.Cell"), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "spec.Cell" "b")) false), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "spec.Cell" "s")) false), (.checkNonnull (.local "this")), (.assign "t3" (.load (.field (.local "this") "spec.Cell" "c")) false), (.ret (some (.binop "iadd" (.binop "iadd" (.load (.local "t1")) (.load (.local "t2"))) (.load (.local "t3")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17»]
  classes := [{ name := "spec.Cell", kind := "final", super := "java.lang.Object", fields := [{ name := "b", ty := .B, isFinal := false, nullable := false, unsigned := false }, { name := "s", ty := .S, isFinal := false, nullable := false, unsigned := false }, { name := "c", ty := .C, isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "3b9ae376c35a687712dc8b561c1e0bbd63e37483860a4b38351b5ca3a9c3c16b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.CallNarrowArgsKt#fromArray([B[S[CI)I", [], [(.nonnull 0), (.nonnull 1), (.nonnull 2), (.unshared 0), (.unshared 1), (.unshared 2), (.disjoint 0 1), (.disjoint 0 2), (.disjoint 1 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowArgsKt#fromCall(B)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowArgsKt#fromConst()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowArgsKt#fromConv(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowArgsKt#fromField(Lspec/Cell;)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowArgsKt#fromLocals(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowArgsKt#fromParam(BBSC)I", [], [(.inRange 0), (.inRange 1), (.inRange 2), (.inRange 3), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowArgsKt#fromTernary(ZBB)I", [], [(.inRange 0), (.inRange 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowArgsKt#fromWiden(BB)I", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowArgsKt#inc(B)B", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowArgsKt#make(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowArgsKt#setAll(Lspec/Cell;I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowArgsKt#sumB(BB)I", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowArgsKt#sumS(SS)I", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallNarrowArgsKt#useC(C)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Cell#<init>(BSC)V", [], [(.inRange 1), (.inRange 2), (.inRange 3), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Cell#set(BSC)V", [0], [(.nonnull 0), (.unshared 0), (.inRange 1), (.inRange 2), (.inRange 3), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.Cell#sum()I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
