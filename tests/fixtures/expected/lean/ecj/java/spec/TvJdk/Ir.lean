import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#absI(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Math#abs(I)I" [(.load (.local "x"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#absJ(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "java.lang.Math#abs(J)J" [(.load (.local "x"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#arraycopyB([BI[BII)V", params := [{ name := "s", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "sp", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "dp", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "s")), (.checkNonnull (.local "d")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "s")), (.load (.local "sp")), (.load (.local "d")), (.load (.local "dp")), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#arraycopyC([CI[CII)V", params := [{ name := "s", ty := (.arr .C), nullable := false, unsigned := false, kind := .ordinary }, { name := "sp", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := (.arr .C), nullable := false, unsigned := false, kind := .ordinary }, { name := "dp", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "s")), (.checkNonnull (.local "d")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "s")), (.load (.local "sp")), (.load (.local "d")), (.load (.local "dp")), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#arraycopyI([II[III)V", params := [{ name := "s", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "sp", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "dp", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "s")), (.checkNonnull (.local "d")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "s")), (.load (.local "sp")), (.load (.local "d")), (.load (.local "dp")), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#arraycopyJ([JI[JII)V", params := [{ name := "s", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }, { name := "sp", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }, { name := "dp", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "s")), (.checkNonnull (.local "d")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "s")), (.load (.local "sp")), (.load (.local "d")), (.load (.local "dp")), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#arraycopyS([SI[SII)V", params := [{ name := "s", ty := (.arr .S), nullable := false, unsigned := false, kind := .ordinary }, { name := "sp", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := (.arr .S), nullable := false, unsigned := false, kind := .ordinary }, { name := "dp", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "s")), (.checkNonnull (.local "d")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "s")), (.load (.local "sp")), (.load (.local "d")), (.load (.local "dp")), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#arraycopyZ([ZI[ZII)V", params := [{ name := "s", ty := (.arr .Z), nullable := false, unsigned := false, kind := .ordinary }, { name := "sp", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := (.arr .Z), nullable := false, unsigned := false, kind := .ordinary }, { name := "dp", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "s")), (.checkNonnull (.local "d")), (.call "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V" [(.load (.local "s")), (.load (.local "sp")), (.load (.local "d")), (.load (.local "dp")), (.load (.local "n"))] none), (.ret none)], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#bitCountI(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#bitCount(I)I" [(.load (.local "x"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#bitCountJ(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#bitCount(J)I" [(.load (.local "x"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#copyOfAtB([BI)B", params := [{ name := "a", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .B) }, { name := "r", ty := (.arr .B) }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "t1" (.call "java.util.Arrays#copyOf([BI)[B" [(.load (.local "a")), (.load (.local "n"))] none)), (.assign "r" (.load (.local "t1")) false), (.checkNonnull (.local "r")), (.checkIndex (.local "r") (.const .I "0")), (.assign "t2" (.load (.elem (.local "r") (.const .I "0"))) false), (.ret (some (.conv "toByte" (.load (.local "t2")))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#copyOfAtC([CI)C", params := [{ name := "a", ty := (.arr .C), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .C, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .C) }, { name := "r", ty := (.arr .C) }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "t1" (.call "java.util.Arrays#copyOf([CI)[C" [(.load (.local "a")), (.load (.local "n"))] none)), (.assign "r" (.load (.local "t1")) false), (.checkNonnull (.local "r")), (.checkIndex (.local "r") (.const .I "0")), (.assign "t2" (.load (.elem (.local "r") (.const .I "0"))) false), (.ret (some (.conv "toChar" (.load (.local "t2")))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#copyOfAtI([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "r", ty := (.arr .I) }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "t1" (.call "java.util.Arrays#copyOf([II)[I" [(.load (.local "a")), (.load (.local "n"))] none)), (.assign "r" (.load (.local "t1")) false), (.checkNonnull (.local "r")), (.checkIndex (.local "r") (.const .I "0")), (.assign "t2" (.load (.elem (.local "r") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#copyOfAtJ([JI)J", params := [{ name := "a", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .J) }, { name := "r", ty := (.arr .J) }, { name := "t2", ty := .J }], body := [(.checkNonnull (.local "a")), (.assign "t1" (.call "java.util.Arrays#copyOf([JI)[J" [(.load (.local "a")), (.load (.local "n"))] none)), (.assign "r" (.load (.local "t1")) false), (.checkNonnull (.local "r")), (.checkIndex (.local "r") (.const .I "0")), (.assign "t2" (.load (.elem (.local "r") (.const .I "0"))) false), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#copyOfAtS([SI)S", params := [{ name := "a", ty := (.arr .S), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .S) }, { name := "r", ty := (.arr .S) }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "t1" (.call "java.util.Arrays#copyOf([SI)[S" [(.load (.local "a")), (.load (.local "n"))] none)), (.assign "r" (.load (.local "t1")) false), (.checkNonnull (.local "r")), (.checkIndex (.local "r") (.const .I "0")), (.assign "t2" (.load (.elem (.local "r") (.const .I "0"))) false), (.ret (some (.conv "toShort" (.load (.local "t2")))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#copyOfAtZ([ZI)Z", params := [{ name := "a", ty := (.arr .Z), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .Z) }, { name := "r", ty := (.arr .Z) }, { name := "t2", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "t1" (.call "java.util.Arrays#copyOf([ZI)[Z" [(.load (.local "a")), (.load (.local "n"))] none)), (.assign "r" (.load (.local "t1")) false), (.checkNonnull (.local "r")), (.checkIndex (.local "r") (.const .I "0")), (.assign "t2" (.load (.elem (.local "r") (.const .I "0"))) false), (.ret (some (.conv "toBool" (.load (.local "t2")))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#copyOfB([BI)I", params := [{ name := "a", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .B) }, { name := "r", ty := (.arr .B) }], body := [(.checkNonnull (.local "a")), (.assign "t1" (.call "java.util.Arrays#copyOf([BI)[B" [(.load (.local "a")), (.load (.local "n"))] none)), (.assign "r" (.load (.local "t1")) false), (.checkNonnull (.local "r")), (.ret (some (.alen (.local "r"))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#copyOfC([CI)I", params := [{ name := "a", ty := (.arr .C), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .C) }, { name := "r", ty := (.arr .C) }], body := [(.checkNonnull (.local "a")), (.assign "t1" (.call "java.util.Arrays#copyOf([CI)[C" [(.load (.local "a")), (.load (.local "n"))] none)), (.assign "r" (.load (.local "t1")) false), (.checkNonnull (.local "r")), (.ret (some (.alen (.local "r"))))], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#copyOfI([II)I", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .I) }, { name := "r", ty := (.arr .I) }], body := [(.checkNonnull (.local "a")), (.assign "t1" (.call "java.util.Arrays#copyOf([II)[I" [(.load (.local "a")), (.load (.local "n"))] none)), (.assign "r" (.load (.local "t1")) false), (.checkNonnull (.local "r")), (.ret (some (.alen (.local "r"))))], outlines := [] })

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#copyOfJ([JI)I", params := [{ name := "a", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .J) }, { name := "r", ty := (.arr .J) }], body := [(.checkNonnull (.local "a")), (.assign "t1" (.call "java.util.Arrays#copyOf([JI)[J" [(.load (.local "a")), (.load (.local "n"))] none)), (.assign "r" (.load (.local "t1")) false), (.checkNonnull (.local "r")), (.ret (some (.alen (.local "r"))))], outlines := [] })

