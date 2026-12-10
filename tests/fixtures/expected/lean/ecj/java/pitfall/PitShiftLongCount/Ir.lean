import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftLongCount#intShlHighBit(IJ)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishl" (.load (.local "x")) (.conv "l2i" (.binop "lor" (.load (.local "n")) (.const .J "4294967296"))))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftLongCount#intShlLong(IJ)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishl" (.load (.local "x")) (.conv "l2i" (.load (.local "n"))))))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftLongCount#intShlSignBit(IJ)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishl" (.load (.local "x")) (.conv "l2i" (.binop "lxor" (.load (.local "n")) (.const .J "-9223372036854775808"))))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftLongCount#intShrLong(IJ)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "ishr" (.load (.local "x")) (.conv "l2i" (.load (.local "n"))))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftLongCount#intUshrLong(IJ)I", params := [{ name := "x", ty := .I, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iushr" (.load (.local "x")) (.conv "l2i" (.load (.local "n"))))))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftLongCount#longShlHighBit(JJ)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshl" (.load (.local "x")) (.conv "l2i" (.binop "lor" (.load (.local "n")) (.const .J "4294967296"))))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftLongCount#longShlInt(JI)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshl" (.load (.local "x")) (.load (.local "n")))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftLongCount#longShlLong(JJ)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshl" (.load (.local "x")) (.conv "l2i" (.load (.local "n"))))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftLongCount#longShrLong(JJ)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lshr" (.load (.local "x")) (.conv "l2i" (.load (.local "n"))))))], outlines := [] })

def «#method9» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitShiftLongCount#longUshrLong(JJ)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "n", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "lushr" (.load (.local "x")) (.conv "l2i" (.load (.local "n"))))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8», «#method9»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "92820d16e69bd03ece733b6a6c08aeeee3145c1c92460c088ff4c282ae7726ed"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitShiftLongCount#intShlHighBit(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShiftLongCount#intShlLong(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShiftLongCount#intShlSignBit(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShiftLongCount#intShrLong(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShiftLongCount#intUshrLong(IJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShiftLongCount#longShlHighBit(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShiftLongCount#longShlInt(JI)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShiftLongCount#longShlLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShiftLongCount#longShrLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitShiftLongCount#longUshrLong(JJ)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
