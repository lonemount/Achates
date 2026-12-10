import AchatesExec.Sem

-- Generated from IR achates-ir/0.1; design m12-t1 sections 1 and 7.
set_option maxRecDepth 16384

namespace Ir

def «#method0» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitLongToIntTruncKt#narrow(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "l2i" (.load (.local "x")))))], outlines := [] })

def «#method1» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitLongToIntTruncKt#narrowConst()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "0")))], outlines := [] })

def «#method2» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitLongToIntTruncKt#narrowHigh(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "l2i" (.binop "lushr" (.load (.local "x")) (.const .I "32")))))], outlines := [] })

def «#method3» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitLongToIntTruncKt#narrowLow32Mask(J)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "l2i" (.binop "land" (.load (.local "x")) (.const .J "4294967295")))))], outlines := [] })

def «#method4» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitLongToIntTruncKt#narrowMaxPlusOne()I", params := [], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.const .I "-2147483648")))], outlines := [] })

def «#method5» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitLongToIntTruncKt#narrowPlusInt(JI)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .I, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "iadd" (.conv "l2i" (.load (.local "x"))) (.load (.local "y")))))], outlines := [] })

def «#method6» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitLongToIntTruncKt#narrowSum(JJ)I", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }, { name := "y", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .I, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "l2i" (.binop "ladd" (.load (.local "x")) (.load (.local "y"))))))], outlines := [] })

def «#method7» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitLongToIntTruncKt#roundTrip(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.conv "i2l" (.conv "l2i" (.load (.local "x"))))))], outlines := [] })

def «#method8» : _root_.Sem.Ir.MethodRecord :=
  (.lifted { id := "pitfall.PitLongToIntTruncKt#roundTripMasked(J)J", params := [{ name := "x", ty := .J, nullable := false, unsigned := false, kind := .ordinary }], ret := { ty := .J, nullable := false, unsigned := false }, locals := [], body := [(.ret (some (.binop "land" (.conv "i2l" (.conv "l2i" (.load (.local "x")))) (.const .J "4294967295"))))], outlines := [] })

def doc : _root_.Sem.Ir.Doc := {
  methods := [«#method0», «#method1», «#method2», «#method3», «#method4», «#method5», «#method6», «#method7», «#method8»]
  classes := []
  constants := []
}

def sha256 : _root_.String := "1212b270124f0369ba5fe5f96ee05544904d0894ac8b996dd90debb1b478c268"

def entries : _root_.List (_root_.String × _root_.List _root_.Nat × _root_.List _root_.Sem.Word) :=
  _root_.List.flatten [ []

  , [("pitfall.PitLongToIntTruncKt#narrow(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitLongToIntTruncKt#narrowConst()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitLongToIntTruncKt#narrowHigh(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitLongToIntTruncKt#narrowLow32Mask(J)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitLongToIntTruncKt#narrowMaxPlusOne()I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitLongToIntTruncKt#narrowPlusInt(JI)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitLongToIntTruncKt#narrowSum(JJ)I", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitLongToIntTruncKt#roundTrip(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  , [("pitfall.PitLongToIntTruncKt#roundTripMasked(J)J", [], [.clinitOk, .noStackOverflow, .noOom])]

  ]

end Ir
