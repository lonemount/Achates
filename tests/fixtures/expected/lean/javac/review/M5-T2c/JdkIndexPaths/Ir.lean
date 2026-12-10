import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JdkIndexPaths#copyAcrossLevels([[[II)V", params := [{ name := "c", ty := (.arr (.arr (.arr .I))), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := (.arr (.arr .I)) }, { name := "t4", ty := (.arr .I) }], body := [(.checkNonnull (.local "c")), (.checkIndex (.local "c") (.const .I "0")), (.assign "t1" (.load (.elem (.local "c") (.const .I "0"))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "0"))) false), (.checkNonnull (.local "c")), (.checkIndex (.local "c") (.const .I "0")), (.assign "t3" (.load (.elem (.local "c") (.const .I "0"))) false), (.checkNonnull (.local "t3")), (.checkIndex (.local "t3") (.const .I "1")), (.assign "t4" (.load (.elem (.local "t3") (.const .I "1"))) false), (.checkNonnull (.local "t2")), (.checkNonnull (.local "t4")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "t2")), (.const .I "0"), (.load (.local "t4")), (.const .I "0"), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JdkIndexPaths#copyOfRowIntoRow([[II)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }, { name := "t3", ty := (.arr .I) }], body := [(.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.assign "t1" (.load (.elem (.local "m") (.const .I "0"))) false), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "0")), (.assign "t2" (.load (.elem (.local "m") (.const .I "0"))) false), (.checkNonnull (.local "t2")), (.checkNonnull (.local "t1")), (.assign "t3" (.call "java.util.Arrays#copyOf([II)[I" [(.load (.local "t1")), (.binop "iadd" (.alen (.local "t2")) (.binop "iand" (.load (.local "n")) (.const .I "3")))] none)), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.const .I "1")), (.store (.elem (.local "m") (.const .I "1")) (.load (.local "t3"))), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JdkIndexPaths#copyToSameDeep([[[JI)V", params := [{ name := "c", ty := (.arr (.arr (.arr .J))), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .J)) }, { name := "t2", ty := (.arr .J) }, { name := "t3", ty := (.arr (.arr .J)) }, { name := "t4", ty := (.arr .J) }], body := [(.checkNonnull (.local "c")), (.checkIndex (.local "c") (.const .I "1")), (.assign "t1" (.load (.elem (.local "c") (.const .I "1"))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "0")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "0"))) false), (.checkNonnull (.local "c")), (.checkIndex (.local "c") (.const .I "1")), (.assign "t3" (.load (.elem (.local "c") (.const .I "1"))) false), (.checkNonnull (.local "t3")), (.checkIndex (.local "t3") (.const .I "0")), (.assign "t4" (.load (.elem (.local "t3") (.const .I "0"))) false), (.checkNonnull (.local "t2")), (.checkNonnull (.local "t4")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "t2")), (.const .I "0"), (.load (.local "t4")), (.const .I "2"), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JdkIndexPaths#fillAlenRow([[I[II)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkNonnull (.local "a")), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.binop "iand" (.alen (.local "a")) (.const .I "1"))), (.assign "t1" (.load (.elem (.local "m") (.binop "iand" (.alen (.local "a")) (.const .I "1")))) false), (.checkNonnull (.local "t1")), (.call "java.util.Arrays#fill([II)V" [(.load (.local "t1")), (.load (.local "v"))] none), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JdkIndexPaths#fillDivRow([[IIII)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }], body := [(.checkDivisor (.load (.local "k"))), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.binop "idiv" (.load (.local "i")) (.load (.local "k")))), (.assign "t1" (.load (.elem (.local "m") (.binop "idiv" (.load (.local "i")) (.load (.local "k"))))) false), (.checkNonnull (.local "t1")), (.call "java.util.Arrays#fill([II)V" [(.load (.local "t1")), (.load (.local "v"))] none), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JdkIndexPaths#fillNestedRow([[[II)V", params := [{ name := "c", ty := (.arr (.arr (.arr .I))), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr (.arr .I)) }, { name := "t2", ty := (.arr .I) }], body := [(.checkNonnull (.local "c")), (.checkIndex (.local "c") (.const .I "0")), (.assign "t1" (.load (.elem (.local "c") (.const .I "0"))) false), (.checkNonnull (.local "t1")), (.checkIndex (.local "t1") (.const .I "1")), (.assign "t2" (.load (.elem (.local "t1") (.const .I "1"))) false), (.checkNonnull (.local "t2")), (.call "java.util.Arrays#fill([II)V" [(.load (.local "t2")), (.load (.local "v"))] none), (.ret none)], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.JdkIndexPaths#selfDivRow([[IIII)V", params := [{ name := "m", ty := (.arr (.arr .I)), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "t2", ty := (.arr .I) }], body := [(.checkDivisor (.load (.local "k"))), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.binop "idiv" (.load (.local "i")) (.load (.local "k")))), (.assign "t1" (.load (.elem (.local "m") (.binop "idiv" (.load (.local "i")) (.load (.local "k"))))) false), (.checkDivisor (.load (.local "k"))), (.checkNonnull (.local "m")), (.checkIndex (.local "m") (.binop "idiv" (.load (.local "i")) (.load (.local "k")))), (.assign "t2" (.load (.elem (.local "m") (.binop "idiv" (.load (.local "i")) (.load (.local "k"))))) false), (.checkNonnull (.local "t1")), (.checkNonnull (.local "t2")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "t1")), (.const .I "0"), (.load (.local "t2")), (.const .I "1"), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "15bb4a0bbbc919c1a92d6f9fb26abe44dcfc6356b1fdc0aad7b4cbcb73480d38"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.JdkIndexPaths#copyAcrossLevels([[[II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.JdkIndexPaths#copyOfRowIntoRow([[II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.JdkIndexPaths#copyToSameDeep([[[JI)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.JdkIndexPaths#fillAlenRow([[I[II)V", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.JdkIndexPaths#fillDivRow([[IIII)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.JdkIndexPaths#fillNestedRow([[[II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("review.JdkIndexPaths#selfDivRow([[IIII)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
