import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkNarrowArgs#fillBCast([BI)V", params := [{ name := "a", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.call "java.util.Arrays#fill([BB)V" [(.load (.local "a")), (.conv "i2b" (.load (.local "x")))] none), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkNarrowArgs#fillBConst([B)V", params := [{ name := "a", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.call "java.util.Arrays#fill([BB)V" [(.load (.local "a")), (.const .I "-5")] none), (.ret none)], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkNarrowArgs#fillBFromArray([B[BI)V", params := [{ name := "a", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "src", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "i", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.checkNonnull (.local "src")), (.checkIndex (.local "src") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "src") (.load (.local "i")))) false), (.checkNonnull (.local "a")), (.call "java.util.Arrays#fill([BB)V" [(.load (.local "a")), (.load (.local "t1"))] none), (.ret none)], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkNarrowArgs#fillBFromCall([BB)V", params := [{ name := "a", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "v_1", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "v_1" (.conv "ofByte" (.load (.local "v"))) false), (.assign "t1" (.call "spec.JdkNarrowArgs#inc(B)B" [(.load (.local "v_1"))] none)), (.checkNonnull (.local "a")), (.call "java.util.Arrays#fill([BB)V" [(.load (.local "a")), (.load (.local "t1"))] none), (.ret none)], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkNarrowArgs#fillBLocal([BI)V", params := [{ name := "a", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "t", ty := .I }], body := [(.assign "t" (.conv "i2b" (.binop "imul" (.load (.local "x")) (.const .I "3"))) false), (.checkNonnull (.local "a")), (.call "java.util.Arrays#fill([BB)V" [(.load (.local "a")), (.load (.local "t"))] none), (.ret none)], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkNarrowArgs#fillBParam([BB)V", params := [{ name := "a", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "v_1", ty := .I }], body := [(.assign "v_1" (.conv "ofByte" (.load (.local "v"))) false), (.checkNonnull (.local "a")), (.call "java.util.Arrays#fill([BB)V" [(.load (.local "a")), (.load (.local "v_1"))] none), (.ret none)], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkNarrowArgs#fillBTernary([BZBB)V", params := [{ name := "a", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "f", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .B, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "f_1", ty := .I }, { name := "x_1", ty := .I }, { name := "y_1", ty := .I }, { name := "s0", ty := (.arr .B) }, { name := "s1", ty := .I }], body := [(.assign "f_1" (.conv "ofBool" (.load (.local "f"))) false), (.assign "x_1" (.conv "ofByte" (.load (.local "x"))) false), (.assign "y_1" (.conv "ofByte" (.load (.local "y"))) false), (.assign "s0" (.load (.local "a")) false), (.ite (.cmp "icmpeq" (.load (.local "f_1")) (.const .I "0")) [(.assign "s1" (.load (.local "y_1")) false)] [(.assign "s1" (.load (.local "x_1")) false)]), (.checkNonnull (.local "s0")), (.call "java.util.Arrays#fill([BB)V" [(.load (.local "s0")), (.load (.local "s1"))] none), (.ret none)], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkNarrowArgs#fillCCast([CI)V", params := [{ name := "a", ty := (.arr .C), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.call "java.util.Arrays#fill([CC)V" [(.load (.local "a")), (.conv "i2c" (.load (.local "x")))] none), (.ret none)], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkNarrowArgs#fillCParam([CC)V", params := [{ name := "a", ty := (.arr .C), nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.checkNonnull (.local "a")), (.call "java.util.Arrays#fill([CC)V" [(.load (.local "a")), (.load (.local "c_1"))] none), (.ret none)], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkNarrowArgs#fillCPlusOne([CC)V", params := [{ name := "a", ty := (.arr .C), nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .C, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }], body := [(.assign "c_1" (.conv "ofChar" (.load (.local "c"))) false), (.checkNonnull (.local "a")), (.call "java.util.Arrays#fill([CC)V" [(.load (.local "a")), (.conv "i2c" (.binop "iadd" (.load (.local "c_1")) (.const .I "1")))] none), (.ret none)], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkNarrowArgs#fillSCast([SI)V", params := [{ name := "a", ty := (.arr .S), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [], body := [(.checkNonnull (.local "a")), (.call "java.util.Arrays#fill([SS)V" [(.load (.local "a")), (.conv "i2s" (.load (.local "x")))] none), (.ret none)], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkNarrowArgs#fillSFromByte([SB)V", params := [{ name := "a", ty := (.arr .S), nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.checkNonnull (.local "a")), (.call "java.util.Arrays#fill([SS)V" [(.load (.local "a")), (.conv "i2s" (.load (.local "b_1")))] none), (.ret none)], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkNarrowArgs#fillSParam([SS)V", params := [{ name := "a", ty := (.arr .S), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "v_1", ty := .I }], body := [(.assign "v_1" (.conv "ofShort" (.load (.local "v"))) false), (.checkNonnull (.local "a")), (.call "java.util.Arrays#fill([SS)V" [(.load (.local "a")), (.load (.local "v_1"))] none), (.ret none)], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkNarrowArgs#fillZAnd([ZZZ)V", params := [{ name := "a", ty := (.arr .Z), nullable := false, unsigned := false, kind := .ordinary }, { name := "p", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "q", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "p_1", ty := .I }, { name := "q_1", ty := .I }, { name := "s0", ty := (.arr .Z) }, { name := "s1", ty := .I }], body := [(.assign "p_1" (.conv "ofBool" (.load (.local "p"))) false), (.assign "q_1" (.conv "ofBool" (.load (.local "q"))) false), (.block 0 [(.assign "s0" (.load (.local "a")) false), (.ite (.cmp "icmpne" (.load (.local "p_1")) (.const .I "0")) [(.ite (.cmp "icmpne" (.load (.local "q_1")) (.const .I "0")) [(.assign "s1" (.const .I "1") false), (.brk 0)] [])] []), (.assign "s1" (.const .I "0") false)]), (.checkNonnull (.local "s0")), (.call "java.util.Arrays#fill([ZZ)V" [(.load (.local "s0")), (.load (.local "s1"))] none), (.ret none)], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkNarrowArgs#fillZCompare([ZII)V", params := [{ name := "a", ty := (.arr .Z), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := (.arr .Z) }, { name := "s1", ty := .I }], body := [(.assign "s0" (.load (.local "a")) false), (.ite (.cmp "icmpge" (.load (.local "x")) (.load (.local "y"))) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "1") false)]), (.checkNonnull (.local "s0")), (.call "java.util.Arrays#fill([ZZ)V" [(.load (.local "s0")), (.load (.local "s1"))] none), (.ret none)], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkNarrowArgs#fillZNot([ZZ)V", params := [{ name := "a", ty := (.arr .Z), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "v_1", ty := .I }, { name := "s0", ty := (.arr .Z) }, { name := "s1", ty := .I }], body := [(.assign "v_1" (.conv "ofBool" (.load (.local "v"))) false), (.assign "s0" (.load (.local "a")) false), (.ite (.cmp "icmpne" (.load (.local "v_1")) (.const .I "0")) [(.assign "s1" (.const .I "0") false)] [(.assign "s1" (.const .I "1") false)]), (.checkNonnull (.local "s0")), (.call "java.util.Arrays#fill([ZZ)V" [(.load (.local "s0")), (.load (.local "s1"))] none), (.ret none)], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkNarrowArgs#fillZParam([ZZ)V", params := [{ name := "a", ty := (.arr .Z), nullable := false, unsigned := false, kind := .ordinary }, { name := "v", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "v_1", ty := .I }], body := [(.assign "v_1" (.conv "ofBool" (.load (.local "v"))) false), (.checkNonnull (.local "a")), (.call "java.util.Arrays#fill([ZZ)V" [(.load (.local "a")), (.load (.local "v_1"))] none), (.ret none)], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.JdkNarrowArgs#inc(B)B", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.ret (some (.conv "toByte" (.conv "i2b" (.binop "iadd" (.load (.local "b_1")) (.const .I "1"))))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "957620e5fb50a46db6fd2d7d5341b92ccd605b9d0d258819a1b3d56e275c372a"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.JdkNarrowArgs#fillBCast([BI)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkNarrowArgs#fillBConst([B)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkNarrowArgs#fillBFromArray([B[BI)V", [0], [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkNarrowArgs#fillBFromCall([BB)V", [0], [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkNarrowArgs#fillBLocal([BI)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkNarrowArgs#fillBParam([BB)V", [0], [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkNarrowArgs#fillBTernary([BZBB)V", [0], [(.nonnull 0), (.unshared 0), (.inRange 1), (.inRange 2), (.inRange 3), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkNarrowArgs#fillCCast([CI)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkNarrowArgs#fillCParam([CC)V", [0], [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkNarrowArgs#fillCPlusOne([CC)V", [0], [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkNarrowArgs#fillSCast([SI)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkNarrowArgs#fillSFromByte([SB)V", [0], [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkNarrowArgs#fillSParam([SS)V", [0], [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkNarrowArgs#fillZAnd([ZZZ)V", [0], [(.nonnull 0), (.unshared 0), (.inRange 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkNarrowArgs#fillZCompare([ZII)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkNarrowArgs#fillZNot([ZZ)V", [0], [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkNarrowArgs#fillZParam([ZZ)V", [0], [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.JdkNarrowArgs#inc(B)B", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
