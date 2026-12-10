import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitUnsignedHelperKt#clampInt(I)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "t1" (.call "pitfall.PitUnsignedHelperKt#cmpInt(II)I" [(.load (.local "a")), (.const .I "255")] none)), (.ite (.cmp "icmple" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.load (.local "a")) false)] [(.assign "s0" (.const .I "255") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitUnsignedHelperKt#cmpInt(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .I }, { name := "y", ty := .I }, { name := "s0", ty := .I }], body := [(.assign "x" (.binop "ixor" (.load (.local "a")) (.const .I "-2147483648")) false), (.assign "y" (.binop "ixor" (.load (.local "b")) (.const .I "-2147483648")) false), (.ite (.cmp "icmpge" (.load (.local "x")) (.load (.local "y"))) [(.ite (.cmp "icmpne" (.load (.local "x")) (.load (.local "y"))) [(.assign "s0" (.const .I "1") false)] [(.assign "s0" (.const .I "0") false)])] [(.assign "s0" (.const .I "-1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitUnsignedHelperKt#cmpLong(JJ)I", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [{ name := "x", ty := .J }, { name := "y", ty := .J }, { name := "s0", ty := .I }], body := [(.assign "x" (.binop "lxor" (.load (.local "a")) (.const .J "-9223372036854775808")) false), (.assign "y" (.binop "lxor" (.load (.local "b")) (.const .J "-9223372036854775808")) false), (.ite (.cmp "icmpge" (.binop "lcmp" (.load (.local "x")) (.load (.local "y"))) (.const .I "0")) [(.ite (.cmp "icmpne" (.binop "lcmp" (.load (.local "x")) (.load (.local "y"))) (.const .I "0")) [(.assign "s0" (.const .I "1") false)] [(.assign "s0" (.const .I "0") false)])] [(.assign "s0" (.const .I "-1") false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitUnsignedHelperKt#divInt(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.binop "land" (.conv "i2l" (.load (.local "b"))) (.const .J "4294967295"))), (.ret (some (.conv "l2i" (.binop "ldiv" (.binop "land" (.conv "i2l" (.load (.local "a"))) (.const .J "4294967295")) (.binop "land" (.conv "i2l" (.load (.local "b"))) (.const .J "4294967295"))))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitUnsignedHelperKt#divLong(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .I }, { name := "s0", ty := .J }, { name := "q", ty := .J }, { name := "r", ty := .J }, { name := "t2", ty := .I }], body := [(.ite (.cmp "icmplt" (.binop "lcmp" (.load (.local "b")) (.const .J "0")) (.const .I "0")) [(.assign "t1" (.call "pitfall.PitUnsignedHelperKt#cmpLong(JJ)I" [(.load (.local "a")), (.load (.local "b"))] none)), (.ite (.cmp "icmpge" (.load (.local "t1")) (.const .I "0")) [(.assign "s0" (.const .J "1") false)] [(.assign "s0" (.const .J "0") false)]), (.ret (some (.load (.local "s0"))))] []), (.ite (.cmp "icmpge" (.binop "lcmp" (.load (.local "a")) (.const .J "0")) (.const .I "0")) [(.checkDivisor (.load (.local "b"))), (.ret (some (.binop "ldiv" (.load (.local "a")) (.load (.local "b")))))] []), (.checkDivisor (.load (.local "b"))), (.assign "q" (.binop "lshl" (.binop "ldiv" (.binop "lushr" (.load (.local "a")) (.const .I "1")) (.load (.local "b"))) (.const .I "1")) false), (.assign "r" (.binop "lsub" (.load (.local "a")) (.binop "lmul" (.load (.local "q")) (.load (.local "b")))) false), (.assign "t2" (.call "pitfall.PitUnsignedHelperKt#cmpLong(JJ)I" [(.load (.local "r")), (.load (.local "b"))] none)), (.ite (.cmp "icmplt" (.load (.local "t2")) (.const .I "0")) [(.assign "s0" (.load (.local "q")) false)] [(.assign "s0" (.binop "ladd" (.load (.local "q")) (.const .J "1")) false)]), (.ret (some (.load (.local "s0"))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitUnsignedHelperKt#ltInt(II)Z", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpge" (.binop "ixor" (.load (.local "a")) (.const .I "-2147483648")) (.binop "ixor" (.load (.local "b")) (.const .I "-2147483648"))) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitUnsignedHelperKt#remInt(II)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.checkDivisor (.binop "land" (.conv "i2l" (.load (.local "b"))) (.const .J "4294967295"))), (.ret (some (.conv "l2i" (.binop "lrem" (.binop "land" (.conv "i2l" (.load (.local "a"))) (.const .J "4294967295")) (.binop "land" (.conv "i2l" (.load (.local "b"))) (.const .J "4294967295"))))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitUnsignedHelperKt#remLong(JJ)J", params := [{ name := "a", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [{ name := "t1", ty := .J }], body := [(.assign "t1" (.call "pitfall.PitUnsignedHelperKt#divLong(JJ)J" [(.load (.local "a")), (.load (.local "b"))] none)), (.ret (some (.binop "lsub" (.load (.local "a")) (.binop "lmul" (.load (.local "t1")) (.load (.local "b"))))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitUnsignedHelperKt#toLong(I)J", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "land" (.conv "i2l" (.load (.local "a"))) (.const .J "4294967295"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "1e2f50e8f09bb1b09a4ae8dce9a5dec8f89132b5a358f94ac4f25b13fa8dd9e2"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitUnsignedHelperKt#clampInt(I)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitUnsignedHelperKt#cmpInt(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitUnsignedHelperKt#cmpLong(JJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitUnsignedHelperKt#divInt(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitUnsignedHelperKt#divLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitUnsignedHelperKt#ltInt(II)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitUnsignedHelperKt#remInt(II)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitUnsignedHelperKt#remLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitUnsignedHelperKt#toLong(I)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
