import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyShortCompound#addInt(SI)S", params := [{ name := "s", ty := .S, nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := false }, locals := [{ name := "s_1", ty := .I }], body := [(.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.assign "s_1" (.conv "i2s" (.binop "iadd" (.load (.local "s_1")) (.load (.local "x")))) false), (.ret (some (.conv "toShort" (.load (.local "s_1")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyShortCompound#addLong(SJ)S", params := [{ name := "s", ty := .S, nullable := false, unsigned := false, kind := .ordinary }, { name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := false }, locals := [{ name := "s_1", ty := .I }], body := [(.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.assign "s_1" (.conv "i2s" (.conv "l2i" (.binop "ladd" (.conv "i2l" (.load (.local "s_1"))) (.load (.local "x"))))) false), (.ret (some (.conv "toShort" (.load (.local "s_1")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyShortCompound#addOne(S)S", params := [{ name := "s", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := false }, locals := [{ name := "s_1", ty := .I }], body := [(.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.assign "s_1" (.conv "i2s" (.binop "iadd" (.load (.local "s_1")) (.const .I "1"))) false), (.ret (some (.conv "toShort" (.load (.local "s_1")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyShortCompound#decr(S)S", params := [{ name := "s", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := false }, locals := [{ name := "s_1", ty := .I }], body := [(.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.assign "s_1" (.conv "i2s" (.binop "isub" (.load (.local "s_1")) (.const .I "1"))) false), (.ret (some (.conv "toShort" (.load (.local "s_1")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyShortCompound#incr(S)S", params := [{ name := "s", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := false }, locals := [{ name := "s_1", ty := .I }], body := [(.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.assign "s_1" (.conv "i2s" (.binop "iadd" (.load (.local "s_1")) (.const .I "1"))) false), (.ret (some (.conv "toShort" (.load (.local "s_1")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyShortCompound#mulInt(SI)S", params := [{ name := "s", ty := .S, nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := false }, locals := [{ name := "s_1", ty := .I }], body := [(.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.assign "s_1" (.conv "i2s" (.binop "imul" (.load (.local "s_1")) (.load (.local "k")))) false), (.ret (some (.conv "toShort" (.load (.local "s_1")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyShortCompound#mulTwo(S)S", params := [{ name := "s", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := false }, locals := [{ name := "s_1", ty := .I }], body := [(.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.assign "s_1" (.conv "i2s" (.binop "imul" (.load (.local "s_1")) (.const .I "2"))) false), (.ret (some (.conv "toShort" (.load (.local "s_1")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyShortCompound#postIncValue(S)S", params := [{ name := "s", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := false }, locals := [{ name := "s_1", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.assign "t1" (.load (.local "s_1")) false), (.assign "s_1" (.conv "i2s" (.binop "iadd" (.load (.local "s_1")) (.const .I "1"))) false), (.ret (some (.conv "toShort" (.load (.local "t1")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyShortCompound#preIncValue(S)S", params := [{ name := "s", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := false }, locals := [{ name := "s_1", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.assign "t1" (.conv "i2s" (.binop "iadd" (.load (.local "s_1")) (.const .I "1"))) false), (.assign "s_1" (.conv "i2s" (.binop "iadd" (.load (.local "s_1")) (.const .I "1"))) false), (.ret (some (.conv "toShort" (.load (.local "t1")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyShortCompound#scaleAll([SI)V", params := [{ name := "a", ty := (.arr .S), nullable := false, unsigned := false, kind := .ordinary }, { name := "k", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .V, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.store (.elem (.local "a") (.load (.local "i"))) (.conv "i2s" (.binop "imul" (.load (.local "t1")) (.load (.local "k"))))), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret none)], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyShortCompound#shl1(S)S", params := [{ name := "s", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := false }, locals := [{ name := "s_1", ty := .I }], body := [(.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.assign "s_1" (.conv "i2s" (.binop "ishl" (.load (.local "s_1")) (.const .I "1"))) false), (.ret (some (.conv "toShort" (.load (.local "s_1")))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyShortCompound#shr1(S)S", params := [{ name := "s", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := false }, locals := [{ name := "s_1", ty := .I }], body := [(.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.assign "s_1" (.conv "i2s" (.binop "ishr" (.load (.local "s_1")) (.const .I "1"))) false), (.ret (some (.conv "toShort" (.load (.local "s_1")))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyShortCompound#subOne(S)S", params := [{ name := "s", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := false }, locals := [{ name := "s_1", ty := .I }], body := [(.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.assign "s_1" (.conv "i2s" (.binop "isub" (.load (.local "s_1")) (.const .I "1"))) false), (.ret (some (.conv "toShort" (.load (.local "s_1")))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyShortCompound#sumShorts([S)S", params := [{ name := "a", ty := (.arr .S), nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := false }, locals := [{ name := "t", ty := .I }, { name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "t" (.const .I "0") false), (.assign "i" (.const .I "0") false), (.loop 0 [(.checkNonnull (.local "a")), (.ite (.cmp "icmpge" (.load (.local "i")) (.alen (.local "a"))) [(.brk 0)] []), (.checkNonnull (.local "a")), (.checkIndex (.local "a") (.load (.local "i"))), (.assign "t1" (.load (.elem (.local "a") (.load (.local "i")))) false), (.assign "t" (.conv "i2s" (.binop "iadd" (.load (.local "t")) (.load (.local "t1")))) false), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.conv "toShort" (.load (.local "t")))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyShortCompound#ushr1(S)S", params := [{ name := "s", ty := .S, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := false }, locals := [{ name := "s_1", ty := .I }], body := [(.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.assign "s_1" (.conv "i2s" (.binop "iushr" (.load (.local "s_1")) (.const .I "1"))) false), (.ret (some (.conv "toShort" (.load (.local "s_1")))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.TrickyShortCompound#xorMask(SI)S", params := [{ name := "s", ty := .S, nullable := false, unsigned := false, kind := .ordinary }, { name := "m", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .S, nullable := false, unsigned := false }, locals := [{ name := "s_1", ty := .I }], body := [(.assign "s_1" (.conv "ofShort" (.load (.local "s"))) false), (.assign "s_1" (.conv "i2s" (.binop "ixor" (.load (.local "s_1")) (.load (.local "m")))) false), (.ret (some (.conv "toShort" (.load (.local "s_1")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "c671bbd675dafd713d6e9c8162bf4a0d97edc595d4b207f5ea170fc32215ef07"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.TrickyShortCompound#addInt(SI)S", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyShortCompound#addLong(SJ)S", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyShortCompound#addOne(S)S", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyShortCompound#decr(S)S", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyShortCompound#incr(S)S", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyShortCompound#mulInt(SI)S", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyShortCompound#mulTwo(S)S", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyShortCompound#postIncValue(S)S", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyShortCompound#preIncValue(S)S", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyShortCompound#scaleAll([SI)V", [0], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyShortCompound#shl1(S)S", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyShortCompound#shr1(S)S", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyShortCompound#subOne(S)S", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyShortCompound#sumShorts([S)S", [], [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyShortCompound#ushr1(S)S", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.TrickyShortCompound#xorMask(SI)S", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
