import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ShortCircuitMixedKt#deMorgan(ZZ)Z", params := [{ name := "a", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "s0", ty := .I }, { name := "s1", ty := .I }], body := [(.assign "a_1" (.conv "ofBool" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.block 0 [(.ite (.cmp "icmpne" (.load (.local "a_1")) (.const .I "0")) [(.ite (.cmp "icmpne" (.load (.local "b_1")) (.const .I "0")) [(.assign "s0" (.const .I "0") false), (.brk 0)] [])] []), (.assign "s0" (.const .I "1") false)]), (.block 1 [(.ite (.cmp "icmpne" (.load (.local "a_1")) (.const .I "0")) [(.ite (.cmp "icmpne" (.load (.local "b_1")) (.const .I "0")) [(.assign "s1" (.const .I "0") false), (.brk 1)] [])] []), (.assign "s1" (.const .I "1") false)]), (.ite (.cmp "icmpne" (.load (.local "s0")) (.load (.local "s1"))) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ShortCircuitMixedKt#exclusive(ZZ)Z", params := [{ name := "a", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "a_1" (.conv "ofBool" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.block 0 [(.block 1 [(.ite (.cmp "icmpeq" (.load (.local "a_1")) (.const .I "0")) [(.ite (.cmp "icmpeq" (.load (.local "b_1")) (.const .I "0")) [(.brk 1)] [])] []), (.ite (.cmp "icmpne" (.load (.local "a_1")) (.const .I "0")) [(.ite (.cmp "icmpne" (.load (.local "b_1")) (.const .I "0")) [(.brk 1)] [])] []), (.assign "s0" (.const .I "1") false), (.brk 0)]), (.assign "s0" (.const .I "0") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ShortCircuitMixedKt#ladder(I)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.block 0 [(.ite (.cmp "icmpge" (.load (.local "x")) (.const .I "0")) [(.ite (.cmp "icmpgt" (.load (.local "x")) (.const .I "100")) [(.ite (.cmp "icmplt" (.load (.local "x")) (.const .I "200")) [(.brk 0)] [])] []), (.block 1 [(.ite (.cmp "icmpeq" (.load (.local "x")) (.const .I "0")) [(.ite (.cmp "icmpne" (.load (.local "x")) (.const .I "1")) [(.brk 1)] [])] []), (.ite (.cmp "icmpne" (.load (.local "x")) (.const .I "300")) [(.ret (some (.const .I "3")))] [])]), (.ret (some (.const .I "2")))] [])]), (.ret (some (.const .I "1")))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ShortCircuitMixedKt#longMix(JJI)Z", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.block 0 [(.block 1 [(.ite (.cmp "icmpgt" (.binop "lcmp" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) [(.ite (.cmp "icmpgt" (.load (.local "c")) (.const .I "0")) [(.brk 1)] [])] []), (.ite (.cmp "icmplt" (.binop "lcmp" (.load (.local "a")) (.load (.local "b"))) (.const .I "0")) [(.ite (.cmp "icmplt" (.load (.local "c")) (.const .I "0")) [(.brk 1)] [])] []), (.assign "s0" (.const .I "0") false), (.brk 0)]), (.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ShortCircuitMixedKt#mixed(ZZZZ)Z", params := [{ name := "a", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "c_1", ty := .I }, { name := "d_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "a_1" (.conv "ofBool" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.assign "d_1" (.conv "ofBool" (.load (.local "d"))) false), (.block 0 [(.block 1 [(.ite (.cmp "icmpne" (.load (.local "a_1")) (.const .I "0")) [(.ite (.cmp "icmpne" (.load (.local "b_1")) (.const .I "0")) [(.brk 1)] [])] []), (.ite (.cmp "icmpne" (.load (.local "c_1")) (.const .I "0")) [(.ite (.cmp "icmpeq" (.load (.local "d_1")) (.const .I "0")) [(.brk 1)] [])] []), (.assign "s0" (.const .I "0") false), (.brk 0)]), (.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ShortCircuitMixedKt#mixedCondition(IIII)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "d", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.block 0 [(.ite (.cmp "icmpgt" (.load (.local "a")) (.const .I "0")) [(.ite (.cmp "icmpgt" (.load (.local "b")) (.const .I "0")) [(.brk 0)] [])] []), (.ite (.cmp "icmpgt" (.load (.local "c")) (.const .I "0")) [(.ite (.cmp "icmple" (.load (.local "d")) (.const .I "0")) [(.brk 0)] [])] []), (.ret (some (.const .I "0")))]), (.ret (some (.const .I "1")))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "tricky.ShortCircuitMixedKt#parenthesised(ZZZ)I", params := [{ name := "a", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }, { name := "c", ty := .Z, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "a_1", ty := .I }, { name := "b_1", ty := .I }, { name := "c_1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "a_1" (.conv "ofBool" (.load (.local "a"))) false), (.assign "b_1" (.conv "ofBool" (.load (.local "b"))) false), (.assign "c_1" (.conv "ofBool" (.load (.local "c"))) false), (.block 0 [(.block 1 [(.ite (.cmp "icmpeq" (.load (.local "a_1")) (.const .I "0")) [(.ite (.cmp "icmpeq" (.load (.local "b_1")) (.const .I "0")) [(.brk 1)] [])] []), (.ite (.cmp "icmpne" (.load (.local "c_1")) (.const .I "0")) [(.assign "s0" (.const .I "1") false), (.brk 0)] [])]), (.assign "s0" (.const .I "0") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "0cafde9a1b423470ffff9bea45ecc5b6fffb3344c6df36ae037e2a576141545b"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("tricky.ShortCircuitMixedKt#deMorgan(ZZ)Z", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ShortCircuitMixedKt#exclusive(ZZ)Z", [], [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ShortCircuitMixedKt#ladder(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ShortCircuitMixedKt#longMix(JJI)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ShortCircuitMixedKt#mixed(ZZZZ)Z", [], [(.inRange 0), (.inRange 1), (.inRange 2), (.inRange 3), .clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ShortCircuitMixedKt#mixedCondition(IIII)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("tricky.ShortCircuitMixedKt#parenthesised(ZZZ)I", [], [(.inRange 0), (.inRange 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
