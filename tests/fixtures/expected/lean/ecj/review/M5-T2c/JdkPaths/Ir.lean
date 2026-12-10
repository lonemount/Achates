import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JdkPaths#boolTernaryFill([ZI)I", params := [{ name := "z", ty := (.arr .Z), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.arr .Z) }, { name := "s1", ty := .I }], body := [(.assign "s0" (.load (.local "z")) false), (.ite (.cmp "icmple" (.load (.local "x")) (.const .I "0")) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "1") false)]), (.checkNonnull (.local "s0")), (.call "java.util.Arrays#fill([ZZ)V" [(.load (.local "s0")), (.load (.local "s1"))] none), (.checkNonnull (.local "z")), (.ret (some (.alen (.local "z"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JdkPaths#copyIntoCopy([II)[I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "c", ty := (.arr .I) }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.assign "t1" (.call "java.util.Arrays#copyOf([II)[I" [(.load (.local "a")), (.binop "iadd" (.alen (.local "a")) (.const .I "1"))] none)), (.assign "c" (.load (.local "t1")) false), (.checkNonnull (.local "a")), (.checkNonnull (.local "c")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "a")), (.const .I "0"), (.load (.local "c")), (.const .I "1"), (.load (.local "k"))] none), (.ret (some (.load (.local "c"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JdkPaths#copyOfLen([II)[I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := (.arr .I), nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "a")), (.assign "t1" (.call "java.util.Arrays#copyOf([II)[I" [(.load (.local "a")), (.load (.local "n"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JdkPaths#copyOfNull(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "c", ty := (.arr .I) }], body := [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.assign "t2" (.call "java.util.Arrays#copyOf([II)[I" [(.load (.local "t1")), (.load (.local "n"))] none)), (.assign "c" (.load (.local "t2")) false), (.checkNonnull (.local "c")), (.ret (some (.alen (.local "c"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JdkPaths#copyRowToParam([[I[II)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.assign "t1" (.load (.elem (.local "m") (.const .I "0"))) false), (.checkNonnull (.local "t1")), (.checkNonnull (.local "d")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "t1")), (.const .I "0"), (.load (.local "d")), (.const .I "0"), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JdkPaths#copyThenWrite([I)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "c", ty := (.arr .I) }, { name := "s0", ty := .I }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.assign "t1" (.call "java.util.Arrays#copyOf([II)[I" [(.load (.local "a")), (.alen (.local "a"))] none)), (.assign "c" (.load (.local "t1")) false), (.checkNonnull (.local "c")), (.ite (.cmp "icmpgt" (.alen (.local "c")) (.const .I "0")) [(.checkNonnull (.local "c")), (.checkIndex (.local "c") (.const .I "0")), (.store (.elem (.local "c") (.const .I "0")) (.const .I "7"))] []), (.checkNonnull (.local "a")), (.ite (.cmp "icmple" (.alen (.local "a")) (.const .I "0")) [(.assign "s0" (.const .I "-1") false)] [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "0")), (.assign "t2" (.load (.elem (.local "a") (.const .I "0"))) false), (.assign "s0" (.load (.local "t2")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JdkPaths#divBeforeNull(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkDivisor (.load (.local "y"))), (.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.call "java.util.Arrays#fill([II)V" [(.load (.local "t1")), (.binop "idiv" (.load (.local "x")) (.load (.local "y")))] none), (.ret (some (.load (.local "x"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JdkPaths#fillBool([ZZ)V", params := [{ name := "z", ty := (.arr .Z), nullable := false, unsigned := false, kind := .ordinary }, { name := "f", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "f_1", ty := .I }], body := [(.assign "f_1" (.conv "ofBool" (.load (.local "f"))) false), (.checkNonnull (.local "z")), (.call "java.util.Arrays#fill([ZZ)V" [(.load (.local "z")), (.load (.local "f_1"))] none), (.ret none)], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JdkPaths#fillChar([CI)V", params := [{ name := "cs", ty := (.arr .C), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "cs")), (.call "java.util.Arrays#fill([CC)V" [(.load (.local "cs")), (.conv "i2c" (.load (.local "x")))] none), (.ret none)], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JdkPaths#fillNarrow([BI)V", params := [{ name := "b", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "b")), (.call "java.util.Arrays#fill([BB)V" [(.load (.local "b")), (.conv "i2b" (.load (.local "x")))] none), (.ret none)], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JdkPaths#fillRowThenRead([[II)I", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "r", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "s0", ty := .I }, { name := "t3", ty := .I }], body := [(.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.assign "t1" (.load (.elem (.local "m") (.const .I "0"))) false), (.assign "r" (.load (.local "t1")) false), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.assign "t2" (.load (.elem (.local "m") (.const .I "0"))) false), (.checkNonnull (.local "t2")), (.call "java.util.Arrays#fill([II)V" [(.load (.local "t2")), (.load (.local "v"))] none), (.checkNonnull (.local "r")), (.ite (.cmp "icmple" (.alen (.local "r")) (.const .I "0")) [(.assign "s0" (.const .I "-1") false)] [(.checkNonnull (.local "r")), (.checkIndex (.local "r") (.const .I "0")), (.assign "t3" (.load (.elem (.local "r") (.const .I "0"))) false), (.assign "s0" (.load (.local "t3")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JdkPaths#fillShortConst([S)V", params := [{ name := "s", ty := (.arr .S), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "s")), (.call "java.util.Arrays#fill([SS)V" [(.load (.local "s")), (.const .I "-2")] none), (.ret none)], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JdkPaths#nullFillDead(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.assign "t1" (.const (.arr .I) "null") false), (.checkNonnull (.local "t1")), (.call "java.util.Arrays#fill([II)V" [(.load (.local "t1")), (.load (.local "n"))] none), (.ret (some (.load (.local "n"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JdkPaths#readBeforeNull([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := (.arr .I) }], body := [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "t2" (.const (.arr .I) "null") false), (.checkNonnull (.local "t2")), (.call "java.util.Arrays#fill([II)V" [(.load (.local "t2")), (.load (.local "t1"))] none), (.ret (some (.load (.local "i"))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JdkPaths#rowSelf([[II)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }], body := [(.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.assign "t1" (.load (.elem (.local "m") (.const .I "0"))) false), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.assign "t2" (.load (.elem (.local "m") (.const .I "0"))) false), (.checkNonnull (.local "t1")), (.checkNonnull (.local "t2")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "t1")), (.const .I "0"), (.load (.local "t2")), (.const .I "1"), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JdkPaths#rowsDistinct([[JI)V", params := [{ name := "m", ty := (.arr (.arr .J)), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .J) }, { name := "t2", ty := (.arr .J) }], body := [(.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.assign "t1" (.load (.elem (.local "m") (.const .I "0"))) false), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "1")), (.assign "t2" (.load (.elem (.local "m") (.const .I "1"))) false), (.checkNonnull (.local "t1")), (.checkNonnull (.local "t2")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "t1")), (.const .I "0"), (.load (.local "t2")), (.const .I "0"), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JdkPaths#shiftDown([II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "a")), (.const .I "1"), (.load (.local "a")), (.const .I "0"), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JdkPaths#shiftUp([II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "a")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "a")), (.const .I "0"), (.load (.local "a")), (.const .I "1"), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JdkPaths#viaAlias([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b", ty := (.arr .I) }, { name := "s0", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "b" (.load (.local "a")) false), (.checkNonnull (.local "a")), (.checkNonnull (.local "b")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "a")), (.const .I "0"), (.load (.local "b")), (.const .I "1"), (.load (.local "n"))] none), (.checkNonnull (.local "a")), (.ite (.cmp "icmple" (.alen (.local "a")) (.const .I "1")) [(.assign "s0" (.const .I "-1") false)] [(.checkNonnull (.local "a")), (.checkIndex (.local "a") (.const .I "1")), (.assign "t1" (.load (.elem (.local "a") (.const .I "1"))) false), (.assign "s0" (.load (.local "t1")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "63fea786a7e4a99b1585c63a21683b7266899e89179e69b06a2773e13ecefe5a"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.JdkPaths#boolTernaryFill([ZI)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.JdkPaths#copyIntoCopy([II)[I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.JdkPaths#copyOfLen([II)[I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.JdkPaths#copyOfNull(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.JdkPaths#copyRowToParam([[I[II)V", [1], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.JdkPaths#copyThenWrite([I)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.JdkPaths#divBeforeNull(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.JdkPaths#fillBool([ZZ)V", [0], [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.JdkPaths#fillChar([CI)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.JdkPaths#fillNarrow([BI)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.JdkPaths#fillRowThenRead([[II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.JdkPaths#fillShortConst([S)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.JdkPaths#nullFillDead(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.JdkPaths#readBeforeNull([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.JdkPaths#rowSelf([[II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.JdkPaths#rowsDistinct([[JI)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.JdkPaths#shiftDown([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.JdkPaths#shiftUp([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.JdkPaths#viaAlias([II)I", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