def «#method20» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#copyOfS([SI)I", params := [{ name := "a", ty := (.arr .S), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .S) }, { name := "r", ty := (.arr .S) }], body := [(.checkNonnull (.local "a")), (.assign "t1" (.call "java.util.Arrays#copyOf([SI)[S" [(.load (.local "a")), (.load (.local "n"))] none)), (.assign "r" (.load (.local "t1")) false), (.checkNonnull (.local "r")), (.ret (some (.alen (.local "r"))))], outlines := [] })

def «#method21» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#copyOfZ([ZI)I", params := [{ name := "a", ty := (.arr .Z), nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := (.arr .Z) }, { name := "r", ty := (.arr .Z) }], body := [(.checkNonnull (.local "a")), (.assign "t1" (.call "java.util.Arrays#copyOf([ZI)[Z" [(.load (.local "a")), (.load (.local "n"))] none)), (.assign "r" (.load (.local "t1")) false), (.checkNonnull (.local "r")), (.ret (some (.alen (.local "r"))))], outlines := [] })

def «#method22» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#fillAllB([BB)V", params := [{ name := "a", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "v_1", ty := .I }], body := [(.assign "v_1" (.conv "ofByte" (.load (.local "v"))) false), (.checkNonnull (.local "a")), (.call "java.util.Arrays#fill([BB)V" [(.load (.local "a")), (.load (.local "v_1"))] none), (.ret none)], outlines := [] })

def «#method23» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#fillAllC([CC)V", params := [{ name := "a", ty := (.arr .C), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "v_1", ty := .I }], body := [(.assign "v_1" (.conv "ofChar" (.load (.local "v"))) false), (.checkNonnull (.local "a")), (.call "java.util.Arrays#fill([CC)V" [(.load (.local "a")), (.load (.local "v_1"))] none), (.ret none)], outlines := [] })

def «#method24» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#fillAllI([II)V", params := [{ name := "a", ty := (.arr .I), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.call "java.util.Arrays#fill([II)V" [(.load (.local "a")), (.load (.local "v"))] none), (.ret none)], outlines := [] })

def «#method25» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#fillAllJ([JJ)V", params := [{ name := "a", ty := (.arr .J), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.call "java.util.Arrays#fill([JJ)V" [(.load (.local "a")), (.load (.local "v"))] none), (.ret none)], outlines := [] })

