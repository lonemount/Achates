import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JHolder#copyVToNew(I)V", params := [{ name := "this", ty := (.cls "review.JHolder"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .J) }, { name := "t2", ty := (.arr .J) }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "review.JHolder" "v")) false), (.checkNonnull (.local "t1")), (.assign "t2" (.call "java.util.Arrays#copyOf([JI)[J" [(.load (.local "t1")), (.load (.local "n"))] none)), (.checkNonnull (.local "this")), (.store (.field (.local "this") "review.JHolder" "v") (.load (.local "t2"))), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JHolder#crossFields(I)V", params := [{ name := "this", ty := (.cls "review.JHolder"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "review.JHolder" "w")) false), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "review.JHolder" "u")) false), (.checkNonnull (.local "t1")), (.checkNonnull (.local "t2")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "t1")), (.const .I "0"), (.load (.local "t2")), (.const .I "0"), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JHolder#fillThenRead(I)I", params := [{ name := "this", ty := (.cls "review.JHolder"), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "r", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "s0", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := (.arr .I) }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "review.JHolder" "w")) false), (.assign "r" (.load (.local "t1")) false), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "review.JHolder" "w")) false), (.checkNonnull (.local "t2")), (.call "java.util.Arrays#fill([II)V" [(.load (.local "t2")), (.load (.local "x"))] none), (.checkNonnull (.local "r")), (.ite (.cmp "icmple" (.alen (.local "r")) (.const .I "0")) [(.assign "s0" (.const .I "-1") false)] [(.checkNonnull (.local "r")), (.checkIndex (.local "r") (.const .I "0")), (.assign "t3" (.load (.elem (.local "r") (.const .I "0"))) false), (.checkNonnull (.local "this")), (.assign "t4" (.load (.field (.local "this") "review.JHolder" "w")) false), (.checkNonnull (.local "t4")), (.assign "s0" (.binop "iadd" (.load (.local "t3")) (.alen (.local "t4"))) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JHolder#shiftW(I)V", params := [{ name := "this", ty := (.cls "review.JHolder"), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }], body := [(.checkNonnull (.local "this")), (.assign "t1" (.load (.field (.local "this") "review.JHolder" "w")) false), (.checkNonnull (.local "this")), (.assign "t2" (.load (.field (.local "this") "review.JHolder" "w")) false), (.checkNonnull (.local "t1")), (.checkNonnull (.local "t2")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "t1")), (.const .I "0"), (.load (.local "t2")), (.const .I "1"), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JdkObjects#copyChain([I)[I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "c", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "d", ty := (.arr .I) }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.assign "t1" (.call "java.util.Arrays#copyOf([II)[I" [(.load (.local "a")), (.alen (.local "a"))] none)), (.assign "c" (.load (.local "t1")) false), (.checkNonnull (.local "c")), (.checkNonnull (.local "c")), (.assign "t2" (.call "java.util.Arrays#copyOf([II)[I" [(.load (.local "c")), (.binop "iadd" (.alen (.local "c")) (.const .I "2"))] none)), (.assign "d" (.load (.local "t2")) false), (.checkNonnull (.local "c")), (.call "java.util.Arrays#fill([II)V" [(.load (.local "c")), (.const .I "3")] none), (.ret (some (.load (.local "d"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JdkObjects#freshSelf(I)[I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "f", ty := (.arr .I) }], body := [(.checkNewsize (.const .I "4")), (.assign "t1" (.newarray (.arr .I) (.const .I "4")) false), (.assign "f" (.load (.local "t1")) false), (.checkNonnull (.local "f")), (.checkIndex (.local "f") (.const .I "0")), (.store (.elem (.local "f") (.const .I "0")) (.load (.local "n"))), (.checkNonnull (.local "f")), (.checkIndex (.local "f") (.const .I "3")), (.store (.elem (.local "f") (.const .I "3")) (.unop "ineg" (.load (.local "n")))), (.checkNonnull (.local "f")), (.checkNonnull (.local "f")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "f")), (.const .I "0"), (.load (.local "f")), (.const .I "1"), (.const .I "3")] none), (.ret (some (.load (.local "f"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JdkObjects#inSwitch([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.arr .I) }, { name := "s1", ty := .I }, { name := "s2", ty := (.arr .I) }, { name := "s3", ty := .I }, { name := "s4", ty := .I }, { name := "t1", ty := (.arr .I) }, { name := "t2", ty := .I }, { name := "t3", ty := .I }, { name := "t4", ty := .I }, { name := "s0_1", ty := .I }, { name := "t5", ty := .I }], body := [(.switch (.binop "iand" (.load (.local "k")) (.const .I "3")) [(["0"], [(.checkNonnull (.local "a")), (.call "java.util.Arrays#fill([II)V" [(.load (.local "a")), (.load (.local "k"))] none)]), (["1"], [(.checkNonnull (.local "a")), (.assign "s0" (.load (.local "a")) false), (.assign "s1" (.const .I "0") false), (.assign "s2" (.load (.local "a")) false), (.assign "s3" (.const .I "1") false), (.ite (.cmp "icmple" (.alen (.local "a")) (.const .I "0")) [(.assign "s4" (.const .I "0") false)] [(.checkNonnull (.local "a")), (.assign "s4" (.binop "isub" (.alen (.local "a")) (.const .I "1")) false)]), (.checkNonnull (.local "s0")), (.checkNonnull (.local "s2")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "s0")), (.load (.local "s1")), (.load (.local "s2")), (.load (.local "s3")), (.load (.local "s4"))] none)]), (["2"], [(.checkNonnull (.local "a")), (.assign "t1" (.call "java.util.Arrays#copyOf([II)[I" [(.load (.local "a")), (.const .I "3")] none)), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "2")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "2"))) false), (.ret (some (.load (.local "t2"))))])] [(.assign "t3" (.call "java.lang.Integer#bitCount(I)I" [(.load (.local "k"))] none)), (.assign "t4" (.call "java.lang.Math#max(II)I" [(.load (.local "k")), (.load (.local "t3"))] none)), (.ret (some (.load (.local "t4"))))]), (.checkNonnull (.local "a")), (.ite (.cmp "icmple" (.alen (.local "a")) (.const .I "0")) [(.assign "s0_1" (.const .I "-1") false)] [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t5" (.load (.elem (.local "a") (.const .I "0"))) false), (.assign "s0_1" (.load (.local "t5")) false)]), (.ret (some (.load (.local "s0_1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JdkObjects#loopShift([II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.loop 0 [(.ite (.cmp "icmpge" (.load (.local "i")) (.load (.local "n"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "a")), (.const .I "0"), (.load (.local "a")), (.const .I "1"), (.binop "isub" (.alen (.local "a")) (.const .I "1"))] none), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret none)], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JdkObjects#recShift([II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmple" (.load (.local "n")) (.const .I "0")) [(.ret none)] []), (.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "a")), (.const .I "1"), (.load (.local "a")), (.const .I "0"), (.binop "isub" (.alen (.local "a")) (.const .I "1"))] none), (.call "review.JdkObjects#recShift([II)V" [(.load (.local "a")), (.binop "isub" (.load (.local "n")) (.const .I "1"))] none), (.ret none)], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JdkObjects#replaceRow([[I[II)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "a")), (.assign "t1" (.call "java.util.Arrays#copyOf([II)[I" [(.load (.local "a")), (.load (.local "n"))] none)), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.store (.elem (.local "m") (.const .I "0")) (.load (.local "t1"))), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9»]
  classes := [{ name := "review.JHolder", kind := "final", super := "java.lang.Object", fields := [{ name := "w", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }, { name := "u", ty := (.arr .I), isFinal := false, nullable := false, unsigned := false }, { name := "v", ty := (.arr .J), isFinal := false, nullable := false, unsigned := false }], «sealed» := none }]
  constants := []
}

def sha256 : _root_.String := "97089b725356d8212e8714a292106cbe90508517c091e049a72b86f10222041a"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.JHolder#copyVToNew(I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.JHolder#crossFields(I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.JHolder#fillThenRead(I)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.JHolder#shiftW(I)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.JdkObjects#copyChain([I)[I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.JdkObjects#freshSelf(I)[I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.JdkObjects#inSwitch([II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.JdkObjects#loopShift([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.JdkObjects#recShift([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.JdkObjects#replaceRow([[I[II)V", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
