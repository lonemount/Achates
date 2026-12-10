import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Calls2#argOrder(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "t1" (.call "review.Calls2#g(I)I" [(.load (.local "a"))] none)), (.assign "t2" (.call "review.Calls2#h(I)I" [(.load (.local "b"))] none)), (.assign "t3" (.call "review.Calls2#two(II)I" [(.load (.local "t1")), (.load (.local "t2"))] none)), (.ret (some (.load (.local "t3"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Calls2#argStore(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "t3", ty := .I }], body := [(.assign "t1" (.call "review.Calls2#g(I)I" [(.load (.local "x"))] none)), (.assign "t2" (.load (.local "x")) false), (.assign "x" (.load (.local "t1")) false), (.assign "t3" (.call "review.Calls2#two(II)I" [(.load (.local "t2")), (.load (.local "t1"))] none)), (.ret (some (.binop "iadd" (.load (.local "t3")) (.load (.local "x")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Calls2#asSelector(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.Calls2#g(I)I" [(.load (.local "x"))] none)), (.switch (.load (.local "t1")) [(["1"], [(.ret (some (.const .I "1")))]), (["4"], [(.ret (some (.const .I "4")))])] [(.ret (some (.const .I "0")))])], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Calls2#boolCallee(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "t2", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "t1" (.call "review.Calls2#isPos(I)Z" [(.load (.local "x"))] none)), (.ite (.cmp "icmpne" (.load (.local "t1")) (.const .I "0")) [(.ret (some (.const .I "1")))] []), (.assign "t2" (.call "review.Calls2#isPos(I)Z" [(.unop "ineg" (.load (.local "x")))] none)), (.ite (.cmp "icmpeq" (.load (.local "t2")) (.const .I "0")) [(.assign "s0" (.const .I "3") false)] [(.assign "s0" (.const .I "2") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Calls2#callsFloat(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "review.Calls2#fl(I)I") }])

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Calls2#coparity(I)Z", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.ite (.cmp "icmpgt" (.load (.local "n")) (.const .I "0")) [(.assign "t1" (.call "review.Calls2#parity(I)Z" [(.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.assign "s0" (.load (.local "t1")) false)] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Calls2#cyc1(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.ite (.cmp "icmpgt" (.load (.local "a")) (.const .I "0")) [(.assign "t1" (.call "review.Calls2#cyc2(I)I" [(.binop "isub" (.load (.local "a")) (.const .I "1"))] none)), (.assign "s0" (.load (.local "t1")) false)] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Calls2#cyc2(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t2", ty := .I }, { name := "s0", ty := .I }, { name := "t1", ty := .I }], body := [(.ite (.cmp "icmpgt" (.load (.local "a")) (.const .I "0")) [(.assign "t2" (.call "review.Calls2#cyc1(I)I" [(.binop "isub" (.load (.local "a")) (.const .I "1"))] none)), (.assign "s0" (.load (.local "t2")) false)] [(.assign "t1" (.call "java.lang.Math#abs(I)I" [(.load (.local "a"))] none)), (.assign "s0" (.load (.local "t1")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Calls2#dropLong(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.call "review.Calls2#lg(J)J" [(.load (.local "x"))] none), (.ret (some (.conv "l2i" (.load (.local "x")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Calls2#fl(I)I" [{ code := "FLOAT", detail := (some "i2f") }, { code := "FLOAT", detail := (some "ldc") }, { code := "FLOAT", detail := (some "fmul") }, { code := "FLOAT", detail := (some "f2i") }])

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Calls2#g(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.binop "imul" (.load (.local "x")) (.const .I "3")) (.const .I "1"))))], outlines := [] })

def «#method11» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Calls2#h(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "isub" (.load (.local "x")) (.const .I "2"))))], outlines := [] })

def «#method12» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Calls2#inCondition(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "i", ty := .I }, { name := "t1", ty := .I }], body := [(.assign "i" (.const .I "0") false), (.loop 0 [(.assign "t1" (.call "review.Calls2#g(I)I" [(.load (.local "i"))] none)), (.ite (.cmp "icmpge" (.load (.local "t1")) (.load (.local "n"))) [(.brk 0)] []), (.assign "i" (.binop "iadd" (.load (.local "i")) (.const .I "1")) false)]), (.ret (some (.load (.local "i"))))], outlines := [] })

def «#method13» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Calls2#isPos(I)Z", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "x")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method14» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Calls2#lg(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lmul" (.load (.local "x")) (.const .J "5"))))], outlines := [] })

def «#method15» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Calls2#parity(I)Z", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.ite (.cmp "icmpgt" (.load (.local "n")) (.const .I "0")) [(.assign "t1" (.call "review.Calls2#coparity(I)Z" [(.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.assign "s0" (.load (.local "t1")) false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method16» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Calls2#rec(I)I", params := [{ name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.ite (.cmp "icmpgt" (.load (.local "n")) (.const .I "0")) [(.assign "t1" (.call "review.Calls2#rec(I)I" [(.binop "isub" (.load (.local "n")) (.const .I "1"))] none)), (.assign "s0" (.binop "iadd" (.const .I "1") (.load (.local "t1"))) false)] [(.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method17» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Calls2#two(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "isub" (.load (.local "a")) (.load (.local "b")))))], outlines := [] })

def «#method18» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Calls2#useZ(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }, { name := "t1", ty := .I }], body := [(.ite (.cmp "icmple" (.load (.local "a")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.assign "t1" (.call "review.Calls2#zp(Z)I" [(.load (.local "s0"))] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method19» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Calls2#viaJdk(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "java.lang.Math#max(II)I" [(.load (.local "a")), (.const .I "1")] none)), (.ret (some (.load (.local "t1"))))], outlines := [] })

def «#method20» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Calls2#viaVia(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }], body := [(.assign "t1" (.call "review.Calls2#viaJdk(I)I" [(.load (.local "a"))] none)), (.ret (some (.binop "iadd" (.load (.local "t1")) (.const .I "1"))))], outlines := [] })

def «#method21» : _root_.Sem.Ir.MethodRecord :=
  (.refused "review.Calls2#zArgJdk(I)I" [{ code := "UNKNOWN_EXTERNAL", detail := (some "java.lang.Boolean#hashCode(Z)I") }])

def «#method22» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "review.Calls2#zp(Z)I", params := [{ name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "b_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.ite (.cmp "icmpeq" (.load (.local "b_1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10», «#method11», «#method12», «#method13», «#method14», «#method15», «#method16», «#method17», «#method18», «#method19», «#method20», «#method21», «#method22»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "aa17db645c578ebf5e47b0475ba0e89ab92b77e324119129a54eb4614e621292"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("review.Calls2#argOrder(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Calls2#argStore(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Calls2#asSelector(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Calls2#boolCallee(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Calls2#coparity(I)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Calls2#cyc1(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Calls2#cyc2(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Calls2#dropLong(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Calls2#g(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Calls2#h(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Calls2#inCondition(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Calls2#isPos(I)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Calls2#lg(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Calls2#parity(I)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Calls2#rec(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Calls2#two(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Calls2#useZ(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Calls2#viaJdk(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Calls2#viaVia(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("review.Calls2#zp(Z)I", [], [(.inRange 0), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