def «#method26» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#fillAllS([SS)V", params := [{ name := "a", ty := (.arr .S), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "v_1", ty := .I }], body := [(.assign "v_1" (.conv "ofShort" (.load (.local "v"))) false), (.checkNonnull (.local "a")), (.call "java.util.Arrays#fill([SS)V" [(.load (.local "a")), (.load (.local "v_1"))] none), (.ret none)], outlines := [] })

def «#method27» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#fillAllZ([ZZ)V", params := [{ name := "a", ty := (.arr .Z), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "v_1", ty := .I }], body := [(.assign "v_1" (.conv "ofBool" (.load (.local "v"))) false), (.checkNonnull (.local "a")), (.call "java.util.Arrays#fill([ZZ)V" [(.load (.local "a")), (.load (.local "v_1"))] none), (.ret none)], outlines := [] })

def «#method28» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.TvJdk#fillRangeB([BIIB)V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.util.Arrays#fill([BIIB)V") }])

def «#method29» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.TvJdk#fillRangeC([CIIC)V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.util.Arrays#fill([CIIC)V") }])

def «#method30» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.TvJdk#fillRangeI([IIII)V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.util.Arrays#fill([IIII)V") }])

def «#method31» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.TvJdk#fillRangeJ([JIIJ)V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.util.Arrays#fill([JIIJ)V") }])

def «#method32» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.TvJdk#fillRangeS([SIIS)V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.util.Arrays#fill([SIIS)V") }])

def «#method33» : _root_.Sem.Ir.MethodRecord :=
  (.refused "spec.TvJdk#fillRangeZ([ZIIZ)V" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.util.Arrays#fill([ZIIZ)V") }])

def «#method34» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#maxI(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Math#max(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method35» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#maxJ(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "java.lang.Math#max(JJ)J" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method36» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#minI(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Math#min(II)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method37» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#minJ(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "java.lang.Math#min(JJ)J" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method38» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#nlzI(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#numberOfLeadingZeros(I)I" [(.load (.local "x"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method39» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#nlzJ(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#numberOfLeadingZeros(J)I" [(.load (.local "x"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method40» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#ntzI(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#numberOfTrailingZeros(I)I" [(.load (.local "x"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method41» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#ntzJ(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Long#numberOfTrailingZeros(J)I" [(.load (.local "x"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method42» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#rotlI(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#rotateLeft(II)I" [(.load (.local "x")), (.load (.local "d"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method43» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#rotlJ(JI)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "java.lang.Long#rotateLeft(JI)J" [(.load (.local "x")), (.load (.local "d"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method44» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#rotrI(II)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Integer#rotateRight(II)I" [(.load (.local "x")), (.load (.local "d"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method45» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.TvJdk#rotrJ(JI)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "java.lang.Long#rotateRight(JI)J" [(.load (.local "x")), (.load (.local "d"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19», «#method20», «#method21», «#method22», «#method23», «#method24», «#method25», «#method26», «#method27», «#method28», «#method29», «#method30», «#method31», «#method32», «#method33», «#method34», «#method35», «#method36», «#method37», «#method38», «#method39», «#method40», «#method41», «#method42», «#method43», «#method44», «#method45»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "2dac81ddd7861f993c4c982ba071a1a6404a223d255a0453a66ec122ec2f8635"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.TvJdk#absI(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#absJ(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#arraycopyB([BI[BII)V", [2], [(.nonnull 0), (.nonnull 2), (.unshared 0), (.unshared 2), (.disjoint 0 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#arraycopyC([CI[CII)V", [2], [(.nonnull 0), (.nonnull 2), (.unshared 0), (.unshared 2), (.disjoint 0 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#arraycopyI([II[III)V", [2], [(.nonnull 0), (.nonnull 2), (.unshared 0), (.unshared 2), (.disjoint 0 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#arraycopyJ([JI[JII)V", [2], [(.nonnull 0), (.nonnull 2), (.unshared 0), (.unshared 2), (.disjoint 0 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#arraycopyS([SI[SII)V", [2], [(.nonnull 0), (.nonnull 2), (.unshared 0), (.unshared 2), (.disjoint 0 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#arraycopyZ([ZI[ZII)V", [2], [(.nonnull 0), (.nonnull 2), (.unshared 0), (.unshared 2), (.disjoint 0 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#bitCountI(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#bitCountJ(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#copyOfAtB([BI)B", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#copyOfAtC([CI)C", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#copyOfAtI([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#copyOfAtJ([JI)J", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#copyOfAtS([SI)S", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#copyOfAtZ([ZI)Z", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#copyOfB([BI)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#copyOfC([CI)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#copyOfI([II)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#copyOfJ([JI)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#copyOfS([SI)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#copyOfZ([ZI)I", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#fillAllB([BB)V", [0], [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#fillAllC([CC)V", [0], [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#fillAllI([II)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#fillAllJ([JJ)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#fillAllS([SS)V", [0], [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#fillAllZ([ZZ)V", [0], [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#maxI(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#maxJ(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#minI(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#minJ(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#nlzI(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#nlzJ(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#ntzI(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#ntzJ(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#rotlI(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#rotlJ(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#rotrI(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.TvJdk#rotrJ(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
