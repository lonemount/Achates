import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyByteCompoundKt#addAll([BI)V", params := [{ name := "a", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.conv "i2b" (.binop "iadd" (.load (.local "t1")) (.load (.local "x"))))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret none)], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyByteCompoundKt#addInt(BI)B", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.ret (some (.conv "toByte" (.conv "i2b" (.binop "iadd" (.load (.local "b_1")) (.load (.local "x")))))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyByteCompoundKt#addLong(BJ)B", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.ret (some (.conv "toByte" (.conv "i2b" (.conv "l2i" (.binop "ladd" (.conv "i2l" (.load (.local "b_1"))) (.load (.local "x"))))))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyByteCompoundKt#addOne(B)B", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.ret (some (.conv "toByte" (.conv "i2b" (.binop "iadd" (.load (.local "b_1")) (.const .I "1"))))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyByteCompoundKt#decr(B)B", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }, { name := "x", ty := .I }, { name := "l2", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "x" (.load (.local "b_1")) false), (.assign "l2" (.load (.local "x")) false), (.assign "x" (.conv "i2b" (.binop "iadd" (.load (.local "l2")) (.const .I "-1"))) false), (.ret (some (.conv "toByte" (.load (.local "x")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyByteCompoundKt#incr(B)B", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }, { name := "x", ty := .I }, { name := "l2", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "x" (.load (.local "b_1")) false), (.assign "l2" (.load (.local "x")) false), (.assign "x" (.conv "i2b" (.binop "iadd" (.load (.local "l2")) (.const .I "1"))) false), (.ret (some (.conv "toByte" (.load (.local "x")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyByteCompoundKt#mulTwo(B)B", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.ret (some (.conv "toByte" (.conv "i2b" (.binop "imul" (.load (.local "b_1")) (.const .I "2"))))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyByteCompoundKt#postIncValue(B)B", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }, { name := "x", ty := .I }, { name := "l2", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "x" (.load (.local "b_1")) false), (.assign "l2" (.load (.local "x")) false), (.assign "x" (.conv "i2b" (.binop "iadd" (.load (.local "l2")) (.const .I "1"))) false), (.ret (some (.conv "toByte" (.load (.local "l2")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyByteCompoundKt#preIncValue(B)B", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }, { name := "x", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.assign "x" (.load (.local "b_1")) false), (.assign "x" (.conv "i2b" (.binop "iadd" (.load (.local "x")) (.const .I "1"))) false), (.ret (some (.conv "toByte" (.load (.local "x")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyByteCompoundKt#shl1(B)B", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.ret (some (.conv "toByte" (.conv "i2b" (.binop "ishl" (.load (.local "b_1")) (.const .I "1"))))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyByteCompoundKt#shr1(B)B", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.ret (some (.conv "toByte" (.conv "i2b" (.binop "ishr" (.load (.local "b_1")) (.const .I "1"))))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyByteCompoundKt#subOne(B)B", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.ret (some (.conv "toByte" (.conv "i2b" (.binop "isub" (.load (.local "b_1")) (.const .I "1"))))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyByteCompoundKt#sumBytes([B)B", params := [{ name := "a", ty := (.arr .B), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "s", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.checkNonnull (.local "a")), (.assign "s" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "s" (.conv "i2b" (.binop "iadd" (.load (.local "s")) (.load (.local "t1")))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.conv "toByte" (.load (.local "s")))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyByteCompoundKt#ushr1(B)B", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.ret (some (.conv "toByte" (.conv "i2b" (.binop "iushr" (.load (.local "b_1")) (.const .I "1"))))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyByteCompoundKt#ushrN(BI)B", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.ret (some (.conv "toByte" (.conv "i2b" (.binop "iushr" (.load (.local "b_1")) (.load (.local "n")))))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyByteCompoundKt#xorMask(BI)B", params := [{ name := "b", ty := .B, nullable := false, unsigned := false, kind := .ordinary }, { name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .B, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }], body := [(.assign "b_1" (.conv "ofByte" (.load (.local "b"))) false), (.ret (some (.conv "toByte" (.conv "i2b" (.binop "ixor" (.load (.local "b_1")) (.load (.local "m")))))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "90079a8ba7e6907a0fea8814d1fdd66c8acc36f2813e82cb58899895eef5020e"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.TrickyByteCompoundKt#addAll([BI)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyByteCompoundKt#addInt(BI)B", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyByteCompoundKt#addLong(BJ)B", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyByteCompoundKt#addOne(B)B", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyByteCompoundKt#decr(B)B", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyByteCompoundKt#incr(B)B", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyByteCompoundKt#mulTwo(B)B", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyByteCompoundKt#postIncValue(B)B", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyByteCompoundKt#preIncValue(B)B", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyByteCompoundKt#shl1(B)B", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyByteCompoundKt#shr1(B)B", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyByteCompoundKt#subOne(B)B", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyByteCompoundKt#sumBytes([B)B", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyByteCompoundKt#ushr1(B)B", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyByteCompoundKt#ushrN(BI)B", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyByteCompoundKt#xorMask(BI)B", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
