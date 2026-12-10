import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCompareWidening#eqNarrow(IJ)Z", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpne" (.load (.local "a")) (.conv "l2i" (.load (.local "b")))) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCompareWidening#eqWiden(IJ)Z", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpne" (.binop "lcmp" (.conv "i2l" (.load (.local "a"))) (.load (.local "b"))) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCompareWidening#fitsInt(J)Z", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpne" (.binop "lcmp" (.conv "i2l" (.conv "l2i" (.load (.local "x")))) (.load (.local "x"))) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCompareWidening#ltNarrow(IJ)Z", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpge" (.load (.local "a")) (.conv "l2i" (.load (.local "b")))) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCompareWidening#ltWiden(IJ)Z", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpge" (.binop "lcmp" (.conv "i2l" (.load (.local "a"))) (.load (.local "b"))) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCompareWidening#negIsHigh(I)Z", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.block 0 [(.ite (.cmp "icmplt" (.load (.local "a")) (.const .I "0")) [(.ite (.cmp "icmpgt" (.binop "lcmp" (.binop "land" (.conv "i2l" (.load (.local "a"))) (.const .J "4294967295")) (.const .J "2147483647")) (.const .I "0")) [(.assign "s0" (.const .I "1") false), (.brk 0)] [])] []), (.assign "s0" (.const .I "0") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCompareWidening#order(IJ)I", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ite (.cmp "icmpgt" (.binop "lcmp" (.conv "i2l" (.load (.local "a"))) (.load (.local "b"))) (.const .I "0")) [(.ret (some (.const .I "1")))] []), (.ite (.cmp "icmpne" (.binop "lcmp" (.conv "i2l" (.load (.local "a"))) (.load (.local "b"))) (.const .I "0")) [(.ret (some (.const .I "-1")))] []), (.ret (some (.const .I "0")))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCompareWidening#sumNarrow(II)Z", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmple" (.binop "iadd" (.load (.local "a")) (.load (.local "b"))) (.const .I "2147483646")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCompareWidening#sumNarrowLong(II)Z", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmple" (.binop "lcmp" (.conv "i2l" (.binop "iadd" (.load (.local "a")) (.load (.local "b")))) (.const .J "2147483646")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCompareWidening#sumWide(II)Z", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmple" (.binop "lcmp" (.binop "ladd" (.conv "i2l" (.load (.local "a"))) (.conv "i2l" (.load (.local "b")))) (.const .J "2147483647")) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def «#method10» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitCompareWidening#unsignedEq(IJ)Z", params := [{ name := "a", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "b", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .Z, nullable := false, unsigned := false }, locals := [{ name := "s0", ty := .I }], body := [(.ite (.cmp "icmpne" (.binop "lcmp" (.binop "land" (.conv "i2l" (.load (.local "a"))) (.const .J "4294967295")) (.load (.local "b"))) (.const .I "0")) [(.assign "s0" (.const .I "0") false)] [(.assign "s0" (.const .I "1") false)]), (.ret (some (.conv "toBool" (.load (.local "s0")))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9», «#method10»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "2e3df1f5fbfe6b5e112e71dce9a8bd8687ff19ebdd9f12d531295baa4af08917"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitCompareWidening#eqNarrow(IJ)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCompareWidening#eqWiden(IJ)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCompareWidening#fitsInt(J)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCompareWidening#ltNarrow(IJ)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCompareWidening#ltWiden(IJ)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCompareWidening#negIsHigh(I)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCompareWidening#order(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCompareWidening#sumNarrow(II)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCompareWidening#sumNarrowLong(II)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCompareWidening#sumWide(II)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitCompareWidening#unsignedEq(IJ)Z", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
