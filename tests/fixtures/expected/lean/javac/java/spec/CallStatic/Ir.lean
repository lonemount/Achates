import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallStatic#addInts(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallStatic#callBool(II)Z", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.CallStatic#isPos(I)Z" [(.binop "isub" (.load (.local "a")) (.load (.local "b")))] none)), (.ret (some (.conv "toBool" (.load (.local "t1")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallStatic#callInt(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.CallStatic#twice(I)I" [(.load (.local "x"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "1"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallStatic#callLong(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "spec.CallStatic#cube(J)J" [(.load (.local "x"))] none)), (.ret (some (.binop "lsub" (.load (.local "t1")) (.const .J "1"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallStatic#callMix(IJ)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "spec.CallStatic#mix(IJI)J" [(.load (.local "a")), (.load (.local "b")), (.binop "iadd" (.load (.local "a")) (.const .I "1"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallStatic#callMixConst(J)J", params := [{ name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "spec.CallStatic#mix(IJI)J" [(.const .I "3"), (.load (.local "b")), (.const .I "-4")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallStatic#callNarrow(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "spec.CallStatic#narrow(J)I" [(.binop "ladd" (.binop "lshl" (.conv "i2l" (.load (.local "a"))) (.const .I "16")) (.conv "i2l" (.load (.local "b"))))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallStatic#callNested(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "spec.CallStatic#twice(I)I" [(.load (.local "a"))] none)), (.assign "t2" (.call "spec.CallStatic#addInts(II)I" [(.load (.local "t1")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallStatic#callPick(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }], body := [(.assign "t1" (.call "spec.CallStatic#isPos(I)Z" [(.load (.local "a"))] none)), (.assign "t2" (.call "spec.CallStatic#pick(ZII)I" [(.load (.local "t1")), (.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.load (.local "t2"))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallStatic#cube(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lmul" (.binop "lmul" (.load (.local "x")) (.load (.local "x"))) (.load (.local "x")))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallStatic#isPos(I)Z", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "x")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallStatic#mix(IJI)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lsub" (.binop "ladd" (.binop "lmul" (.conv "i2l" (.load (.local "a"))) (.const .J "1000000")) (.load (.local "b"))) (.conv "i2l" (.load (.local "c"))))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallStatic#narrow(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "l2i" (.binop "lshr" (.load (.local "x")) (.const .I "3")))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallStatic#pick(ZII)I", params := [{ name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "c_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.ite (.cmp "icmpeq" (.load (.local "c_1")) (.const .I "0")) [(.assign "s0" (.load (.local "b")) false)] [(.assign "s0" (.load (.local "a")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "spec.CallStatic#twice(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.load (.local "x")) (.load (.local "x")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "a763f3837b85905793c10ee4813f8d5df9203a264be24fc9b9205c3f11d1538d"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("spec.CallStatic#addInts(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallStatic#callBool(II)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallStatic#callInt(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallStatic#callLong(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallStatic#callMix(IJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallStatic#callMixConst(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallStatic#callNarrow(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallStatic#callNested(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallStatic#callPick(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallStatic#cube(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallStatic#isPos(I)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallStatic#mix(IJI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallStatic#narrow(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallStatic#pick(ZII)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  , [("spec.CallStatic#twice(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
